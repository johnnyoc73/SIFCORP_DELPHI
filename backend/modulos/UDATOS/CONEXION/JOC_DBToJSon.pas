unit JOC_DBToJSon;

interface
 uses  FireDAC.Comp.Client,SysUtils,data.db,FireDAC.Stan.Error,system.json,System.Classes,System.NetEncoding,codesitelogging,JOC.Conexion2,strutils;
//     FireDAC.Stan.Intf,FireDAC.Stan.StorageBin;

 Function Fj_DBToJson(L_Param:TJSONObject):TJsonValue;
 Function Fj_DBToJson_ArrClob(L_Param:TJSONObject):TJsonValue;
 Function Fj_DBToJson_V2(L_Param:TJSONObject):TJsonValue;
 Function Fj_DBToJson_V3(L_Param:TJSONObject):TJsonValue;
 procedure P_RegistrarError(AConexion: TConexion;L_Param: TJSONObject;ls_mensaje:String);

 implementation


function Fj_DBToJson_V3(L_Param: TJSONObject): TJsonValue;
var
  FDStoredProc1: TFDStoredProc;
  Li_ResultCode: Integer;
  Ls_ResultMessage: string;
  L_Objeto: TJSONObject;
  ConDB: TConexion;
  FQuery: TFDQuery;
  ParamValue1, ParamValue2: string;
  ParamName, ParamValue: string;
  LJSONPackage, LJSONFunction, LJSONFunctionParam, LJSONTipo, LJSONTipoSQL, LJSONSQL: string;
  LGetParamNum: Integer;
  L_JSONArray: TJSONArray;

  procedure ProcessStoredProc;
  var
    x: Integer;
  begin
    FDStoredProc1 := TFDStoredProc.Create(nil);
    try
      FDStoredProc1.Connection := ConDB.Get_Conexion;
      FDStoredProc1.PackageName := LJSONPackage;
      Li_ResultCode := FDStoredProc1.ExecFunc(LJSONFunction, [LJSONFunctionParam, Ls_ResultMessage]);

      // Extraer valores de parámetros
      for x := 1 to LGetParamNum do
      begin
        ParamName := L_Param.GetValue('GET_PARAM_NOM' + x.ToString).Value;
        ParamValue := FDStoredProc1.ParamByName(ParamName).AsString;

        case x of
          1: Ls_ResultMessage := ParamValue;
          2: ParamValue1 := ParamValue;
          3: ParamValue2 := ParamValue;
        end;
      end;
    finally
      FDStoredProc1.Free;
    end;
  end;

begin
  // Inicialización de variables
  Li_ResultCode := 1;
  Ls_ResultMessage := '';
  ParamValue1 := '';
  ParamValue2 := '';
  L_JSONArray := nil;
  ConDB := nil;
  FQuery := nil;
  FDStoredProc1 := nil;

  // Extraer valores del JSON
  if L_Param.TryGetValue<string>('PACK', LJSONPackage) then;
  if L_Param.TryGetValue<string>('FUNCTION', LJSONFunction) then;
  if L_Param.TryGetValue<string>('FUNCTION_PARAM', LJSONFunctionParam) then;
  if L_Param.TryGetValue<string>('TIPO', LJSONTipo) then;
  if L_Param.TryGetValue<string>('TIPO_SQL', LJSONTipoSQL) then;
  if L_Param.TryGetValue<string>('SQL', LJSONSQL) then;
  LGetParamNum := StrToIntDef(L_Param.GetValue('GET_PARAM_NUM').Value, 0);

  L_Objeto := TJSONObject.Create;
  ConDB := TConexion.Create;

  try
    try
      ConDB.BeginTrans;

      // Procesar stored procedure si es necesario
      if LJSONTipo <> '1' then
        ProcessStoredProc;

      // Procesar consulta si es necesario
      if (LJSONTipo = '1') or (LJSONTipo = '4') then
      begin
        FQuery := TFDQuery.Create(nil);
        try
          FQuery.Connection := ConDB.Get_Conexion;
          FQuery.FieldOptions.UpdatePersistent := True;
          FQuery.FormatOptions.MaxBcdPrecision := 20;
          FQuery.FormatOptions.DataSnapCompatibility := True;
          FQuery.SQL.Text := LJSONSQL;

          if LJSONTipoSQL = '1' then
          begin
            FQuery.Open;

            // Crear array para datos
            L_JSONArray := TJSONArray.Create;

            if not FQuery.Eof then
            begin
              // Parsear JSON directamente
              var JsonData := FQuery.FieldByName('LS_JSON').AsString;
              if JsonData <> '' then
              begin
                var ParsedJSON := TJSONObject.ParseJSONValue(JsonData);
                if (ParsedJSON <> nil) and (ParsedJSON is TJSONArray) then
                begin
                  FreeAndNil(L_JSONArray); // Liberar el array vacío
                  L_JSONArray := TJSONArray(ParsedJSON);
                end
                else
                begin
                  FreeAndNil(ParsedJSON); // Liberar si no es array
                end;
              end;
            end;

            FQuery.Close;
          end
          else
          begin
            FQuery.ExecSQL;
          end;

          ConDB.CommitTrans;
        finally
          FQuery.Free;
        end;
      end
      else if LJSONTipo <> '1' then
      begin
        // Commit para solo stored procedure
        ConDB.CommitTrans;
      end;

    except
      on E: Exception do
      begin
        if Assigned(ConDB) then
          ConDB.RollbackTrans;
        Li_ResultCode := 0;
        Ls_ResultMessage := Format('%s - %s - %s', ['SQL-JSON', E.Message, E.ClassName]);
        P_RegistrarError(ConDB, L_Param, E.Message);
      end;
    end;

    // Construir respuesta JSON
    L_Objeto.AddPair('estado', TJSONNumber.Create(Li_ResultCode));
    L_Objeto.AddPair('mensaje', Ls_ResultMessage);

    if ParamValue1 <> '' then
      L_Objeto.AddPair('param1', ParamValue1);
    if ParamValue2 <> '' then
      L_Objeto.AddPair('param2', ParamValue2);

    L_Objeto.AddPair('schema', nil); // o TJSONArray.Create si necesitas schema

    if L_JSONArray = nil then
      L_JSONArray := TJSONArray.Create;

    L_Objeto.AddPair('datos', L_JSONArray);
    L_JSONArray := nil; // Evitar doble liberación

    Result := L_Objeto;
    L_Objeto := nil; // Evitar que se libere en el finally

  finally
    // Liberar recursos en orden correcto
    FreeAndNil(L_JSONArray);
    FreeAndNil(L_Objeto);
    FreeAndNil(ConDB);
  end;
