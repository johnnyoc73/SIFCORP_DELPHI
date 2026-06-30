unit UD_Personas;

interface
 uses FireDAC.Comp.Client,SysUtils,data.db,FireDAC.Stan.Error,dialogs,windows,json,DataSetConverter4D.Impl,System.NetEncoding,System.Classes,
 codesitelogging;
 type
  TD_Persona = class
  private
  public
     destructor Destroy; Override;
     Function Persona_Consulta(Ls_Parametros:TJSONObject): TJSONValue;
     Function Persona_Consulta2(Ls_PerCodigo:String): TJSONValue;
     Function Persona_Registra(L_Param:TJSONObject): TJSONValue;

     Function Persona_Obtener_Basico(Ls_Parametros:TJSONObject): TJSONValue;
     Function Persona_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Celular(L_Param:TJSONObject): TJSONValue;
     Function Persona_Nombre(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_Conyuge(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_Local(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
     Function Persona_Foto_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Persona_Doc_Registra(L_Param:TJSONObject): TJSONValue;
     Function Persona_Foto_Registra(L_Param:TJSONObject): TJSONValue;

     Function Persona_Obtener_ACtividad(L_Param:TJSONObject): TJSONValue;
     Function Persona_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
     Function Persona_GET: TJSONValue;
     Function Persona_Codigo(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Direccion(L_Param:TJSONObject): TJSONValue;
     Function Persona_Consulta_SoloNombres(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_PreSol(L_Param:TJSONObject): TJSONValue;
     Function Persona_Put_Clave(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Clave(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Correo(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_DNI(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Nombres_Separados(Ls_Parametros:TJSONObject): TJSONValue;
     Function Persona_Registra_Nombres(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_CRiesgo(L_Param:TJSONObject): TJSONValue;
     Function Persona_Obtener_CodActividad(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Preferencial(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_info(L_Param:TJSONObject): TJSONValue;
     Function Persona_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_APaterno(L_Param:TJSONObject): TJSONValue;
     Function Persona_Registra_Nombres_Sexo(L_Param:TJSONObject): TJSONValue;

     Function Persona_Valida_Datos(L_Param:TJSONObject): TJSONValue;
     Function Persona_Valida_Datos_Lab(L_Param:TJSONObject): TJSONValue;
     Function Persona_BAse_Negativa(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_bloqueo(L_Param:TJSONObject): TJSONValue;
     Function Persona_Get_Nro_Hijos(L_Param:TJSONObject): TJSONValue;

  end;

implementation

uses  DataSetConverter4D.Helper, JOC_DBToJSon, JOC_DBToJSon_2;

destructor TD_Persona.Destroy;
begin
  inherited;
end;

Function TD_Persona.Persona_Get_Nro_Hijos(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_hijos from personas where per_Codigo='''+ L_Param.GetValue('PER_CODIGO').value+''' ';

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_bloqueo(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select cod_bloqueo from personas where per_Codigo='''+ L_Param.GetValue('PER_CODIGO').value+''' ';

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_BAse_Negativa(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_Codigo,substr(per_Codigo,2,15) as dni,per_apaterno,per_amaterno,per_nombres  '+
          'from personas where per_Codigo in (select per_Codigo from cre_bn)';


  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Valida_Datos(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Valida_Datos');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Valida_Datos_Lab(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Valida_Datos_Laboral');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Registra_Nombres_Sexo(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Registra_Nombres_Sexo');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_APaterno(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  Ls_Sql:='select per_apaterno from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value+''' ';

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Eliminar');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_info(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  Ls_Sql:='select *  from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value+''' ';

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Get_Preferencial(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_pref  from personas where per_Codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra_CRiesgo(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Registra_Criesgo');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra_Nombres(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Registra_Nombres');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_Nombres_Separados(Ls_Parametros:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_apaterno,per_amaterno,per_nombres '+
          'from personas where per_codigo='''+ Ls_Parametros.GetValue('PER_CODIGO').value + ''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_DNI(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_codigo  from personas where per_Codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_Correo(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_correo  from personas where per_Codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_Clave(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_clave  from personas where per_Codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Put_Clave(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='update personas set per_Clave='''+L_Param.GetValue('PER_CLAVE').value+''' where per_Codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','2');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_Celular(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select PER_TELMOVIL  from personas where per_Codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra_PreSol(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Registra_PreSol');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Consulta_SoloNombres(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select substr(per_codigo,1,1) as tip_doc,substr(per_codigo,2) as nro_doc ,per_codigo,per_apaterno ,per_amaterno ,per_nombres  from personas where substr(per_Codigo,1,1)<>''6'' order by per_apaterno ,per_amaterno ,per_nombres';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Get_Direccion(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_direccion from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value + ''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Codigo(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_Codigo from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value + ''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_GET: TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  Ls_Sql:='select *  from personas ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
  Converter: TDBToJsonConverter;
begin
  result:=nil;
  Ls_Sql:='SELECT JSON_ARRAYAGG(JSON_OBJECT( '+
          ' ''PER_CODIGO'' VALUE per_Codigo, '+
          ' ''PER_AMATERNO'' VALUE per_apaterno, '+
          ' ''PER_APATERNO'' VALUE per_amaterno, '+
          ' ''PER_NOMBRES'' VALUE per_nombres '+
       ') RETURNING CLOB) AS ls_json FROM personas '+
          'where substr(per_codigo,1,1)='''+L_Param.GetValue('PER_TIPDOC').value+''' and  (per_Codigo like '''+'%'+
          L_Param.GetValue('CRITERIO').value+'%'+''' or  per_apaterno||'' ''||per_amaterno||'' ''||per_nombres like '''+'%'+
          L_Param.GetValue('CRITERIO').value+'%'+''') order by per_apaterno ';


 // Ls_Sql:='select JSON_OBJECT(PER_CODIGO,PER_APATERNO ,PER_AMATERNO ,PER_NOMBRES) as ls_json from personas '+
//  Ls_SQl:='SELECT JSON_ARRAYAGG(JSON_OBJECT(per_codigo,per_apaterno,per_amaterno)) AS ls_json FROM (SELECT * FROM personas)  ';
{  Ls_Sql:='select PER_CODIGO,PER_APATERNO ,PER_AMATERNO ,PER_NOMBRES from personas '+
          'where substr(per_codigo,1,1)='''+L_Param.GetValue('PER_TIPDOC').value+''' and  (per_Codigo like '''+'%'+
          L_Param.GetValue('CRITERIO').value+'%'+''' or  per_apaterno||'' ''||per_amaterno||'' ''||per_nombres like '''+'%'+
          L_Param.GetValue('CRITERIO').value+'%'+''') order by per_apaterno ';
 }
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');

  result:=Fj_DBToJson_v3(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Obtener_ACtividad(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select act_Codigo,act_nombre,mv_valor from actividades where  act_codigo in (select act_Codigo from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value + ''')';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Obtener_CodActividad(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select act_Codigo from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value + ''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Foto_Registra(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Foto_Registra');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Doc_Registra(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Persona_Doc_Registra');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','2');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  L_DBParam.AddPair('GET_PARAM_NOM2','Li_max');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Foto_Consultar(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_foto  from Persona_Foto  where  per_codigo='''+L_Param.GetValue('PER_CODIGO').value+''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='update personas set PER_CGLATITUD='''+L_Param.GetValue('PER_CGLATITUD').value+''',PER_CGLONGITUD='''+L_Param.GetValue('PER_CGLONGITUD').value+''' where  per_codigo='''+L_Param.GetValue('PER_CODIGO').value+'''';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','2');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='update personas set PER_DIRECCION='''+L_Param.GetValue('PER_DIRECCION').value+''' where  per_codigo='''+L_Param.GetValue('PER_CODIGO').value+'''';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','2');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Registra_Local(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='update personas set loc_Codigo='''+L_Param.GetValue('LOC_CODIGO').value+''' where  per_codigo='''+L_Param.GetValue('PER_CODIGO').value+'''';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','2');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra_Conyuge(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Registra_Conyuge');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Nombre(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_apaterno||'' ''||per_amaterno||'' ''||per_nombres as nombre from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value + ''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Obtener_Basico(Ls_Parametros:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  ls_Sql:='select per_apaterno,per_amaterno,per_nombres,PER_NACMTO,PER_TELMOVIL,prof_Codigo,act_Codigo,GEN_INSTRUCCION,PROF_CODIGO,per_direccion,per_Sexo '+
          'from personas where per_codigo='''+ Ls_Parametros.GetValue('PER_CODIGO').value + ''' ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

Function TD_Persona.Persona_Registra(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','3');
  L_DBParam.AddPair('PACK','PKG_PERSONAS');
  L_DBParam.AddPair('FUNCTION','Registra');
  L_DBParam.AddPair('FUNCTION_PARAM',L_Param.ToString);
  L_DBParam.AddPair('GET_PARAM_NUM','1');
  L_DBParam.AddPair('GET_PARAM_NOM1','Ls_Mensaje');
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;



Function TD_Persona.Persona_Consulta2(Ls_PerCodigo:String): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  Ls_Sql:='select PER_CODIGO,PER_APATERNO,PER_AMATERNO,PER_NOMBRES  from personas order by per_apaterno ';
  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;


Function TD_Persona.Persona_Consulta(Ls_Parametros:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
  if Ls_Parametros.GetValue('PER_CODIGO').value<>'' then
     Ls_Sql:='select *  from personas where per_codigo='''+ Ls_Parametros.GetValue('PER_CODIGO').value+''' order by per_codigo'
  else
     if Ls_Parametros.GetValue('CRITERIO').value<>'' then
        Ls_Sql:='select * from personas where (per_Codigo like '''+'%'+Ls_Parametros.GetValue('CRITERIO').value+'%'+''' or  per_apaterno||'' ''||per_amaterno||'' ''||per_nombres like '''+'%'+Ls_Parametros.GetValue('CRITERIO').value+'%'+''') order by per_apaterno ';

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;



Function TD_Persona.Persona_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
var
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
begin
   if L_Param.GetValue('PER_CODIGO').value<>'' then
      Ls_Sql:='select *  from personas where per_codigo='''+ L_Param.GetValue('PER_CODIGO').value+''' order by per_codigo'
   else
      if L_Param.GetValue('CRITERIO').value<>'' then
         Ls_Sql:='select * from personas where length(per_Codigo)=9 and  (per_Codigo like '''+'%'+L_Param.GetValue('CRITERIO').value+'%'+''' or  per_apaterno||'' ''||per_amaterno||'' ''||per_nombres like '''+'%'+L_Param.GetValue('CRITERIO').value+'%'+''') order by per_apaterno ';

  L_DBParam:=TJSONObject.create;
  try
  L_DBParam.AddPair('TIPO','1');
  L_DBParam.AddPair('TIPO_SQL','1');
  L_DBParam.AddPair('SQL',Ls_Sql);
  result:=Fj_DBToJson(L_DBParam) as TJSONValue;
  finally
    L_DBParam.free;
  end;
end;

end.
