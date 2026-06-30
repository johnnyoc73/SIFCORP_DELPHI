unit U_Response_Cliente;

interface
  uses sysutils,dateutils,JSon,Rest.Client,REST.Types,Data.db,REST.Response.Adapter,FireDAC.Comp.Client,StrUtils, DataSetConverter4D,
  DataSetConverter4D.Impl,Datasnap.DBClient,system.classes,UL_GLobal
  {$IFDEF WINDOWS}
  ,codesitelogging
  {$ENDIF }
  {$IFDEF ANDROID}
  ,fmx.dialogs
  {$ENDIF }
  ;
type
  TD_XResponse = class
  private
    RESTResponse : TRESTResponse;
    RESTClient   : TRESTClient;
    RESTRequest  : TRESTRequest;
    RESTAdapter:TRESTResponseDataSetAdapter;
    RESTMemTable:TFDMemtable;
  public
     destructor Destroy; Override;
     //Function  Fi_Procesa_Peticion(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonValue:TJSONValue):integer;
     Procedure P_CrearSchema(var L_CDS: TClientDataSet;L_JsonSchema:TJSONArray);
     Function  F_ColType(Ls_Tipo:String):TFieldType;
     Function  F_GetDatos_Dataset(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String):tdataset;
     Function  F_GetDatos_Json_Ant(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonArray:TJSONArray):integer;
     //Function  F_GetDatos_Json(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var Ls_JSonValue: TJSONValue):integer;
     Function  F_GetDatos_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_RESTResponse:TRESTResponse; var Ls_Mensaje:String):TJSONValue;
     Function  F_GetDatos_JsonValue(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonValue:TJSONValue;Li_url:integer = 0):integer;
     Function  F_GetDatos_Dataset_Blob(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String):TClientDataSet;
     Function  F_GetDatos_Dataset_Full(Ls_Funcion:String;var Ls_Mensaje:String):tdataset;
     Function  F_GetDatos_Json_Full(Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonArray:TJSONArray):integer;
     Function  F_GetDatos_Dataset_V2(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;Li_url:integer = 0):TClientDataSet;
     Function  F_GetDatos_JsonValue_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonValue:TJSONValue):integer;
     Function  F_GetDatos_Dataset_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String):TClientDataSet;
     Function  F_GetDataset_GetJson(L_InDatos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):Tdataset;
     Function  F_GetJson(L_InDatos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):integer;
     Function  F_GetExecute_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):integer;
     Function  F_GetDatos_ClientDataset_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
     Function  F_GetDatos_Dataset_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
     Function  F_GetDatos_Dataset_JSon_V2(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var L_OutDatos2:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
  end;


implementation


destructor TD_XResponse.Destroy;
begin

  RESTMemTable.free;
  RESTAdapter.free;
  RESTClient.Free;
  RESTRequest.Free;
  RESTResponse.Free;

  inherited;

end;

Function TD_XResponse.F_ColType(Ls_Tipo:String):TFieldType;
begin
   Ls_Tipo:=uppercase(Ls_Tipo);
   if Ls_Tipo=uppercase('Integer') then  result:=ftInteger;
   if Ls_Tipo=uppercase('Unknown') then  result:=ftstring;
   if Ls_Tipo=uppercase('String') then  result:=ftstring;
   if Ls_Tipo=uppercase('Smallint') then  result:=ftSmallint;

   if Ls_Tipo=uppercase('Word') then  result:=ftWord;
   if Ls_Tipo=uppercase('Boolean') then  result:=ftBoolean;
   if Ls_Tipo=uppercase('Float') then  result:=ftFloat;
   if Ls_Tipo=uppercase('Currency') then  result:=ftCurrency;
   if Ls_Tipo=uppercase('BCD') then  result:=ftBCD;
   if Ls_Tipo=uppercase('Date') then  result:=ftDate;
   if Ls_Tipo=uppercase('Time') then  result:=ftTime;
   if Ls_Tipo=uppercase('DateTime') then  result:=ftDateTime;
   if Ls_Tipo=uppercase('Bytes') then  result:=ftBytes;
   if Ls_Tipo=uppercase('VarBytes') then  result:=ftVarBytes;

   if Ls_Tipo=uppercase('AutoInc') then  result:=ftAutoInc;
   if Ls_Tipo=uppercase('Blob') then  result:=ftBlob;
   if Ls_Tipo=uppercase('Memo') then  result:=ftMemo;
   if Ls_Tipo=uppercase('Graphic') then  result:=ftGraphic;
   if Ls_Tipo=uppercase('FmtMemo') then  result:=ftFmtMemo;
   if Ls_Tipo=uppercase('ParadoxOle') then  result:=ftParadoxOle;
   if Ls_Tipo=uppercase('DBaseOle') then  result:=ftDBaseOle;
   if Ls_Tipo=uppercase('TypedBinary') then  result:=ftTypedBinary;
   if Ls_Tipo=uppercase('Cursor') then  result:=ftCursor;
   if Ls_Tipo=uppercase('FixedChar') then  result:=ftFixedChar;

   if Ls_Tipo=uppercase('WideString') then  result:=ftWideString;
   if Ls_Tipo=uppercase('Largeint') then  result:=ftLargeint;
   if Ls_Tipo=uppercase('ADT') then  result:=ftADT;
   if Ls_Tipo=uppercase('Array') then  result:=ftArray;
   if Ls_Tipo=uppercase('Reference') then  result:=ftReference;
   if Ls_Tipo=uppercase('DataSet') then  result:=ftDataSet;
   if Ls_Tipo=uppercase('OraBlob') then  result:=ftOraBlob;
   if Ls_Tipo=uppercase('OraClob') then  result:=ftOraClob;
   if Ls_Tipo=uppercase('Variant') then  result:=ftVariant;
   if Ls_Tipo=uppercase('Interface') then  result:=ftInterface;

   if Ls_Tipo=uppercase('IDispatch') then  result:=ftIDispatch;
   if Ls_Tipo=uppercase('Guid') then  result:=ftGuid;
   if Ls_Tipo=uppercase('FMTBcd') then  result:=ftFMTBcd;
   if Ls_Tipo=uppercase('FixedWideChar') then  result:=ftFixedWideChar;
   if Ls_Tipo=uppercase('WideMemo') then  result:=ftWideMemo;
   if Ls_Tipo=uppercase('OraTimeStamp') then  result:=ftOraTimeStamp;
   if Ls_Tipo=uppercase('OraInterval') then  result:=ftOraInterval;
   if Ls_Tipo=uppercase('LongWord') then  result:=ftLongWord;
   if Ls_Tipo=uppercase('Shortint') then  result:=ftShortint;
   if Ls_Tipo=uppercase('Byte') then  result:=ftByte;

   if Ls_Tipo=uppercase('Extended') then  result:=ftExtended;
   if Ls_Tipo=uppercase('Connection') then  result:=ftConnection;
   if Ls_Tipo=uppercase('Params') then  result:=ftParams;
   if Ls_Tipo=uppercase('Stream') then  result:=ftStream;
   if Ls_Tipo=uppercase('TimeStampOffset') then  result:=ftTimeStampOffset;
   if Ls_Tipo=uppercase('Object') then  result:=ftObject;
   if Ls_Tipo=uppercase('Single') then  result:=ftSingle;
end;

Function  TD_XResponse.F_GetDatos_Dataset_JSon_V2(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var L_OutDatos2:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
var
  L_Ds:Tdataset;
  L_JSONResponse:TJSONObject;
  L_JsonDatos:TJsonArray;
  L_JsonObj:TJSONObject;
  L_CDS: TClientDataSet;
  L_JsonSchema:TJsonArray;

begin
  L_Ds:=nil;
  L_CDS := TClientDataSet.Create(nil);
  L_JSONResponse:=Nil;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;

      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_OutDatos:=RESTResponse.JSONValue;
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_OutDatos2:=L_JsonObj.Get('dbjson').JsonValue;
                  L_JsonSchema:=L_JsonObj.Get('schema').JsonValue as TJSONArray;
                  P_CrearSchema(L_CDS,L_JsonSchema);
                  L_JsonDatos:=L_JsonObj.Get('datos').JsonValue as TJSONArray;
                  TConverter.New.JSON.source(L_JsonDatos).ToDataSet(L_CDS);
                  L_CDS.First;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_cDS;
end;

Function  TD_XResponse.F_GetDatos_Dataset_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
var
  L_Ds:Tdataset;
  L_JSONResponse:TJSONObject;
  L_JsonDatos:TJsonArray;
  L_JsonObj:TJSONObject;
  L_CDS: TClientDataSet;
  L_JsonSchema:TJsonArray;

begin
  L_Ds:=nil;
  L_CDS := TClientDataSet.Create(nil);
  L_JSONResponse:=Nil;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;

      //RESTRequest.AddAuthParameter('Authorization', 'Bearer tu_token_aqui', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
      //RESTRequest.AddParameter('Content-Type', 'application/json', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);

      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_OutDatos:=RESTResponse.JSONValue;
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonSchema:=L_JsonObj.Get('schema').JsonValue as TJSONArray;
                  if Assigned(L_JsonSchema) and (L_JsonSchema.Count > 0) then  // ← GUARDIA
                  begin
                    P_CrearSchema(L_CDS,L_JsonSchema);
                    L_JsonDatos:=L_JsonObj.Get('datos').JsonValue as TJSONArray;
                    TConverter.New.JSON.source(L_JsonDatos).ToDataSet(L_CDS);
                    L_CDS.First;
                  end;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_cDS;
end;

Function  TD_XResponse.F_GetExecute_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):integer;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
begin
  Li_Estado:=0;
  L_JSONResponse:=Nil;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_OutDatos:=L_JsonObj.Get('dbjson').JsonValue;
                  Li_Estado:=1;
                end else
                begin
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
                  L_OutDatos:=nil;
                end;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
             Li_Estado:=0;
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
          Li_Estado:=0;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=Li_Estado;
end;

Procedure TD_XResponse.P_CrearSchema(var L_CDS: TClientDataSet;L_JsonSchema:TJSONArray);
var
  x:integer;
  L_JSONField:TJSONObject;
  Ls_ColName:string;
  Ls_ColType:string;
  Li_ColSize:integer;
begin
  L_CDS.FieldDefs.Clear;
  for x := 0 to L_JsonSchema.Count-1 do
  begin
     L_JSONField:=L_JsonSchema.Get(x) as TJSONObject;
     Ls_ColName:=L_JSONField.GetValue('COLNAME').Value;
     Li_ColSize:=strtoint(L_JSONField.GetValue('COLSIZE').Value);
     Ls_ColType:=L_JSONField.GetValue('COLTYPE').Value;
     L_CDS.FieldDefs.Add(Ls_ColName,F_Coltype(Ls_ColType),Li_ColSize);
  end;
  L_CDS.CreateDataSet;
end;

Function  TD_XResponse.F_GetDatos_ClientDataset_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
var
  L_JsonObj:TJSONObject;
  L_JsonSchema:TJsonArray;
  L_JsonDatos:TJsonArray;
  L_CDS_Data: TClientDataSet;
  RESTAdapter: TRESTResponseDataSetAdapter;
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
begin
  //Result := nil;
  Result := TClientDataSet.Create(nil);
  // Se crean todos los objetos que deben ser liberados
  //L_CDS_Data := TClientDataSet.Create(nil);
  RESTAdapter := TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
  RESTResponse := TRESTResponse.Create(nil);
  try

    RESTClient.BaseURL := Gs_System_Host_Rest;
    RESTClient.Accept := 'application/json,text/plain;q=0.9,text/html;q=0.8';
    RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
    RESTClient.ContentType := 'application/json';
    RESTClient.ConnectTimeout:=8000;
    RESTRequest.Timeout:=600000;
    RESTRequest.Method := TRESTRequestMethod.rmPOST;
    RESTRequest.Client := RESTClient;
    RESTRequest.Resource:=Ls_Funcion;

    if L_Datos <> nil then
      RESTRequest.AddBody(L_Datos.ToString, ctAPPLICATION_JSON)
    else
      RESTRequest.AddBody('{"X": "X"}', ctAPPLICATION_JSON);

    RESTRequest.Response := RESTResponse;

    try
      RESTRequest.Execute;
    except
      on E: Exception do
      begin
        Ls_Mensaje := 'No se ha podido conectar con el servidor: ' + RESTResponse.StatusCode.ToString;
        Exit; // Salir de la función para evitar procesar la respuesta
      end;
    end;

    if RESTResponse.StatusCode = 200 then
    begin
      if Assigned(RESTResponse.JSONValue) then
      begin
        L_JsonObj := nil;
        try
          L_JsonObj := RESTResponse.JSONValue as TJSONObject;
          if L_JsonObj.GetValue('estado').Value = '1' then
          begin
            L_JsonSchema := L_JsonObj.Get('schema').JsonValue as TJSONArray;
            P_CrearSchema(result, L_JsonSchema);

            //L_OutDatos := L_JsonObj.Get('dbjson').JsonValue;
            L_OutDatos := TJSONValue.ParseJSONValue(L_JsonObj.Get('dbjson').JsonValue.ToJSON);

            L_JsonDatos := L_JsonObj.Get('datos').JsonValue as TJSONArray;
            TConverter.New.JSON.Source(L_JsonDatos).ToDataSet(result);
            result.First;
          end else
            Ls_Mensaje := L_JsonObj.GetValue('mensaje').Value;
        finally
         // FreeAndNil(L_JsonObj);
        end;
      end else
        Ls_Mensaje := 'Error: Response sin información';
    end else
      Ls_Mensaje := 'Error: ' + RESTResponse.ErrorMessage;

    //Result := L_CDS_Data;

  finally
    FreeAndNil(RESTAdapter);
    FreeAndNil(RESTRequest);
    FreeAndNil(RESTClient);
    FreeAndNil(RESTResponse);
  end;
end;

//var
//  L_Ds:Tdataset;
//  L_JSONResponse:TJSONObject;
//  L_JsonDatos:TJsonArray;
//  L_JsonObj:TJSONObject;
//  L_CDS_Data: TClientDataSet;
//  L_JsonSchema:TJsonArray;
//begin
//  L_Ds:=nil;
//  L_CDS_Data := TClientDataSet.Create(nil);
//  L_JSONResponse:=Nil;
//  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
//  RESTClient := TRESTClient.Create(nil);
//  RESTRequest := TRESTRequest.Create(nil);
//    try
//      RESTClient.BaseURL := Gs_System_Host_Rest;
//      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
//      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
//      RESTClient.ContentType   := 'application/json';
//      RESTClient.ConnectTimeout:=8000;
//      RESTRequest.Timeout:=600000;
//      RESTRequest.Method := TRESTRequestMethod.rmPOST;
//      RESTRequest.Client := RESTClient;
//      RESTClient.Params.Clear;
//      RESTRequest.Params.Clear;
//      RESTRequest.ClearBody;
//      RESTRequest.Resource:=Ls_Funcion;
//      if L_Datos<>nil then
//      begin
//         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
//         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
//      end
//      else
//      begin
//         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
//         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
//      end;
//
//      RESTResponse := TRESTResponse.Create(nil);
//      RESTRequest.Response := RESTResponse;
//      try
//        RESTRequest.Execute;
//      except
//        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
//      end;
//      if RESTResponse.StatusCode = 200 then
//      begin
//            if Assigned(RESTResponse.JSONValue) then
//            begin
//                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
//                if L_JsonObj.Getvalue('estado').value='1' then
//                begin
//                  L_JsonSchema:=L_JsonObj.Get('schema').JsonValue as TJSONArray;
//                  P_CrearSchema(L_CDS_Data,L_JsonSchema);
//                  L_OutDatos:=L_JsonObj.Get('dbjson').JsonValue;
//                  L_JsonDatos:=L_JsonObj.Get('datos').JsonValue as TJSONArray;
//                  TConverter.New.JSON.source(L_JsonDatos).ToDataSet(L_CDS_Data);
//                  L_CDS_Data.First;
//                end else
//                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
//            end else
//            begin
//             Ls_Mensaje:='Error: Response sin información';
//            end;
//      end else
//      begin
//          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
//      end;
//
//    Except
//    on E : Exception do
//      begin
//           Ls_Mensaje:=E.Message;
//      end;
//    end;
//    result:=L_CDS_Data;
//end;



function TD_XResponse.F_GetDatos_Dataset_V2(L_Datos: TJSONObject; Ls_Funcion: String; var Ls_Mensaje: String; Li_url: integer = 0): TClientDataSet;
var
  L_JsonObj: TJSONObject;
  L_JsonSchema, L_JsonDatos: TJSONArray;
  RESTAdapter: TRESTResponseDataSetAdapter;
  RESTClient: TRESTClient;
  RESTRequest: TRESTRequest;
  RESTResponse: TRESTResponse;
begin
  Result := nil;
  RESTAdapter := nil;
  RESTClient := nil;
  RESTRequest := nil;
  RESTResponse := nil;
 try
    Result := TClientDataSet.Create(nil);
    RESTAdapter := TRESTResponseDataSetAdapter.Create(nil);
    RESTClient := TRESTClient.Create(nil);
    RESTRequest := TRESTRequest.Create(nil);
    RESTResponse := TRESTResponse.Create(nil);
    try
    if Li_url = 0 then
      RESTClient.BaseURL := Gs_System_Host_Rest
    else if Li_url = 1 then
      RESTClient.BaseURL := Gs_System_Host_Rest_BIO;

    RESTClient.Accept := 'application/json,text/plain;q=0.9,text/html;q=0.8';
    RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
    RESTClient.ContentType := 'application/json';
    RESTClient.ConnectTimeout := 8000;
    RESTRequest.Timeout := 600000;
    RESTRequest.Method := TRESTRequestMethod.rmPOST;
    RESTRequest.Client := RESTClient;
    RESTClient.Params.Clear;
    RESTRequest.Params.Clear;
    RESTRequest.ClearBody;
    RESTRequest.Resource := Ls_Funcion;

    if Assigned(L_Datos) then
    begin
      RESTRequest.AddBody(L_Datos.ToString, ctAPPLICATION_JSON);
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion + ' --> ' + L_Datos.ToString);{$ENDIF}
    end
    else
    begin
      RESTRequest.AddBody('{"X": "X"}', ctAPPLICATION_JSON);
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion + ' --> {"X": "X"}');{$ENDIF}
    end;

    RESTRequest.Response := RESTResponse;

    try
      RESTRequest.Execute;
    except
      on E: Exception do
      begin
        Ls_Mensaje := 'No se ha podido conectar con el servidor: ' + RESTResponse.StatusCode.ToString;

        Exit;
      end;
    end;

    if RESTResponse.StatusCode = 200 then
    begin
      if Assigned(RESTResponse.JSONValue) then
      begin
        L_JsonObj := RESTResponse.JSONValue as TJSONObject;
        if L_JsonObj.GetValue('estado').Value = '1' then
        begin
          L_JsonSchema := L_JsonObj.GetValue('schema') as TJSONArray;
          if Assigned(L_JsonSchema) and (L_JsonSchema.Count > 0) then  // ← GUARDIA
          begin
            P_CrearSchema(Result, L_JsonSchema);
            L_JsonDatos := L_JsonObj.GetValue('datos') as TJSONArray;
            TConverter.New.JSON.Source(L_JsonDatos).ToDataSet(Result);
            Result.First;
          end;
        end
        else
          Ls_Mensaje := L_JsonObj.GetValue('mensaje').Value;
      end
      else
      begin
        Ls_Mensaje := 'Error: Response sin información';
      end;
    end
    else
    begin
      Ls_Mensaje := 'Error: ' + RESTResponse.ErrorMessage;
    end;

  except
    on E: Exception do
    begin
      Ls_Mensaje := E.Message;
      FreeAndNil(Result);
    end;
  end;

  finally
    FreeAndNil(RESTAdapter);
    FreeAndNil(RESTRequest);
    FreeAndNil(RESTClient);
    FreeAndNil(RESTResponse);
  end;
