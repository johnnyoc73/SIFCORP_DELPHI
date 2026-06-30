unit WS_Sentinel_2;

interface

uses
  System.SysUtils, System.Classes, REST.Types, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope,json,vcl.dialogs,
  System.Net.URLClient, System.Net.HttpClient;

type
  TDM_WS_Sentinel_2 = class(TDataModule)
    RESTClient1_Token: TRESTClient;
    RESTRequest1_Token: TRESTRequest;
    RESTResponse1_Token: TRESTResponse;
    RESTClient_Data: TRESTClient;
    RESTRequest_Data: TRESTRequest;
    RESTResponse_Data: TRESTResponse;
    Function F_Get_Data(L_Datos:TJSONObject;var Ls_ErrorCode:String;var Ls_ErrorMessage:String):TJSONValue;
    Function Fs_Get_Token(L_Datos:TJSONObject;var Ls_ErrorCode:String;var Ls_ErrorMessage:String):string;
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  DM_WS_Sentinel_2: TDM_WS_Sentinel_2;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

Function TDM_WS_Sentinel_2.Fs_Get_Token(L_Datos:TJSONObject;var Ls_ErrorCode:String;var Ls_ErrorMessage:String):string;
var
  l_Json,L_JsonObj,L_ErrorObj:TJSONObject;
  Ls_token:String;
  L_ErrorsArray: TJSONArray;
begin
 Ls_ErrorCode:='';
 Ls_ErrorMessage:='';
 Ls_token := ''; // Inicializar variable
 L_Json := nil;  // Inicializar variable
 L_JsonObj := nil; // Inicializar variable
 RESTClient1_Token.BaseURL:=L_Datos.GetValue('SEN_URLTOKEN').value;
 l_Json:=TJSONObject.Create;
 try
   L_Json.AddPair('username',L_Datos.GetValue('SEN_USERNAME').value);
   L_Json.AddPair('password',L_Datos.GetValue('SEN_PASSWORD').value);
   RESTRequest1_Token.Params.Clear;
   RESTRequest1_Token.AddParameter('Client_Id', L_Datos.GetValue('SEN_CLIENT_ID').value, pkHTTPHEADER);
   RESTRequest1_Token.AddParameter('Client_secret', L_Datos.GetValue('SEN_CLIENT_SECRET').value, pkHTTPHEADER);
   RESTRequest1_Token.AddBody(L_Json.ToString,ctAPPLICATION_JSON);
   RESTRequest1_Token.Execute;
 finally
   FreeAndNil(L_Json);
 end;
 if RESTResponse1_Token.StatusCode = 200 then
 begin
   if Assigned(RESTResponse1_Token.JSONValue) then
   begin
      L_JsonObj := RESTResponse1_Token.JSONValue as TJSONObject;
      Ls_token:=L_JsonObj.Getvalue('access_token').value;
   end;
 end else
 begin
      if Assigned(RESTResponse1_Token.JSONValue) then
      begin
        L_JsonObj := RESTResponse1_Token.JSONValue as TJSONObject;
        try
          // Obtener el array de errores
          if L_JsonObj.GetValue('errors') <> nil then
          begin
            L_ErrorsArray := L_JsonObj.GetValue('errors') as TJSONArray;
            if L_ErrorsArray.Count > 0 then
            begin
              L_ErrorObj := L_ErrorsArray.Items[0] as TJSONObject;
              Ls_ErrorCode := L_ErrorObj.GetValue('errorType').Value;
              Ls_ErrorMessage := L_ErrorObj.GetValue('message').Value;
            end;
          end;
        except
          on E: Exception do
            raise Exception.Create('Error al procesar respuesta: ' + E.Message);
        end;
      end;
 end;
 result:=Ls_token;
end;

Function TDM_WS_Sentinel_2.F_Get_Data(L_Datos:TJSONObject;var Ls_ErrorCode:String;var Ls_ErrorMessage:String):TJSONValue;
var
  l_Json,L_JsonObj,L_ErrorObj:TJSONObject;
  Ls_Crypt:String;
  L_ErrorsArray: TJSONArray;
begin
   Ls_Crypt:='';
   RESTClient_Data.BaseURL:=L_Datos.GetValue('SEN_URL').value;

   l_Json:=TJSONObject.Create;
   try
     L_Json.AddPair('TipDoc',L_Datos.GetValue('TIPDOC').value);
     L_Json.AddPair('NroDoc',L_Datos.GetValue('NRODOC').value);
     if L_Datos.GetValue('GRUPO_SABIO').value='1' then
     begin
        L_Json.AddPair('idWs',L_Datos.GetValue('idws').value);
        L_Json.AddPair('datosAdicionales',L_Datos.GetValue('datosAdicionales').value);
     end;

     RESTRequest_Data.Params.Clear;
     RESTRequest_Data.AddParameter('Gx_email', L_Datos.GetValue('SEN_GX_EMAIL').value, pkHTTPHEADER);
     RESTRequest_Data.AddParameter('Gx_Key', L_Datos.GetValue('SEN_GX_KEY').value, pkHTTPHEADER);
     RESTRequest_Data.AddParameter('Gx_usuario', L_Datos.GetValue('SEN_GX_USUARIO').value, pkHTTPHEADER);
     RESTRequest_Data.AddParameter('Client_Id', L_Datos.GetValue('SEN_CLIENT_ID').value, pkHTTPHEADER);
     RESTRequest_Data.AddParameter('Client_secret', L_Datos.GetValue('SEN_CLIENT_SECRET').value, pkHTTPHEADER);

     RESTRequest_Data.AddParameter('Authorization','Bearer '+ L_Datos.GetValue('TOKEN').value, pkHTTPHEADER,[poDoNotEncode]);

     RESTRequest_Data.AddBody(L_Json.ToString,ctAPPLICATION_JSON);

     RESTRequest_Data.Execute;
   finally
     FreeAndNil(L_JSon);
   end;
   if RESTResponse_Data.StatusCode = 200 then
   begin

      if Assigned(RESTResponse_Data.JSONValue) then
      begin
          L_JsonObj := RESTResponse_Data.JSONValue as TJSONObject;
      end;
   end else
   begin


      if Assigned(RESTResponse1_Token.JSONValue) then
      begin
        L_JsonObj := RESTResponse1_Token.JSONValue as TJSONObject;
        try
          // Obtener el array de errores
          if L_JsonObj.GetValue('errors') <> nil then
          begin
            L_ErrorsArray := L_JsonObj.GetValue('errors') as TJSONArray;
            if L_ErrorsArray.Count > 0 then
            begin
              L_ErrorObj := L_ErrorsArray.Items[0] as TJSONObject;
              Ls_ErrorCode := L_ErrorObj.GetValue('errorType').Value;
              Ls_ErrorMessage := L_ErrorObj.GetValue('message').Value;
            end;
          end;
        except
          on E: Exception do
          begin
            raise Exception.Create('Error al procesar respuesta: ' + E.Message);
          end;
        end;
      end;
   end;
   if Assigned(L_JsonObj) then
      result := TJSONObject.ParseJSONValue(L_JsonObj.ToString)
   else
      result := nil;
end;
end.