end;

Function Fj_DBToJson_ArrCLob(L_Param: TJSONObject): TJsonValue;
var
  FDStoredProc1: TFDStoredProc;
  Li_ResultCode: integer;
  Ls_ResultMessage: string;
  L_Objeto: TJSONObject;
  ConDB: TConexion;
  FQuery: TFDQuery;
  L_Resultado: TJSONArray;
  L_SchemaDet: TJSONObject;
  L_Schema: TJSONArray;
  Elemento: TJSONObject;
  i: integer;
  ColumnName, ColumnValue: String;
  L_ColType: TFieldType;
  StreamIn: TStream;
  StreamOut: TStringStream;
  L_TablaJson: TJSONObject;
  Ls_ParamVal: string;
  Ls_ResultJson: string;

begin
  // Inicialización
  Li_ResultCode := 1;
  Ls_ResultMessage := '';
  Ls_ResultJson := '';
  Ls_ParamVal := '';
  L_TablaJson := nil;
  ConDB := nil;
  FDStoredProc1 := nil;
  FQuery := nil;
  L_Objeto := nil;

  // Crear arrays
  L_Schema := TJSONArray.Create();
  L_Resultado := TJSONArray.Create();
  ConDB := TConexion.Create;

  try
    try
      ConDB.BeginTrans;

      // Procesar stored procedure si no es tipo 1
      if (L_PARAM.GetValue('TIPO').Value <> '1') then
      begin
        FDStoredProc1 := TFDStoredProc.Create(Nil);
        try
          FDStoredProc1.Connection := ConDB.Get_Conexion;
          FDStoredProc1.PackageName := L_PARAM.GetValue('PACK').Value;

          Li_ResultCode := FDStoredProc1.ExecFunc(L_PARAM.GetValue('FUNCTION').Value,
            [L_PARAM.GetValue('FUNCTION_PARAM').Value, Ls_ResultJson, Ls_ResultMessage]);

          // Obtener primer parámetro
          Ls_ParamVal := FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM1').Value).AsString;
          Ls_ResultMessage := Ls_ParamVal;

          // Obtener segundo parámetro (JSON)
          if not FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).IsNull then
          begin
            FreeAndNil(L_TablaJson); // Liberar anterior si existe
            var JsonValue := FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).Value;
            var ParsedJSON := TJSONObject.ParseJSONValue(JsonValue);
            if (ParsedJSON <> nil) and (ParsedJSON is TJSONObject) then
              L_TablaJson := TJSONObject(ParsedJSON)
            else
              FreeAndNil(ParsedJSON); // Liberar si no es objeto JSON
          end;

          FDStoredProc1.Close;
        finally
          FDStoredProc1.Free;
        end;
      end;

      // Procesar consulta SQL si es tipo 1 o 4
      if (L_PARAM.GetValue('TIPO').Value = '1') or (L_PARAM.GetValue('TIPO').Value = '4') then
      begin
        FQuery := TFDQuery.Create(Nil);
        try
          FQuery.Connection := ConDB.Get_Conexion;
          FQuery.FieldOptions.UpdatePersistent := True;
          FQuery.FormatOptions.MaxBcdPrecision := 20;
          FQuery.FormatOptions.DataSnapCompatibility := True;
          FQuery.SQL.Text := L_PARAM.GetValue('SQL').Value;

          if L_PARAM.GetValue('TIPO_SQL').Value = '1' then
          begin
            FQuery.Open();

            // Generar schema
            for I := 0 to FQuery.FieldDefs.Count - 1 do
            begin
              L_SchemaDet := TJSONObject.Create();
              try
                L_SchemaDet.AddPair('COLNAME', FQuery.FieldDefs[I].Name);
                L_SchemaDet.AddPair('COLTYPE', Fieldtypenames[FQuery.FieldDefs[I].DataType]);
                L_SchemaDet.AddPair('COLSIZE', IntToStr(FQuery.FieldDefs[I].Size));
                L_Schema.AddElement(L_SchemaDet);
                L_SchemaDet := nil; // Evitar doble liberación
              finally
                FreeAndNil(L_SchemaDet);
              end;
            end;

            // Generar datos
            while not FQuery.Eof do
            begin
              Elemento := TJSONObject.Create();
              try
                for I := 0 to FQuery.FieldCount - 1 do
                begin
                  ColumnName := FQuery.Fields[I].FieldName;

                  if FQuery.Fields[I].IsNull then
                    Elemento.AddPair(ColumnName, TJSONNull.Create)
                  else
                  case FQuery.Fields[I].DataType of
                    ftInteger, ftSmallint, ftWord, ftLongWord, ftShortint, ftByte,
                    ftLargeint, ftAutoInc, ftFloat, ftCurrency, ftBCD, ftFMTBcd:
                      Elemento.AddPair(ColumnName, TJSONNumber.Create(FQuery.Fields[I].AsFloat));

                    ftBlob, ftOraBlob:
                    begin
                      StreamIn := FQuery.CreateBlobStream(FQuery.Fields[I], bmRead);
                      StreamOut := TStringStream.Create;
                      try
                        TNetEncoding.Base64.Encode(StreamIn, StreamOut);
                        StreamOut.Position := 0;
                        Elemento.AddPair(ColumnName, TJSONString.Create(StreamOut.DataString));
                      finally
                        StreamOut.Free;
                        StreamIn.Free;
                      end;
                    end;

                    ftBoolean:
                      Elemento.AddPair(ColumnName, TJSONBool.Create(FQuery.Fields[I].AsBoolean));

                  else
                    Elemento.AddPair(ColumnName, TJSONString.Create(FQuery.Fields[I].AsString));
                  end;
                end;

                L_Resultado.AddElement(Elemento);
                Elemento := nil; // Evitar doble liberación
              finally
                FreeAndNil(Elemento);
              end;

              FQuery.Next;
            end;

            FQuery.Close;
          end
          else
          begin
            FQuery.ExecSQL;
          end;

          ConDB.CommitTrans;
        finally
          FQuery.Free;
        end;
      end
      else if (L_PARAM.GetValue('TIPO').Value <> '1') then
      begin
        // Commit para solo stored procedure
        ConDB.CommitTrans;
      end;

    except
      on E: Exception do
      begin
        if Assigned(ConDB) then
          ConDB.RollbackTrans;
        Li_ResultCode := 0;
        Ls_ResultMessage := Format('%s - %s - %s', ['SQL-JSON', E.Message, E.ClassName]);

      end;
    end;

    // Construir respuesta
    L_Objeto := TJSONObject.Create();
    try
      L_Objeto.AddPair('estado', TJSONNumber.Create(Li_ResultCode));
      L_Objeto.AddPair('mensaje', Ls_ResultMessage);

      if Li_ResultCode = 1 then
      begin
        // Agregar JSON resultante
        if Assigned(L_TablaJson) then
          L_Objeto.AddPair('dbjson', L_TablaJson)
        else
          L_Objeto.AddPair('dbjson', TJSONNull.Create);

        L_Objeto.AddPair('schema', L_Schema);
        L_Objeto.AddPair('datos', L_Resultado);

        // Evitar doble liberación
        L_Schema := nil;
        L_Resultado := nil;
        L_TablaJson := nil;
      end else
      begin
        P_RegistrarError(ConDB, L_Param, Ls_ResultMessage);
      end;

      Result := L_Objeto;
      L_Objeto := nil; // Evitar que se libere en el finally

    except
      FreeAndNil(L_Objeto);
      raise;
    end;

  finally
    // Liberar recursos en orden inverso (si no fueron transferidos)
    FreeAndNil(L_TablaJson);
    FreeAndNil(L_Objeto);
    FreeAndNil(L_Schema);
    FreeAndNil(L_Resultado);
    FreeAndNil(ConDB);
  end;