end;



//Function  TD_XResponse.F_GetDatos_Dataset_V2(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;Li_url:integer = 0):TClientDataSet;
//var
//  L_Ds:Tdataset;
//  L_JSONResponse:TJSONObject;
//  L_JsonDatos:TJsonArray;
//  L_JsonObj:TJSONObject;
//  L_CDS: TClientDataSet;
//  L_JsonSchema:TJsonArray;
//begin
//  L_Ds:=nil;
//  L_CDS := TClientDataSet.Create(nil);
//  L_JSONResponse:=Nil;
//  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
//  RESTClient := TRESTClient.Create(nil);
//  RESTRequest := TRESTRequest.Create(nil);
//    try
//      if Li_url=0 then
//         RESTClient.BaseURL := Gs_System_Host_Rest
//      else if Li_url=1 then
//         RESTClient.BaseURL := Gs_System_Host_Rest_BIO;
//      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
//      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
//      RESTClient.ContentType   := 'application/json';
//      RESTClient.ConnectTimeout:=8000;
//      RESTRequest.Timeout:=600000;
//      RESTRequest.Method := TRESTRequestMethod.rmPOST;
//      RESTRequest.Client := RESTClient;
//      RESTClient.Params.Clear;
//      RESTRequest.Params.Clear;
//      RESTRequest.ClearBody;
//      RESTRequest.Resource:=Ls_Funcion;
//
//      if L_Datos<>nil then
//      begin
//         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
//         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
//      end
//      else
//      begin
//         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
//         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
//      end;
//
//      RESTResponse := TRESTResponse.Create(nil);
//      RESTRequest.Response := RESTResponse;
//      try
//        RESTRequest.Execute;
//      except
//        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
//      end;
//      if RESTResponse.StatusCode = 200 then
//      begin
//            if Assigned(RESTResponse.JSONValue) then
//            begin
//                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
//                if L_JsonObj.Getvalue('estado').value='1' then
//                begin
//                  L_JsonSchema:=L_JsonObj.Get('schema').JsonValue as TJSONArray;
//                  P_CrearSchema(L_CDS,L_JsonSchema);
//                  L_JsonDatos:=L_JsonObj.Get('datos').JsonValue as TJSONArray;
//                  TConverter.New.JSON.source(L_JsonDatos).ToDataSet(L_CDS);
//                  L_CDS.First;
//                end else
//                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
//            end else
//            begin
//             Ls_Mensaje:='Error: Response sin información';
//            end;
//      end else
//      begin
//          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
//      end;
//
//    Except
//    on E : Exception do
//      begin
//           Ls_Mensaje:=E.Message;
//      end;
//    end;
//    result:=L_cDS;
//end;

