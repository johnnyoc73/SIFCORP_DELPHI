unit JOC_DBToJSon_2;

interface

uses
  System.SysUtils, System.Classes, System.JSON, FireDAC.Comp.Client, FireDAC.Stan.Param,
  Data.DB, System.NetEncoding,JOC.Conexion2;

type
  TOperationType = (otnil,otSQL, otStoredProc, otPackage, otPackageWithSQL);
  TSQLType = (stnil,stSelect, stModify);

  TDBToJsonConverter = class
  private
    FConDB: TConexion;
    FParam: TJSONObject;
    FSchema: TJSONArray;
    FResultado: TJSONArray;

    procedure ExecuteStoredProc;
    procedure ExecuteSQL;
    function CreateSchemaJSON(Query: TFDQuery): TJSONArray;
    function CreateResultJSON(Query: TFDQuery): TJSONArray;
    function GetFieldValueAsJSON(Field: TField): TJSONValue;
    function GetBlobFieldValueAsJSON(Field: TField): TJSONString;
  public
    constructor Create(AParam: TJSONObject);
    destructor Destroy; override;
    function Convert: TJSONValue;
  end;

const
  // Parámetros de entrada
  PARAM_TIPO = 'TIPO';
  PARAM_TIPO_SQL = 'TIPO_SQL';
  PARAM_SQL = 'SQL';
  PARAM_PACK = 'PACK';
  PARAM_FUNCTION = 'FUNCTION';
  PARAM_FUNCTION_PARAM = 'FUNCTION_PARAM';
  PARAM_GET_PARAM_NUM = 'GET_PARAM_NUM';
  PARAM_GET_PARAM_NOM_PREFIX = 'GET_PARAM_NOM';

  // Parámetros de salida
  PARAM_ESTADO = 'estado';
  PARAM_MENSAJE = 'mensaje';
  PARAM_PARAM1 = 'param1';
  PARAM_PARAM2 = 'param2';
  PARAM_SCHEMA = 'schema';
  PARAM_DATOS = 'datos';

implementation



constructor TDBToJsonConverter.Create(AParam: TJSONObject);
begin
  inherited Create;
  FParam := AParam;
  FSchema := TJSONArray.Create;
  FResultado := TJSONArray.Create;
  FConDB := TConexion.Create;
end;

destructor TDBToJsonConverter.Destroy;
begin
  FSchema.Free;
  FResultado.Free;
  FConDB.Free;
  inherited;
end;

function TDBToJsonConverter.Convert: TJSONValue;
var
  OperationType: TOperationType;
  ResultObject: TJSONObject;
  ResultCode: Integer;
  ResultMessage, ParamVal1, ParamVal2: string;
begin
  ResultCode := 1;
  ResultMessage := '';
  ParamVal1 := '';
  ParamVal2 := '';

  try
    FConDB.BeginTrans;
    try
      OperationType := TOperationType(StrToIntDef(FParam.GetValue(PARAM_TIPO).Value, 0));

      case OperationType of
        otSQL, otPackageWithSQL:
          ExecuteSQL;
        otStoredProc, otPackage:
          ExecuteStoredProc;
      end;

      FConDB.CommitTrans;
    except
      on E: Exception do
      begin
        FConDB.RollbackTrans;
        ResultCode := 0;
        ResultMessage := Format('Error: %s - %s', [E.ClassName, E.Message]);
      end;
    end;

    ResultObject := TJSONObject.Create;
    try
      ResultObject.AddPair(PARAM_ESTADO, TJSONNumber.Create(ResultCode));
      ResultObject.AddPair(PARAM_MENSAJE, ResultMessage);

      if ResultCode = 1 then
      begin
        if ParamVal1 <> '' then ResultObject.AddPair(PARAM_PARAM1, ParamVal1);
        if ParamVal2 <> '' then ResultObject.AddPair(PARAM_PARAM2, ParamVal2);
        ResultObject.AddPair(PARAM_SCHEMA, FSchema);
        ResultObject.AddPair(PARAM_DATOS, FResultado);
      end;

      //Result := ResultObject;
      Result := ResultObject.Clone as TJSONValue;
    finally
      ResultObject.Free;
      //raise;
    end;
  finally
    FConDB.Free;
  end;
end;

procedure TDBToJsonConverter.ExecuteStoredProc;
var
  StoredProc: TFDStoredProc;
  ParamCount, I: Integer;
  ParamName, ParamValue: string;