end;

{
Function Fj_DBToJson_ArrCLob(L_Param:TJSONObject):TJsonValue;
var
  FDStoredProc1:TFDStoredProc;
  Li_ResultCode:integer;
  Ls_ResultMessage:string;
  L_Objeto:TJSONObject;
  ConDB:TConexion;
  Li_Estado:integer;
  Ls_NewCodigo:string;
  FQuery:TFDQuery;
  L_Resultado:TJSONArray;
  L_SchemaDet:TJSONObject;
  L_Schema:TJSONArray;
  Elemento:TJSONObject;
  i:integer;
  ColumnName,ColumnValue:String;
  L_ColType:TFieldType;
  Ls_Orden:String;
  Ls_Sql:string;
  x:integer;
  Ls_ParamNom,Ls_ParamNom1,Ls_ParamNom2:String;
  Ls_ParamVal,Ls_ParamVal1:string;
 Ls_ResultParam1,Ls_ResultParam2:string;
  StreamIn: TStream;
  StreamOut : TStringStream;
  Ls_ParamVal2:TJSONObject;
  L_TablaJson:TJSonObject;
  Ls_ResultJson:string;
 // bb:ftOraClob;
begin
  {
   TIPO:1->Solo SQL  2:Function/Procedure   3:Package  4:Pack+Sql Function/Procedure+sql
   TIPO_SQL: 1:Select 2:insert/update/delete
   SQL:
   PACK: NOmbre paquete
   FUNCTION: NOmbre del Function/Procedure/PackBody
   FUNCTION_PARAM: Parametros de la  Function/Procedure/PackBody
   GET_PARAM_NUM: Nro de paramteros a devolver (max 3);
   GET_PARAM_NOM1: nombre parametro a devolver
   GET_PARAM_NOM2: nombre parametro a devolver
   GET_PARAM_NOM3: nombre parametro a devolver
   GET_PARAM_VAL1: valor parametros a devolver
   GET_PARAM_VAL2: valor parametros a devolver
   GET_PARAM_VAL3: valor parametros a devolver
  }

 { Ls_ResultJson:='';
  Li_Estado:=0;
  Li_ResultCode:=1;
  Ls_Sql:='';
  Ls_ParamVal1:='';

  Ls_ResultMessage:='';
  ConDB:=nil;
  L_Schema:=TJSONArray.Create();
  L_Resultado:=TJSONArray.Create();
  ConDB:=TConexion.Create;
  try
        ConDB.BeginTrans;
        try
          if (L_PARAM.GetValue('TIPO').Value<>'1') then
          begin
            FDStoredProc1:= TFDStoredProc.Create(Nil);
            try
              codesite.Send(L_PARAM.GetValue('FUNCTION_PARAM').Value);
              FDStoredProc1.Connection := ConDB.Get_Conexion;
              FDStoredProc1.PackageName := L_PARAM.GetValue('PACK').Value;
              Li_ResultCode:=FDStoredProc1.ExecFunc(L_PARAM.GetValue('FUNCTION').Value, [L_PARAM.GetValue('FUNCTION_PARAM').Value,Ls_ResultJson,Ls_ResultMessage]);

              Ls_ParamVal:=FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM1').Value).AsString;
              Ls_ResultMessage:=Ls_ParamVal;
              //aa:=TJSONObject.Parse(FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value));
              //aa := TJSONObject.ParseJSONValue(FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value),0) as TJSONObject;
              //aa := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value),0) as TJSONObject;
              if FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).IsNull=false  then
                 L_TablaJson := TJSonObject.ParseJSONValue(FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).value) as TJSonObject;


              //Ls_ParamVal2:=FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).DataType := ftOraClob;

              FDStoredProc1.close;
            finally
              FDStoredProc1.free;
            end;
          end;

          if (L_PARAM.GetValue('TIPO').Value='1') or (L_PARAM.GetValue('TIPO').Value='4') then
          begin
            FQuery:= TFDQuery.Create(Nil);
              try
                FQuery.Connection := ConDB.Get_Conexion;
                FQuery.FieldOptions.UpdatePersistent:=true;
                FQuery.FormatOptions.MaxBcdPrecision:=20;
                FQuery.FormatOptions.DataSnapCompatibility:=true;

                codesite.Send(L_PARAM.GetValue('SQL').Value);

                FQuery.SQL.Text := L_PARAM.GetValue('SQL').Value;
                if L_PARAM.GetValue('TIPO_SQL').Value='1' then
                begin
                   FQuery.Open();
                   for I := 0 to FQuery.FieldDefs.Count-1 do
                   begin
                      L_SchemaDet:=TJSONObject.create();
                        L_SchemaDet.AddPair('COLNAME',FQuery.FieldDefs[I].Name);
                        L_SchemaDet.AddPair('COLTYPE',Fieldtypenames[FQuery.FieldDefs[I].DataType]);
                        L_SchemaDet.AddPair('COLSIZE',inttostr(FQuery.FieldDefs[I].size));
                        L_Schema.AddElement(L_SchemaDet);
                        codesite.Send(L_SchemaDet.ToString);
                   end;

                   FQuery.First;
                   while not Fquery.eof do
                   begin
                            Elemento:=TJSONObject.create();
                            for I := 0 to FQuery.FieldDefs.Count-1 do
                            begin
                              L_ColType  := FQuery.FieldDefs[I].DataType;
                              ColumnName  := FQuery.FieldDefs[I].Name;
                              ColumnValue := FQuery.FieldByName(ColumnName).AsString;
                              case L_ColType of
                                ftinteger,ftfloat,ftcurrency,ftword,ftBCD,ftFMTBcd:
                                begin
                                   if ColumnValue='' then
                                      Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONNull.Create))
                                   else
                                      Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONNumber.Create(ColumnValue)));

                                end;
                                FtBLob,ftOraBlob:
                                begin
                                  StreamIn:=Fquery.CreateBlobStream(Fquery.FieldByName(ColumnName),bmread);
                                  StreamOut:= TStringStream.create;
                                  try
                                    TNetEncoding.Base64.Encode(StreamIn, StreamOut);
                                    StreamOut.Position:=0;
                                    Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONString.Create(StreamOut.DataString)));
                                  finally
                                    StreamOut.Free;
                                    StreamIn.Free;
                                  end;
                                end
                              else
                                   Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONString.Create(ColumnValue)));
                              end;
                            end;
                            L_Resultado.AddElement(Elemento);
                            FQuery.next;
                   end;
                   FQuery.close;
                end
                else
                   FQuery.ExecSQL;
                ConDB.CommitTrans;
              finally
                Fquery.Free;
              end;
          end;
        except
        on E:Exception do
           begin
              ConDB.RollbackTrans;
              Li_ResultCode:=0;
              Ls_ResultMessage:=format('%s - %s - %s',['SQL-JSON',E.Message,E.ClassName]);
              P_RegistrarError(COnDB,L_PAram,E.Message);
           end;
        end;

        L_Objeto:=TJSONObject.Create();
        if Li_ResultCode=1 then
        begin
          L_Objeto.AddPair('estado',TJSONNumber.Create(Li_ResultCode));
          L_Objeto.AddPair('mensaje',Ls_ResultMessage);
          L_Objeto.AddPair('dbjson',L_TablaJson as TJSONValue);
          L_Objeto.AddPair('schema',L_Schema as TJSONValue);
          L_Objeto.AddPair('datos',L_Resultado as TJSONValue);
        end else
        begin
           ConDB.RollbackTrans;
           L_Objeto.AddPair('estado',TJSONNumber.Create(Li_ResultCode));
           L_Objeto.AddPair('mensaje',Ls_ResultMessage);
        end;
        result:=L_Objeto as TJSONValue;
  finally
    conDB.free;
  //  L_Schema.free;
  //  L_Resultado.free;
  end;