Function  TD_XResponse.F_GetDatos_Json_Full(Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonArray:TJSONArray):integer;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
begin
  Li_Estado:=0;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> sin json');{$ENDIF }

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonArray := L_JsonObj.GetValue('datos') as TJSONArray;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Li_Estado:=0;
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=Li_Estado;
end;

Function  TD_XResponse.F_GetDatos_Dataset_Full(Ls_Funcion:String;var Ls_Mensaje:String):tdataset;
var
  L_Ds:Tdataset;
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
begin
  L_Ds:=nil;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> sin json2');{$ENDIF }
      //RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  RESTAdapter.StringFieldSize:=20000;
                  RESTAdapter.Response:=RESTResponse;
                  RESTAdapter.RootElement:='datos';
                  RESTAdapter.Dataset:=RESTMemTable;
                  RESTAdapter.Active:=true;
                  L_DS:=RESTMemTable;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_DS;
end;

Function  TD_XResponse.F_GetDatos_Dataset_Blob(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String):TClientDataSet;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  L_CDS: TClientDataSet;

begin
  L_JSONResponse:=Nil;
  L_CDS := TClientDataSet.Create(nil);
  L_CDS.FieldDefs.Add('datos',ftBlob);
  L_CDS.FieldDefs.Add('estado',ftstring,10);
  L_CDS.FieldDefs.Add('mensaje',ftstring,10);
  L_CDS.CreateDataSet;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  TConverter.New.JSON.source(L_JsonObj).ToDataSet(L_CDS);
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_cDS;
end;