begin
  StoredProc := TFDStoredProc.Create(nil);
  try
    StoredProc.Connection := FConDB.Get_Conexion;
    StoredProc.PackageName := FParam.GetValue(PARAM_PACK).Value;
    StoredProc.StoredProcName := FParam.GetValue(PARAM_FUNCTION).Value;
    StoredProc.Prepare;

    // Set input parameters
    StoredProc.ParamByName(PARAM_FUNCTION_PARAM).AsString := FParam.GetValue(PARAM_FUNCTION_PARAM).Value;

    // Execute stored procedure
    StoredProc.ExecProc;

    // Retrieve output parameters
    ParamCount := StrToIntDef(FParam.GetValue(PARAM_GET_PARAM_NUM).Value, 0);
    for I := 1 to ParamCount do
    begin
      ParamName := FParam.GetValue(PARAM_GET_PARAM_NOM_PREFIX + I.ToString).Value;
      ParamValue := StoredProc.ParamByName(ParamName).AsString;

      case I of
        1: FResultado.AddElement(TJSONString.Create(ParamValue));
        2: FSchema.AddElement(TJSONString.Create(ParamValue));
        3: // Additional parameter if needed
      end;
    end;
  finally
    StoredProc.Free;
  end;
end;

procedure TDBToJsonConverter.ExecuteSQL;
var
  Query: TFDQuery;
  SQLType: TSQLType;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FConDB.Get_Conexion;
    Query.SQL.Text := FParam.GetValue(PARAM_SQL).Value;

    SQLType := TSQLType(StrToIntDef(FParam.GetValue(PARAM_TIPO_SQL).Value, 0));

    case SQLType of
      stSelect:
        begin
          Query.Open;
          FSchema := CreateSchemaJSON(Query);
          FResultado := CreateResultJSON(Query);
        end;
      stModify:
        Query.ExecSQL;
    end;
  finally
    Query.Free;
  end;
end;

function TDBToJsonConverter.CreateSchemaJSON(Query: TFDQuery): TJSONArray;
var
  I: Integer;
  SchemaItem: TJSONObject;
begin
  Result := TJSONArray.Create;
  for I := 0 to Query.FieldDefs.Count - 1 do
  begin
    SchemaItem := TJSONObject.Create;
    SchemaItem.AddPair('COLNAME', Query.FieldDefs[I].Name);
    SchemaItem.AddPair('COLTYPE', FieldTypeNames[Query.FieldDefs[I].DataType]);
    SchemaItem.AddPair('COLSIZE', TJSONNumber.Create(Query.FieldDefs[I].Size));
    Result.AddElement(SchemaItem);
  end;
end;

function TDBToJsonConverter.CreateResultJSON(Query: TFDQuery): TJSONArray;
var
  I: Integer;
  RowObject: TJSONObject;
begin
  Result := TJSONArray.Create;
  Query.First;
  while not Query.Eof do
  begin
    RowObject := TJSONObject.Create;
    for I := 0 to Query.FieldCount - 1 do
    begin
      RowObject.AddPair(Query.Fields[I].FieldName, GetFieldValueAsJSON(Query.Fields[I]));
    end;
    Result.AddElement(RowObject);
    Query.Next;
  end;
end;

function TDBToJsonConverter.GetFieldValueAsJSON(Field: TField): TJSONValue;
begin
  if Field.IsNull then
    Result := TJSONNull.Create
  else
    case Field.DataType of
      ftInteger, ftSmallint, ftWord, ftLongWord, ftShortint, ftByte:
        Result := TJSONNumber.Create(Field.AsInteger);
      ftLargeint:
        Result := TJSONNumber.Create(Field.AsLargeInt);
      ftFloat, ftSingle, ftExtended:
        Result := TJSONNumber.Create(Field.AsFloat);
      ftCurrency, ftBCD, ftFMTBcd:
        Result := TJSONNumber.Create(Field.AsCurrency);
      ftBoolean:
        Result := TJSONBool.Create(Field.AsBoolean);
      ftDate, ftTime, ftDateTime, ftTimeStamp:
        Result := TJSONString.Create(FormatDateTime('dd/MM/yyyy hh:nn:ss', Field.AsDateTime));
      ftBlob, ftOraBlob:
        Result := GetBlobFieldValueAsJSON(Field);
    else
      Result := TJSONString.Create(Field.AsString);
    end;
end;

function TDBToJsonConverter.GetBlobFieldValueAsJSON(Field: TField): TJSONString;
var
  StreamIn: TStream;
  StreamOut: TStringStream;
begin
  StreamIn := Field.DataSet.CreateBlobStream(Field, bmRead);
  try
    StreamOut := TStringStream.Create;
    try
      TNetEncoding.Base64.Encode(StreamIn, StreamOut);
      Result := TJSONString.Create(StreamOut.DataString);
    finally
      StreamOut.Free;
    end;
  finally
    StreamIn.Free;
  end;
end;

end.