end;
}

function Fj_DBToJson(L_Param: TJSONObject): TJsonValue;
var
  FDStoredProc1: TFDStoredProc;
  Li_ResultCode: Integer;
  Ls_ResultMessage: string;
  L_Objeto: TJSONObject;
  ConDB: TConexion;
  Li_Estado: Integer;
  FQuery: TFDQuery;
  L_Resultado, L_Schema: TJSONArray;
  L_SchemaDet, Elemento: TJSONObject;
  ColumnName, ColumnValue: string;
  L_ColType: TFieldType;
  StreamIn: TStream;
  StreamOut: TStringStream;
  ParamName, ParamValue, ParamValue1, ParamValue2: string;
  i, x: Integer;
  tipoOperacion: string;

  function GetJsonValue(const AField: TField): TJSONValue;
  begin
    if AField.IsNull then
      Result := TJSONNull.Create
    else
      case AField.DataType of
        ftInteger, ftSmallint, ftWord, ftLongWord, ftShortint, ftByte,
        ftLargeint, ftAutoInc, ftFloat, ftCurrency, ftBCD, ftFMTBcd:
          Result := TJSONNumber.Create(AField.AsString);
        ftBlob, ftOraBlob:
        begin
          StreamIn := AField.DataSet.CreateBlobStream(AField, bmRead);
          StreamOut := TStringStream.Create;
          try
            TNetEncoding.Base64.Encode(StreamIn, StreamOut);
            StreamOut.Position := 0;
            Result := TJSONString.Create(StreamOut.DataString);
          finally
            StreamOut.Free;
            StreamIn.Free;
          end;
        end;
        ftBoolean:
          Result := TJSONBool.Create(AField.AsBoolean);
      else
        Result := TJSONString.Create(AField.AsString);
      end;
  end;

  procedure ProcessStoredProc;
  var
    Ls_PackageName:String;
    xx,Li_ParamNum:integer;

  begin
    FDStoredProc1 := TFDStoredProc.Create(nil);
    try
      FDStoredProc1.Connection := ConDB.Get_Conexion;
      FDStoredProc1.PackageName := L_Param.GetValue('PACK').Value;

      {$IFDEF DEBUG}
       if L_Param.TryGetValue('FUNCTION_PARAM', ColumnValue) then
        CodeSite.Send(ColumnValue);
      {$ENDIF}

      // Ejecutar función almacenada
      if L_Param.TryGetValue('FUNCTION', ColumnValue) and
         L_Param.TryGetValue('FUNCTION_PARAM', ParamValue) then
        Li_ResultCode := FDStoredProc1.ExecFunc(ColumnValue, [ParamValue, Ls_ResultMessage]);
      if (Li_ResultCode=1) and (tipoOperacion<>'4') then
         ConDB.CommitTrans;
      // Obtener parámetros de salida

      Li_ParamNum:=StrToIntDef(L_Param.GetValue<string>('GET_PARAM_NUM', '0'), 0);
      for xx := 1 to Li_ParamNum do
      begin
        ParamName := L_Param.GetValue<string>('GET_PARAM_NOM' + xx.ToString, '');
        if ParamName <> '' then
          ParamValue := FDStoredProc1.ParamByName(ParamName).AsString;

        case xx of
          1: Ls_ResultMessage := ParamValue;
          2: ParamValue1 := ParamValue;
          3: ParamValue2 := ParamValue;
        end;
      end;
    finally
      FDStoredProc1.Free;
    end;
  end;

  procedure ProcessQuery;
  var
    field: TField;
    xx:integer;
    Ls_Sql:String;
  begin
    FQuery := TFDQuery.Create(nil);
    try
      FQuery.Connection := ConDB.Get_Conexion;
      FQuery.FieldOptions.UpdatePersistent := True;
      FQuery.FormatOptions.MaxBcdPrecision := 20;
      FQuery.FormatOptions.DataSnapCompatibility := True;
      FQuery.SQL.Text := L_Param.GetValue('SQL').Value;

      {$IFDEF DEBUG}
      CodeSite.Send(FQuery.SQL.Text);
      {$ENDIF}

      // Verificar si es una consulta de selección o un comando SQL
      if L_Param.GetValue<string>('TIPO_SQL', '0') = '1' then
      begin
        FQuery.Open;

        // Generar esquema de la consulta
        for xx := 0 to FQuery.FieldDefs.Count - 1 do
        begin
          L_SchemaDet := TJSONObject.Create;
          L_SchemaDet.AddPair('COLNAME', FQuery.FieldDefs[xx].Name);
          L_SchemaDet.AddPair('COLTYPE', Fieldtypenames[FQuery.FieldDefs[xx].DataType]);
          L_SchemaDet.AddPair('COLSIZE', IntToStr(FQuery.FieldDefs[xx].Size));
          L_Schema.AddElement(L_SchemaDet);
        end;

        // Generar datos de resultado
        while not FQuery.Eof do
        begin
          Elemento := TJSONObject.Create;
          for xx := 0 to FQuery.FieldCount - 1 do
          begin
            field := FQuery.Fields[xx];
            Elemento.AddPair(field.FieldName, GetJsonValue(field));
          end;
          L_Resultado.AddElement(Elemento);
          FQuery.Next;
        end;
      end
      else
        FQuery.ExecSQL;

      ConDB.CommitTrans;
    finally
      FQuery.Free;
    end;
  end;

