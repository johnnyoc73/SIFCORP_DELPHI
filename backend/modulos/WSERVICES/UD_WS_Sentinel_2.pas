unit UD_WS_Sentinel_2;

interface
 uses FireDAC.Comp.Client,SysUtils,data.db,FireDAC.Stan.Error,json,Vcl.Dialogs,strutils;
 type
  TD_WS_Sentinel_2 = class
  public
    Function WS_Sentinel_GetData_Dcto_2(L_Param:TJSONObject): TJSONValue;
  private
{   Function Fi_Get_Key(var Ls_KPublic,Ls_KPrivate:string):integer;
    Function Fi_Get_User(Ls_User:String;var Ls_KUser,Ls_KClave:string):integer;
    Function Fi_Get_Crypt(Ls_KPrivate,Ls_Dato:String;var Ls_Crypto:String):integer;}
    Function Fs_TipDoc_Sentinel(Ls_Tipo:String):String;
    Function Fi_Get_Credenciales(Ls_Usuario:String):integer;
    Function Fs_Deco(ls_dato:String):String;
  end;

var
  Ms_Sen_URL,
  Ms_Sen_URLTOKEN,
  Ms_Sen_USERNAME,
  Ms_Sen_PASSWORD,
  Ms_Sen_GX_EMAIL,
  Ms_Sen_GX_KEY,
  Ms_Sen_GX_USUARIO,
  Ms_Sen_CLIENT_ID,
  Ms_Sen_CLIENT_SECRET:String;


implementation

uses JOC.Conexion2, JOC_DBToJSon, WS_Sentinel_2, UT_Tools;

Function TD_WS_Sentinel_2.Fi_Get_Credenciales(Ls_Usuario:String):integer;
var
  FQuery:TFDQuery;
  ConDB:TConexion;
  Ls_Sql:String;
  L_Tools:TT_Tools;
  Li_Estado:integer;