Function  TD_XResponse.F_GetDatos_Dataset(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String):tdataset;
var
  L_Ds:Tdataset;
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
begin
  L_Ds:=nil;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  RESTAdapter.StringFieldSize:=20000;
                  RESTAdapter.Response:=RESTResponse;
                  RESTAdapter.RootElement:='datos';
                  RESTAdapter.Dataset:=RESTMemTable;
                  RESTAdapter.Active:=true;
                  L_DS:=RESTMemTable;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_DS;
end;

Function  TD_XResponse.F_GetDatos_JsonValue(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonValue:TJSONValue;Li_url:integer = 0):integer;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
begin
  Li_Estado:=0;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      if Li_url=0 then
         RESTClient.BaseURL := Gs_System_Host_Rest
      else if Li_url=1 then
         RESTClient.BaseURL := Gs_System_Host_Rest_BIO
      else if Li_url=2 then
         RESTClient.BaseURL := Gs_System_Host_Rest_JOCSqlite;

      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=6000000;           //ojo son 100 minutos
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;


      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;

                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonValue:=RESTResponse.JSONValue;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Li_Estado:=0;
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=Li_Estado;
end;



Function  TD_XResponse.F_GetDatos_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_RESTResponse:TRESTResponse; var Ls_Mensaje:String):TJSONValue;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
  TempJsonArray: TJSONArray;