begin
  // Inicialización de variables
  L_Schema := nil;
  L_Resultado := nil;
  L_Objeto := nil;
  Li_ResultCode := 1;
  Ls_ResultMessage := '';
  ParamValue1 := '';
  ParamValue2 := '';
  ConDB := TConexion.Create;

  try
    try
      // Crear los arrays después de la inicialización pero dentro del try principal
      L_Schema := TJSONArray.Create;
      L_Resultado := TJSONArray.Create;

      ConDB.BeginTrans;
      tipoOperacion := L_Param.GetValue<string>('TIPO', '0');

      // Ejecutar procedimiento almacenado si no es tipo 1
      if tipoOperacion <> '1' then
        ProcessStoredProc;

      // Ejecutar consulta SQL si es tipo 1, 2 o 4
      if (tipoOperacion = '1') or (tipoOperacion = '2') or (tipoOperacion = '4') then
        ProcessQuery;

    except
      on E: Exception do
      begin
        ConDB.RollbackTrans;
        Li_ResultCode := 0;
        Ls_ResultMessage := Format('%s - %s - %s', ['SQL-JSON', E.Message, E.ClassName]);

        // Liberar los arrays en caso de excepción
        FreeAndNil(L_Schema);
        FreeAndNil(L_Resultado);
      end;
    end;

    // Construir objeto JSON de respuesta
    L_Objeto := TJSONObject.Create;
    try
      L_Objeto.AddPair('estado', TJSONNumber.Create(Li_ResultCode));
      L_Objeto.AddPair('mensaje', Ls_ResultMessage);

      if Li_ResultCode = 1 then
      begin
        if ParamValue1 <> '' then L_Objeto.AddPair('param1', ParamValue1);
        if ParamValue2 <> '' then L_Objeto.AddPair('param2', ParamValue2);
        L_Objeto.AddPair('schema', L_Schema);
        L_Objeto.AddPair('datos', L_Resultado);
        // No liberar L_Schema y L_Resultado aquí porque ahora pertenecen al objeto JSON
        L_Schema := nil;
        L_Resultado := nil;
      end else
      begin
        P_RegistrarError(COnDB,L_PAram,Ls_ResultMessage);
      end;

      Result := L_Objeto;
      L_Objeto := nil; // Evitar que se libere en el finally

    except
      FreeAndNil(L_Objeto);
      raise;
    end;

  finally
    // Liberación segura de los recursos
    if Assigned(ConDB) then
      FreeAndNil(ConDB);

    // Liberar arrays solo si no fueron transferidos al objeto JSON
    FreeAndNil(L_Schema);
    FreeAndNil(L_Resultado);

    // Liberar objeto si no fue retornado
    FreeAndNil(L_Objeto);
  end;