begin
  FQuery:=nil;
  ConDB:=nil;
  ConDB:=TConexion.Create;
  try
     Li_Estado:=1;
     FQuery := TFDQuery.Create(Nil);
     FQuery.Connection := ConDB.Get_Conexion;
     try
        ls_Sql:='select * from adm_wservices';
        FQuery.SQL.Text := Ls_Sql;
        FQuery.Open();
        if not FQuery.eof then
        begin
          Ms_Sen_URL:=Fquery.FieldByName('SEN_URL').asstring;
          Ms_Sen_URLTOKEN:=Fquery.FieldByName('SEN_URLTOKEN').asstring;
          //Ms_Sen_USERNAME:=Fs_Deco(Fquery.FieldByName('SEN_USERNAME').asstring);
          //Ms_Sen_PASSWORD:=Fs_Deco(Fquery.FieldByName('SEN_PASSWORD').asstring);
          Ms_Sen_GX_EMAIL:=Fs_Deco(Fquery.FieldByName('SEN_GX_EMAIL').asstring);
          Ms_Sen_GX_KEY:=Fs_Deco(Fquery.FieldByName('SEN_GX_KEY').asstring);
          //Ms_Sen_GX_USUARIO:=Fs_Deco(Fquery.FieldByName('SEN_GX_USUARIO').asstring);
          Ms_Sen_CLIENT_ID:=Fs_Deco(Fquery.FieldByName('SEN_CLIENT_ID').asstring);
          Ms_Sen_CLIENT_SECRET:=Fs_Deco(Fquery.FieldByName('SEN_CLIENT_SECRET').asstring);
        end;

        ls_Sql:='select * from adm_user_sentinel where usr_Codigo='''+Ls_usuario+''' and (sent_expira is null or sent_expira>sysdate)';
        FQuery.SQL.Text := Ls_Sql;
        FQuery.Open();
        if not FQuery.eof then
        begin
          Ms_Sen_PASSWORD:=Fs_Deco(Fquery.FieldByName('SENT_CLAVE').asstring);
          Ms_Sen_GX_USUARIO:=Fquery.FieldByName('SENT_USUARIO').asstring;
        end;

        ls_Sql:='select * from usuarios where usr_Codigo='''+Ls_usuario+''' ';
        FQuery.SQL.Text := Ls_Sql;
        FQuery.Open();
        if not FQuery.eof then
        begin
          Ms_Sen_USERNAME:=Fquery.FieldByName('USR_CORREO').asstring;
        end;

     finally
       FQuery.Free;
     end;
  finally
     ConDB.Free;
  end;
  result:=Li_Estado;
end;

Function TD_WS_Sentinel_2.Fs_Deco(ls_dato:String):String;
var
  L_Tools:TT_Tools;
  Ls_Clave:String;
begin
  L_Tools:= TT_Tools.create;
  try
    Ls_Clave:=L_Tools.DesEncripta(Ls_dato);
  finally
    FreeAndNil(L_Tools);
  end;
  result:=Ls_Clave;
end;
Function TD_WS_Sentinel_2.Fs_TipDoc_Sentinel(Ls_Tipo:String):String;
begin
     if Ls_Tipo='1' then
        Ls_Tipo:='D' else
     if Ls_Tipo='2' then
        Ls_Tipo:='4' else
     if Ls_Tipo='6' then
        Ls_Tipo:='R' else
     if Ls_Tipo='7' then
        Ls_Tipo:='5'
     else
         Ls_Tipo:='D';
  result:=Ls_Tipo;
end;
Function TD_WS_Sentinel_2.WS_Sentinel_GetData_Dcto_2(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_Datos:TJSONObject;
  L_Objeto,L_Json:TJSONObject;
  L_WS_Json:TJSONVALUE;
  Ls_KPublic,Ls_KPrivate:string;
  Ls_Usr_Codigo,Ls_Per_Codigo,Ls_Tip_Codigo:String;
  Ls_Sent_User, Ls_Sent_Clave:string;
  L_WS_Token,L_WS_Data:TDM_WS_Sentinel_2;
  Ls_WS_User,Ls_WS_Clave,Ls_Err:String;
  Li_Estado:integer;
  Ls_TOKEN,Ls_Mensaje:String;
  Ls_Error,Ls_Error_Mensaje:String;
  Ls_Grpo_Sabio,ls_datosAdicionales,ls_idws:String;
begin
  Ls_Grpo_Sabio:='0';
  Ms_Sen_URL:='';
  Ms_Sen_URLTOKEN:='';
  Ms_Sen_USERNAME:='';
  Ms_Sen_PASSWORD:='';
  Ms_Sen_GX_EMAIL:='';
  Ms_Sen_GX_KEY:='';
  Ms_Sen_GX_USUARIO:='';
  Ms_Sen_CLIENT_ID:='';
  Ms_Sen_CLIENT_SECRET:='';

  Ls_Per_Codigo:=L_Param.GetValue('PER_CODIGO').value;
  Ls_Tip_Codigo:=L_Param.GetValue('TIP_CODIGO').value;
  Ls_Tip_Codigo:=Fs_TipDoc_Sentinel(Ls_Tip_Codigo);

  Fi_Get_Credenciales(L_Param.GetValue('USR_CODIGO').value);

  if L_Param.GetValue('GRUPO_SABIO').value='1' then
  begin
     Ls_Grpo_Sabio:='1';
     ls_idws:=L_Param.GetValue('idWs').value;
     Ms_sen_URLTOKEN:=L_Param.GetValue('SEN_URLTOKEN_PRUEBA').value;
     Ms_Sen_gx_usuario:=L_Param.GetValue('SEN_GX_USUARIO_PRUEBA').value;
     Ms_sen_URL:=L_Param.GetValue('SEN_URL_PRUEBA').value;
     Ms_Sen_username:=L_Param.GetValue('SEN_USERNAME_PRUEBA').value;
     Ms_Sen_gx_email:=Ms_Sen_username;
     Ms_Sen_password:=L_Param.GetValue('SEN_PASSWORD_PRUEBA').value;
     Ms_Sen_gx_key:=L_Param.GetValue('SEN_GX_KEY_PRUEBA').value;
  //   ls_datosAdicionales:=L_Param.GetValue('datosAdicionales').value;
     ls_datosAdicionales:=(L_Param.GetValue('datosAdicionales') as TJSONObject).ToJSON;
  end;

  L_Json:=TJSONOBject.Create;
  try
    L_Json.AddPair('SEN_URLTOKEN',Ms_sen_URLTOKEN);
    L_Json.AddPair('SEN_CLIENT_ID',Ms_sen_client_id);
    L_Json.AddPair('SEN_CLIENT_SECRET',Ms_Sen_client_secret);
    L_Json.AddPair('SEN_USERNAME',Ms_Sen_username);
    L_Json.AddPair('SEN_PASSWORD',Ms_Sen_password);
    L_WS_Token:=TDM_WS_Sentinel_2.create(nil);
    try
      Ls_TOKEN:=L_WS_Token.Fs_Get_Token(L_Json,Ls_Error,Ls_Error_Mensaje);
      if Ls_Error<>'' then
      begin
         L_Objeto:=TJSONObject.Create();
         L_Objeto.AddPair('estado',TJSONNumber.Create('0'));
         L_Objeto.AddPair('mensaje',Ls_Error+' '+Ls_Error_Mensaje);
      end else
      begin
        //Ls_Tip_Codigo:='D';
        //Ls_Per_Codigo:='99900010';
        L_Datos:=TJSONOBject.Create;
        try
             L_datos.AddPair('SEN_URL',Ms_sen_URL);
             L_datos.AddPair('SEN_CLIENT_ID',Ms_sen_client_id);
             L_datos.AddPair('SEN_CLIENT_SECRET',Ms_Sen_client_secret);
             L_datos.AddPair('SEN_GX_EMAIL',Ms_Sen_gx_email);
             L_datos.AddPair('SEN_GX_KEY',Ms_Sen_gx_key);
             L_datos.AddPair('SEN_GX_USUARIO',Ms_Sen_gx_usuario);
             L_datos.AddPair('TOKEN',Ls_TOKEN);
             L_datos.AddPair('TIPDOC',Ls_Tip_Codigo);
             L_datos.AddPair('NRODOC',Ls_Per_Codigo);
             L_datos.AddPair('GRUPO_SABIO',Ls_Grpo_Sabio);
             if Ls_Grpo_Sabio='1' then
             begin
                L_datos.AddPair('idws',ls_idws);
                L_datos.AddPair('datosAdicionales',ls_datosAdicionales);
             end;

             L_WS_Data:=TDM_WS_Sentinel_2.create(nil);
             try
               L_WS_Json:=L_WS_Data.F_Get_Data(L_Datos,Ls_Error,Ls_Error_Mensaje);
               if Ls_Error<>'' then
               begin
                 L_Objeto:=TJSONObject.Create();
                 L_Objeto.AddPair('estado',TJSONNumber.Create('0'));
                 L_Objeto.AddPair('mensaje',Ls_Error+' '+Ls_Error_Mensaje);
               end else
               begin
                 L_Objeto:=TJSONObject.Create();
                 L_Objeto.AddPair('estado',TJSONNumber.Create('1'));
                 if Assigned(L_WS_Json) then
                 begin
                    // Convertir a string y parsear de nuevo para crear una copia independiente
                    L_Objeto.AddPair('dbjson', TJSONObject.ParseJSONValue(L_WS_Json.ToString));
                 end else
                 begin
                   L_Objeto.AddPair('dbjson', TJSONNull.Create);
                 end;
               end;
            finally
               FreeAndNil(L_WS_Json);
               FreeAndNil(L_WS_Data);
             end;

        finally
             FreeAndNil(L_Datos);
        end;
      end;
    finally
      FreeAndNil(L_WS_Token);
    end;
  finally
    FreeAndNil(L_Json);
  end;
  result:=L_Objeto as TJSONValue;

end;

end.