begin
  Result := nil;
  RESTAdapter := nil;
  RESTClient := nil;
  RESTRequest := nil;
  RESTResponse := nil;
 try

  Li_Estado:=0;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=18000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
         //Result := RESTResponse.JSONValue.Clone as TJSONValue
         Result := RESTResponse.JSONValue;
      end else
      begin
          Li_Estado:=0;
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
           result:=nil;
      end;
    end;
  finally
    //FreeAndNil(RESTResponse);
    FreeAndNil(RESTRequest);
    FreeAndNil(RESTClient);
  end;
end;

Function  TD_XResponse.F_GetDatos_Json_Ant(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonArray:TJSONArray):integer;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
begin
  Li_Estado:=0;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=18000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonArray := L_JsonObj.GetValue('datos') as TJSONArray;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Li_Estado:=0;
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=Li_Estado;
end;

Function  TD_XResponse.F_GetDatos_Dataset_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String):TClientDataSet;
var
  L_Ds:Tdataset;
  L_JSONResponse:TJSONObject;
  L_JsonDatos:TJsonArray;
  L_JsonObj:TJSONObject;
  L_CDS: TClientDataSet;
  L_JsonSchema:TJsonArray;

begin
  L_Ds:=nil;
  L_CDS := TClientDataSet.Create(nil);
  L_JSONResponse:=Nil;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      if L_Datos<>nil then
      begin
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonSchema:=L_JsonObj.Get('schema').JsonValue as TJSONArray;
                  P_CrearSchema(L_CDS,L_JsonSchema);
                  L_JsonDatos:=L_JsonObj.Get('datos').JsonValue as TJSONArray;
                  TConverter.New.JSON.source(L_JsonDatos).ToDataSet(L_CDS);
                  L_CDS.First;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_cDS;