end;

procedure P_RegistrarError(AConexion: TConexion;L_Param: TJSONObject;ls_mensaje:String);
var
  LQuery: TFDQuery;
begin
    LQuery := TFDQuery.Create(nil);
    try
      LQuery.Connection := AConexion.Get_Conexion;
      LQuery.SQL.Text := 'INSERT INTO ADM_LOG (registrado,err_mensaje,l_json) ' +
                         'VALUES (sysdate,:data1,:data2)';
      LQuery.ParamByName('data1').AsString := midstr(ls_mensaje,1,250);
      LQuery.ParamByName('data2').AsMemo:= L_param.ToString;
      LQuery.ExecSQL;
    finally
      LQuery.Free;
    end;
end;


Function Fj_DBToJson_V2(L_Param: TJSONObject): TJsonValue;
var
  FDStoredProc1: TFDStoredProc;
  Li_ResultCode: integer;
  Ls_ResultMessage: string;
  L_Objeto: TJSONObject;
  ConDB: TConexion;
  FQuery: TFDQuery;
  L_Resultado: TJSONArray;
  L_SchemaDet: TJSONObject;
  L_Schema: TJSONArray;
  Elemento: TJSONObject;
  i: integer;
  ColumnName, ColumnValue: String;
  L_ColType: TFieldType;
  StreamIn: TStream;
  StreamOut: TStringStream;
  L_TablaJson: TJSONValue;
  Ls_ParamVal: string;
  L_GetParamNum: integer;
  x: integer;
  Ls_ParamNom: string;

begin
  // Inicialización
  Li_ResultCode := 1;
  Ls_ResultMessage := '';
  Ls_ParamVal := '';
  L_TablaJson := nil;
  ConDB := nil;
  FDStoredProc1 := nil;
  FQuery := nil;
  L_Objeto := nil;

  // Crear arrays
  L_Schema := TJSONArray.Create();
  L_Resultado := TJSONArray.Create();
  ConDB := TConexion.Create;

  try
    try
      ConDB.BeginTrans;

      // Procesar stored procedure si no es tipo 1
      if (L_PARAM.GetValue('TIPO').Value <> '1') then
      begin
        FDStoredProc1 := TFDStoredProc.Create(Nil);
        try
          FDStoredProc1.Connection := ConDB.Get_Conexion;
          FDStoredProc1.PackageName := L_PARAM.GetValue('PACK').Value;

          Li_ResultCode := FDStoredProc1.ExecFunc(L_PARAM.GetValue('FUNCTION').Value,
            [L_PARAM.GetValue('FUNCTION_PARAM').Value, Ls_ResultMessage]);

          // Manejar parámetros de retorno
          L_GetParamNum := StrToIntDef(L_PARAM.GetValue('GET_PARAM_NUM').Value, 0);
          for x := 1 to L_GetParamNum do
          begin
            Ls_ParamNom := L_PARAM.GetValue('GET_PARAM_NOM' + x.ToString).Value;
            Ls_ParamVal := FDStoredProc1.ParamByName(Ls_ParamNom).AsString;

            case x of
              1: Ls_ResultMessage := Ls_ParamVal;
              2:
                begin
                  if not FDStoredProc1.ParamByName(Ls_ParamNom).IsNull then
                  begin
                    FreeAndNil(L_TablaJson); // Liberar anterior si existe
                    L_TablaJson := TJSonObject.ParseJSONValue(Ls_ParamVal);
                  end;
                end;
              // Puedes agregar más casos si necesitas más parámetros
            end;
          end;

          FDStoredProc1.Close;
        finally
          FDStoredProc1.Free;
        end;
      end;

      // Procesar consulta SQL si es tipo 1 o 4
      if (L_PARAM.GetValue('TIPO').Value = '1') or (L_PARAM.GetValue('TIPO').Value = '4') then
      begin
        FQuery := TFDQuery.Create(Nil);
        try
          FQuery.Connection := ConDB.Get_Conexion;
          FQuery.FieldOptions.UpdatePersistent := True;
          FQuery.FormatOptions.MaxBcdPrecision := 20;
          FQuery.FormatOptions.DataSnapCompatibility := True;
          FQuery.SQL.Text := L_PARAM.GetValue('SQL').Value;

          if L_PARAM.GetValue('TIPO_SQL').Value = '1' then
          begin
            FQuery.Open();

            // Generar schema
            for I := 0 to FQuery.FieldDefs.Count - 1 do
            begin
              L_SchemaDet := TJSONObject.Create();
              try
                L_SchemaDet.AddPair('COLNAME', FQuery.FieldDefs[I].Name);
                L_SchemaDet.AddPair('COLTYPE', Fieldtypenames[FQuery.FieldDefs[I].DataType]);
                L_SchemaDet.AddPair('COLSIZE', IntToStr(FQuery.FieldDefs[I].Size));
                L_Schema.AddElement(L_SchemaDet);
                L_SchemaDet := nil; // Evitar doble liberación
              finally
                FreeAndNil(L_SchemaDet);
              end;
            end;

            // Generar datos
            while not FQuery.Eof do
            begin
              Elemento := TJSONObject.Create();
              try
                for I := 0 to FQuery.FieldCount - 1 do
                begin
                  ColumnName := FQuery.Fields[I].FieldName;

                  if FQuery.Fields[I].IsNull then
                    Elemento.AddPair(ColumnName, TJSONNull.Create)
                  else
                  case FQuery.Fields[I].DataType of
                    ftInteger, ftSmallint, ftWord, ftLongWord, ftShortint, ftByte,
                    ftLargeint, ftAutoInc, ftFloat, ftCurrency, ftBCD, ftFMTBcd:
                      Elemento.AddPair(ColumnName, TJSONNumber.Create(FQuery.Fields[I].AsFloat));

                    ftBlob, ftOraBlob:
                    begin
                      StreamIn := FQuery.CreateBlobStream(FQuery.Fields[I], bmRead);
                      StreamOut := TStringStream.Create;
                      try
                        TNetEncoding.Base64.Encode(StreamIn, StreamOut);
                        StreamOut.Position := 0;
                        Elemento.AddPair(ColumnName, TJSONString.Create(StreamOut.DataString));
                      finally
                        StreamOut.Free;
                        StreamIn.Free;
                      end;
                    end;

                    ftBoolean:
                      Elemento.AddPair(ColumnName, TJSONBool.Create(FQuery.Fields[I].AsBoolean));

                  else
                    Elemento.AddPair(ColumnName, TJSONString.Create(FQuery.Fields[I].AsString));
                  end;
                end;

                L_Resultado.AddElement(Elemento);
                Elemento := nil; // Evitar doble liberación
              finally
                FreeAndNil(Elemento);
              end;

              FQuery.Next;
            end;

            FQuery.Close;
          end
          else
          begin
            FQuery.ExecSQL;
          end;

          ConDB.CommitTrans;
        finally
          FQuery.Free;
        end;
      end
      else if (L_PARAM.GetValue('TIPO').Value <> '1') then
      begin
        // Commit para solo stored procedure
        ConDB.CommitTrans;
      end;

    except
      on E: Exception do
      begin
        if Assigned(ConDB) then
          ConDB.RollbackTrans;
        Li_ResultCode := 0;
        Ls_ResultMessage := Format('%s - %s - %s', ['SQL-JSON', E.Message, E.ClassName]);

      end;
    end;

    // Construir respuesta
    L_Objeto := TJSONObject.Create();
    try
      L_Objeto.AddPair('estado', TJSONNumber.Create(Li_ResultCode));
      L_Objeto.AddPair('mensaje', Ls_ResultMessage);

      if Li_ResultCode = 1 then
      begin
        // Solo agregar parámetros si tienen valor
        if Ls_ParamVal <> '' then
          L_Objeto.AddPair('param1', Ls_ParamVal);

        L_Objeto.AddPair('schema', L_Schema);
        L_Objeto.AddPair('datos', L_Resultado);

        if Assigned(L_TablaJson) then
          L_Objeto.AddPair('dbjson', L_TablaJson)
        else
          L_Objeto.AddPair('dbjson', TJSONNull.Create);

        // Evitar doble liberación
        L_Schema := nil;
        L_Resultado := nil;
        L_TablaJson := nil;
      end else
      begin
        P_RegistrarError(ConDB, L_Param, Ls_ResultMessage);
      end;

      Result := L_Objeto;
      L_Objeto := nil; // Evitar que se libere en el finally

    except
      FreeAndNil(L_Objeto);
      raise;
    end;

  finally
    // Liberar recursos en orden inverso
    FreeAndNil(L_TablaJson);
    FreeAndNil(L_Objeto);
    FreeAndNil(L_Schema);
    FreeAndNil(L_Resultado);
    FreeAndNil(ConDB);
  end;
end;
{
Function Fj_DBToJson_V2(L_Param:TJSONObject):TJsonValue;
var
  FDStoredProc1:TFDStoredProc;
  Li_ResultCode:integer;
  Ls_ResultMessage:string;
  L_Objeto:TJSONObject;
  ConDB:TConexion;
  Li_Estado:integer;
  Ls_NewCodigo:string;
  FQuery:TFDQuery;
  L_Resultado:TJSONArray;
  L_SchemaDet:TJSONObject;
  L_Schema:TJSONArray;
  Elemento:TJSONObject;
  i:integer;
  ColumnName,ColumnValue:String;
  L_ColType:TFieldType;
  Ls_Orden:String;
  Ls_Sql:string;
  x:integer;
  Ls_ParamNom,Ls_ParamNom1,Ls_ParamNom2:String;
  Ls_ParamVal,Ls_ParamVal1,Ls_ParamVal2:string;
  Ls_ResultParam1,Ls_ResultParam2,Ls_ResultParam3:string;
  StreamIn: TStream;
  StreamOut : TStringStream;
  //L_TablaJson:TJSONOBject;
  L_TablaJson:TJSONvalue;
begin
  {
   TIPO:1->Solo SQL  2:Function/Procedure   3:Package  4:Pack+Sql Function/Procedure+sql
   TIPO_SQL: 1:Select 2:insert/update/delete
   SQL:
   PACK: NOmbre paquete
   FUNCTION: NOmbre del Function/Procedure/PackBody
   FUNCTION_PARAM: Parametros de la  Function/Procedure/PackBody
   GET_PARAM_NUM: Nro de paramteros a devolver (max 3);
   GET_PARAM_NOM1: nombre parametro a devolver
   GET_PARAM_NOM2: nombre parametro a devolver
   GET_PARAM_NOM3: nombre parametro a devolver
   GET_PARAM_VAL1: valor parametros a devolver
   GET_PARAM_VAL2: valor parametros a devolver
   GET_PARAM_VAL3: valor parametros a devolver
  }
 { L_Objeto:=nil;
  L_TablaJson:=nil;
  Li_Estado:=0;
  Li_ResultCode:=1;
  Ls_Sql:='';
  Ls_ParamVal1:='';
  Ls_ParamVal2:='';
  Ls_ResultMessage:='';
  ConDB:=nil;
  L_Schema:=TJSONArray.Create();
  L_Resultado:=TJSONArray.Create();
  ConDB:=TConexion.Create;
  try
        ConDB.BeginTrans;
        try
          if (L_PARAM.GetValue('TIPO').Value<>'1') then
          begin
            FDStoredProc1:= TFDStoredProc.Create(Nil);
            try
              codesite.Send(L_PARAM.GetValue('FUNCTION_PARAM').Value);
              FDStoredProc1.Connection := ConDB.Get_Conexion;
              FDStoredProc1.PackageName := L_PARAM.GetValue('PACK').Value;
              Li_ResultCode:=FDStoredProc1.ExecFunc(L_PARAM.GetValue('FUNCTION').Value, [L_PARAM.GetValue('FUNCTION_PARAM').Value,Ls_ResultMessage]);

            //  for x := 1 to strtointdef(L_PARAM.GetValue('GET_PARAM_NUM').Value,0) do
            //  begin
                 Ls_ParamNom:=L_PARAM.GetValue('GET_PARAM_NOM1').Value;
                 Ls_ParamVal:=FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM1').Value).AsString;
                 Ls_ResultMessage:=Ls_ParamVal;
                 if FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).IsNull=false  then
                 L_TablaJson := TJSonObject.ParseJSONValue(FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).value);
                 //L_TablaJson := TJSonObject.ParseJSONValue(FDStoredProc1.ParamByName(L_PARAM.GetValue('GET_PARAM_NOM2').Value).value) as TJSonObject;
            //  end;
              FDStoredProc1.close;
            finally
              FDStoredProc1.free;
            end;
          end;

          if (L_PARAM.GetValue('TIPO').Value='1') or (L_PARAM.GetValue('TIPO').Value='4') then
          begin
            FQuery:= TFDQuery.Create(Nil);
              try
                FQuery.Connection := ConDB.Get_Conexion;
                FQuery.FieldOptions.UpdatePersistent:=true;
                FQuery.FormatOptions.MaxBcdPrecision:=20;
                FQuery.FormatOptions.DataSnapCompatibility:=true;

                codesite.Send(L_PARAM.GetValue('SQL').Value);

                FQuery.SQL.Text := L_PARAM.GetValue('SQL').Value;
                if L_PARAM.GetValue('TIPO_SQL').Value='1' then
                begin
                   FQuery.Open();
                   for I := 0 to FQuery.FieldDefs.Count-1 do
                   begin
                      L_SchemaDet:=TJSONObject.create();
                        L_SchemaDet.AddPair('COLNAME',FQuery.FieldDefs[I].Name);
                        L_SchemaDet.AddPair('COLTYPE',Fieldtypenames[FQuery.FieldDefs[I].DataType]);
                        L_SchemaDet.AddPair('COLSIZE',inttostr(FQuery.FieldDefs[I].size));
                        L_Schema.AddElement(L_SchemaDet);
                        codesite.Send(L_SchemaDet.ToString);
                   end;

                   FQuery.First;
                   while not Fquery.eof do
                   begin
                            Elemento:=TJSONObject.create();
                            for I := 0 to FQuery.FieldDefs.Count-1 do
                            begin
                              L_ColType  := FQuery.FieldDefs[I].DataType;
                              ColumnName  := FQuery.FieldDefs[I].Name;
                              ColumnValue := FQuery.FieldByName(ColumnName).AsString;
                              case L_ColType of
                                ftinteger,ftfloat,ftcurrency,ftword,ftBCD,ftFMTBcd:
                                begin
                                   if ColumnValue='' then
                                      Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONNull.Create))
                                   else
                                      Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONNumber.Create(ColumnValue)));

                                end;
                                FtBLob,ftOraBlob:
                                begin
                                  StreamIn:=Fquery.CreateBlobStream(Fquery.FieldByName(ColumnName),bmread);
                                  StreamOut:= TStringStream.create;
                                  try
                                    TNetEncoding.Base64.Encode(StreamIn, StreamOut);
                                    StreamOut.Position:=0;
                                    Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONString.Create(StreamOut.DataString)));
                                  finally
                                    StreamOut.Free;
                                    StreamIn.Free;
                                  end;
                                end
                              else
                                   Elemento.AddPair(TJSONPair.Create(TJSONString.Create( ColumnName),TJSONString.Create(ColumnValue)));
                              end;
                            end;
                            L_Resultado.AddElement(Elemento);
                            FQuery.next;
                   end;
                   FQuery.close;
                end
                else
                   FQuery.ExecSQL;
                ConDB.CommitTrans;
              finally
                Fquery.Free;
              end;
          end;
        except
        on E:Exception do
           begin
              ConDB.RollbackTrans;
              Li_ResultCode:=0;
              Ls_ResultMessage:=format('%s - %s - %s',['SQL-JSON',E.Message,E.ClassName]);
              P_RegistrarError(COnDB,L_PAram,E.Message);
           end;
        end;

        L_Objeto:=TJSONObject.Create();
        if Li_ResultCode=1 then
        begin
          L_Objeto.AddPair('estado',TJSONNumber.Create(Li_ResultCode));
          L_Objeto.AddPair('mensaje',Ls_ResultMessage);
          if Ls_ParamVal1<>'' then L_Objeto.AddPair('param1',Ls_ParamVal1);
          if Ls_ParamVal2<>'' then L_Objeto.AddPair('param2',Ls_ParamVal2);
          L_Objeto.AddPair('schema',L_Schema as TJSONValue);
          L_Objeto.AddPair('datos',L_Resultado as TJSONValue);
          //L_Objeto.AddPair('dbjson',L_TablaJson as TJSONValue);
          L_Objeto.AddPair('dbjson',L_TablaJson);
        end else
        begin
           ConDB.RollbackTrans;
           L_Objeto.AddPair('estado',TJSONNumber.Create(Li_ResultCode));
           L_Objeto.AddPair('mensaje',Ls_ResultMessage);
        end;
        result:=L_Objeto as TJSONValue;
  finally
    conDB.free;
  //  L_Schema.free;
  //  L_Resultado.free;
  end;

end;    }

end.