end;

Function  TD_XResponse.F_GetDatos_JsonValue_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String;var L_JsonValue:TJSONValue):integer;
var
  L_JSONResponse:TJSONObject;
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
begin
  Li_Estado:=0;
  L_JSONResponse:=Nil;
  RESTMemTable:=TFDMemtable.create(nil);
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_Datos.ToString);{$ENDIF }
      if L_Datos<>nil then
         RESTRequest.AddBody(L_Datos.ToString,ctAPPLICATION_JSON);

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;

                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonValue:=RESTResponse.JSONValue;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Li_Estado:=0;
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=Li_Estado;
end;


Function  TD_XResponse.F_GetDataset_GetJson(L_InDatos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):Tdataset;
var
  L_JSONResponse:TJSONObject;
  L_JsonDatos:TJsonArray;
  L_JsonObj:TJSONObject;
  L_CDS: TClientDataSet;
  L_JsonSchema:TJsonArray;
begin
  L_CDS := TClientDataSet.Create(nil);
  L_JSONResponse:=Nil;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;
      if L_InDatos<>nil then
      begin
         RESTRequest.AddBody(L_InDatos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_InDatos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;


      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
      try
        RESTRequest.Execute;
      except
        raise Exception.Create( 'No se ha podido conectar con el servidor ' );
      end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  L_JsonSchema:=L_JsonObj.Get('schema').JsonValue as TJSONArray;
                  P_CrearSchema(L_CDS,L_JsonSchema);
                  L_OutDatos:=L_JsonObj.Get('dbjson').JsonValue;
                  L_JsonDatos:=L_JsonObj.Get('datos').JsonValue as TJSONArray;
                  TConverter.New.JSON.source(L_JsonDatos).ToDataSet(L_CDS);
                  L_CDS.First;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=L_cDS;
end;

Function  TD_XResponse.F_GetJson(L_InDatos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):integer;
var
  L_JsonObj:TJSONObject;
  Li_Estado:integer;
begin
  Li_Estado:=0;
  RESTAdapter:=TRESTResponseDataSetAdapter.create(nil);
  RESTClient := TRESTClient.Create(nil);
  RESTRequest := TRESTRequest.Create(nil);
    try
      RESTClient.BaseURL := Gs_System_Host_Rest;
      RESTClient.Accept  := 'application/json,text/plain;q=0.9,text/html;q=0.8';
      RESTClient.AcceptCharSet := 'utf-8, *;q=0.8';
      RESTClient.ContentType   := 'application/json';
      RESTClient.ConnectTimeout:=8000;
      RESTRequest.Timeout:=600000;
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Client := RESTClient;
      RESTClient.Params.Clear;
      RESTRequest.Params.Clear;
      RESTRequest.ClearBody;
      RESTRequest.Resource:=Ls_Funcion;

      if L_InDatos<>nil then
      begin
         RESTRequest.AddBody(L_InDatos.ToString,ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> '+L_InDatos.ToString);{$ENDIF }
      end
      else
      begin
         RESTRequest.AddBody('{"X": "X"}',ctAPPLICATION_JSON);
         {$IFDEF WINDOWS}codesite.Send(Ls_funcion+' --> {"X": "X"}');{$ENDIF }
      end;

      RESTResponse := TRESTResponse.Create(nil);
      RESTRequest.Response := RESTResponse;
     // try
        RESTRequest.Execute;
    //  except
    //    raise Exception.Create( 'No se ha podido conectar con el servidor ' );
    //  end;
      if RESTResponse.StatusCode = 200 then
      begin
            if Assigned(RESTResponse.JSONValue) then
            begin
                L_JsonObj := RESTResponse.JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                   Li_Estado:=1;
                   L_OutDatos:=L_JsonObj.Get('dbjson').JsonValue;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end else
      begin
          Li_Estado:=0;
          Ls_Mensaje:='Error: ' + RESTResponse.ErrorMessage;
      end;

    Except
    on E : Exception do
      begin
           Ls_Mensaje:=E.Message;
      end;
    end;
    result:=Li_Estado;
end;

end.
