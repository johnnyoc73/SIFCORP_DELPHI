unit SMU;

interface

uses System.SysUtils, System.Classes, System.Json,
    Datasnap.DSServer, Datasnap.DSAuth,UD_Personas, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,codesitelogging,system.dateutils,
  Data.Bind.Components, Data.Bind.ObjectScope, REST.Client,CryptBase, CryptoConst;

type
{$METHODINFO ON}
  TSM = class(TDataModule)
  private
    { Private declarations }
  public
    { Public declarations }
    //USUARIO_Verifica_BIOlogin
    Function Update_BIO_Login(L_Datos:TJSONObject): TJSONValue;

    Function Update_Tools_DesEncripta(L_Datos:TJSONObject): TJSONValue;
    Function Update_Tools_Encripta(L_Datos:TJSONObject): TJSONValue;
    Function Update_Tools_DesEncripta2(L_Datos:TJSONObject): TJSONValue;
    function EchoString(Value: string): string;
    function ReverseString(Value: string): string;

    Function F_ValidaToken(Ls_Token:String;var L_Objeto:TJSONObject):integer;
    Function Personas_Consulta2(Ls_Token:String;Ls_PerCodigo:String): TJSONValue;
    Function Update_Personas(L_Datos:TJSONObject): TJSONValue;
    //Generales                                       Function TMP_CRE_CONSULTA_Creditos(L_Param:TJSONObject): TJSONValue;

    Function Update_Generales_Fec_Sistema_BD: TJSONValue;
    Function Update_Generales_NLS_Languaje(L_Param:TJSONObject): TJSONValue;

    Function Update_Entidades_Get_Nombre(L_Param:TJSONObject): TJSONValue;
    Function Update_Entidades_Get: TJSONValue;
    Function Update_Entidades_Get_Cbo(L_Param:TJSONObject): TJSONValue;
    Function Update_Entidades_Get_Agencias: TJSONValue;

    Function Update_Localidades_descripciones(L_Param:TJSONObject): TJSONValue;
    Function Update_Localidades_Consulta_Codigo(L_Param:TJSONObject): TJSONValue;
    Function Update_Localidades_descripcion_Completa(L_Param:TJSONObject): TJSONValue;
    Function Update_Localidades_descripcion_Pais(L_Param:TJSONObject): TJSONValue;
    Function Update_Localidades_GET: TJSONValue;
    Function Update_Localidades_GET_ACtivos: TJSONValue;
    Function Update_Localidades_Lista_Paises: TJSONValue;
    Function Update_Localidades_GET_Json(L_Param:TJSONObject): TJSONValue;
    Function Update_Localidades_Dptos(L_Param:TJSONObject): TJSONValue;
    Function Update_Localidades_Cbo(L_Param:TJSONObject): TJSONValue;

    //Personas
    Function Update_Persona_Obtener_Basico(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Nombre(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_Conyuge(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_Local(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Consulta(L_Datos:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Foto_Consultar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Doc_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Foto_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Obtener_Actividad(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_GET: TJSONValue;
    Function Update_Persona_Codigo(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Direccion(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Consulta_SoloNombres(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_PreSol(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Celular(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Put_Clave(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Clave(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Correo(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_DNI(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Nombres_Separados(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_Nombres(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_CRiesgo(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Obtener_CodActividad(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Preferencial(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_info(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Registra_Nombres_Sexo(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_BAse_Negativa(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_APaterno(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Valida_Datos(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Valida_Datos_Lab(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_bloqueo(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Get_Nro_Hijos(L_Param:TJSONObject): TJSONValue;


    //Familia
    Function Update_Familia_Cyge_Datos(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_GET: TJSONValue;
    Function Update_Familia_Cyge_GetDcto(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_GetDcto_Segun_cyge(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_Hijos_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_Hijos_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Familia_Hijos_Registrar(L_Param:TJSONObject): TJSONValue;

    //Persona Trabajo
    Function Update_Persona_Trabajo_Consultar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Trabajo_Registrar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Trabajo_GET: TJSONValue;
    //Persona Trabajo Ref
    Function Update_Persona_Trabajo_Ref_Consultar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Trabajo_Ref_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Trabajo_Ref_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Trabajo_Ref_GET: TJSONValue;

    //Personas Referencias
    Function Update_Persona_Referencias_Consultar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Referencias_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Referencias_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Referencias_GET:TJSONValue;
    //CRE_Clientes
    Function Update_CRE_Clientes_Obtener_Datos_Estado(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_Clientes_Update_Datos_Crediticios(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_Clientes_GET(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_Clientes_Registra_Codigo(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_Clientes_Get_Estado(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_Clientes_Update_Datos_Estado(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_Clientes_Get_GenEstado(L_Param:TJSONObject): TJSONValue;
    //Cre_CLientes_MotivoEst
    Function Update_Cre_Clientes_MotivoEst_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Clientes_MotivoEst_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Clientes_MotivoEst_GET: TJSONValue;

    //Negocio_Referencias
    Function Update_Negocio_Referencias_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Referencias_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Referencias_Registra(L_Param:TJSONObject): TJSONValue;
    Function update_Negocio_Referencias_GET: TJSONValue;


    //Persona Vivienda
    Function Update_Persona_Vivienda_Consultar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Vivienda_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Vivienda_GET: TJSONValue;
    //Cre_Clientes_MotivoEst_His
    Function Update_Cre_Clientes_MotivoEst_His_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Clientes_MotivoEst_His_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Clientes_MotivoEst_His_GET: TJSONValue;

    //Persona_Cuentas_Bco_Consultar
    Function Update_Persona_Cuentas_Bco_Consultar(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Cuentas_Bco_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Persona_Cuentas_Bco_GET: TJSONValue;
    Function Update_Persona_Cuentas_Bco_GET_PerCodigo_BcoDes(L_Param:TJSONObject): TJSONValue;
    //Bancos
    Function Update_CON_BANCOS_Consulta_Tipo_Cbo(L_Param:TJSONObject): TJSONValue;
    Function Update_CON_BANCOS_Consulta_X_Tipo(L_Param:TJSONObject): TJSONValue;
    Function Update_CON_BANCOS_GET: TJSONValue;

    Function Update_CodGen_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_GET: TJSONValue;
    Function Update_CodGen_GetDes(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_Get202_Basico(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_Editables(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_Registrar(L_Param:TJSONObject): TJSONValue;
    Function Update_CodGen_Get_Tip_Vivienda(L_Param:TJSONObject): TJSONValue;


    Function Update_PLAN_TEMA_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TEMA_Des(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TEMA_GET: TJSONValue;

    Function Update_Plan_Actividades_Usuario(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Actividades_Des(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Actividades_GET: TJSONValue;



    Function Update_UserAge_Llena_Cbo(L_Param:TJSONObject): TJSONValue;
    //Usuarios
    Function Update_USUARIO_Cbo_Asesores(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Actualiza_Clave(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_GET: TJSONValue;
    Function Update_USUARIO_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Registra_DNI(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_GET_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Verifica_BIOlogin(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Existe_Admin(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Get_CambioClave(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Get_Clave(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_GET_Nombre(L_Param:TJSONObject): TJSONValue;
    Function Update_USUARIO_Lista_ConNombres(L_Param:TJSONObject): TJSONValue;

    Function Update_TipoDocs_Consultar_Cbo(L_Param:TJSONObject): TJSONValue;
    Function Update_TipoDocs_GET: TJSONValue;
    //Actividades
    Function Update_CONS_Actividad_Per(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_Obtener_Des(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_GET: TJSONValue;
    Function Update_Actividades_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_GET_Codigo(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_GET_Nivel(L_Param:TJSONObject): TJSONValue;
    Function Update_Actividades_codsup_existe(L_Param:TJSONObject): TJSONValue;

    Function Update_CIIU_Descripcion(L_Param:TJSONObject): TJSONValue;
    Function Update_CIIU_GET: TJSONValue;
    //Profesiones
    Function Update_Profesiones_Descripcion(L_Param:TJSONObject): TJSONValue;
    Function Update_Profesiones_Obtener(L_Param:TJSONObject): TJSONValue;
    //Negocio
    Function Update_Negocio_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Registra_Local(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Obtener_Nombre(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Obtener_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_GET: TJSONValue;
    Function Update_Negocio_Obtener_Tipo(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Principal_Existe(L_Param:TJSONObject): TJSONValue;
    Function Update_Negocio_Get_Basico(L_Param:TJSONObject): TJSONValue;

    //EMpresa
    Function Update_Empresa_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Registra_Local(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Get_Nombre(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Ctas_Bco_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_Empresa_Ctas_Bco_Obtener(L_Param:TJSONObject): TJSONValue;

    //Cre Grupos
    Function Update_Cre_Grupos_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Nombre_Ciclo(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Nombre(L_Param:TJSONObject): TJSONValue;
    Function UPdate_Cre_Grupos_GET: TJSONValue;
    Function Update_Cre_Grupos_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Get_Consulta_Asesor(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Update_CI(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Grupos_Get_Int_Transfer(L_Param:TJSONObject): TJSONValue;

    //PLan Trabajo
    Function Update_PLAN_TRABAJO_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Update_Reunion_Inicio(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Update_Reunion_Fin(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Update_Notas(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Update_Autoriza(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_GET_User(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Full_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_HoraIni_Ocupada(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Consulta_Fecha(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Get_Fec_ReuIni(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Genera_Vista1(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_TRABAJO_Existe(L_Param:TJSONObject): TJSONValue;

    //ADM Versiones
    Function Update_ADM_Versiones_Registrar(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Versiones_Obtener(L_Param:TJSONObject): TJSONValue;

    Function Update_ADM_Map_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Map_GET: TJSONValue;
    Function Update_ADM_Map_Registra(L_Param:TJSONObject): TJSONValue;

    Function Update_ADM_Cargo_Usuarios_Autoriza(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Des(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_GET: TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Asesores(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Asesor(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Comite(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Ver_Cartera(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Ver_Toda_Cartera(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_Cargo_Usuarios_Ver_Cartera_Supervisada(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_CARGO_USUARIOS_Soy_Asesor_Cartera_Activo(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_CARGO_USUARIOS_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_CARGO_USUARIOS_Lista_usuario(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_CARGO_USUARIOS_Soy_Asesor(L_Param:TJSONObject): TJSONValue;


    Function Update_Tmp_Geo_Cartera(L_Param:TJSONObject): TJSONValue;

    Function Update_Plan_Trabajo_Tarea_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Trabajo_Tarea_Eliminar(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Trabajo_Tarea_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Trabajo_Tarea_GET_User(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Trabajo_Tarea_Existe(L_Param:TJSONObject): TJSONValue;

    Function Update_Plan_Participa_Per_Obtener(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Participa_Per_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Participa_Per_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Participa_Per_GET_User(L_Param:TJSONObject): TJSONValue;
    Function Update_Plan_Participa_Per_Existe(L_Param:TJSONObject): TJSONValue;

    Function Update_Tmp_Plan_Trabajo_Genera(L_Param:TJSONObject): TJSONValue;
    Function Update_Tmp_Plan_Trabajo_Genera_2(L_Param:TJSONObject): TJSONValue;

    Function Update_Con_RegistroDet_Grupo_Vcmtos(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_Registro_Existe_IGV(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Get_Creditos_Saldo(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Saldo_Capital_Cuotas(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Vcmto_Anterior(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Ultima_FecPago_Cuota(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Voucher_Serie(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Get_comprobantes(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Get_comprobantes_cobranza(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_FecVcmto_Segun_Cuota_Grupo(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Del_Fila(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_Get_comp_comite(L_Param:TJSONObject): TJSONValue;
    Function Update_Con_RegistroDet_FecVcmto_Segun_Cuota_Grupo_2(L_Param:TJSONObject): TJSONValue;


    Function Update_PLAN_Asistencia_Consulta(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_Asistencia_Update(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_Asistencia_GET_User(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_Asistencia_Reporte(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_Asistencia_Update_BIo(L_Param:TJSONObject): TJSONValue;
    Function Update_PLAN_Asistencia_EXISTE(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_NEG_MV_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_NEG_MV_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_NEG_MV_Elimina(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Neg_Ciclo_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_Ciclo_Registra(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Neg_DF_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_DF_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_DF_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_DF_Saldo(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_DF_GET_Entidad(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Neg_MovCom_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_MovCom_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_MovCom_Consolida(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Neg_Bal_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_Bal_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_Bal_Consolida(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Neg_EGP_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_EGP_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_EGP_Consolida(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Neg_Ind_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Neg_Ind_Registra(L_Param:TJSONObject): TJSONValue;

    Function Update_Cre_Eval_GF_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Eval_GF_Registra(L_Param:TJSONObject): TJSONValue;

    Function Update_CRE_EVAL_Emp_UF_Bal_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_CRE_EVAL_Emp_UF_Bal_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Emp_UF_DF_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Emp_UF_DF_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Emp_UF_DF_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Emp_UF_DF_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Emp_Bal_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Emp_Bal_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Emp_EGP_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Emp_EGP_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Emp_IND_Lista(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Emp_MovCom_Lista(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Emp_Reco_Lista(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Evaluacion_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Registra_Movil(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_GetNewCodigo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Micro_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Nuevo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_GET_Entidad(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Registra_Fechas(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_Fechas(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Existe_Credito(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_Decision(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_MV(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Registra_Codigo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Consulta_Base(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_Tipo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Persona(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Max_Tipo_Cerrado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Pendientes(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_linea_maximo_otorga(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_update_asesor(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_TMP_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_bloqueo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Get_Moneda(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Evaluacion_Existe(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_GO_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_GO_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Ing_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Ing_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Ventas_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Ventas_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_CicloNeg_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_CicloNeg_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_CicloNeg_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Balance_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Balance_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_Prestamos_Grupo_MaxCiclo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Clientes_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Consulta_Persona(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Obtener_Parametros(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Anula_Giro(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Anula_Giro_Inicio(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Mov_Asientos(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Anula_Asientos(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Clientes_Ahorros(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Clientes_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_Consulta_Giros_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Grupo_Min_Max_Ciclo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Grupo_Sol_Enlace(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_GET_Codigos_Credito(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_GET_GrpCodigo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Grupo_Comunal_Enlace(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_EsCtaInterna(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Get_Programados(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Grupo_Min_Max_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Obtener_Importes(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Cliente_SaldoAhorros(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_Desembolso(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_Cronograma(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_Cronograma_persona_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_Lista_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Int_CrediAhorro(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Update_CodComite(L_Param:TJSONArray): TJSONValue;
     Function Update_CI_Prestamos_Get_Creditos_Segun_Cod_Comite_Full(L_Param:TJSONObject): TJSONValue;
     Function Update_Ci_Prestamos_update_CodComite2(L_Param:TJSONObject): TJSONValue;
     Function Update_Ci_Prestamos_update_estado_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_Ci_Prestamos_Existe_CI(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_Prestamos_Ciclo_Bco_segun_Grupo_sol(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_EVAL_Ventas_Sem_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Ventas_Sem_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Resumen_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Resumen_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CTA_INTERNA_Cobranza_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Cobranza_Recibo(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_prueba: TJSONValue;
     Function Update_CTA_INTERNA_Cobranza_Calcula(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Desembolso_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Desembolso_Duplicado(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Cobranza_Saldo(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Cobranza_Saldo_Cliente(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Giro_Monto_Maximo_Dispo(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Grpsolciclo_enlazado(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Saldo_Efe_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CTA_INTERNA_Cobranza_Contabiliza_PagoTotal(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Prestamos_Grupo_MaxCiclo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Grupo_CLientes_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_GET_Credito(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Consulta_Clientes(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_NomCliente(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Consulta_Lupa(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Obtener_Dcto(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Registra_Eval(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_ci_get_Sol(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Clientes_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_GRP_CI_Registra(L_Param:TJSONArray): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_ci_get_Apro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_ci_act_Apro(L_Param:TJSONArray): TJSONValue;
     Function Update_CRE_PRESTAMOS_Get_Basico(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_ci_get_Prog(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_ci_act_Prog(L_Param:TJSONArray): TJSONValue;
     Function Update_CRE_PRESTAMOS_Get_PreCodigo_Eval(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_get_Sol(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_GRP_Registra(L_Param:TJSONArray): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_get_Apro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_act_Apro(L_Param:TJSONArray): TJSONValue;
     Function Update_CRE_PRESTAMOS_grp_get_moneda(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Grupo_CLientes_Ciclo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Get_PreCodigo_Solicitud(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Get_Solicitud(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Grupo_Cta_Interna(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Num_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_AVales_Sol(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Programados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Edit_NroCheque(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Get_TipoPre(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Get_Lin_Moneda(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_NomCliente_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Max_Fechas_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Saldo_Cartera_Persona(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Get_Codigo_Sol(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Save_CodComite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Update_EstadoComite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Elimina_I_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Lista_Clientes_Aprobados_PorComite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Cuotas_Giro_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_CodComites_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Comite_Grupo_lista_clientes(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_MaxCodComite_Apro_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Anula_Cobranza_Giro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Ajustes(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Girado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Datos_reestructuracion(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Grupo_CLientes_Pre_Codigo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Update_ImpApro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Existe_cliente(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Existe_credito(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Registrar_Programacion(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Num_Comite_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Grp_Act_CodComite(L_Param:TJSONArray): TJSONValue;
     Function Update_CRE_Prestamos_Grp_cuota_giro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Grp_Act_Estado_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Get_Importe_Apro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Get_Lineas_Importe(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Get_interes_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Full_Cartera(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Get_estadoeva(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Registra_Comite_Individual(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Get_FecPrograma(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Verifica_Codigo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Asesor_acceso_ind(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Consulta_Cartera(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Get_Cli_Nombre_grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Get_Creditos_Segun_Cod_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_update_CodComite(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_update_imp_ind(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Cerrar_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Get_Creditos_Segun_Cod_Comite_Full(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_CRE_UPDATE_IMP_COMITE_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_CRE_UPDATE_COMITE_ESTADO_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_CRE_UPDATE_COMITE_ESTADO_CERRADO_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_COMITE_ESTADO_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Get_Interes_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Simula_Crono_contrato(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Get_CodComite_Solicitud(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Comite_Girado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Grupo_Sol_Clientes(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Grupo_Sol_Existe_cliente(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Prestamos_Existe_Creditos(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Num_Comite_Programado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Max_Comite_Girado_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_PRESTAMOS_Grupo_CLientes_Ciclo_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Prestamos_Obtener_Dcto_Tipo(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Prod_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Prod_Det_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_Det_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_Det_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_Det_Elimina_Todo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Prod_Det_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Unidad_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Unidad_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Unidad_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Unidad_GET: TJSONValue;

     Function Update_Cre_Eval_Neg_IngVtas_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Neg_IngVtas_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Neg_Datos_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Neg_Datos_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_Neg_ITEMS_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Neg_ITEMS_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Neg_ITEMS_Consolida(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_Neg_ITEMS_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_ITEMS_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_ITEMS_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_ITEMS_Consolida(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_ITEMS_GET_Entidad(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_ITEMS_GET_Scoring(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_ITEMS_GET_Monto_Linea(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_VERIF_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_VERIF_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_VERIF_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_VERIF_GET_Entidad(L_Param:TJSONObject): TJSONValue;


     Function Update_PANT_x_User_Botones(L_Param:TJSONObject): TJSONValue;
     Function Update_PANT_x_User_Menu(L_Param:TJSONObject): TJSONValue;
     Function Update_PANT_x_Admin(L_Param:TJSONObject): TJSONValue;
     Function Update_PANT_x_User_Menu_Lista(L_Param:TJSONObject): TJSONValue;


     Function Update_Autorizaciones_Habilitado(L_Param:TJSONObject): TJSONValue;
     Function Update_Autorizaciones_GET: TJSONValue;
     Function Update_Autorizaciones_Consulta_Genera(L_Param:TJSONObject): TJSONValue;

     Function UPdate_Reportes_XLS_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_XLS_GET: TJSONValue;

     Function Update_Empresa_Docs_GET: TJSONValue;
     Function UPdate_Persona_Docs_GET: TJSONValue;

     Function Update_ADM_Cargos_GET: TJSONValue;
     Function Update_ADM_CARGOS_x_Area(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_x_Area_x_Usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_x_Area_cbo(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_x_Usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_Usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGOS_Get_Des(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_Autoriza_Cargos_GET: TJSONValue;
     Function Update_ADM_Autoriza_User_GET: TJSONValue;
     Function Update_ADM_Autoriza_Cargos_Verifica(L_Param:TJSONObject): TJSONValue;

     Function Update_Valida_Proceso_GET: TJSONValue;
     Function Update_Valida_Proceso_Edit(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Entidades(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Entidades_Insert(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Entidades_Delete(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Control(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Get_Nivel(L_Param:TJSONObject): TJSONValue;

     Function Update_Valida_Proceso_Autoriza_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Autoriza_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Autoriza_Existe_Sol(L_Param:TJSONObject): TJSONValue;
     Function Update_Valida_Proceso_Autoriza_Consulta_Sol(L_Param:TJSONObject): TJSONValue;


     Function Update_ADM_Areas_GET: TJSONValue;
     Function Update_ADM_AREAS_Usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_AREAS_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_Areas_Lista: TJSONValue;
     Function Update_ADM_Areas_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_USUARIO_ENT_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USUARIO_ENT_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USUARIO_ENT_Update(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USUARIO_ENT_GET_FULL: TJSONValue;
     Function Update_ADM_USUARIO_ENT_GET_CBO_NOADMIN(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USUARIO_ENT_Existe(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USUARIO_ENT_Defecto(L_Param:TJSONObject): TJSONValue;

     Function Update_Plan_ActCargos_GET: TJSONValue;

     Function Update_CRE_LINEAS_GET: TJSONValue;
     Function Update_CRE_LINEAS_GET_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Consulta_sin_Moneda(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Nombre(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Otorgado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Consulta_sin_Filtro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Lineas_Obtener_con_Parametros(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Lineas_Obtener_Grafico_01(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_Elimina_Todo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Nivel_1(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Nivel_2(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_GET_Otorgado_Todas(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_EVAL_ITEMDES_GET: TJSONValue;

     Function Update_Plan_Autoriza_GET_USer(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_CuotaG_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_CuotaG_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_CuotaG_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_REGISTRODET_Saldo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Saldo_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Saldo_Caja(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Duplicado_Recibo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Saldo_Caja2(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Mov_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Aho_Contabiliza(L_Param:TJSONArray): TJSONValue;
     Function Update_CI_REGISTRODET_EstadoCuenta(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Caja_Multa_Contabiliza(L_Param:TJSONArray): TJSONValue;
     Function Update_CI_REGISTRODET_Transferido_X_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Saldo_Capital(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Datos_Grupo_Ciclo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Cobranza_CtaExterna(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Saldo_Grupo_Ahorros(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Existe_capitalizacion(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Solicitud_Disponible(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Aho_transfer_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_PagoPendiente_Arariwa(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Obtener_Saldo_Transfer_AHo_Cliente(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Obtener_His_Ahorros_cliente(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Obtener_Deuda_Clientes_Transfer_AHo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Obtener_Deuda_Por_Cliente_Transfer_AHo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Caja_transfer_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Pago_transfer_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Obtener_Deuda_Transfer_caja(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Obtener_Deuda_Por_Cliente_Transfer_CAJA(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Saldo_Efectivo(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Cuota_cobrada(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Cobranza_FecValor(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_REGISTRODET_Liquidez_Disponible(L_Param:TJSONObject): TJSONValue;

     Function Update_Reportes_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_Contratos(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_Consulta_Contenido(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_UpdateCont(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_Consultar_Fr3(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_UpdateParam(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_Consulta_SINContenido(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_Get_RepCodigo(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_Genera_TMP(L_Param:TJSONObject): TJSONValue;
     Function Update_Reportes_GEt_Nombre(L_Param:TJSONObject): TJSONValue;


     Function Update_Cre_Reportes_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Reportes_Sec(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Reportes_Update(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_AVISOS_ENT_ObtenerInfo(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_AVISOS_Consulta_Temas_Pant_Count(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_AVISOS_Consulta_Temas_Pant(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_AVISOS_Consulta_BLob(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_AVISOS_Consulta_Temas_Count(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_PREVCMTOS_Consulta_Vcmto(L_Param:TJSONObject): TJSONValue;

     Function Update_Experian_Consulta_Persona(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Solicitud_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_G_Clientes(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_NomCliente(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Enlaza_Eval(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_CodEval(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_SolCod_Eval(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Evaluados(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_I_Cliente(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Update_DatJson(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_PerCodigo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Importes_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Lista_sinevaluar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_SolCod_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Cuota_minima(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Update_Pasos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Max_Avales_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Cuota_Maxima(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Update_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Update_Paso_1(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Update_Paso_2(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Aval_de_su_Aval(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Pendientes(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Enlaza_Eval_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Procesa_COnsulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Update_Asesor(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Asesor(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Get_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Consulta_base1(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Nro_Avalados(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Paso_validado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Grupos_Existe_Aprobados(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Solicitud_Grupos_Existe(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_LINEAS_FR_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_FR_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_FR_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_AUTORIZA_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_AUTORIZA_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_AUTORIZA_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_AUTORIZA_CARGO_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_AUTORIZA_CARGO_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_AUTORIZA_CARGO_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_AUTORIZA_CARGO_Importe(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_CUSTODIA_Total(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_CUSTODIA_Movimientos(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_CUSTODIA_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_CUSTODIA_Movimientos_Rep(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_TIPOMOV_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_TIPOMOV_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_TIPOMOV_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_TIPOMOV_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_TIPOMOV_GET(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_CONTPAGOS_CUOTA_RESUMEN_Procesar(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CI_CONTPAGOS_CUOTA_Procesar(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_GENRESUMEN_Proceso(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_CUADROAHO_RESUMEN_Proceso(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_CUADROAHO_Proceso(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_INFORME_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_INFORME_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_INFORME_COnsulta_Codigo(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Tasacion_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Tasacion_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_Tasa_Const_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Tasa_Const_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Tasa_Const_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_Tasa_Const_Reporte(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_TasaDet_Consultar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_TasaDet_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_TasaDet_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_TasaDet_Reporte(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_DJ_Vehiculo_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Vehiculo_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Vehiculo_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_DJ_Locales_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Locales_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Locales_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_DJ_Maquina_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Maquina_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Maquina_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_DJ_Semov_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Semov_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Semov_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Eval_DJ_Artefacto_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Artefacto_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Eval_DJ_Artefacto_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Avales_GET_Lista_Conyuge(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Avales_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Avales_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Avales_GET_x_NroDoc(L_Param:TJSONObject): TJSONValue;


     Function Update_Cre_BN_Consulta_Activos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_BN_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_BN_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_BN_Get_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_BN_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_DISTRIBUCION_Procesar(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_DISTRIBUCION_AHORROS_Procesar(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_CAPITALIZA_Max_Comprobante(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_CAPITALIZA_Contabiliza(L_Param:TJSONArray): TJSONValue;

     Function Update_TMP_CRE_CONSULTA_Genera(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CONSULTA_GRupo_Genera(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CONSULTA_Creditos(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_Roles_usuario_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_Roles_usuario_Get(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_EVAL_FLUJO_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_FLUJO_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_EVAL_FLUJO_GET_Entidad(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_Doc_Tipo_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_Get_Des(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_GET2(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_Consulta_Activos(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_Doc_Tipo_Consulta_Foto(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_PERSONAS_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PERSONAS_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PERSONAS_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PERSONAS_Get_DOC(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PERSONAS_Edit_Info(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PERSONAS_Update(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_GRUPO_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_Get_DOC(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_Edit_Info(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_Get_DOC_Anteriores(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_update(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_GRUPO_COnsulta2(L_Param:TJSONObject): TJSONValue;


     Function Update_CD_PRESTAMO_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Get_DOC(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Update(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Get_DOC_Anteriores(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Edit_Info(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_Edit_Bloqueo(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESTAMO_consulta_revisar(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_MATRIZ_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_MATRIZ_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_MATRIZ_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_MATRIZ_Lista(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_DOCREQ_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOCREQ_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOCREQ_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOCREQ_Consulta_Des(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOCREQ_LIsta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOCREQ_LIsta_Sel(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_CARGORESP_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_CARGORESP_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_CARGORESP_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CD_CONSULTA_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CD_CONSULTA_Consulta_Grupo(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CD_CONSULTA_Consulta_Persona(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CD_CONSULTA_Consulta_General(L_Param:TJSONObject): TJSONValue;

     Function Update_AUD_PANT_USO_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_AUD_PANT_USO_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Lineas_Param_Obtener_IndGrupo (L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Get_IndRango (L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Registra (L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Obtener(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Get_Contrato(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Get_Garantia(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_LINEAS_PARAM_DET_Entidad_Obtener (L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Det_Insert(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Det_Update(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Det_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Param_Det_Obtener(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_LINEAS_INT_GET_Datos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Registrar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Obtener(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Cbo_Lista(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_LINEAS_INTMORA_GET_Datos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_IntMora_Registrar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_IntMora_Obtener(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_IntMora_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_IntMora_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_IntMora_Cbo_Lista(L_Param:TJSONObject): TJSONValue;



     Function Update_CD_PRESOLICITUD_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESOLICITUD_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESOLICITUD_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESOLICITUD_Get_DOC(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_PRESOLICITUD_Update(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_ASIENTOS_Get(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_COBRANZA_Get(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_PRESTAMOS_INT_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_PRESTAMOS_INT_Get_Persona_Importes(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_PRESTAMOS_INT_Get_Persona(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_PRESTAMOS_INT_Get_Giros_Importes(L_Param:TJSONObject): TJSONValue;

     Function Update_CI_PRE_CRONOGRAMA_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_PRE_CRONOGRAMA_GET_FecVcmto(L_Param:TJSONObject): TJSONValue;
     Function Update_CI_PRE_CRONOGRAMA_GET_AhoVol_Cuota(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_Pant_Lista_3Niveles: TJSONValue;
     Function Update_ADM_Pant_Lista_3Niveles_Tipo(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_Pant_Lista_3Niveles_Menu(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_Pant_Get: TJSONValue;
     Function Update_ADM_Pant_ParamCon_Lista: TJSONValue;

     Function Update_Cre_PrnUser_Lista_Impresoras(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_PrnUser_TipoImpresora(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CREDITOS_Pagos_Posterior(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CREDITOS_Cobranza_Calcula(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CREDITOS_DIASMORA_Promedio(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CREDITOS_Reestructurados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CREDITOS_Reestructuracion(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CREDITOS_Comite_Anula_Importe_Cero(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Bloqueo_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Bloqueo_Desbloqueo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Bloqueo_Proceso(L_Param:TJSONObject): TJSONValue;

     Function Update_Tmp_Cre_Cobranza_ExisteIGV(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Creditos_CobConta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Creditos_Recibo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Creditos_Recibo_Det(L_Param:TJSONObject): TJSONValue;

     Function Update_Tmp_Geo_Mora(L_Param:TJSONObject): TJSONValue;

     Function Update_APP_Informacion_GET_tipo(L_Param:TJSONObject): TJSONValue;
     Function Update_APP_Informacion_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_APP_Informacion_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_APP_Informacion_GET_Codigo(L_Param:TJSONObject): TJSONValue;
     Function Update_APP_Informacion_Edit_Datos(L_Param:TJSONObject): TJSONValue;
     Function Update_APP_Informacion_GET_Per_Codigo(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_APP_CREDITOS_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_APP_CREDITOSDET_GET(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_Correos_GET: TJSONValue;
     Function Update_ADM_Correos_Registra(L_Param:TJSONObject): TJSONValue;

    Function Update_ADM_WServices_Get: TJSONValue;
    Function Update_ADM_WServices_Registra(L_Param:TJSONObject): TJSONValue;

    Function Update_ADM_USER_IP_Get(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_IP_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_IP_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_IP_Get_Activos(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_IP_Existe_Lista(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_IP_Existe(L_Param:TJSONObject): TJSONValue;


    Function Update_ADM_USER_FIRMAS_Get(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_FIRMAS_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_FIRMAS_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_ADM_USER_FIRMAS_COntratos(L_Param:TJSONObject): TJSONValue;

    Function Update_APP_Info_Persona_Registra(L_Param:TJSONObject): TJSONValue;
    Function Update_APP_Info_Persona_Elimina(L_Param:TJSONObject): TJSONValue;
    Function Update_APP_Info_Persona_Elimina_Per(L_Param:TJSONObject): TJSONValue;
    Function Update_APP_Info_Persona_Get(L_Param:TJSONObject): TJSONValue;
    Function Update_APP_Info_Persona_Get_Grupo(L_Param:TJSONObject): TJSONValue;

    Function Update_Tmp_Cre_HC(L_Param:TJSONObject): TJSONValue;
    Function Update_Tmp_Cre_HC_Historia(L_Param:TJSONObject): TJSONValue;
    Function Update_TMp_Cre_HC_INFO(L_Param:TJSONObject): TJSONValue;
    Function Update_Tmp_Cre_HC2(L_Param:TJSONObject): TJSONValue;
    Function Update_Tmp_Cre_HC_Reporte(L_Param:TJSONObject): TJSONValue;
    Function Update_Tmp_Cre_HC_Acuenta(L_Param:TJSONObject): TJSONValue;
    Function Update_Tmp_Cre_HC_Reporte2(L_Param:TJSONObject): TJSONValue;

    Function Update_Cre_Desembolso_Simulacion(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Simula_Cabecera(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Lista_Programados(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Lista_DetGrupos(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Procesa(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Get_Liquidacion(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Duplicado(L_Param:TJSONObject): TJSONValue;
    Function Update_Cre_Desembolso_Fec_Giro(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Sol_Avales_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Get_NumAvales(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Get_NumCAvales(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Update_DatJson(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Update_CDatJson(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Update_Decision(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Lista_NroDOc(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Lista_NroDOc_Apro(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Sol_Avales_Lista_AProbados(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_DOC_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOC_Get_DOC(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_DOC_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_LINEAS_INT_RANGO_GET_Entidad(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_INT_RANGO_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Rango_Registrar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Rango_Obtener(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Rango_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Rango_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Int_Rango_Cbo_Lista(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_LINEAS_MORA_RANGO_GET_Entidad(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_MORA_RANGO_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Mora_Rango_Registrar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Mora_Rango_Obtener(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Mora_Rango_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Mora_Rango_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Lineas_Mora_Rango_Cbo_Lista(L_Param:TJSONObject): TJSONValue;


     Function Update_Cre_ProcesoReq_Verifica_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_ProcesoReq_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_ProcesoReq_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_ProcesoReq_Lista(L_Param:TJSONObject): TJSONValue;



     Function Update_Cre_Pre_Cobranza_Genera(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Nombre(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Asesor(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Credito(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_DEL_Fecha(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Reg_Pago(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Pagos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Datos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Datos_PreCodigo(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Update_Verif(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Update_Export(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_Creditos_Caja(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Imp_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Get_imp(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Update_PagoCaja(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Genera_Cob(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_existe_estado_mayor_a_1(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_del_credito(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_existe_estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Pre_Cobranza_Cobrado(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_User_Sentinel_Registrar(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_User_Sentinel_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_User_Sentinel_Delete(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_User_Sentinel_Activo(L_Param:TJSONObject): TJSONValue;

     Function Update_WS_Sentinel_GetData_Dcto(L_Param:TJSONObject): TJSONValue;
     Function Update_WS_Sentinel_GetData_Dcto_Sabio(L_Param:TJSONObject): TJSONValue;

     Function Update_WS_Sentinel_GetData_Dcto_2(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_CRiesgo_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_CRiesgo_GetSol(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_CRiesgo_GetSol_SinJSon(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_CRiesgo_Get_score(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_CRiesgo_GetFecRep(L_Param:TJSONObject): TJSONValue;

     Function Update_BioVerif_Send_Mp4(L_Param:TJSONObject): TJSONValue;

     Function Update_Plan_Trabajo_Dia_REG_usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_Plan_Trabajo_Dia_GET_usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_Plan_Trabajo_Dia_DEL_usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_Plan_Trabajo_Dia_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Plan_Trabajo_Dia_GET(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Gar_Cliente_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Gar_Cliente_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Gar_Cliente_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Gar_Cliente_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Gar_Pres_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Gar_Pres_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Gar_Pres_Delete(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Gar_Pres_Existe_Enlace(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Garantias_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Tipo_Garantias_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_BIO_Historial_GET: TJSONValue;
     Function Update_BIO_Historial_Control_Asistencia(L_Param:TJSONObject): TJSONValue;
     Function Update_BIO_Historial_clientes_verificados(L_Param:TJSONObject): TJSONValue;
     Function Update_BIO_Historial_Existe(L_Param:TJSONObject): TJSONValue;

     Function Update_BIO_Model_Registrado(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_Decision_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Comite_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Registra_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Consulta_Credito(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Registra_Indiv(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Consulta_Autoriza(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Pendiente_Lista_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Pendiente_Lista_Comite_Grupo(L_Param:TJSONObject): TJSONValue;



     Function Update_Tmp_cre_acta_ind(L_Param:TJSONObject): TJSONValue;
     Function Update_Tmp_cre_acta_grupal(L_Param:TJSONObject): TJSONValue;
     Function Update_Tmp_cre_acta_grupal_Detalle(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_CR_Califica_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_CR_Califica_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_CR_Califica_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_Decision_Grupo_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Registrados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Requeridos(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Comite_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Consulta_Credito(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Nuevo(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_MaxComite(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Update_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Update(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_DesPendiente(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Get_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Get_Count_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Update_OBS(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Get_IndDecision(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Estado_Comite(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_Grupos_Ciclo_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Grupos_Ciclo_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Grupos_Ciclo_Get_Lin_Moneda(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Grupos_Ciclo_Get_FecGiro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Grupos_Ciclo_Get_Cuotas(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Grupos_Ciclo_Existe(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Grupos_Ciclo_Get_Linea(L_Param:TJSONObject): TJSONValue;


     Function Update_Tmp_Cre_Contratos_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_Tmp_Cre_Contratos_GRP_Var(L_Param:TJSONObject): TJSONValue;
     Function Update_Tmp_Cre_Contratos_Var(L_Param:TJSONObject): TJSONValue;
     Function Update_Tmp_Cre_Contratos_Procesa_Cargo(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_LINEAS_CTACAJA_Registra (L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_CTACAJA_Elimina (L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_CTACAJA_Obtener (L_Param:TJSONObject): TJSONValue;

     Function Update_Con_PC_Consulta_Tree(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_PC_ExisteCta(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_PC_DesCta(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_ENT_LINEAS_Registra (L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_ENT_LINEAS_Elimina (L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_ENT_LINEAS_Obtener_entidades (L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Crono_G_Vcmtos_Comite(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Crono_G_Vcmtos_Consulta_Cuota(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Crono_G_Vcmtos_Cuota_Incorporada(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Crono_G_Vcmtos_Fec_valor(L_Param:TJSONObject): TJSONValue;


     Function Update_CRE_Decision_Grupo_Det_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Det_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Det_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Det_Registrados(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Det_Requeridos(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Det_Comite_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_Decision_Grupo_Det_Consulta_Credito(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_SESIONES_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_SESIONES_Update_Entidad(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_SESIONES_Finaliza(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_SESIONES_Update_Estado(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_BD_Fec_Sistema(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_BD_Hora_Sistema(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_Get_Licencia(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_Get_Schema(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_CTAPARAM_Entidad_FecCierre(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_CTAPARAM_Get(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_TC_Get_Datos_Fecha(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_TIPCOB_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_TIPCOB_Get_Importe(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_PANT_USER_Modulos_Movil_User(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_USER_Consulta_Modulos(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_USER_Get_usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_USER_Clonar(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_USER_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_USER_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_USER_Registra(L_Param:TJSONObject): TJSONValue;

     //MIGRACION
     Function Update_Cre_Migracion_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Migracion_Consulta_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Migracion_Consulta_Estado_Det(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Migracion_Consulta_Estado_Resumen(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Migracion_Consulta_Creditos_Girados(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Migracion_Consulta_Conta_Resumen(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Migracion_Consulta_Conta_Asientos(L_Param:TJSONObject): TJSONValue;

     Function Update_SUPERVISION_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_SUPERVISION_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_SUPERVISION_Usuarios(L_Param:TJSONObject): TJSONValue;
     Function Update_SUPERVISION_Cargos(L_Param:TJSONObject): TJSONValue;
     Function Update_SUPERVISION_Areas(L_Param:TJSONObject): TJSONValue;
     Function Update_SUPERVISION_Cargos_x_Areas(L_Param:TJSONObject): TJSONValue;
     Function Update_SUPERVISION_Get: TJSONValue;


     Function Update_ADM_PERFILES_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PERFILES_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PERFILES_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PERFILES_Pantallas(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_PANT_PERFIL_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_PERFIL_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_PERFIL_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_PERFIL_Reg_Usuarios(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_PANT_PERFIL_Consulta_Modulos(L_Param:TJSONObject): TJSONValue;

     Function Update_Tmp_Cre_CRiesgo_Rep(L_Param:TJSONArray): TJSONValue;

     Function Update_TMP_CRE_CONS_COB(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_CASTIGOJUD_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CASTIGOJUD_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CASTIGOJUD_Reporte(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_RANGOS_DET_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_RANGOS_DET_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_RANGOS_DET_Delete(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_RANGOS_DET_001_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_MORA_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_MORA_ESTA_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_MORA_RESUMEN_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_MORA_RESUMEN_Rangos(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Cobranza_Grupos_Conta(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Cobranza_Cont_Castigo_Judicial(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_ASESOR_Get_Activos(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_ASESOR_Get_Supervisados(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_LETRA_CAMBIO_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_SOPORTE_CTA_INTERNA_Creditos(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Clientes(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Prestamos(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Prestamos_CI(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Prestamos_CI_Int(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Contabilidad(L_Param:TJSONObject): TJSONValue;

     Function Update_SOPORTE_CTA_INTERNA_Crono(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_CronoDet(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Crono_G_Vcmtos(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_CI_Pre_Cronograma(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_CI_Cronograma(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Contabilidad_CI(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Asientos(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Cobranza(L_Param:TJSONObject): TJSONValue;
     Function Update_SOPORTE_CTA_INTERNA_Cuentas(L_Param:TJSONObject): TJSONValue;


     Function Update_FE_SUNAT_ENVIO(L_Param:TJSONObject): TJSONValue;
     Function Update_FE_SUNAT_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_FE_SUNAT_Config_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_FE_SUNAT_Config_COnsulta(L_Param:TJSONObject): TJSONValue;
     Function Update_FE_SUNAT_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_FE_SUNAT_ENVIO_ANULA(L_Param:TJSONObject): TJSONValue;
     Function Update_FE_SUNAT_Registra_update_Anulado(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_REPMOV_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Crono_Lista_Cro_Codigos(L_Param:TJSONObject): TJSONValue;
     Function Update_Cre_Crono_Existe(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_SIRE_RegVenta_Proceso(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_SIRE_RegCompra_Proceso(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_SIRE_RegCompra_NODom_Proceso(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICACION_Reporte_06(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Existe(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Contabiliza(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_tmp_Voucher(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Genera_Consulta_01(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Genera_Consulta_02(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Genera_Consulta_03(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Genera_Consulta_04(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Genera_Consulta_05(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICACION_Persona_Entidades(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICA_PARAM_DIAS_Consulta: TJSONValue;
     Function Update_CRE_CLASIFICA_PARAM_DIAS_Cbo_Consulta: TJSONValue;
     Function Update_CRE_CLASIFICA_PARAM_DIAS_Editar(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICA_PARAM_PROVNORMAL_Consulta: TJSONValue;
     Function Update_CRE_CLASIFICA_PARAM_PROVNORMAL_Cbo_Consulta: TJSONValue;
     Function Update_CRE_CLASIFICA_PARAM_PROVNORMAL_Editar(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICA_PARAM_PROVOTROS_Consulta: TJSONValue;
     Function Update_CRE_CLASIFICA_PARAM_PROVOTROS_Editar(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICA_CLIENTE_Get_Basico(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICA_CLIENTE_Update(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICA_Get_Basico(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICA_Update(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICA_Update_Clas(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_CLASIFICADET_Get(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_CLASIFICADET_Update(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_BN_MOTIVOS_Obtener(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_BN_MOTIVOS_Consulta: TJSONValue;
     Function Update_CRE_BN_MOTIVOS_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_BN_MOTIVOS_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_CLIENTES_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CLIENTES_Genera(L_Param:TJSONObject): TJSONValue;

     Function Update_TD_Cre_TipCob_Credito_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_TD_Cre_TipCob_Credito_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_TD_Cre_TipCob_Credito_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_USER_DISPO_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USER_DISPO_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_USER_DISPO_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_cli_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_AUTORIZA_COMITE_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_AUTORIZA_OMISION_COnsulta(L_Param:TJSONObject): TJSONValue;

     Function Update_Server_Version: TJSONValue;

     Function Update_AUD_AUTORIZACIONES_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_AUD_AUTORIZACIONES_TMP_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_CD_RESPONSABLES_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_RESPONSABLES_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_RESPONSABLES_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_RESPONSABLES_Update(L_Param:TJSONObject): TJSONValue;
     Function Update_CD_RESPONSABLES_Usuario(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_LINEAS_FR_ENTIDAD_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_LINEAS_FR_ENTIDAD_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_BIO_HisReg_GET(L_Param:TJSONObject): TJSONValue;
     Function Update_BIO_HisReg_Registra(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_AD_Consulta_CajaUserPant(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_AD_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_AD_Editable(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_CAJA_Generar(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CAJA_Generar_02(L_Param:TJSONObject): TJSONValue;

     Function Update_CRE_COBRADORES_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_COBRADORES_Lista_Creditos(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_COBRADORES_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_COBRADORES_Elimina(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_COBRADORES_Existe(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_COBRADORES_Lista_filtro(L_Param:TJSONObject): TJSONValue;
     Function Update_CRE_COBRADORES_Credito_Asignado(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_REGISTRO_PLANTILLA_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_REGISTRO_PLANTILLA_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_REGISTRO_PLANTILLA_Registrar(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_REGISTRO_PLANTILLA_Consulta_Lupa(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_REGISTRO_PLANTILLA_DET_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_REGISTRO_PLANTILLA_DET_Eliminar(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_REGISTRO_PLANTILLA_DET_Registrar(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_COBCOMP_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_ADUser_Consulta(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_ADUser_Consulta_x_usuario(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_ADUser_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_CON_ADUser_Elimina(L_Param:TJSONObject): TJSONValue;

     Function Update_CON_DifCambio_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_VOUCHER_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_CodGen_Datos_RepVoucher(L_Param:TJSONObject): TJSONValue;

     Function UPdate_TMP_CON_ACUENTA_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_Cre_Crono_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_Ci_Cronograma_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_Tmp_Plan_Activ_Clientes_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_Tmp_Rep_Solicitud_Genera(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_BLOQUEO_CRE_Registra(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_BLOQUEO_CRE_Get_Cod_Bloqueo(L_Param:TJSONObject): TJSONValue;

     Function Update_ADM_CARGO_USUARIOS_ENT_Lista(L_Param:TJSONObject): TJSONValue;
     Function Update_ADM_CARGO_USUARIOS_ENT_Actualiza(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_COBRANZA_CTAEXTERNA_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CI_REP_CAPITALIZA_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_Persona_Foto_Existe(L_Param:TJSONObject): TJSONValue;
     Function Update_Persona_Foto_Estado(L_Param:TJSONObject): TJSONValue;
     Function Update_Persona_Foto_Estado_update(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_BIO_Consulta(L_Param:TJSONObject): TJSONValue;

     Function Update_MON_Avance(L_Param:TJSONObject): TJSONValue;
     Function Update_MON_Info(L_Param:TJSONObject): TJSONValue;
     Function Update_MON_Cancelar(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CRE_CARTERA_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CARTERA_ESTA_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CRE_CARTERA_Castigo_Procesa(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CON_BALANCE_Procesa(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CON_BALANCE_8COLUMNAS(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CON_BALANCE_IB(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CONAD_Detalle(L_Param:TJSONObject): TJSONValue;

     Function Update_TMP_CON_LD_LDiario_Excel(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CON_LD_LDiario(L_Param:TJSONObject): TJSONValue;
     Function Update_TMP_CON_LD_LDiario_02(L_Param:TJSONObject): TJSONValue;

     // TEMPORALES NO USAR
     Function Update_Celula_Reg_Nombre(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Get_Nombres(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Get_Pregunta_ACtiva(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Reg_Respuesta(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Get_Respuestas(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Get_Preguntas(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Get_Score(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Del_Respuestas(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Reg_Pregunta(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Activa_Pregunta(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Desactiva_Pregunta(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Nombre_MasPuntos(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Nombre_MenosPuntos(L_Param:TJSONObject): TJSONValue;
     Function Update_Celula_Del_Nombre(L_Param:TJSONObject): TJSONValue;


  end;
{$METHODINFO OFF}

implementation


{$R *.dfm}


uses JOC.Conexion2,System.StrUtils,AESObj,miscobj, UD_Localidades, UD_Familia,
  UD_Persona_Trabajo, UD_Persona_Trabajo_Ref, UD_Persona_Referencias,
  Cre_Clientes, Cre_Clientes_MotivoEst, UD_Negocio_Referencias,
  UD_Persona_Vivienda, UD_Cre_Clientes_MotivoEst_His, UD_Persona_Cuentas_Bco,
  UD_Con_Bancos, UD_CodGen, UD_Plan_Tema, UD_Plan_Actividades, UD_UserAge,
  UD_Usuarios, UD_TipoDocs, UD_Actividades, UD_CIIU, UD_Profesiones, UD_Negocio,
  UD_Empresa, UD_Cre_Grupos, UD_Plan_Trabajo, UD_ADM_Versiones, UT_Tools,
  UD_ADM_Map, UD_ADM_Cargo_Usuarios, UD_tmp_Geo_Cartera, UD_Plan_Trabajo_Tarea,
  UD_Plan_Participa_Per, UD_Tmp_Plan_Trabajo, UD_Con_RegistroDet,
  UD_Plan_Asistencia, UD_CRE_EVAL_NEG_MV, UD_CRE_EVAL_Neg_Ciclo,
  UD_CRE_EVAL_Neg_DF, UD_CRE_EVAL_Neg_MovCom, UD_CRE_EVAL_Neg_Bal,
  UD_CRE_EVAL_Neg_EGP, UD_CRE_EVAL_Neg_Ind, UD_Cre_Eval_GF,
  UD_CRE_EVAL_Emp_UF_Bal, UD_CRE_EVAL_Emp_UF_DF, UD_Cre_Eval_Emp_Bal,
  UD_Cre_Eval_Emp_EGP, UD_Cre_Eval_EMP_Ind, UD_Cre_Eval_Emp_MovCom,
  UD_Cre_Eval_Emp_Reco, UD_Cre_Evaluacion, UD_Cre_Eval_GO, UD_Cre_Eval_Ing,
  UD_Cre_Eval_Ventas, UD_Cre_Eval_CicloNeg, UD_Cre_Eval_Balance,
  UD_Ci_Prestamos, UD_Cre_Eval_Ventas_Sem, UD_Cre_Eval_Resumen, UD_Cta_Interna,
  UD_Cre_Prestamos, UD_Cre_Eval_Prod, UD_Cre_Eval_Prod_Det,
  UD_CRE_EVAL_Unidad, UD_Cre_Eval_Neg_IngVtas, UD_Cre_Eval_Neg_Datos,
  UD_Cre_Eval_Neg_Items, UD_Cre_Eval_Items, UD_Cre_Eval_Verif, UD_Pant,
  UD_Autorizaciones, UD_Entidades, UD_Reportes_XLS, UD_Empresa_Docs,
  UD_Persona_Docs, UD_ADM_Cargos, UD_ADM_Autoriza_Cargos, UD_ADM_Autoriza_User,
  UD_Valida_Proceso, UD_ADM_Areas, UD_ADM_Usuario_Ent, UD_Plan_ActCargos,
  UD_Cre_Lineas, UD_Cre_Eval_ItemDes, UD_Plan_Autoriza, UD_Generales,
  UD_Cre_Eval_CuotaG, UD_Ci_Registrodet, UD_Reportes, UD_Cre_Avisos_Ent,
  UD_ADM_Avisos, UD_Ci_PreVcmtos, UD_Experian, UD_Cre_Solicitud,
  UD_Cre_Lineas_FR, UD_Cre_Autoriza, UD_Cre_Autoriza_Cargo, UD_Ci_Custodia,
  UD_Ci_TipoMov, UD_TMP_CI_CONTPAGOS_CUOTA_RESUMEN, UD_TMP_CI_GENRESUMEN,
  UD_TMP_CI_CUADROAHO_RESUMEN, UD_TMP_CI_CUADROAHO, UD_Cre_Eval_Informe,
  UD_Cre_Eval_Tasacion, UD_Cre_Eval_Tasa_Const, UD_Cre_Eval_TasaDet,
  UD_Cre_Eval_DJ_Vehiculo, UD_Cre_Eval_DJ_Locales, UD_Cre_Eval_DJ_Maquina,
  UD_Cre_Eval_DJ_Semov, UD_Cre_Eval_DJ_Artefacto, UD_Cre_Avales, UD_Cre_BN,
  UD_TMP_CI_CONTPAGOS_CUOTA, UD_TMP_CI_DISTRIBUCION,
  UD_TMP_CI_DISTRIBUCION_AHORROS, UD_CI_CAPITALIZA, UD_TMP_Cre_Consulta,
  UD_ADM_Roles_usuario, UD_Cre_Eval_Flujo, UD_CD_DOC_TIPO, UD_CD_PERSONAS,
  UD_CD_GRUPO, UD_CD_PRESTAMO, UD_CD_MATRIZ, UD_CD_DOCREQ, UD_CD_CARGORESP,
  UD_TMP_CD_CONSULTA, UD_AUD_PANT_USO, UD_Cre_Lineas_Param,
  UD_Cre_Lineas_Param_Det, UD_Cre_Lineas_Int, UD_Cre_Lineas_IntMora,
  UD_CD_PRESOLICITUD, UD_Ci_Asientos, UD_Ci_Cobranza, UD_Ci_Prestamos_Int,
  UD_Ci_Pre_Cronograma, UD_ADM_Pant, UD_Cre_PrnUser, UD_Cre_Creditos,
  UD_Cre_Bloqueo, UD_Tmp_Cre_Cobranza, UD_Cre_Creditos_CobConta,
  UD_tmp_Geo_Mora, UD_APP_Informacion, UD_TMP_APP_Creditos,
  UD_TMP_APP_CreditosDet, UD_ADM_Correos, UD_ADM_WServices, UD_ADM_User_IP,
  UD_ADM_User_Firmas, UD_APP_Info_Persona, UD_Tmp_Cre_HC, UD_Cre_Desembolso,
  UD_Cre_Sol_Avales, UD_celula, UD_CD_DOC, UD_Cre_Lineas_Int_Rango,
  UD_Cre_Lineas_Mora_Rango, UD_Cre_ProcesoReq,
  UD_Cre_Pre_Cobranza, UD_ADM_User_Sentinel, UD_WS_Sentinel, UD_Cre_CRiesgo,
  UD_BioVerif, UD_Plan_Trabajo_Dia, UD_Cre_Gar_Cliente, UD_Cre_Gar_Pres,
  UD_Cre_Garantias, UD_Cre_Tipo_Garantias, UD_Cre_Reportes, UD_BIO_Historial,
  UD_BIO_Model, UD_Cre_Decision, UD_tmp_cre_acta, UD_Cre_CR_Califica,
  UD_Cre_Decision_Grupo, UD_Cre_Grupos_Ciclo, UD_Tmp_Cre_Contratos,
  UD_Cre_Lineas_CtaCaja, UD_Con_PC, UD_Cre_Ent_Lineas, UD_Cre_Crono_G_Vcmtos,
  UD_Cre_Decision_Grupo_Det, UD_ADM_SESIONES, UD_ADM, UD_CON_CTAPARAM,
  UD_CON_TC, UD_CRE_TIPCOB, UD_ADM_PANT_USER, UD_ADM_MIGRA, UD_SUPERVISION,
  UD_ADM_PERFILES, UD_ADM_PANT_PERFIL, UD_Tmp_Cre_CRiesgo_Rep,
  UD_TMP_CRE_CONS_COB, UD_TMP_CRE_CASTIGOJUD, UD_Cre_Rangos_Det,
  UD_TMP_CRE_MORA, UD_TMP_CRE_MORA_ESTA, UD_TMP_CRE_MORA_RESUMEN,
  UD_Cre_Cobranza, UD_CRE_ASESOR, UD_TMP_CRE_LETRA_CAMBIO,
  UD_Soporte_Cta_Interna, UD_Valida_Proceso_Autoriza, UD_TMP_CI_REPMOV,
  UD_FE_Sunat, UD_Cre_Crono, UD_Con_SIRE, UD_CRE_CLASIFICACION,
  UD_CRE_CLASIFICA_PARAM_DIAS, UD_CRE_CLASIFICA_PARAM_PROVNORMAL,
  CRE_CLASIFICA_PARAM_PROVOTROS, UD_CRE_CLASIFICA_CLIENTE, UD_CRE_CLASIFICA,
  UD_CRE_CLASIFICADET, UD_Cre_BN_MOTIVOS, UD_TMP_CRE_CLIENTES,
  UD_Cre_TipCob_Credito, UD_ADM_User_DISPO, UD_TMP_Cre_Cli_consulta,
  UD_TMP_CRE_AUTORIZA_COMITE, UD_TMP_CRE_AUTORIZA_OMISION, UG_Global,
  UD_AUD_AUTORIZACIONES, UD_CD_RESPONSABLES,
  UD_LINEAS_FR_ENTIDAD, UD_BIO_HisReg, UD_WS_Sentinel_2, UD_Con_AD,
  UD_TMP_CRE_CAJA, UD_Cre_Cobradores, UD_Con_Registro_Plantilla,
  UD_Con_Registro_Plantilla_Det, UD_TMP_CRE_COBCOMP, UD_Con_ADUSer,
  UD_Con_DifCambio, UD_TMP_VOUCHER, UD_CodGen_Datos, UD_TMP_CON_ACUENTA,
  UD_Cre_Crono_Det, UD_Ci_Cronograma, UD_Tmp_Plan_Activ_Clientes,
  UD_TMP_REP_SOLICITUD, UD_ADM_BLOQUEO_CRE, UD_ADM_Cargo_Usuarios_Ent,
  UD_TMP_CI_COBRANZA_CTAEXTERNA, UD_TMP_CI_REP_CAPITALIZA, UD_Persona_Foto,
  UD_TMP_BIO_Consulta, UD_Monitoreo, UD_Tmp_Cre_Cartera, UD_TMP_CON_BALANCE,
  UD_TMP_CONAD, UD_TMP_CON_LD;


Function TSM.Update_Server_Version: TJSONValue;
var
  Ls_Clave:String;
  L_Tools:TT_Tools;
  Elemento,L_Objeto:TJSONObject;
  L_SchemaDet,L_Json,L_Datos:TJSONObject;
  Li_Estado:integer;
  L_Resultado:TJSONArray;
  L_DatosArr,L_Schema:TJSONArray;
begin
  try
   L_Schema:=TJSONArray.create();
   L_SchemaDet:=TJSONObject.create();
   L_SchemaDet.AddPair('COLNAME','VERSION');
   L_SchemaDet.AddPair('COLTYPE','string');
   L_SchemaDet.AddPair('COLSIZE',50);
   L_Schema.AddElement(L_SchemaDet);

   L_DatosArr:=TJSONArray.create();
   Elemento:=TJSONObject.create();
   Elemento.AddPair('VERSION',Gs_App_Update);
   L_DatosArr.AddElement(Elemento);



    L_Objeto:=TJSONObject.Create();
    L_Objeto.AddPair('estado','1');
    L_Objeto.AddPair('mensaje','ok');
    L_Objeto.AddPair('schema',L_Schema as TJSONValue);
    L_Objeto.AddPair('datos',L_DatosArr as TJSONValue);
    result:=L_Objeto as TJSONValue;
  except
    on E:Exception do
    begin
       L_Objeto:=TJSONObject.Create();
       L_Objeto.AddPair('estado','0');
       L_Objeto.AddPair('mensaje',e.Message);
       result:=L_Objeto as TJSONValue;
    end;
 end;
end;

Function TSM.Update_BIO_Login(L_Datos:TJSONObject): TJSONValue;
var
  ConDB:TConexion;
  Ls_Sql:String;
  Ls_Orden:String;
  L_DBParam:TJSONObject;
  FQuery:TFDQuery;
  Ls_Mensaje,Ls_Clave:string;
  Ls_ClaveCode,Ls_User_FecExpira,Ls_User_Vigencia,Ls_User_FecActClave:String;
  Li_Estado:integer;
  L_Tools:TT_Tools;
  Li_Dias:integer;
  L_Objeto:TJSONObject;
begin
  Ls_Mensaje:='ok';
  Li_Estado:=1;
  ConDB:=nil;
  try
        ConDB:=TConexion.Create;
        try
          FQuery := TFDQuery.Create(Nil);
          FQuery.Connection := ConDB.Get_Conexion;
          ls_Sql:='select * from usuarios where usr_Codigo='''+L_Datos.GetValue('USUARIO').value+''' ';
          FQuery.SQL.Text := Ls_Sql;
          FQuery.Open();
          if not FQuery.eof then
          begin
              Ls_ClaveCode:=FQuery.FieldByName('USR_CLAVE').AsString;
              Ls_User_FecExpira:=FQuery.FieldByName('USR_EXPIRA').AsString;
              Ls_User_Vigencia:=FQuery.fieldbyname('USR_CLAVEVIGENCIA').asstring  ;
              Ls_User_FecActClave:=FQuery.fieldbyname('USR_ACTCLAVE').asstring  ;
              L_Tools:=TT_Tools.create;
              try
                Ls_Clave:=l_tools.DesEncripta(Ls_ClaveCode);
              finally
                L_Tools.Free;
              end;
              if Ls_Clave<>L_Datos.GetValue('CLAVE').value then
              begin
                Li_Estado:=0;
                Ls_Mensaje:='Clave Incorrecta';
              end;
              if Li_Estado=1 then
              begin
                  if Ls_User_FecExpira<>'' then
                  begin
                    if date>StrToDate(Ls_User_FecExpira) then
                    begin
                        Li_Estado:=0;
                        Ls_Mensaje:='Usuario Expirado';
                    end;
                  end;
                  if Li_Estado=1 then
                  begin
                      Li_Dias:=DaysBetween(date,StrToDate(Ls_User_FecActClave));
                      if Li_Dias> Ls_User_Vigencia.ToInteger  then
                      begin
                        Li_Estado:=0;
                        Ls_Mensaje:='Renovar Clave, tiempo de uso caducado';
                      end
                  end;
              end;
          end else
          begin
            Li_Estado:=0;
            Ls_Mensaje:='Usuario NO registrado';
          end;
          FQuery.close;
        finally
          ConDB.Free;
        end;

       L_Objeto:=TJSONObject.Create();
       L_Objeto.AddPair('estado',Li_Estado.ToString);
       L_Objeto.AddPair('mensaje',Ls_Mensaje);
       result:=L_Objeto as TJSONValue;
  except
    on E:Exception do
    begin
       L_Objeto:=TJSONObject.Create();
       L_Objeto.AddPair('estado','0');
       L_Objeto.AddPair('mensaje',e.Message);
       result:=L_Objeto as TJSONValue;
    end;
 end;
end;

Function TSM.Update_Tools_DesEncripta2(L_Datos:TJSONObject): TJSONValue;
var
  Ls_Clave:String;
  L_Tools:TT_Tools;
  L_Objeto:TJSONObject;
  L_Resultado:TJSONArray;
  Elemento:TJSONObject;
  L_SchemaDet:TJSONObject;
  L_DatosArr,L_Schema:TJSONArray;
  Li_Estado:integer;
begin
  try
    L_Tools:=TT_Tools.create;
    try
      Li_Estado:=l_tools.DesEncripta2(L_datos.GetValue('CLAVE').value,Ls_Clave);
    finally
      L_Tools.Free;
    end;
    if Li_Estado=1 then
    begin
      L_DatosArr:=TJSONArray.create();
      Elemento:=TJSONObject.create();
      Elemento.AddPair('CLAVE',Ls_Clave);
      L_DatosArr.AddElement(Elemento);

      L_Objeto:=TJSONObject.Create();
      L_Objeto.AddPair('estado','1');
      L_Objeto.AddPair('mensaje','ok');
      L_Objeto.AddPair('dato',Ls_Clave);
      result:=L_Objeto as TJSONValue;
    end else
    begin
       L_Objeto:=TJSONObject.Create();
       L_Objeto.AddPair('estado','0');
       L_Objeto.AddPair('mensaje','No pudo decodificar');
       L_Objeto.AddPair('datos','');
       result:=L_Objeto as TJSONValue;
    end;
  except
    on E:Exception do
    begin
       L_Objeto:=TJSONObject.Create();
       L_Objeto.AddPair('estado','0');
       L_Objeto.AddPair('mensaje',e.Message);
       L_Objeto.AddPair('datos','');
       result:=L_Objeto as TJSONValue;
    end;
 end;
end;

Function TSM.Update_Tools_Encripta(L_Datos:TJSONObject): TJSONValue;
var
Ls_Clave:String;
L_Tools:TT_Tools;
L_Objeto:TJSONObject;
L_Resultado:TJSONArray;
Elemento:TJSONObject;
L_SchemaDet:TJSONObject;
L_DatosArr,L_Schema:TJSONArray;
begin
    L_Tools:=TT_Tools.create;
    try
      Ls_Clave:=l_tools.Encripta(L_datos.GetValue('CLAVE').value);
    finally
      L_Tools.Free;
    end;
 //   L_Resultado:=TJSONArray.Create();
 //   Elemento:=TJSONObject.create();
 //   Elemento.AddPair('datos',Ls_Clave);
 //   L_Resultado.AddElement(Elemento);

   L_Schema:=TJSONArray.create();
   L_SchemaDet:=TJSONObject.create();
   L_SchemaDet.AddPair('COLNAME','CLAVE');
   L_SchemaDet.AddPair('COLTYPE','string');
   L_SchemaDet.AddPair('COLSIZE',255);
   L_Schema.AddElement(L_SchemaDet);

   L_DatosArr:=TJSONArray.create();
   Elemento:=TJSONObject.create();
   Elemento.AddPair('CLAVE',Ls_Clave);
   L_DatosArr.AddElement(Elemento);

    L_Objeto:=TJSONObject.Create();
    L_Objeto.AddPair('estado','1');
    L_Objeto.AddPair('mensaje','ok');
    L_Objeto.AddPair('schema',L_Schema as TJSONValue);
    L_Objeto.AddPair('datos',L_DatosArr as TJSONValue);
//    L_Objeto.AddPair('datos',L_Resultado as TJSONValue);
//  except
//  on E:Exception do
//  begin
//     L_Objeto:=TJSONObject.Create();
//     L_Objeto.AddPair('result_code','0');
//     L_Objeto.AddPair('result_message','Error-Clave');
//     L_Objeto.AddPair('datos',ls_Clave);
//  end;
  result:=L_Objeto as TJSONValue;;
end;

Function TSM.Update_Tools_DesEncripta(L_Datos:TJSONObject): TJSONValue;
var
  Ls_Clave:String;
  L_Tools:TT_Tools;
  L_Objeto:TJSONObject;
  L_Resultado:TJSONArray;
  Elemento:TJSONObject;
  L_SchemaDet:TJSONObject;
  L_DatosArr,L_Schema:TJSONArray;
begin
    L_Tools:=TT_Tools.create;
    try
      Ls_Clave:=l_tools.DesEncripta(L_datos.GetValue('CLAVE').value);
    finally
      L_Tools.Free;
    end;
 //   L_Resultado:=TJSONArray.Create();
 //   Elemento:=TJSONObject.create();
 //   Elemento.AddPair('datos',Ls_Clave);
 //   L_Resultado.AddElement(Elemento);

  L_Schema:=TJSONArray.create();
  L_SchemaDet:=TJSONObject.create();
  L_SchemaDet.AddPair('COLNAME','CLAVE');
  L_SchemaDet.AddPair('COLTYPE','string');
  L_SchemaDet.AddPair('COLSIZE',255);
  L_Schema.AddElement(L_SchemaDet);

  L_DatosArr:=TJSONArray.create();
  Elemento:=TJSONObject.create();
  Elemento.AddPair('CLAVE',Ls_Clave);
  L_DatosArr.AddElement(Elemento);

  L_Objeto:=TJSONObject.Create();
  L_Objeto.AddPair('estado','1');
  L_Objeto.AddPair('mensaje','ok');
  L_Objeto.AddPair('schema',L_Schema as TJSONValue);
  L_Objeto.AddPair('datos',L_DatosArr as TJSONValue);

  //    L_Objeto.AddPair('datos',L_Resultado as TJSONValue);
//  except
//  on E:Exception do
//  begin
//     L_Objeto:=TJSONObject.Create();
//     L_Objeto.AddPair('result_code','0');
//     L_Objeto.AddPair('result_message','Error-Clave');
//     L_Objeto.AddPair('datos',ls_Clave);
//  end;
  result:=L_Objeto as TJSONValue;
end;

function TSM.EchoString(Value: string): string;
begin
  Result := Value;
end;

function TSM.ReverseString(Value: string): string;
begin
  Result := System.StrUtils.ReverseString(Value);
end;

Function TSM.F_ValidaToken(Ls_Token:String;var L_Objeto:TJSONObject):integer;
var
  Li_ResultCode:integer;
  Aes: TAESEncryption;
  Ls_Clave:String;

begin
  L_Objeto:=nil;
  Li_ResultCode:=1;
  try
    aes:= TAESEncryption.Create;
    try
      aes.AType:= atCBC;
      aes.KeyLength:= kl256;
      aes.Key:= '000000000000000JOC-REST000000000';
      aes.OutputFormat:=base64;
      Ls_Clave:= aes.Decrypt(Ls_Token);
      if Ls_Clave='10104385252' then
         Li_ResultCode:=1;
    finally
      aes.Free;
    end;
    if Li_ResultCode=0 then
    begin
      L_Objeto:=TJSONObject.Create();
      L_Objeto.AddPair('estado',TJSONNumber.Create(Li_ResultCode));
      L_Objeto.AddPair('mensaje','No esta Autorizado');
    end;
    except
    on E:Exception do
    begin
         Li_ResultCode:=0;
         L_Objeto:=TJSONObject.Create();
         L_Objeto.AddPair('estado',TJSONNumber.Create(Li_ResultCode));
         L_Objeto.AddPair('mensaje','Error-TOKEN');
    end;
  end;
  result:=Li_ResultCode;
end;


Function TSM.Personas_Consulta2(Ls_Token:String;Ls_PerCodigo:String): TJSONValue;
var
  L_Persona:TD_Persona;
  Li_Estado:integer;
  L_Objeto:TJSONObject;
begin
//  Li_Estado:=F_ValidaToken(Ls_Token,L_Objeto);
//  if Li_Estado=1 then
//  begin
//    L_Persona:=TD_Persona.create;
//    try
//      Result:=L_Persona.Personas_Consulta(Ls_Percodigo);
//    finally
//      L_Persona.free;
//    end;
//  end else
//   result:=L_Objeto;
result:=nil;
end;

//Function TSM.Personas_Consulta(Ls_Token:String;Ls_Parametros:String): TJSONValue;
Function TSM.Update_Persona_Consulta(L_Datos:TJSONObject): TJSONValue;
var
  L_Persona:TD_Persona;
begin
    L_Persona:=TD_Persona.create;
    try
      Result:=L_Persona.Persona_Consulta(L_Datos);
    finally
      L_Persona.free;
    end;
end;
Function TSM.Update_Persona_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
var
  L_Persona:TD_Persona;
begin
    L_Persona:=TD_Persona.create;
    try
      Result:=L_Persona.Persona_Registra_Direccion(L_Param);
    finally
      L_Persona.free;
    end;
end;

Function TSM.Update_Personas(L_Datos:TJSONObject): TJSONValue;
var
  L_Persona:TD_Persona;
  Li_Estado:integer;
  L_Objeto:TJSONObject;
  aa:string;
begin
//    aa:=Ls_Datos.ToString;
//  Li_Estado:=F_ValidaToken(Ls_Token,L_Objeto);
//  if Li_Estado=1 then
//  begin
    L_Persona:=TD_Persona.create;
    try
      Result:=L_Persona.Persona_Registra(L_Datos);
    finally
      L_Persona.free;
    end;
//  end else
//   result:=L_Objeto;
//result:=nil;
end;

//LOCALIDADES------------------------------------------------------------------
Function TSM.Update_Localidades_descripciones(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
  L_Objeto:TJSONObject;
begin

//  Li_Estado:=F_ValidaToken(Ls_Token,L_Objeto);
//  if Li_Estado=1 then
//  begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_descripciones(L_Param);
    finally
      L_Local.free;
    end;
//  end else
//   result:=L_Objeto;
end;
Function TSM.Update_Localidades_Consulta_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_Consulta_Codigo(L_Param);
    finally
      L_Local.free;
    end;
end;

Function TSM.Update_Localidades_descripcion_Completa(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_descripcion_Completa(L_Param);
    finally
      L_Local.free;
    end;
end;
Function TSM.Update_Localidades_descripcion_Pais(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_descripcion_Pais(L_Param);
    finally
      L_Local.free;
    end;
end;

Function TSM.Update_Localidades_GET: TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_GET;
    finally
      L_Local.free;
    end;
end;
Function TSM.Update_Localidades_GET_ACtivos: TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_GET_ACtivos;
    finally
      L_Local.free;
    end;
end;
Function TSM.Update_Localidades_Lista_Paises: TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_Lista_Paises;
    finally
      L_Local.free;
    end;
end;
Function TSM.Update_Localidades_GET_Json(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_GET_Json(L_Param);
    finally
      L_Local.free;
    end;
end;
Function TSM.Update_Localidades_Dptos(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_Dptos(L_Param);
    finally
      L_Local.free;
    end;
end;
Function TSM.Update_Localidades_Cbo(L_Param:TJSONObject): TJSONValue;
var
  L_Local:TD_Localidades;
begin
    L_Local:=TD_Localidades.create;
    try
      Result:=L_Local.Localidades_Cbo(L_Param);
    finally
      L_Local.free;
    end;
end;

//FAMILIA CONYUGE --------------------------------------------------------------
Function TSM.Update_Familia_Cyge_Datos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin

//  Li_Estado:=F_ValidaToken(Ls_Token,L_Objeto);
//  if Li_Estado=1 then
//  begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Cyge_Datos(L_Param);
    finally
      L_Clase.free;
    end;
//  end else
//   result:=L_Objeto;
end;
Function TSM.Update_Familia_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Familia_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Familia_GET: TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Familia_Cyge_GetDcto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Cyge_GetDcto(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Familia_GetDcto_Segun_cyge(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_GetDcto_Segun_cyge(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Familia_Hijos_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Hijos_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Familia_Hijos_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Hijos_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Familia_Hijos_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Familia;
  L_Objeto:TJSONObject;
begin
    L_Clase:=TD_Familia.create;
    try
      Result:=L_Clase.Familia_Hijos_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

//PERSONA TRABAJO --------------------------------------------------------------
Function TSM.Update_Persona_Trabajo_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Trabajo;
  L_Objeto:TJSONObject;
begin

//  Li_Estado:=F_ValidaToken(Ls_Token,L_Objeto);
//  if Li_Estado=1 then
//  begin
    L_Clase:=TD_Persona_Trabajo.create;
    try
      Result:=L_Clase.Persona_Trabajo_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
//  end else
//   result:=L_Objeto;
end;

Function TSM.Update_Persona_Trabajo_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Trabajo;
begin

    L_Clase:=TD_Persona_Trabajo.create;
    try
      Result:=L_Clase.Persona_Trabajo_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Trabajo_GET: TJSONValue;
var
  L_Clase:TD_Persona_Trabajo;
begin
    L_Clase:=TD_Persona_Trabajo.create;
    try
      Result:=L_Clase.Persona_Trabajo_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Trabajo_Ref_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Trabajo_Ref;
begin
    L_Clase:=TD_Persona_Trabajo_Ref.create;
    try
      Result:=L_Clase.Persona_Trabajo_Ref_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Trabajo_Ref_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Trabajo_Ref;
begin
    L_Clase:=TD_Persona_Trabajo_Ref.create;
    try
      Result:=L_Clase.Persona_Trabajo_Ref_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Trabajo_Ref_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Trabajo_Ref;
begin
    L_Clase:=TD_Persona_Trabajo_Ref.create;
    try
      Result:=L_Clase.Persona_Trabajo_Ref_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Trabajo_Ref_GET: TJSONValue;
var
  L_Clase:TD_Persona_Trabajo_Ref;
begin
    L_Clase:=TD_Persona_Trabajo_Ref.create;
    try
      Result:=L_Clase.Persona_Trabajo_Ref_GET;
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Persona_Referencias_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Referencias;
begin
    L_Clase:=TD_Persona_Referencias.create;
    try
      Result:=L_Clase.Persona_Referencias_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Referencias_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Referencias;
begin
    L_Clase:=TD_Persona_Referencias.create;
    try
      Result:=L_Clase.Persona_Referencias_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Referencias_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Referencias;
begin
    L_Clase:=TD_Persona_Referencias.create;
    try
      Result:=L_Clase.Persona_Referencias_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Referencias_GET:TJSONValue;
var
  L_Clase:TD_Persona_Referencias;
begin
    L_Clase:=TD_Persona_Referencias.create;
    try
      Result:=L_Clase.Persona_Referencias_GET;
    finally
      L_Clase.free;
    end;
end;



Function TSM.Update_CRE_Clientes_Obtener_Datos_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_Obtener_Datos_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Clientes_Update_Datos_Crediticios(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_Update_Datos_Crediticios(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Clientes_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Clientes_Registra_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_Registra_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Clientes_Get_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_Get_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Clientes_Update_Datos_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_Update_Datos_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Clientes_Get_GenEstado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes;
begin
    L_Clase:=TD_Cre_Clientes.create;
    try
      Result:=L_Clase.CRE_Clientes_Get_GenEstado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Clientes_MotivoEst_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes_MotivoEst;
begin
    L_Clase:=TD_Cre_Clientes_MotivoEst.create;
    try
      Result:=L_Clase.Cre_Clientes_MotivoEst_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Clientes_MotivoEst_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes_MotivoEst;
begin
    L_Clase:=TD_Cre_Clientes_MotivoEst.create;
    try
      Result:=L_Clase.Cre_Clientes_MotivoEst_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Clientes_MotivoEst_GET: TJSONValue;
var
  L_Clase:TD_Cre_Clientes_MotivoEst;
begin
    L_Clase:=TD_Cre_Clientes_MotivoEst.create;
    try
      Result:=L_Clase.Cre_Clientes_MotivoEst_GET;
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Negocio_Referencias_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio_Referencias;
begin
    L_Clase:=TD_Negocio_Referencias.create;
    try
      Result:=L_Clase.Negocio_Referencias_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Referencias_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio_Referencias;
begin
    L_Clase:=TD_Negocio_Referencias.create;
    try
      Result:=L_Clase.Negocio_Referencias_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Referencias_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio_Referencias;
begin
    L_Clase:=TD_Negocio_Referencias.create;
    try
      Result:=L_Clase.Negocio_Referencias_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.update_Negocio_Referencias_GET: TJSONValue;
var
  L_Clase:TD_Negocio_Referencias;
begin
    L_Clase:=TD_Negocio_Referencias.create;
    try
      Result:=L_Clase.Negocio_Referencias_GET;
    finally
      L_Clase.free;
    end;
end;



Function TSM.Update_Persona_Vivienda_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Vivienda;
begin
    L_Clase:=TD_Persona_Vivienda.create;
    try
      Result:=L_Clase.Persona_Vivienda_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Vivienda_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Vivienda;
begin
    L_Clase:=TD_Persona_Vivienda.create;
    try
      Result:=L_Clase.Persona_Vivienda_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Vivienda_GET: TJSONValue;
var
  L_Clase:TD_Persona_Vivienda;
begin
    L_Clase:=TD_Persona_Vivienda.create;
    try
      Result:=L_Clase.Persona_Vivienda_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Clientes_MotivoEst_His_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes_MotivoEst_His;
begin
    L_Clase:=TD_Cre_Clientes_MotivoEst_His.create;
    try
      Result:=L_Clase.Cre_Clientes_MotivoEst_His_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Clientes_MotivoEst_His_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Clientes_MotivoEst_His;
begin
    L_Clase:=TD_Cre_Clientes_MotivoEst_His.create;
    try
      Result:=L_Clase.Cre_Clientes_MotivoEst_His_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Clientes_MotivoEst_His_GET: TJSONValue;
var
  L_Clase:TD_Cre_Clientes_MotivoEst_His;
begin
    L_Clase:=TD_Cre_Clientes_MotivoEst_His.create;
    try
      Result:=L_Clase.Cre_Clientes_MotivoEst_His_GET;
    finally
      L_Clase.free;
    end;
end;



Function TSM.Update_Persona_Cuentas_Bco_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Cuentas_Bco;
begin
    L_Clase:=TD_Persona_Cuentas_Bco.create;
    try
      Result:=L_Clase.Persona_Cuentas_Bco_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Cuentas_Bco_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Cuentas_Bco;
begin
    L_Clase:=TD_Persona_Cuentas_Bco.create;
    try
      Result:=L_Clase.Persona_Cuentas_Bco_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Cuentas_Bco_GET: TJSONValue;
var
  L_Clase:TD_Persona_Cuentas_Bco;
begin
    L_Clase:=TD_Persona_Cuentas_Bco.create;
    try
      Result:=L_Clase.Persona_Cuentas_Bco_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Cuentas_Bco_GET_PerCodigo_BcoDes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Cuentas_Bco;
begin
    L_Clase:=TD_Persona_Cuentas_Bco.create;
    try
      Result:=L_Clase.Persona_Cuentas_Bco_GET_PerCodigo_BcoDes(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_BANCOS_Consulta_Tipo_Cbo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Bancos;
begin
    L_Clase:=TD_Con_Bancos.create;
    try
      Result:=L_Clase.CON_BANCOS_Consulta_Tipo_Cbo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_BANCOS_Consulta_X_Tipo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Bancos;
begin
    L_Clase:=TD_Con_Bancos.create;
    try
      Result:=L_Clase.CON_BANCOS_Consulta_X_Tipo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_BANCOS_GET: TJSONValue;
var
  L_Clase:TD_Con_Bancos;
begin
    L_Clase:=TD_Con_Bancos.create;
    try
      Result:=L_Clase.CON_BANCOS_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CodGen_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CodGen_GET: TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_GetDes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_GetDes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Get202_Basico(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Get202_Basico(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Editables(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Editables(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Get_Tip_Vivienda(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CoDGen;
begin
    L_Clase:=TD_CoDGen.create;
    try
      Result:=L_Clase.CodGen_Get_Tip_Vivienda(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TEMA_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_tema;
begin
    L_Clase:=TD_Plan_tema.create;
    try
      Result:=L_Clase.PLAN_TEMA_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TEMA_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_tema;
begin
    L_Clase:=TD_Plan_tema.create;
    try
      Result:=L_Clase.PLAN_TEMA_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TEMA_GET: TJSONValue;
var
  L_Clase:TD_Plan_tema;
begin
    L_Clase:=TD_Plan_tema.create;
    try
      Result:=L_Clase.PLAN_TEMA_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Actividades_Usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Actividades;
begin
    L_Clase:=TD_Plan_Actividades.create;
    try
      Result:=L_Clase.Plan_Actividades_Usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Actividades_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Actividades;
begin
    L_Clase:=TD_Plan_Actividades.create;
    try
      Result:=L_Clase.Plan_Actividades_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Actividades_GET: TJSONValue;
var
  L_Clase:TD_Plan_Actividades;
begin
    L_Clase:=TD_Plan_Actividades.create;
    try
      Result:=L_Clase.Plan_Actividades_GET;
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_UserAge_Llena_Cbo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_UserAge;
begin
    L_Clase:=TD_UserAge.create;
    try
      Result:=L_Clase.UserAge_Llena_Cbo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_USUARIO_Cbo_Asesores(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Cbo_Asesores(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_USUARIO_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_USUARIO_Actualiza_Clave(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Actualiza_Clave(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_USUARIO_GET: TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_USUARIO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_Registra_DNI(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Registra_DNI(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_GET_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_GET_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_Verifica_BIOlogin(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Verifica_BIOlogin(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_USUARIO_Existe_Admin(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Existe_Admin(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_Get_CambioClave(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Get_CambioClave(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_Get_Clave(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Get_Clave(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_GET_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_GET_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_USUARIO_Lista_ConNombres(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Usuarios;
begin
    L_Clase:=TD_Usuarios.create;
    try
      Result:=L_Clase.USUARIO_Lista_ConNombres(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TipoDocs_Consultar_Cbo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Tipo_Docs;
begin
    L_Clase:=TD_Tipo_Docs.create;
    try
      Result:=L_Clase.TipoDocs_Consultar_Cbo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TipoDocs_GET: TJSONValue;
var
  L_Clase:TD_Tipo_Docs;
begin
    L_Clase:=TD_Tipo_Docs.create;
    try
      Result:=L_Clase.TipoDocs_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CONS_Actividad_Per(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.CONS_Actividad_Per(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Actividades_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Actividades_Obtener_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_Obtener_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Actividades_GET: TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Actividades_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Actividades_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Actividades_GET_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_GET_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Actividades_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Actividades_GET_Nivel(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_GET_Nivel(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Actividades_codsup_existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Actividades;
begin
    L_Clase:=TD_Actividades.create;
    try
      Result:=L_Clase.Actividades_codsup_existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CIIU_Descripcion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CIIU;
begin
    L_Clase:=TD_CIIU.create;
    try
      Result:=L_Clase.CIIU_Descripcion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CIIU_GET: TJSONValue;
var
  L_Clase:TD_CIIU;
begin
    L_Clase:=TD_CIIU.create;
    try
      Result:=L_Clase.CIIU_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Profesiones_Descripcion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Profesiones;
begin
    L_Clase:=TD_Profesiones.create;
    try
      Result:=L_Clase.Profesiones_Descripcion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Profesiones_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Profesiones;
begin
    L_Clase:=TD_Profesiones.create;
    try
      Result:=L_Clase.Profesiones_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Obtener_Basico(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Obtener_Basico(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Obtener_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Registra_Conyuge(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_Conyuge(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_Ubicacion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Foto_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Foto_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Doc_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Doc_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Foto_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Foto_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Obtener_Actividad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Obtener_Actividad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Consulta_Criterio(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_GET: TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_Direccion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Direccion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Consulta_SoloNombres(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Consulta_SoloNombres(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Registra_PreSol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_PreSol(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_Celular(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Celular(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Put_Clave(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Put_Clave(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_Clave(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Clave(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Get_Correo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Correo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Get_DNI(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_DNI(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_Nombres_Separados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Nombres_Separados(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Registra_Nombres(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_Nombres(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Registra_CRiesgo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_CRiesgo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Obtener_CodActividad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Obtener_CodActividad(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_Preferencial(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Preferencial(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Get_info(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_info(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Registra_Nombres_Sexo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_Nombres_Sexo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_BAse_Negativa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_BAse_Negativa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Get_APaterno(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_APaterno(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Valida_Datos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Valida_Datos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Valida_Datos_Lab(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Valida_Datos_Lab(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_bloqueo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_bloqueo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Get_Nro_Hijos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Get_Nro_Hijos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Registra_Local(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona;
begin
    L_Clase:=TD_Persona.create;
    try
      Result:=L_Clase.Persona_Registra_Local(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Obtener_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Registra_Local(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Registra_Local(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Registra_Direccion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Registra_Ubicacion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Obtener_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Obtener_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Obtener_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Obtener_Consulta_Criterio(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Obtener_Tipo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Obtener_Tipo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Principal_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Principal_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Negocio_Get_Basico(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Get_Basico(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Negocio_GET: TJSONValue;
var
  L_Clase:TD_Negocio;
begin
    L_Clase:=TD_Negocio.create;
    try
      Result:=L_Clase.Negocio_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Empresa_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Obtener_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Empresa_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Empresa_Registra_Local(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Registra_Local(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Registra_Direccion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Registra_Direccion(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Registra_Ubicacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Registra_Ubicacion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Empresa_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Consulta_Criterio(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Get_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Get_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Ctas_Bco_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Ctas_Bco_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Empresa_Ctas_Bco_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Empresa;
begin
    L_Clase:=TD_Empresa.create;
    try
      Result:=L_Clase.Empresa_Ctas_Bco_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Cre_Grupos_Obtener_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Obtener_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Grupos_Nombre_Ciclo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Nombre_Ciclo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Grupos_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Grupos_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Grupos_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Grupos_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Grupos_Get_Consulta_Asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Get_Consulta_Asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Grupos_Update_CI(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Update_CI(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Grupos_Get_Int_Transfer(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_Get_Int_Transfer(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.UPdate_Cre_Grupos_GET: TJSONValue;
var
  L_Clase:TD_Cre_Grupos;
begin
    L_Clase:=TD_Cre_Grupos.create;
    try
      Result:=L_Clase.Cre_Grupos_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TRABAJO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TRABAJO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TRABAJO_Update_Reunion_Inicio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Update_Reunion_Inicio(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Update_Reunion_Fin(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Update_Reunion_Fin(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Update_Notas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Update_Notas(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Update_Autoriza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Update_Autoriza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TRABAJO_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Consulta_Criterio(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_TRABAJO_GET_User(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_GET_User(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Full_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Full_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_HoraIni_Ocupada(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_HoraIni_Ocupada(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Consulta_Fecha(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Consulta_Fecha(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Get_Fec_ReuIni(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Get_Fec_ReuIni(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Genera_Vista1(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Genera_Vista1(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_TRABAJO_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Trabajo;
begin
    L_Clase:=TD_PLan_Trabajo.create;
    try
      Result:=L_Clase.PLAN_TRABAJO_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Versiones_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Versiones;
begin
    L_Clase:=TD_ADM_Versiones.create;
    try
      Result:=L_Clase.ADM_Versiones_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Versiones_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Versiones;
begin
    L_Clase:=TD_ADM_Versiones.create;
    try
      Result:=L_Clase.ADM_Versiones_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Map_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Map;
begin
    L_Clase:=TD_ADM_Map.create;
    try
      Result:=L_Clase.ADM_Map_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Map_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Map;
begin
    L_Clase:=TD_ADM_Map.create;
    try
      Result:=L_Clase.ADM_Map_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Map_GET: TJSONValue;
var
  L_Clase:TD_ADM_Map;
begin
    L_Clase:=TD_ADM_Map.create;
    try
      Result:=L_Clase.ADM_Map_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Autoriza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Autoriza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_GET: TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Cargo_Usuarios_Asesores(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Asesores(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Cargo_Usuarios_Ver_Cartera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Ver_Cartera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Cargo_Usuarios_Ver_Toda_Cartera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Ver_Toda_Cartera(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargo_Usuarios_Ver_Cartera_Supervisada(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_Cargo_Usuarios_Ver_Cartera_Supervisada(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGO_USUARIOS_Soy_Asesor_Cartera_Activo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_CARGO_USUARIOS_Soy_Asesor_Cartera_Activo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGO_USUARIOS_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_CARGO_USUARIOS_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGO_USUARIOS_Lista_usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_CARGO_USUARIOS_Lista_usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGO_USUARIOS_Soy_Asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargo_usuarios;
begin
    L_Clase:=TD_ADM_Cargo_usuarios.create;
    try
      Result:=L_Clase.ADM_CARGO_USUARIOS_Soy_Asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Tmp_Geo_Cartera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_GEO_Cartera;
begin
    L_Clase:=TD_TMP_GEO_Cartera.create;
    try
      Result:=L_Clase.Tmp_Geo_Cartera(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Trabajo_Tarea_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Trabajo_Tarea;
begin
    L_Clase:=TD_PLAN_Trabajo_Tarea.create;
    try
      Result:=L_Clase.Plan_Trabajo_Tarea_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Trabajo_Tarea_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Trabajo_Tarea;
begin
    L_Clase:=TD_PLAN_Trabajo_Tarea.create;
    try
      Result:=L_Clase.Plan_Trabajo_Tarea_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Trabajo_Tarea_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Trabajo_Tarea;
begin
    L_Clase:=TD_PLAN_Trabajo_Tarea.create;
    try
      Result:=L_Clase.Plan_Trabajo_Tarea_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Trabajo_Tarea_GET_User(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Trabajo_Tarea;
begin
    L_Clase:=TD_PLAN_Trabajo_Tarea.create;
    try
      Result:=L_Clase.Plan_Trabajo_Tarea_GET_User(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Trabajo_Tarea_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Trabajo_Tarea;
begin
    L_Clase:=TD_PLAN_Trabajo_Tarea.create;
    try
      Result:=L_Clase.Plan_Trabajo_Tarea_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Participa_Per_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Participa_Per;
begin
    L_Clase:=TD_PLAN_Participa_Per.create;
    try
      Result:=L_Clase.Plan_Participa_Per_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Participa_Per_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Participa_Per;
begin
    L_Clase:=TD_PLAN_Participa_Per.create;
    try
      Result:=L_Clase.Plan_Participa_Per_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Participa_Per_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Participa_Per;
begin
    L_Clase:=TD_PLAN_Participa_Per.create;
    try
      Result:=L_Clase.Plan_Participa_Per_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Participa_Per_GET_User(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Participa_Per;
begin
    L_Clase:=TD_PLAN_Participa_Per.create;
    try
      Result:=L_Clase.Plan_Participa_Per_GET_User(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Participa_Per_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Participa_Per;
begin
    L_Clase:=TD_PLAN_Participa_Per.create;
    try
      Result:=L_Clase.Plan_Participa_Per_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Plan_Trabajo_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_PLAN_Trabajo;
begin
    L_Clase:=TD_TMP_PLAN_Trabajo.create;
    try
      Result:=L_Clase.Tmp_Plan_Trabajo_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Plan_Trabajo_Genera_2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_PLAN_Trabajo;
begin
    L_Clase:=TD_TMP_PLAN_Trabajo.create;
    try
      Result:=L_Clase.Tmp_Plan_Trabajo_Genera_2(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Con_RegistroDet_Grupo_Vcmtos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Grupo_Vcmtos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Get_Creditos_Saldo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Get_Creditos_Saldo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Saldo_Capital_Cuotas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Saldo_Capital_Cuotas(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Vcmto_Anterior(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Vcmto_Anterior(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Ultima_FecPago_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Ultima_FecPago_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Voucher_Serie(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Voucher_Serie(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Get_comprobantes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Get_comprobantes(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Con_RegistroDet_Get_comprobantes_cobranza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Get_comprobantes_cobranza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_FecVcmto_Segun_Cuota_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_FecVcmto_Segun_Cuota_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Del_Fila(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Del_Fila(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_Get_comp_comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_Get_comp_comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Con_RegistroDet_FecVcmto_Segun_Cuota_Grupo_2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_RegistroDet_FecVcmto_Segun_Cuota_Grupo_2(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Con_Registro_Existe_IGV(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_COn_RegistroDet;
begin
    L_Clase:=TD_COn_RegistroDet.create;
    try
      Result:=L_Clase.Con_Registro_Existe_IGV(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_Asistencia_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Asistencia;
begin
    L_Clase:=TD_PLAN_Asistencia.create;
    try
      Result:=L_Clase.PLAN_Asistencia_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_Asistencia_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Asistencia;
begin
    L_Clase:=TD_PLAN_Asistencia.create;
    try
      Result:=L_Clase.PLAN_Asistencia_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PLAN_Asistencia_GET_User(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Asistencia;
begin
    L_Clase:=TD_PLAN_Asistencia.create;
    try
      Result:=L_Clase.PLAN_Asistencia_GET_User(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_Asistencia_Reporte(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Asistencia;
begin
    L_Clase:=TD_PLAN_Asistencia.create;
    try
      Result:=L_Clase.PLAN_Asistencia_Reporte(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_Asistencia_Update_BIo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Asistencia;
begin
    L_Clase:=TD_PLAN_Asistencia.create;
    try
      Result:=L_Clase.PLAN_Asistencia_Update_BIo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PLAN_Asistencia_EXISTE(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLAN_Asistencia;
begin
    L_Clase:=TD_PLAN_Asistencia.create;
    try
      Result:=L_Clase.PLAN_Asistencia_EXISTE(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_NEG_MV_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_MV;
begin
    L_Clase:=TD_CRE_EVAL_NEG_MV.create;
    try
      Result:=L_Clase.CRE_EVAL_NEG_MV_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_NEG_MV_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_MV;
begin
    L_Clase:=TD_CRE_EVAL_NEG_MV.create;
    try
      Result:=L_Clase.CRE_EVAL_NEG_MV_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_NEG_MV_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_MV;
begin
    L_Clase:=TD_CRE_EVAL_NEG_MV.create;
    try
      Result:=L_Clase.CRE_EVAL_NEG_MV_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_Ciclo_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Ciclo;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Ciclo.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Ciclo_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_Ciclo_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Ciclo;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Ciclo.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Ciclo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_DF_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_DF;
begin
    L_Clase:=TD_CRE_EVAL_Neg_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_DF_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_DF_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_DF;
begin
    L_Clase:=TD_CRE_EVAL_Neg_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_DF_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_DF_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_DF;
begin
    L_Clase:=TD_CRE_EVAL_Neg_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_DF_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_DF_Saldo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_DF;
begin
    L_Clase:=TD_CRE_EVAL_Neg_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_DF_Saldo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_DF_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_DF;
begin
    L_Clase:=TD_CRE_EVAL_Neg_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_DF_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_MovCom_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_MovCom;
begin
    L_Clase:=TD_CRE_EVAL_Neg_MovCom.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_MovCom_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_MovCom_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_MovCom;
begin
    L_Clase:=TD_CRE_EVAL_Neg_MovCom.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_MovCom_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_MovCom_Consolida(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_MovCom;
begin
    L_Clase:=TD_CRE_EVAL_Neg_MovCom.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_MovCom_Consolida(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_Bal_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Bal_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_Bal_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Bal_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_Bal_Consolida(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Bal_Consolida(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_EGP_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_EGP;
begin
    L_Clase:=TD_CRE_EVAL_Neg_EGP.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_EGP_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_EGP_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_EGP;
begin
    L_Clase:=TD_CRE_EVAL_Neg_EGP.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_EGP_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_EGP_Consolida(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_EGP;
begin
    L_Clase:=TD_CRE_EVAL_Neg_EGP.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_EGP_Consolida(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_Ind_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Ind;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Ind.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Ind_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_Ind_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Neg_Ind;
begin
    L_Clase:=TD_CRE_EVAL_Neg_Ind.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_Ind_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_GF_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_GF;
begin
    L_Clase:=TD_Cre_Eval_GF.create;
    try
      Result:=L_Clase.Cre_Eval_GF_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_GF_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_GF;
begin
    L_Clase:=TD_Cre_Eval_GF.create;
    try
      Result:=L_Clase.Cre_Eval_GF_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_UF_Bal_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_UF_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Emp_UF_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_UF_Bal_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_UF_Bal_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_UF_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Emp_UF_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_UF_Bal_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_UF_DF_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_UF_DF;
begin
    L_Clase:=TD_CRE_EVAL_Emp_UF_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_UF_DF_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Emp_UF_DF_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_UF_DF;
begin
    L_Clase:=TD_CRE_EVAL_Emp_UF_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_UF_DF_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Emp_UF_DF_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_UF_DF;
begin
    L_Clase:=TD_CRE_EVAL_Emp_UF_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_UF_DF_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Emp_UF_DF_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_UF_DF;
begin
    L_Clase:=TD_CRE_EVAL_Emp_UF_DF.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_UF_DF_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_Bal_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Emp_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_Bal_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_Bal_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_Bal;
begin
    L_Clase:=TD_CRE_EVAL_Emp_Bal.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_Bal_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_EGP_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_EGP;
begin
    L_Clase:=TD_CRE_EVAL_Emp_EGP.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_EGP_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_EGP_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_EGP;
begin
    L_Clase:=TD_CRE_EVAL_Emp_EGP.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_EGP_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_IND_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_IND;
begin
    L_Clase:=TD_CRE_EVAL_Emp_IND.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_IND_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_MovCom_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_MovCom;
begin
    L_Clase:=TD_CRE_EVAL_Emp_MovCom.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_MovCom_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Emp_Reco_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Emp_Reco;
begin
    L_Clase:=TD_CRE_EVAL_Emp_REco.create;
    try
      Result:=L_Clase.CRE_EVAL_Emp_Reco_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Registra_MOvil(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Registra_Movil(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_GetNewCodigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_GetNewCodigo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Micro_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Micro_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Nuevo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Nuevo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Consulta_Criterio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Consulta_Criterio(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_Fechas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_Fechas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Existe_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Existe_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_Decision(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_Decision(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_MV(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_MV(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Registra_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Registra_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Consulta_Base(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Consulta_Base(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_Tipo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_Tipo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Persona(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Persona(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Max_Tipo_Cerrado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Max_Tipo_Cerrado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Pendientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Pendientes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_linea_maximo_otorga(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_linea_maximo_otorga(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_update_asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_update_asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_TMP_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_TMP_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_bloqueo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_bloqueo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Get_Moneda(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Get_Moneda(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Evaluacion_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Evaluacion_Registra_Fechas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Evaluacion;
begin
    L_Clase:=TD_CRE_Evaluacion.create;
    try
      Result:=L_Clase.Cre_Evaluacion_Registra_Fechas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_GO_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_GO;
begin
    L_Clase:=TD_CRE_Eval_GO.create;
    try
      Result:=L_Clase.Cre_Eval_GO_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_GO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_GO;
begin
    L_Clase:=TD_CRE_Eval_GO.create;
    try
      Result:=L_Clase.Cre_Eval_GO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Ing_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_Ing;
begin
    L_Clase:=TD_CRE_Eval_Ing.create;
    try
      Result:=L_Clase.Cre_Eval_Ing_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Ing_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_Ing;
begin
    L_Clase:=TD_CRE_Eval_Ing.create;
    try
      Result:=L_Clase.Cre_Eval_Ing_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Ventas_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_Ventas;
begin
    L_Clase:=TD_CRE_Eval_Ventas.create;
    try
      Result:=L_Clase.Cre_Eval_Ventas_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Ventas_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_Ventas;
begin
    L_Clase:=TD_CRE_Eval_Ventas.create;
    try
      Result:=L_Clase.Cre_Eval_Ventas_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_CicloNeg_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_CicloNeg;
begin
    L_Clase:=TD_CRE_Eval_CicloNeg.create;
    try
      Result:=L_Clase.CRE_EVAL_CicloNeg_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_CicloNeg_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_CicloNeg;
begin
    L_Clase:=TD_CRE_Eval_CicloNeg.create;
    try
      Result:=L_Clase.CRE_EVAL_CicloNeg_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_CicloNeg_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Eval_CicloNeg;
begin
    L_Clase:=TD_CRE_Eval_CicloNeg.create;
    try
      Result:=L_Clase.CRE_EVAL_CicloNeg_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Balance_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_Balance;
begin
    L_Clase:=TD_Cre_Eval_Balance.create;
    try
      Result:=L_Clase.Cre_Eval_Balance_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_Balance_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_Balance;
begin
    L_Clase:=TD_Cre_Eval_Balance.create;
    try
      Result:=L_Clase.Cre_Eval_Balance_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Grupo_MaxCiclo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Grupo_MaxCiclo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Clientes_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Clientes_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Consulta_Persona(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Consulta_Persona(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Int_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Int_Desembolso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_Desembolso(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Int_Cronograma(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_Cronograma(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Int_Cronograma_persona_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_Cronograma_persona_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Int_Lista_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_Lista_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Obtener_Parametros(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Obtener_Parametros(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Anula_Giro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Anula_Giro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Anula_Giro_Inicio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Anula_Giro_Inicio(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Mov_Asientos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Mov_Asientos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Anula_Asientos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Anula_Asientos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Clientes_Ahorros(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Clientes_Ahorros(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Clientes_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Clientes_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Int_Consulta_Giros_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_Consulta_Giros_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Grupo_Min_Max_Ciclo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Grupo_Min_Max_Ciclo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Grupo_Sol_Enlace(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Grupo_Sol_Enlace(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_GET_Codigos_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_GET_Codigos_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_GET_GrpCodigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_GET_GrpCodigo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Grupo_Comunal_Enlace(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Grupo_Comunal_Enlace(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Get_Programados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Get_Programados(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_Prestamos_Grupo_Min_Max_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Grupo_Min_Max_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Obtener_Importes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Obtener_Importes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Cliente_SaldoAhorros(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Cliente_SaldoAhorros(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Int_CrediAhorro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Int_CrediAhorro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Update_CodComite(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Update_CodComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Get_Creditos_Segun_Cod_Comite_Full(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Get_Creditos_Segun_Cod_Comite_Full(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Ci_Prestamos_update_CodComite2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.Ci_Prestamos_update_CodComite2(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Ci_Prestamos_update_estado_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.Ci_Prestamos_update_estado_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Ci_Prestamos_Existe_CI(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.Ci_Prestamos_Existe_CI(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_Prestamos_Ciclo_Bco_segun_Grupo_sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_Ciclo_Bco_segun_Grupo_sol(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_PRESTAMOS_INT_Get_Giros_Importes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRESTAMOS_INT;
begin
    L_Clase:=TD_CI_PRESTAMOS_INT.create;
    try
      Result:=L_Clase.CI_PRESTAMOS_INT_Get_Giros_Importes(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CI_Prestamos_EsCtaInterna(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Prestamos;
begin
    L_Clase:=TD_Ci_Prestamos.create;
    try
      Result:=L_Clase.CI_Prestamos_EsCtaInterna(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Ventas_Sem_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_VENTAS_SEM;
begin
    L_Clase:=TD_CRE_EVAL_VENTAS_SEM.create;
    try
      Result:=L_Clase.CRE_EVAL_Ventas_Sem_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Ventas_Sem_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_VENTAS_SEM;
begin
    L_Clase:=TD_CRE_EVAL_VENTAS_SEM.create;
    try
      Result:=L_Clase.CRE_EVAL_Ventas_Sem_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Resumen_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Resumen;
begin
    L_Clase:=TD_CRE_EVAL_Resumen.create;
    try
      Result:=L_Clase.Cre_Eval_Resumen_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Resumen_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Resumen;
begin
    L_Clase:=TD_CRE_EVAL_Resumen.create;
    try
      Result:=L_Clase.Cre_Eval_Resumen_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CTA_INTERNA_Cobranza_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Cobranza_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CTA_INTERNA_Cobranza_Calcula(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Cobranza_Calcula(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CTA_INTERNA_Desembolso_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Desembolso_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Desembolso_Duplicado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Desembolso_Duplicado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Cobranza_Saldo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Cobranza_Saldo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Cobranza_Saldo_Cliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Cobranza_Saldo_Cliente(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Giro_Monto_Maximo_Dispo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Giro_Monto_Maximo_Dispo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Grpsolciclo_enlazado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Grpsolciclo_enlazado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Saldo_Efe_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Saldo_Efe_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_Cobranza_Contabiliza_PagoTotal(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Cobranza_Contabiliza_PagoTotal(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CTA_INTERNA_Cobranza_Recibo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_Cobranza_Recibo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CTA_INTERNA_prueba: TJSONValue;
var
  L_Clase:TD_CTA_INTERNA;
begin
    L_Clase:=TD_CTA_INTERNA.create;
    try
      Result:=L_Clase.CTA_INTERNA_prueba;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_Grupo_MaxCiclo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Grupo_MaxCiclo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Grupo_CLientes_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Grupo_CLientes_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_GET_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_GET_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_Consulta_Clientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Consulta_Clientes(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_NomCliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_NomCliente(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Consulta_Lupa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Consulta_Lupa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Obtener_Dcto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Obtener_Dcto(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Registra_Eval(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Registra_Eval(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_grp_ci_get_Sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_ci_get_Sol(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_Clientes_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Clientes_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_GRP_CI_Registra(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_GRP_CI_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_grp_ci_get_Apro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_ci_get_Apro(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_grp_ci_act_Apro(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_ci_act_Apro(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_Get_Basico(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Get_Basico(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_grp_ci_get_Prog(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_ci_get_Prog(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_grp_ci_act_Prog(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_ci_act_Prog(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_Get_PreCodigo_Eval(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Get_PreCodigo_Eval(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_grp_get_Sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_get_Sol(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_GRP_Registra(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_GRP_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_grp_get_Apro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_get_Apro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_grp_act_Apro(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_act_Apro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_grp_get_moneda(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_grp_get_moneda(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Grupo_CLientes_Ciclo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Grupo_CLientes_Ciclo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_PRESTAMOS_Get_PreCodigo_Solicitud(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Get_PreCodigo_Solicitud(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSm.Update_CRE_PRESTAMOS_Get_Solicitud(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Get_Solicitud(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Grupo_Cta_Interna(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Grupo_Cta_Interna(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Num_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Num_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_AVales_Sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_AVales_Sol(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Programados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Programados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Edit_NroCheque(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Edit_NroCheque(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Get_TipoPre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Get_TipoPre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Prestamos_Get_Lin_Moneda(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Get_Lin_Moneda(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_NomCliente_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_NomCliente_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Max_Fechas_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Max_Fechas_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Saldo_Cartera_Persona(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Saldo_Cartera_Persona(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Get_Codigo_Sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Get_Codigo_Sol(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Save_CodComite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Save_CodComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Update_EstadoComite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Update_EstadoComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Elimina_I_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Elimina_I_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Lista_Clientes_Aprobados_PorComite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Lista_Clientes_Aprobados_PorComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Cuotas_Giro_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Cuotas_Giro_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Prestamos_CodComites_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_CodComites_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Comite_Grupo_lista_clientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Comite_Grupo_lista_clientes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_MaxCodComite_Apro_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_MaxCodComite_Apro_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Anula_Cobranza_Giro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Anula_Cobranza_Giro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Ajustes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Ajustes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Girado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Girado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Datos_reestructuracion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Datos_reestructuracion(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Grupo_CLientes_Pre_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Grupo_CLientes_Pre_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Update_ImpApro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Update_ImpApro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Existe_cliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Existe_cliente(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Existe_credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Existe_credito(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Registrar_Programacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Registrar_Programacion(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Num_Comite_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Num_Comite_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Grp_Act_CodComite(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Grp_Act_CodComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Grp_cuota_giro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Grp_cuota_giro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Grp_Act_Estado_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Grp_Act_Estado_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Get_Importe_Apro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Get_Importe_Apro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Get_Lineas_Importe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Get_Lineas_Importe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Get_interes_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Get_interes_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Full_Cartera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Full_Cartera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Get_estadoeva(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Get_estadoeva(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Registra_Comite_Individual(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Registra_Comite_Individual(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Get_FecPrograma(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Get_FecPrograma(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Verifica_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Verifica_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Asesor_acceso_ind(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Asesor_acceso_ind(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Consulta_Cartera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Consulta_Cartera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Get_Cli_Nombre_grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Get_Cli_Nombre_grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Get_Creditos_Segun_Cod_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Get_Creditos_Segun_Cod_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_update_CodComite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_update_CodComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_update_imp_ind(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_update_imp_ind(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Cerrar_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Cerrar_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Get_Creditos_Segun_Cod_Comite_Full(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Get_Creditos_Segun_Cod_Comite_Full(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_CRE_UPDATE_IMP_COMITE_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_CRE_UPDATE_IMP_COMITE_BCOMUNAL(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_CRE_UPDATE_COMITE_ESTADO_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_CRE_UPDATE_COMITE_ESTADO_BCOMUNAL(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_CRE_UPDATE_COMITE_ESTADO_CERRADO_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_CRE_UPDATE_COMITE_ESTADO_CERRADO_BCOMUNAL(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_COMITE_ESTADO_BCOMUNAL(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_COMITE_ESTADO_BCOMUNAL(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Get_Interes_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Get_Interes_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Simula_Crono_contrato(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.cre_Prestamos_Simula_Crono_contrato(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Get_CodComite_Solicitud(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Get_CodComite_Solicitud(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Comite_Girado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Comite_Girado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Grupo_Sol_Clientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Grupo_Sol_Clientes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Prestamos_Existe_Creditos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Existe_Creditos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Num_Comite_Programado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Num_Comite_Programado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Max_Comite_Girado_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Max_Comite_Girado_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_PRESTAMOS_Grupo_CLientes_Ciclo_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_PRESTAMOS_Grupo_CLientes_Ciclo_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Prestamos_Obtener_Dcto_Tipo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.CRE_Prestamos_Obtener_Dcto_Tipo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_Grupo_Sol_Existe_cliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_Grupo_Sol_Existe_cliente(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Prestamos_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRESTAMOS;
begin
    L_Clase:=TD_CRE_PRESTAMOS.create;
    try
      Result:=L_Clase.Cre_Prestamos_GET(L_Param);
      codesite.send('SMU salio result');
    finally
      L_Clase.free;
      codesite.send('SMU free');
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD;
begin
    L_Clase:=TD_CRE_EVAL_PROD.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD;
begin
    L_Clase:=TD_CRE_EVAL_PROD.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD;
begin
    L_Clase:=TD_CRE_EVAL_PROD.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD;
begin
    L_Clase:=TD_CRE_EVAL_PROD.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Det_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD_DET;
begin
    L_Clase:=TD_CRE_EVAL_PROD_DET.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Det_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Det_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD_DET;
begin
    L_Clase:=TD_CRE_EVAL_PROD_DET.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Det_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Det_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD_DET;
begin
    L_Clase:=TD_CRE_EVAL_PROD_DET.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Det_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Prod_Det_Elimina_Todo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD_DET;
begin
    L_Clase:=TD_CRE_EVAL_PROD_DET.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Det_Elimina_Todo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Prod_Det_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_PROD_DET;
begin
    L_Clase:=TD_CRE_EVAL_PROD_DET.create;
    try
      Result:=L_Clase.CRE_EVAL_Prod_Det_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Unidad_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Unidad;
begin
    L_Clase:=TD_CRE_EVAL_Unidad.create;
    try
      Result:=L_Clase.CRE_EVAL_Unidad_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Unidad_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Unidad;
begin
    L_Clase:=TD_CRE_EVAL_Unidad.create;
    try
      Result:=L_Clase.CRE_EVAL_Unidad_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Unidad_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Unidad;
begin
    L_Clase:=TD_CRE_EVAL_Unidad.create;
    try
      Result:=L_Clase.CRE_EVAL_Unidad_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Unidad_GET: TJSONValue;
var
  L_Clase:TD_CRE_EVAL_Unidad;
begin
    L_Clase:=TD_CRE_EVAL_Unidad.create;
    try
      Result:=L_Clase.CRE_EVAL_Unidad_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Neg_IngVtas_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_INGVTAS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_INGVTAS.create;
    try
      Result:=L_Clase.Cre_Eval_Neg_IngVtas_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_Neg_IngVtas_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_INGVTAS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_INGVTAS.create;
    try
      Result:=L_Clase.Cre_Eval_Neg_IngVtas_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Neg_Datos_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_DATOS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_DATOS.create;
    try
      Result:=L_Clase.Cre_Eval_Neg_Datos_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Neg_Datos_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_DATOS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_DATOS.create;
    try
      Result:=L_Clase.Cre_Eval_Neg_Datos_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_Neg_ITEMS_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_ITEMS_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_ITEMS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_ITEMS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_ITEMS_Consolida(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_ITEMS_Consolida(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_Neg_ITEMS_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_NEG_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_NEG_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_Neg_ITEMS_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_ITEMS_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMS_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_ITEMS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_ITEMS_Consolida(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMS_Consolida(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_ITEMS_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMS_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_ITEMS_GET_Scoring(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMS_GET_Scoring(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_ITEMS_GET_Monto_Linea(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_ITEMS;
begin
    L_Clase:=TD_CRE_EVAL_ITEMS.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMS_GET_Monto_Linea(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_VERIF_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_VERIF;
begin
    L_Clase:=TD_CRE_EVAL_VERIF.create;
    try
      Result:=L_Clase.CRE_EVAL_VERIF_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_VERIF_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_VERIF;
begin
    L_Clase:=TD_CRE_EVAL_VERIF.create;
    try
      Result:=L_Clase.CRE_EVAL_VERIF_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_VERIF_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_VERIF;
begin
    L_Clase:=TD_CRE_EVAL_VERIF.create;
    try
      Result:=L_Clase.CRE_EVAL_VERIF_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_VERIF_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_VERIF;
begin
    L_Clase:=TD_CRE_EVAL_VERIF.create;
    try
      Result:=L_Clase.CRE_EVAL_VERIF_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PANT_x_User_Botones(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PANT;
begin
    L_Clase:=TD_PANT.create;
    try
      Result:=L_Clase.PANT_x_User_Botones(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PANT_x_User_Menu(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PANT;
begin
    L_Clase:=TD_PANT.create;
    try
      Result:=L_Clase.PANT_x_User_Menu(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_PANT_x_Admin(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PANT;
begin
    L_Clase:=TD_PANT.create;
    try
      Result:=L_Clase.PANT_x_Admin(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_PANT_x_User_Menu_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PANT;
begin
    L_Clase:=TD_PANT.create;
    try
      Result:=L_Clase.PANT_x_User_Menu_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Autorizaciones_Habilitado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Autorizaciones;
begin
    L_Clase:=TD_Autorizaciones.create;
    try
      Result:=L_Clase.Autorizaciones_Habilitado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Autorizaciones_GET: TJSONValue;
var
  L_Clase:TD_Autorizaciones;
begin
    L_Clase:=TD_Autorizaciones.create;
    try
      Result:=L_Clase.Autorizaciones_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Autorizaciones_Consulta_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Autorizaciones;
begin
    L_Clase:=TD_Autorizaciones.create;
    try
      Result:=L_Clase.Autorizaciones_Consulta_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Generales_Fec_Sistema_BD: TJSONValue;
var
  L_Clase:TD_Generales;
begin
    L_Clase:=TD_Generales.create;
    try
      Result:=L_Clase.Generales_Fec_Sistema_BD;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Generales_NLS_Languaje(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Generales;
begin
    L_Clase:=TD_Generales.create;
    try
      Result:=L_Clase.Generales_NLS_Languaje(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Entidades_Get_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Entidades;
begin
    L_Clase:=TD_Entidades.create;
    try
      Result:=L_Clase.Entidades_Get_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Entidades_Get_Cbo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Entidades;
begin
    L_Clase:=TD_Entidades.create;
    try
      Result:=L_Clase.Entidades_Get_Cbo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Entidades_Get_Agencias: TJSONValue;
var
  L_Clase:TD_Entidades;
begin
    L_Clase:=TD_Entidades.create;
    try
      Result:=L_Clase.Entidades_Get_Agencias;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Entidades_Get: TJSONValue;
var
  L_Clase:TD_Entidades;
begin
    L_Clase:=TD_Entidades.create;
    try
      Result:=L_Clase.Entidades_Get;
    finally
      L_Clase.free;
    end;
end;

Function TSM.UPdate_Reportes_XLS_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes_XLS;
begin
    L_Clase:=TD_Reportes_XLS.create;
    try
      Result:=L_Clase.Reportes_XLS_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Reportes_XLS_GET: TJSONValue;
var
  L_Clase:TD_Reportes_XLS;
begin
    L_Clase:=TD_Reportes_XLS.create;
    try
      Result:=L_Clase.Reportes_XLS_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Empresa_Docs_GET: TJSONValue;
var
  L_Clase:TD_Empresa_Docs;
begin
    L_Clase:=TD_Empresa_Docs.create;
    try
      Result:=L_Clase.Empresa_Docs_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.UPdate_Persona_Docs_GET: TJSONValue;
var
  L_Clase:TD_Persona_Docs;
begin
    L_Clase:=TD_Persona_Docs.create;
    try
      Result:=L_Clase.Persona_Docs_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Cargos_GET: TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_Cargos_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_CARGOS_x_Area(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_x_Area(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_x_Area_x_Usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_x_Area_x_Usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_x_Area_cbo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_x_Area_cbo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_x_Usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_x_Usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_Usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_Usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGOS_Get_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Cargos;
begin
    L_Clase:=TD_ADM_Cargos.create;
    try
      Result:=L_Clase.ADM_CARGOS_Get_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Autoriza_Cargos_GET: TJSONValue;
var
  L_Clase:TD_ADM_Autoriza_Cargos;
begin
    L_Clase:=TD_ADM_Autoriza_Cargos.create;
    try
      Result:=L_Clase.ADM_Autoriza_Cargos_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Autoriza_Cargos_Verifica(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Autoriza_Cargos;
begin
    L_Clase:=TD_ADM_Autoriza_Cargos.create;
    try
      Result:=L_Clase.ADM_Autoriza_Cargos_Verifica(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Autoriza_User_GET: TJSONValue;
var
  L_Clase:TD_ADM_Autoriza_User;
begin
    L_Clase:=TD_ADM_Autoriza_User.create;
    try
      Result:=L_Clase.ADM_Autoriza_User_GET;
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Valida_Proceso_GET: TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Edit(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_Edit(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Entidades(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_Entidades(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Entidades_Insert(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_Entidades_Insert(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Valida_Proceso_Control(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_Control(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Get_Nivel(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_Get_Nivel(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Autoriza_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso_Autoriza;
begin
    L_Clase:=TD_Valida_Proceso_Autoriza.create;
    try
      Result:=L_Clase.Valida_Proceso_Autoriza_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Autoriza_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso_Autoriza;
begin
    L_Clase:=TD_Valida_Proceso_Autoriza.create;
    try
      Result:=L_Clase.Valida_Proceso_Autoriza_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Autoriza_Existe_Sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso_Autoriza;
begin
    L_Clase:=TD_Valida_Proceso_Autoriza.create;
    try
      Result:=L_Clase.Valida_Proceso_Autoriza_Existe_Sol(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Valida_Proceso_Autoriza_Consulta_Sol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso_Autoriza;
begin
    L_Clase:=TD_Valida_Proceso_Autoriza.create;
    try
      Result:=L_Clase.Valida_Proceso_Autoriza_Consulta_Sol(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Valida_Proceso_Entidades_Delete(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Valida_Proceso;
begin
    L_Clase:=TD_Valida_Proceso.create;
    try
      Result:=L_Clase.Valida_Proceso_Entidades_Delete(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_ADM_Areas_GET: TJSONValue;
var
  L_Clase:TD_ADM_Areas;
begin
    L_Clase:=TD_ADM_Areas.create;
    try
      Result:=L_Clase.ADM_Areas_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_AREAS_Usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Areas;
begin
    L_Clase:=TD_ADM_Areas.create;
    try
      Result:=L_Clase.ADM_AREAS_Usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_AREAS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Areas;
begin
    L_Clase:=TD_ADM_Areas.create;
    try
      Result:=L_Clase.ADM_AREAS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Areas_Lista: TJSONValue;
var
  L_Clase:TD_ADM_Areas;
begin
    L_Clase:=TD_ADM_Areas.create;
    try
      Result:=L_Clase.ADM_Areas_Lista;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Areas_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Areas;
begin
    L_Clase:=TD_ADM_Areas.create;
    try
      Result:=L_Clase.ADM_Areas_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USUARIO_ENT_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USUARIO_ENT_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USUARIO_ENT_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USUARIO_ENT_GET_CBO_NOADMIN(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_GET_CBO_NOADMIN(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USUARIO_ENT_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USUARIO_ENT_Defecto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_Defecto(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USUARIO_ENT_GET_FULL: TJSONValue;
var
  L_Clase:TD_ADM_Usuario_Ent;
begin
    L_Clase:=TD_ADM_Usuario_Ent.create;
    try
      Result:=L_Clase.ADM_USUARIO_ENT_GET_FULL;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_ActCargos_GET: TJSONValue;
var
  L_Clase:TD_Plan_ActCargos;
begin
    L_Clase:=TD_Plan_ActCargos.create;
    try
      Result:=L_Clase.Plan_ActCargos_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_GET: TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_GET_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_GET_Consulta_sin_Moneda(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Consulta_sin_Moneda(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_GET_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_GET_Otorgado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Otorgado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_GET_Consulta_sin_Filtro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Consulta_sin_Filtro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Lineas_Obtener_con_Parametros(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_Lineas_Obtener_con_Parametros(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Lineas_Obtener_Grafico_01(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_Lineas_Obtener_Grafico_01(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_Elimina_Todo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_Elimina_Todo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_GET_Nivel_1(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Nivel_1(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_GET_Nivel_2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Nivel_2(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_GET_Otorgado_Todas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas;
begin
    L_Clase:=TD_Cre_Lineas.create;
    try
      Result:=L_Clase.CRE_LINEAS_GET_Otorgado_Todas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_ITEMDES_GET: TJSONValue;
var
  L_Clase:TD_Cre_Eval_ItemDes;
begin
    L_Clase:=TD_Cre_Eval_ItemDes.create;
    try
      Result:=L_Clase.CRE_EVAL_ITEMDES_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Autoriza_GET_USer(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_PLan_Autoriza;
begin
    L_Clase:=TD_PLan_Autoriza.create;
    try
      Result:=L_Clase.Plan_Autoriza_GET_USer(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_CuotaG_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_CuotaG;
begin
    L_Clase:=TD_Cre_Eval_CuotaG.create;
    try
      Result:=L_Clase.Cre_Eval_CuotaG_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_CuotaG_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_CuotaG;
begin
    L_Clase:=TD_Cre_Eval_CuotaG.create;
    try
      Result:=L_Clase.Cre_Eval_CuotaG_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_CuotaG_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Eval_CuotaG;
begin
    L_Clase:=TD_Cre_Eval_CuotaG.create;
    try
      Result:=L_Clase.Cre_Eval_CuotaG_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_REGISTRODET_Saldo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Saldo_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Saldo_Caja(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo_Caja(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Saldo_Caja2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo_Caja2(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CI_REGISTRODET_Duplicado_Recibo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Duplicado_Recibo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_REGISTRODET_Mov_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Mov_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Caja_Multa_Contabiliza(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Caja_Multa_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_REGISTRODET_Transferido_X_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Transferido_X_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Saldo_Capital(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo_Capital(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_REGISTRODET_Datos_Grupo_Ciclo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Datos_Grupo_Ciclo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Cobranza_CtaExterna(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Cobranza_CtaExterna(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Saldo_Grupo_Ahorros(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo_Grupo_Ahorros(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Existe_capitalizacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Existe_capitalizacion(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Solicitud_Disponible(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Solicitud_Disponible(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Aho_transfer_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Aho_transfer_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_PagoPendiente_Arariwa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_PagoPendiente_Arariwa(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CI_REGISTRODET_Obtener_Saldo_Transfer_AHo_Cliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Obtener_Saldo_Transfer_AHo_Cliente(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Obtener_Deuda_Clientes_Transfer_AHo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Obtener_Deuda_Clientes_Transfer_AHo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Obtener_Deuda_Por_Cliente_Transfer_AHo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Obtener_Deuda_Por_Cliente_Transfer_AHo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Caja_transfer_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Caja_transfer_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Pago_transfer_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Pago_transfer_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Obtener_Deuda_Transfer_caja(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Obtener_Deuda_Transfer_caja(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Obtener_Deuda_Por_Cliente_Transfer_CAJA(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Obtener_Deuda_Por_Cliente_Transfer_CAJA(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Saldo_Efectivo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Saldo_Efectivo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Cuota_cobrada(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Cuota_cobrada(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Cobranza_FecValor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Cobranza_FecValor(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_Liquidez_Disponible(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Liquidez_Disponible(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_REGISTRODET_Obtener_His_Ahorros_cliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Obtener_His_Ahorros_cliente(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_REGISTRODET_Aho_Contabiliza(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_Aho_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_REGISTRODET_EstadoCuenta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_RegistroDet;
begin
    L_Clase:=TD_CI_RegistroDet.create;
    try
      Result:=L_Clase.CI_REGISTRODET_EstadoCuenta(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Reportes_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Reportes_Contratos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Contratos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Reportes_Consulta_Contenido(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Consulta_Contenido(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Reportes_UpdateCont(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_UpdateCont(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Reportes_UpdateParam(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_UpdateParam(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Reportes_Consulta_SINContenido(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Consulta_SINContenido(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Reportes_Get_RepCodigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Get_RepCodigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Reportes_Genera_TMP(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Genera_TMP(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Reportes_GEt_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_GEt_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Reportes_Consultar_Fr3(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Reportes;
begin
    L_Clase:=TD_Reportes.create;
    try
      Result:=L_Clase.Reportes_Consultar_Fr3(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Cre_Reportes_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Reportes;
begin
    L_Clase:=TD_Cre_Reportes.create;
    try
      Result:=L_Clase.Cre_Reportes_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Reportes_Sec(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Reportes;
begin
    L_Clase:=TD_Cre_Reportes.create;
    try
      Result:=L_Clase.Cre_Reportes_Sec(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Reportes_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Reportes;
begin
    L_Clase:=TD_Cre_Reportes.create;
    try
      Result:=L_Clase.Cre_Reportes_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AVISOS_ENT_ObtenerInfo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_AVISOS_ENT;
begin
    L_Clase:=TD_CRE_AVISOS_ENT.create;
    try
      Result:=L_Clase.CRE_AVISOS_ENT_ObtenerInfo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_AVISOS_Consulta_Temas_Pant_Count(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_AVISOS;
begin
    L_Clase:=TD_ADM_AVISOS.create;
    try
      Result:=L_Clase.ADM_AVISOS_Consulta_Temas_Pant_Count(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_AVISOS_Consulta_Temas_Pant(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_AVISOS;
begin
    L_Clase:=TD_ADM_AVISOS.create;
    try
      Result:=L_Clase.ADM_AVISOS_Consulta_Temas_Pant(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_AVISOS_Consulta_BLob(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_AVISOS;
begin
    L_Clase:=TD_ADM_AVISOS.create;
    try
      Result:=L_Clase.ADM_AVISOS_Consulta_BLob(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_AVISOS_Consulta_Temas_Count(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_AVISOS;
begin
    L_Clase:=TD_ADM_AVISOS.create;
    try
      Result:=L_Clase.ADM_AVISOS_Consulta_Temas_Count(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_PREVCMTOS_Consulta_Vcmto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PREVCMTOS;
begin
    L_Clase:=TD_CI_PREVCMTOS.create;
    try
      Result:=L_Clase.CI_PREVCMTOS_Consulta_Vcmto(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Experian_Consulta_Persona(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_EXPERIAN;
begin
    L_Clase:=TD_EXPERIAN.create;
    try
      Result:=L_Clase.Experian_Consulta_Persona(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_G_Clientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_G_Clientes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_NomCliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_NomCliente(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Enlaza_Eval(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Enlaza_Eval(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_Get_CodEval(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_CodEval(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_SolCod_Eval(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_SolCod_Eval(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_Get_Evaluados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Evaluados(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_I_Cliente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_I_Cliente(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Update_DatJson(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Update_DatJson(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_PerCodigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_PerCodigo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_Importes_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Importes_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_Lista_sinevaluar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Lista_sinevaluar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_SolCod_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_SolCod_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_Cuota_minima(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Cuota_minima(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Update_Pasos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Update_Pasos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Max_Avales_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Max_Avales_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_Cuota_Maxima(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Cuota_Maxima(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Update_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Update_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Update_Paso_2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Update_Paso_2(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Aval_de_su_Aval(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Aval_de_su_Aval(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Pendientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Pendientes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Enlaza_Eval_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Enlaza_Eval_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Procesa_COnsulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Procesa_COnsulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Update_Asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Update_Asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_Asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Get_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Get_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Consulta_base1(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Consulta_base1(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Nro_Avalados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Nro_Avalados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Paso_validado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Paso_validado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Grupos_Existe_Aprobados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Grupos_Existe_Aprobados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Solicitud_Grupos_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Grupos_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Solicitud_Update_Paso_1(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Solicitud;
begin
    L_Clase:=TD_Cre_Solicitud.create;
    try
      Result:=L_Clase.Cre_Solicitud_Update_Paso_1(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_FR_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas_FR;
begin
    L_Clase:=TD_Cre_Lineas_FR.create;
    try
      Result:=L_Clase.CRE_LINEAS_FR_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_FR_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas_FR;
begin
    L_Clase:=TD_Cre_Lineas_FR.create;
    try
      Result:=L_Clase.CRE_LINEAS_FR_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_FR_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Lineas_FR;
begin
    L_Clase:=TD_Cre_Lineas_FR.create;
    try
      Result:=L_Clase.CRE_LINEAS_FR_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AUTORIZA_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza;
begin
    L_Clase:=TD_Cre_Autoriza.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AUTORIZA_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza;
begin
    L_Clase:=TD_Cre_Autoriza.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AUTORIZA_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza;
begin
    L_Clase:=TD_Cre_Autoriza.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CRE_AUTORIZA_CARGO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza_Cargo;
begin
    L_Clase:=TD_Cre_Autoriza_Cargo.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_Cargo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AUTORIZA_CARGO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza_Cargo;
begin
    L_Clase:=TD_Cre_Autoriza_Cargo.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_CARGO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AUTORIZA_CARGO_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza_Cargo;
begin
    L_Clase:=TD_Cre_Autoriza_Cargo.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_CARGO_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_AUTORIZA_CARGO_Importe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Autoriza_Cargo;
begin
    L_Clase:=TD_Cre_Autoriza_Cargo.create;
    try
      Result:=L_Clase.CRE_AUTORIZA_CARGO_Importe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_CUSTODIA_Total(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_CUSTODIA;
begin
    L_Clase:=TD_CI_CUSTODIA.create;
    try
      Result:=L_Clase.CI_CUSTODIA_Total(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_CUSTODIA_Movimientos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_CUSTODIA;
begin
    L_Clase:=TD_CI_CUSTODIA.create;
    try
      Result:=L_Clase.CI_CUSTODIA_Movimientos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_CUSTODIA_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_CUSTODIA;
begin
    L_Clase:=TD_CI_CUSTODIA.create;
    try
      Result:=L_Clase.CI_CUSTODIA_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_CUSTODIA_Movimientos_Rep(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_CUSTODIA;
begin
    L_Clase:=TD_CI_CUSTODIA.create;
    try
      Result:=L_Clase.CI_CUSTODIA_Movimientos_Rep(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_TIPOMOV_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_TIPOMOV;
begin
    L_Clase:=TD_CI_TIPOMOV.create;
    try
      Result:=L_Clase.CI_TIPOMOV_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_TIPOMOV_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_TIPOMOV;
begin
    L_Clase:=TD_CI_TIPOMOV.create;
    try
      Result:=L_Clase.CI_TIPOMOV_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_TIPOMOV_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_TIPOMOV;
begin
    L_Clase:=TD_CI_TIPOMOV.create;
    try
      Result:=L_Clase.CI_TIPOMOV_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_TIPOMOV_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_TIPOMOV;
begin
    L_Clase:=TD_CI_TIPOMOV.create;
    try
      Result:=L_Clase.CI_TIPOMOV_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_TIPOMOV_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_TIPOMOV;
begin
    L_Clase:=TD_CI_TIPOMOV.create;
    try
      Result:=L_Clase.CI_TIPOMOV_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_CONTPAGOS_CUOTA_RESUMEN_Procesar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_CONTPAGOS_CUOTA_RESUMEN;
begin
    L_Clase:=TD_TMP_CI_CONTPAGOS_CUOTA_RESUMEN.create;
    try
      Result:=L_Clase.TMP_CI_CONTPAGOS_CUOTA_RESUMEN_Procesar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CI_CONTPAGOS_CUOTA_Procesar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_CONTPAGOS_CUOTA;
begin
    L_Clase:=TD_TMP_CI_CONTPAGOS_CUOTA.create;
    try
      Result:=L_Clase.TMP_CI_CONTPAGOS_CUOTA_Procesar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_GENRESUMEN_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_GENRESUMEN;
begin
    L_Clase:=TD_TMP_CI_GENRESUMEN.create;
    try
      Result:=L_Clase.TMP_CI_GENRESUMEN_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_CUADROAHO_RESUMEN_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_CUADROAHO_RESUMEN;
begin
    L_Clase:=TD_TMP_CI_CUADROAHO_RESUMEN.create;
    try
      Result:=L_Clase.TMP_CI_CUADROAHO_RESUMEN_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_CUADROAHO_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_CUADROAHO;
begin
    L_Clase:=TD_TMP_CI_CUADROAHO.create;
    try
      Result:=L_Clase.TMP_CI_CUADROAHO_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_INFORME_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_INFORME;
begin
    L_Clase:=TD_CRE_EVAL_INFORME.create;
    try
      Result:=L_Clase.CRE_EVAL_INFORME_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_INFORME_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_INFORME;
begin
    L_Clase:=TD_CRE_EVAL_INFORME.create;
    try
      Result:=L_Clase.CRE_EVAL_INFORME_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_EVAL_INFORME_COnsulta_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_INFORME;
begin
    L_Clase:=TD_CRE_EVAL_INFORME.create;
    try
      Result:=L_Clase.CRE_EVAL_INFORME_COnsulta_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Tasacion_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASACION;
begin
    L_Clase:=TD_CRE_EVAL_TASACION.create;
    try
      Result:=L_Clase.Cre_Eval_Tasacion_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Tasacion_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASACION;
begin
    L_Clase:=TD_CRE_EVAL_TASACION.create;
    try
      Result:=L_Clase.Cre_Eval_Tasacion_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Tasa_Const_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASA_CONST;
begin
    L_Clase:=TD_CRE_EVAL_TASA_CONST.create;
    try
      Result:=L_Clase.Cre_Eval_Tasa_Const_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_Tasa_Const_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASA_CONST;
begin
    L_Clase:=TD_CRE_EVAL_TASA_CONST.create;
    try
      Result:=L_Clase.Cre_Eval_Tasa_Const_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_Tasa_Const_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASA_CONST;
begin
    L_Clase:=TD_CRE_EVAL_TASA_CONST.create;
    try
      Result:=L_Clase.Cre_Eval_Tasa_Const_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_Tasa_Const_Reporte(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASA_CONST;
begin
    L_Clase:=TD_CRE_EVAL_TASA_CONST.create;
    try
      Result:=L_Clase.Cre_Eval_Tasa_Const_Reporte(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Cre_Eval_TasaDet_Consultar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASADET;
begin
    L_Clase:=TD_CRE_EVAL_TASADET.create;
    try
      Result:=L_Clase.Cre_Eval_TasaDet_Consultar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_TasaDet_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASADET;
begin
    L_Clase:=TD_CRE_EVAL_TASADET.create;
    try
      Result:=L_Clase.Cre_Eval_TasaDet_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_TasaDet_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASADET;
begin
    L_Clase:=TD_CRE_EVAL_TASADET.create;
    try
      Result:=L_Clase.Cre_Eval_TasaDet_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_TasaDet_Reporte(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_TASADET;
begin
    L_Clase:=TD_CRE_EVAL_TASADET.create;
    try
      Result:=L_Clase.Cre_Eval_TasaDet_Reporte(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Vehiculo_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_VEHICULO;
begin
    L_Clase:=TD_CRE_EVAL_DJ_VEHICULO.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Vehiculo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Vehiculo_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_VEHICULO;
begin
    L_Clase:=TD_CRE_EVAL_DJ_VEHICULO.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Vehiculo_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Vehiculo_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_VEHICULO;
begin
    L_Clase:=TD_CRE_EVAL_DJ_VEHICULO.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Vehiculo_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Locales_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_LOCALES;
begin
    L_Clase:=TD_CRE_EVAL_DJ_LOCALES.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Locales_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Locales_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_LOCALES;
begin
    L_Clase:=TD_CRE_EVAL_DJ_LOCALES.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Locales_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Locales_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_LOCALES;
begin
    L_Clase:=TD_CRE_EVAL_DJ_LOCALES.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Locales_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Maquina_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_MAQUINA;
begin
    L_Clase:=TD_CRE_EVAL_DJ_MAQUINA.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Maquina_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Maquina_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_MAQUINA;
begin
    L_Clase:=TD_CRE_EVAL_DJ_MAQUINA.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Maquina_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Eval_DJ_Maquina_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_MAQUINA;
begin
    L_Clase:=TD_CRE_EVAL_DJ_MAQUINA.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Maquina_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Semov_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_SEMOV;
begin
    L_Clase:=TD_CRE_EVAL_DJ_SEMOV.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Semov_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Semov_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_SEMOV;
begin
    L_Clase:=TD_CRE_EVAL_DJ_SEMOV.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Semov_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Semov_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_SEMOV;
begin
    L_Clase:=TD_CRE_EVAL_DJ_SEMOV.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Semov_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Artefacto_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_ARTEFACTO;
begin
    L_Clase:=TD_CRE_EVAL_DJ_ARTEFACTO.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Artefacto_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Artefacto_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_ARTEFACTO;
begin
    L_Clase:=TD_CRE_EVAL_DJ_ARTEFACTO.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Artefacto_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Eval_DJ_Artefacto_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_DJ_ARTEFACTO;
begin
    L_Clase:=TD_CRE_EVAL_DJ_ARTEFACTO.create;
    try
      Result:=L_Clase.Cre_Eval_DJ_Artefacto_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Avales_GET_Lista_Conyuge(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_AVALES;
begin
    L_Clase:=TD_CRE_AVALES.create;
    try
      Result:=L_Clase.Cre_Avales_GET_Lista_Conyuge(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Avales_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_AVALES;
begin
    L_Clase:=TD_CRE_AVALES.create;
    try
      Result:=L_Clase.Cre_Avales_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Avales_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_AVALES;
begin
    L_Clase:=TD_CRE_AVALES.create;
    try
      Result:=L_Clase.Cre_Avales_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Avales_GET_x_NroDoc(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_AVALES;
begin
    L_Clase:=TD_CRE_AVALES.create;
    try
      Result:=L_Clase.Cre_Avales_GET_x_NroDoc(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_BN_Consulta_Activos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN;
begin
    L_Clase:=TD_CRE_BN.create;
    try
      Result:=L_Clase.Cre_BN_Consulta_Activos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_BN_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN;
begin
    L_Clase:=TD_CRE_BN.create;
    try
      Result:=L_Clase.Cre_BN_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_BN_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN;
begin
    L_Clase:=TD_CRE_BN.create;
    try
      Result:=L_Clase.Cre_BN_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_BN_Get_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN;
begin
    L_Clase:=TD_CRE_BN.create;
    try
      Result:=L_Clase.Cre_BN_Get_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_BN_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN;
begin
    L_Clase:=TD_CRE_BN.create;
    try
      Result:=L_Clase.Cre_BN_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_DISTRIBUCION_Procesar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_DISTRIBUCION;
begin
    L_Clase:=TD_TMP_CI_DISTRIBUCION.create;
    try
      Result:=L_Clase.TMP_CI_DISTRIBUCION_Procesar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_DISTRIBUCION_AHORROS_Procesar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_DISTRIBUCION_AHORROS;
begin
    L_Clase:=TD_TMP_CI_DISTRIBUCION_AHORROS.create;
    try
      Result:=L_Clase.TMP_CI_DISTRIBUCION_AHORROS_Procesar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_CAPITALIZA_Max_Comprobante(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_CAPITALIZA;
begin
    L_Clase:=TD_CI_CAPITALIZA.create;
    try
      Result:=L_Clase.CI_CAPITALIZA_Max_Comprobante(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_CAPITALIZA_Contabiliza(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_CI_CAPITALIZA;
begin
    L_Clase:=TD_CI_CAPITALIZA.create;
    try
      Result:=L_Clase.CI_CAPITALIZA_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CONSULTA_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONSULTA;
begin
    L_Clase:=TD_TMP_CRE_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CRE_CONSULTA_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_CONSULTA_GRupo_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONSULTA;
begin
    L_Clase:=TD_TMP_CRE_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CRE_CONSULTA_GRupo_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_CONSULTA_Creditos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONSULTA;
begin
    L_Clase:=TD_TMP_CRE_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CRE_CONSULTA_Creditos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Roles_usuario_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_ROLES_USUARIO;
begin
    L_Clase:=TD_ADM_ROLES_USUARIO.create;
    try
      Result:=L_Clase.ADM_Roles_usuario_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Roles_usuario_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_ROLES_USUARIO;
begin
    L_Clase:=TD_ADM_ROLES_USUARIO.create;
    try
      Result:=L_Clase.ADM_Roles_usuario_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_FLUJO_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_FLUJO;
begin
    L_Clase:=TD_CRE_EVAL_FLUJO.create;
    try
      Result:=L_Clase.CRE_EVAL_FLUJO_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_FLUJO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_FLUJO;
begin
    L_Clase:=TD_CRE_EVAL_FLUJO.create;
    try
      Result:=L_Clase.CRE_EVAL_FLUJO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_EVAL_FLUJO_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_EVAL_FLUJO;
begin
    L_Clase:=TD_CRE_EVAL_FLUJO.create;
    try
      Result:=L_Clase.CRE_EVAL_FLUJO_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_Doc_Tipo_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_Doc_Tipo_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_Doc_Tipo_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_Doc_Tipo_GET2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_GET2(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_Doc_Tipo_Consulta_Activos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_Consulta_Activos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_Doc_Tipo_Consulta_Foto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_Consulta_Foto(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_Doc_Tipo_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_Doc_Tipo_Get_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC_TIPO;
begin
    L_Clase:=TD_CD_DOC_TIPO.create;
    try
      Result:=L_Clase.CD_Doc_Tipo_Get_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PERSONAS_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PERSONAS;
begin
    L_Clase:=TD_CD_PERSONAS.create;
    try
      Result:=L_Clase.CD_PERSONAS_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PERSONAS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PERSONAS;
begin
    L_Clase:=TD_CD_PERSONAS.create;
    try
      Result:=L_Clase.CD_PERSONAS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PERSONAS_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PERSONAS;
begin
    L_Clase:=TD_CD_PERSONAS.create;
    try
      Result:=L_Clase.CD_PERSONAS_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_PERSONAS_Get_DOC(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PERSONAS;
begin
    L_Clase:=TD_CD_PERSONAS.create;
    try
      Result:=L_Clase.CD_PERSONAS_Get_DOC(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PERSONAS_Edit_Info(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PERSONAS;
begin
    L_Clase:=TD_CD_PERSONAS.create;
    try
      Result:=L_Clase.CD_PERSONAS_Edit_Info(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_PERSONAS_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PERSONAS;
begin
    L_Clase:=TD_CD_PERSONAS.create;
    try
      Result:=L_Clase.CD_PERSONAS_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_GRUPO_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_GRUPO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_GRUPO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_GRUPO_Get_DOC(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_Get_DOC(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_GRUPO_Edit_Info(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_Edit_Info(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_GRUPO_Get_DOC_Anteriores(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_Get_DOC_Anteriores(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_GRUPO_update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_GRUPO_COnsulta2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_GRUPO;
begin
    L_Clase:=TD_CD_GRUPO.create;
    try
      Result:=L_Clase.CD_GRUPO_COnsulta2(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESTAMO_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESTAMO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESTAMO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESTAMO_Get_DOC(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Get_DOC(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_PRESTAMO_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESTAMO_Get_DOC_Anteriores(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Get_DOC_Anteriores(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_PRESTAMO_Edit_Bloqueo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Edit_Bloqueo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_PRESTAMO_consulta_revisar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_consulta_revisar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESTAMO_Edit_Info(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESTAMO;
begin
    L_Clase:=TD_CD_PRESTAMO.create;
    try
      Result:=L_Clase.CD_PRESTAMO_Edit_Info(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_MATRIZ_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_MATRIZ;
begin
    L_Clase:=TD_CD_MATRIZ.create;
    try
      Result:=L_Clase.CD_MATRIZ_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_MATRIZ_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_MATRIZ;
begin
    L_Clase:=TD_CD_MATRIZ.create;
    try
      Result:=L_Clase.CD_MATRIZ_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_MATRIZ_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_MATRIZ;
begin
    L_Clase:=TD_CD_MATRIZ.create;
    try
      Result:=L_Clase.CD_MATRIZ_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_MATRIZ_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_MATRIZ;
begin
    L_Clase:=TD_CD_MATRIZ.create;
    try
      Result:=L_Clase.CD_MATRIZ_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_DOCREQ_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOCREQ;
begin
    L_Clase:=TD_CD_DOCREQ.create;
    try
      Result:=L_Clase.CD_DOCREQ_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_DOCREQ_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOCREQ;
begin
    L_Clase:=TD_CD_DOCREQ.create;
    try
      Result:=L_Clase.CD_DOCREQ_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_DOCREQ_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOCREQ;
begin
    L_Clase:=TD_CD_DOCREQ.create;
    try
      Result:=L_Clase.CD_DOCREQ_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_DOCREQ_Consulta_Des(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOCREQ;
begin
    L_Clase:=TD_CD_DOCREQ.create;
    try
      Result:=L_Clase.CD_DOCREQ_Consulta_Des(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_DOCREQ_LIsta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOCREQ;
begin
    L_Clase:=TD_CD_DOCREQ.create;
    try
      Result:=L_Clase.CD_DOCREQ_LIsta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_DOCREQ_LIsta_Sel(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOCREQ;
begin
    L_Clase:=TD_CD_DOCREQ.create;
    try
      Result:=L_Clase.CD_DOCREQ_LIsta_Sel(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_CARGORESP_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_CARGORESP;
begin
    L_Clase:=TD_CD_CARGORESP.create;
    try
      Result:=L_Clase.CD_CARGORESP_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_CARGORESP_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_CARGORESP;
begin
    L_Clase:=TD_CD_CARGORESP.create;
    try
      Result:=L_Clase.CD_CARGORESP_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_CARGORESP_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_CARGORESP;
begin
    L_Clase:=TD_CD_CARGORESP.create;
    try
      Result:=L_Clase.CD_CARGORESP_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CD_CONSULTA_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CD_CONSULTA;
begin
    L_Clase:=TD_TMP_CD_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CD_CONSULTA_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CD_CONSULTA_Consulta_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CD_CONSULTA;
begin
    L_Clase:=TD_TMP_CD_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CD_CONSULTA_Consulta_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CD_CONSULTA_Consulta_Persona(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CD_CONSULTA;
begin
    L_Clase:=TD_TMP_CD_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CD_CONSULTA_Consulta_Persona(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CD_CONSULTA_Consulta_General(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CD_CONSULTA;
begin
    L_Clase:=TD_TMP_CD_CONSULTA.create;
    try
      Result:=L_Clase.TMP_CD_CONSULTA_Consulta_General(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_AUD_PANT_USO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_PANT_USO;
begin
    L_Clase:=TD_AUD_PANT_USO.create;
    try
      Result:=L_Clase.AUD_PANT_USO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_AUD_PANT_USO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_PANT_USO;
begin
    L_Clase:=TD_AUD_PANT_USO.create;
    try
      Result:=L_Clase.AUD_PANT_USO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Param_Obtener_IndGrupo (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Obtener_IndGrupo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Param_Get_IndRango (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Get_IndRango(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Param_Registra (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Param_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Param_Get_Contrato(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Get_Contrato(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Param_Get_Garantia(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Get_Garantia(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_PARAM_DET_Entidad_Obtener (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM_DET;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM_DET.create;
    try
      Result:=L_Clase.CRE_LINEAS_PARAM_DET_Entidad_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Param_Det_Insert(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM_DET;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM_DET.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Det_Insert(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Param_Det_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM_DET;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM_DET.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Det_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Param_Det_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM_DET;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM_DET.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Det_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Param_Det_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_PARAM_DET;
begin
    L_Clase:=TD_CRE_LINEAS_PARAM_DET.create;
    try
      Result:=L_Clase.Cre_Lineas_Param_Det_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_INT_GET_Datos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT;
begin
    L_Clase:=TD_CRE_LINEAS_INT.create;
    try
      Result:=L_Clase.CRE_LINEAS_INT_GET_Datos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Int_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT;
begin
    L_Clase:=TD_CRE_LINEAS_INT.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Int_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT;
begin
    L_Clase:=TD_CRE_LINEAS_INT.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Int_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT;
begin
    L_Clase:=TD_CRE_LINEAS_INT.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Int_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT;
begin
    L_Clase:=TD_CRE_LINEAS_INT.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Eliminar_Todo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Int_Cbo_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT;
begin
    L_Clase:=TD_CRE_LINEAS_INT.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Cbo_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_INTMORA_GET_Datos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INTMORA;
begin
    L_Clase:=TD_CRE_LINEAS_INTMORA.create;
    try
      Result:=L_Clase.CRE_LINEAS_INTMORA_GET_Datos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_IntMora_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INTMORA;
begin
    L_Clase:=TD_CRE_LINEAS_INTMORA.create;
    try
      Result:=L_Clase.Cre_Lineas_IntMora_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_IntMora_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INTMORA;
begin
    L_Clase:=TD_CRE_LINEAS_INTMORA.create;
    try
      Result:=L_Clase.Cre_Lineas_IntMora_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_IntMora_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INTMORA;
begin
    L_Clase:=TD_CRE_LINEAS_INTMORA.create;
    try
      Result:=L_Clase.Cre_Lineas_IntMora_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_IntMora_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INTMORA;
begin
    L_Clase:=TD_CRE_LINEAS_INTMORA.create;
    try
      Result:=L_Clase.Cre_Lineas_IntMora_Eliminar_Todo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_IntMora_Cbo_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INTMORA;
begin
    L_Clase:=TD_CRE_LINEAS_INTMORA.create;
    try
      Result:=L_Clase.Cre_Lineas_IntMora_Cbo_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESOLICITUD_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESOLICITUD;
begin
    L_Clase:=TD_CD_PRESOLICITUD.create;
    try
      Result:=L_Clase.CD_PRESOLICITUD_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESOLICITUD_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESOLICITUD;
begin
    L_Clase:=TD_CD_PRESOLICITUD.create;
    try
      Result:=L_Clase.CD_PRESOLICITUD_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESOLICITUD_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESOLICITUD;
begin
    L_Clase:=TD_CD_PRESOLICITUD.create;
    try
      Result:=L_Clase.CD_PRESOLICITUD_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESOLICITUD_Get_DOC(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESOLICITUD;
begin
    L_Clase:=TD_CD_PRESOLICITUD.create;
    try
      Result:=L_Clase.CD_PRESOLICITUD_Get_DOC(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_PRESOLICITUD_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_PRESOLICITUD;
begin
    L_Clase:=TD_CD_PRESOLICITUD.create;
    try
      Result:=L_Clase.CD_PRESOLICITUD_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_ASIENTOS_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_ASIENTOS;
begin
    L_Clase:=TD_CI_ASIENTOS.create;
    try
      Result:=L_Clase.CI_ASIENTOS_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_COBRANZA_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_COBRANZA;
begin
    L_Clase:=TD_CI_COBRANZA.create;
    try
      Result:=L_Clase.CI_COBRANZA_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_PRESTAMOS_INT_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRESTAMOS_INT;
begin
    L_Clase:=TD_CI_PRESTAMOS_INT.create;
    try
      Result:=L_Clase.CI_PRESTAMOS_INT_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_PRESTAMOS_INT_Get_Persona_Importes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRESTAMOS_INT;
begin
    L_Clase:=TD_CI_PRESTAMOS_INT.create;
    try
      Result:=L_Clase.CI_PRESTAMOS_INT_Get_Persona_Importes(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_PRESTAMOS_INT_Get_Persona(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRESTAMOS_INT;
begin
    L_Clase:=TD_CI_PRESTAMOS_INT.create;
    try
      Result:=L_Clase.CI_PRESTAMOS_INT_Get_Persona(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CI_PRE_CRONOGRAMA_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRE_CRONOGRAMA;
begin
    L_Clase:=TD_CI_PRE_CRONOGRAMA.create;
    try
      Result:=L_Clase.CI_PRE_CRONOGRAMA_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CI_PRE_CRONOGRAMA_GET_FecVcmto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRE_CRONOGRAMA;
begin
    L_Clase:=TD_CI_PRE_CRONOGRAMA.create;
    try
      Result:=L_Clase.CI_PRE_CRONOGRAMA_GET_FecVcmto(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSm.Update_CI_PRE_CRONOGRAMA_GET_AhoVol_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CI_PRE_CRONOGRAMA;
begin
    L_Clase:=TD_CI_PRE_CRONOGRAMA.create;
    try
      Result:=L_Clase.CI_PRE_CRONOGRAMA_GET_AhoVol_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Pant_Lista_3Niveles: TJSONValue;
var
  L_Clase:TD_ADM_PANT;
begin
    L_Clase:=TD_ADM_PANT.create;
    try
      Result:=L_Clase.ADM_Pant_Lista_3Niveles;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Pant_Lista_3Niveles_Tipo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT;
begin
    L_Clase:=TD_ADM_PANT.create;
    try
      Result:=L_Clase.ADM_Pant_Lista_3Niveles_Tipo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Pant_Lista_3Niveles_Menu(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT;
begin
    L_Clase:=TD_ADM_PANT.create;
    try
      Result:=L_Clase.ADM_Pant_Lista_3Niveles_Menu(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Pant_Get: TJSONValue;
var
  L_Clase:TD_ADM_PANT;
begin
    L_Clase:=TD_ADM_PANT.create;
    try
      Result:=L_Clase.ADM_Pant_Get;
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Pant_ParamCon_Lista: TJSONValue;
var
  L_Clase:TD_ADM_PANT;
begin
    L_Clase:=TD_ADM_PANT.create;
    try
      Result:=L_Clase.ADM_Pant_ParamCon_Lista;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_PrnUser_Lista_Impresoras(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRNUSER;
begin
    L_Clase:=TD_CRE_PRNUSER.create;
    try
      Result:=L_Clase.Cre_PrnUser_Lista_Impresoras(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_PrnUser_TipoImpresora(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PRNUSER;
begin
    L_Clase:=TD_CRE_PRNUSER.create;
    try
      Result:=L_Clase.Cre_PrnUser_TipoImpresora(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CREDITOS_Pagos_Posterior(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS;
begin
    L_Clase:=TD_CRE_CREDITOS.create;
    try
      Result:=L_Clase.CRE_CREDITOS_Pagos_Posterior(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CREDITOS_Cobranza_Calcula(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS;
begin
    L_Clase:=TD_CRE_CREDITOS.create;
    try
      Result:=L_Clase.CRE_CREDITOS_Cobranza_Calcula(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CREDITOS_DIASMORA_Promedio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS;
begin
    L_Clase:=TD_CRE_CREDITOS.create;
    try
      Result:=L_Clase.CRE_CREDITOS_DIASMORA_Promedio(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CREDITOS_Reestructurados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS;
begin
    L_Clase:=TD_CRE_CREDITOS.create;
    try
      Result:=L_Clase.CRE_CREDITOS_Reestructurados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CREDITOS_Reestructuracion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS;
begin
    L_Clase:=TD_CRE_CREDITOS.create;
    try
      Result:=L_Clase.CRE_CREDITOS_Reestructuracion(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CREDITOS_Comite_Anula_Importe_Cero(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS;
begin
    L_Clase:=TD_CRE_CREDITOS.create;
    try
      Result:=L_Clase.CRE_CREDITOS_Comite_Anula_Importe_Cero(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Bloqueo_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BLOQUEO;
begin
    L_Clase:=TD_CRE_BLOQUEO.create;
    try
      Result:=L_Clase.Cre_Bloqueo_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Bloqueo_Desbloqueo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BLOQUEO;
begin
    L_Clase:=TD_CRE_BLOQUEO.create;
    try
      Result:=L_Clase.Cre_Bloqueo_Desbloqueo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Bloqueo_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BLOQUEO;
begin
    L_Clase:=TD_CRE_BLOQUEO.create;
    try
      Result:=L_Clase.Cre_Bloqueo_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_Cobranza_ExisteIGV(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_COBRANZA;
begin
    L_Clase:=TD_TMP_CRE_COBRANZA.create;
    try
      Result:=L_Clase.Tmp_Cre_Cobranza_ExisteIGV(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Creditos_CobConta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS_COBCONTA;
begin
    L_Clase:=TD_CRE_CREDITOS_COBCONTA.create;
    try
      Result:=L_Clase.Cre_Creditos_CobConta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Creditos_Recibo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS_COBCONTA;
begin
    L_Clase:=TD_CRE_CREDITOS_COBCONTA.create;
    try
      Result:=L_Clase.Cre_Creditos_Recibo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Creditos_Recibo_Det(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CREDITOS_COBCONTA;
begin
    L_Clase:=TD_CRE_CREDITOS_COBCONTA.create;
    try
      Result:=L_Clase.Cre_Creditos_Recibo_Det(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Geo_Mora(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Tmp_Geo_Mora;
begin
    L_Clase:=TD_Tmp_Geo_Mora.create;
    try
      Result:=L_Clase.Tmp_Geo_Mora(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Informacion_GET_tipo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_Informacion;
begin
    L_Clase:=TD_APP_Informacion.create;
    try
      Result:=L_Clase.APP_Informacion_GET_tipo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Informacion_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_Informacion;
begin
    L_Clase:=TD_APP_Informacion.create;
    try
      Result:=L_Clase.APP_Informacion_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Informacion_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_Informacion;
begin
    L_Clase:=TD_APP_Informacion.create;
    try
      Result:=L_Clase.APP_Informacion_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Informacion_GET_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_Informacion;
begin
    L_Clase:=TD_APP_Informacion.create;
    try
      Result:=L_Clase.APP_Informacion_GET_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Informacion_Edit_Datos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_Informacion;
begin
    L_Clase:=TD_APP_Informacion.create;
    try
      Result:=L_Clase.APP_Informacion_Edit_Datos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_APP_Informacion_GET_Per_Codigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_Informacion;
begin
    L_Clase:=TD_APP_Informacion.create;
    try
      Result:=L_Clase.APP_Informacion_GET_Per_Codigo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_APP_CREDITOS_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_APP_Creditos;
begin
    L_Clase:=TD_TMP_APP_Creditos.create;
    try
      Result:=L_Clase.TMP_APP_CREDITOS_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_APP_CREDITOSDET_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_APP_CreditosDet;
begin
    L_Clase:=TD_TMP_APP_CreditosDet.create;
    try
      Result:=L_Clase.TMP_APP_CREDITOSDET_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Correos_GET: TJSONValue;
var
  L_Clase:TD_ADM_Correos;
begin
    L_Clase:=TD_ADM_Correos.create;
    try
      Result:=L_Clase.ADM_Correos_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Correos_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_Correos;
begin
    L_Clase:=TD_ADM_Correos.create;
    try
      Result:=L_Clase.ADM_Correos_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_WServices_Get: TJSONValue;
var
  L_Clase:TD_ADM_WSERVICES;
begin
    L_Clase:=TD_ADM_WSERVICES.create;
    try
      Result:=L_Clase.ADM_WServices_Get;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_WServices_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_WSERVICES;
begin
    L_Clase:=TD_ADM_WSERVICES.create;
    try
      Result:=L_Clase.ADM_WServices_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_IP_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_IP;
begin
    L_Clase:=TD_ADM_USER_IP.create;
    try
      Result:=L_Clase.ADM_USER_IP_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_IP_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_IP;
begin
    L_Clase:=TD_ADM_USER_IP.create;
    try
      Result:=L_Clase.ADM_USER_IP_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USER_IP_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_IP;
begin
    L_Clase:=TD_ADM_USER_IP.create;
    try
      Result:=L_Clase.ADM_USER_IP_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USER_IP_Get_Activos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_IP;
begin
    L_Clase:=TD_ADM_USER_IP.create;
    try
      Result:=L_Clase.ADM_USER_IP_Get_Activos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USER_IP_Existe_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_IP;
begin
    L_Clase:=TD_ADM_USER_IP.create;
    try
      Result:=L_Clase.ADM_USER_IP_Existe_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_IP_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_IP;
begin
    L_Clase:=TD_ADM_USER_IP.create;
    try
      Result:=L_Clase.ADM_USER_IP_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_ADM_USER_FIRMAS_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_FIRMAS;
begin
    L_Clase:=TD_ADM_USER_FIRMAS.create;
    try
      Result:=L_Clase.ADM_USER_FIRMAS_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_FIRMAS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_FIRMAS;
begin
    L_Clase:=TD_ADM_USER_FIRMAS.create;
    try
      Result:=L_Clase.ADM_USER_FIRMAS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_FIRMAS_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_FIRMAS;
begin
    L_Clase:=TD_ADM_USER_FIRMAS.create;
    try
      Result:=L_Clase.ADM_USER_FIRMAS_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_USER_FIRMAS_COntratos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_FIRMAS;
begin
    L_Clase:=TD_ADM_USER_FIRMAS.create;
    try
      Result:=L_Clase.ADM_USER_FIRMAS_COntratos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Info_Persona_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_INFO_PERSONA;
begin
    L_Clase:=TD_APP_INFO_PERSONA.create;
    try
      Result:=L_Clase.APP_Info_Persona_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Info_Persona_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_INFO_PERSONA;
begin
    L_Clase:=TD_APP_INFO_PERSONA.create;
    try
      Result:=L_Clase.APP_Info_Persona_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Info_Persona_Elimina_Per(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_INFO_PERSONA;
begin
    L_Clase:=TD_APP_INFO_PERSONA.create;
    try
      Result:=L_Clase.APP_Info_Persona_Elimina_Per(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Info_Persona_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_INFO_PERSONA;
begin
    L_Clase:=TD_APP_INFO_PERSONA.create;
    try
      Result:=L_Clase.APP_Info_Persona_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_APP_Info_Persona_Get_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_APP_INFO_PERSONA;
begin
    L_Clase:=TD_APP_INFO_PERSONA.create;
    try
      Result:=L_Clase.APP_Info_Persona_Get_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_HC(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Cre_HC_Historia(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC_Historia(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Cre_HC_INfo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC_INfo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Cre_HC2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC2(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Cre_HC_Reporte(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC_Reporte(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Cre_HC_Reporte2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC_Reporte2(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_HC_Acuenta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_HC;
begin
    L_Clase:=TD_TMP_CRE_HC.create;
    try
      Result:=L_Clase.Tmp_Cre_HC_Acuenta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Desembolso_Simulacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Simulacion(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Desembolso_Simula_Cabecera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Simula_Cabecera(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Desembolso_Lista_Programados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Lista_Programados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Desembolso_Lista_DetGrupos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Lista_DetGrupos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Desembolso_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Desembolso_Get_Liquidacion(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Get_Liquidacion(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Desembolso_Duplicado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Duplicado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Desembolso_Fec_Giro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_DESEMBOLSO;
begin
    L_Clase:=TD_CRE_DESEMBOLSO.create;
    try
      Result:=L_Clase.Cre_Desembolso_Fec_Giro(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Sol_Avales_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Sol_Avales_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Sol_Avales_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Sol_Avales_Get_NumAvales(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Get_NumAvales(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Sol_Avales_Get_NumCAvales(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Get_NumCAvales(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Sol_Avales_Update_DatJson(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Update_DatJson(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Sol_Avales_Update_CDatJson(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Update_CDatJson(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Sol_Avales_Update_Decision(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Update_Decision(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Sol_Avales_Lista_NroDOc(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Lista_NroDOc(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Sol_Avales_Lista_NroDOc_Apro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Lista_NroDOc_Apro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Sol_Avales_Lista_AProbados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_SOL_AVALES;
begin
    L_Clase:=TD_CRE_SOL_AVALES.create;
    try
      Result:=L_Clase.Cre_Sol_Avales_Lista_AProbados(L_Param);
    finally
      L_Clase.free;
    end;
end;

//************************************************
Function TSM.Update_Celula_Reg_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Reg_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Get_Nombres(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Get_Nombres(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Get_Pregunta_ACtiva(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Get_Pregunta_ACtiva(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Reg_Respuesta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Reg_Respuesta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function Tsm.Update_Celula_Get_Respuestas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Get_Respuestas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Get_Preguntas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Get_Preguntas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Get_Score(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Get_Score(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Del_Respuestas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Del_Respuestas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Reg_Pregunta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Reg_Pregunta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Activa_Pregunta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Activa_Pregunta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Desactiva_Pregunta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Desactiva_Pregunta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Nombre_MasPuntos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Nombre_MasPuntos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Nombre_MenosPuntos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Nombre_MenosPuntos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Celula_Del_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CELULA;
begin
    L_Clase:=TD_CELULA.create;
    try
      Result:=L_Clase.Celula_Del_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_DOC_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC;
begin
    L_Clase:=TD_CD_DOC.create;
    try
      Result:=L_Clase.CD_DOC_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_DOC_Get_DOC(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC;
begin
    L_Clase:=TD_CD_DOC.create;
    try
      Result:=L_Clase.CD_DOC_Get_DOC(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_DOC_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_DOC;
begin
    L_Clase:=TD_CD_DOC.create;
    try
      Result:=L_Clase.CD_DOC_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_INT_RANGO_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.CRE_LINEAS_INT_RANGO_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_INT_RANGO_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.CRE_LINEAS_INT_RANGO_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Int_Rango_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Rango_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Int_Rango_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Rango_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Int_Rango_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Rango_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Int_Rango_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Rango_Eliminar_Todo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Lineas_Int_Rango_Cbo_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_INT_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_INT_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Int_Rango_Cbo_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_MORA_RANGO_GET_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.CRE_LINEAS_MORA_RANGO_GET_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_MORA_RANGO_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.CRE_LINEAS_MORA_RANGO_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Mora_Rango_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Mora_Rango_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Mora_Rango_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Mora_Rango_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSm.Update_Cre_Lineas_Mora_Rango_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Mora_Rango_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSm.Update_Cre_Lineas_Mora_Rango_Eliminar_Todo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Mora_Rango_Eliminar_Todo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Lineas_Mora_Rango_Cbo_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_MORA_RANGO;
begin
    L_Clase:=TD_CRE_LINEAS_MORA_RANGO.create;
    try
      Result:=L_Clase.Cre_Lineas_Mora_Rango_Cbo_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_ProcesoReq_Verifica_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PROCESOREQ;
begin
    L_Clase:=TD_CRE_PROCESOREQ.create;
    try
      Result:=L_Clase.Cre_ProcesoReq_Verifica_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_ProcesoReq_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PROCESOREQ;
begin
    L_Clase:=TD_CRE_PROCESOREQ.create;
    try
      Result:=L_Clase.Cre_ProcesoReq_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_ProcesoReq_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PROCESOREQ;
begin
    L_Clase:=TD_CRE_PROCESOREQ.create;
    try
      Result:=L_Clase.Cre_ProcesoReq_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_ProcesoReq_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_PROCESOREQ;
begin
    L_Clase:=TD_CRE_PROCESOREQ.create;
    try
      Result:=L_Clase.Cre_ProcesoReq_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_Cre_Crono_G_Vcmtos_Consulta_Cuota(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CRONO_G_VCMTOS;
begin
    L_Clase:=TD_CRE_CRONO_G_VCMTOS.create;
    try
      Result:=L_Clase.Cre_Crono_G_Vcmtos_Consulta_Cuota(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Crono_G_Vcmtos_Fec_valor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CRONO_G_VCMTOS;
begin
    L_Clase:=TD_CRE_CRONO_G_VCMTOS.create;
    try
      Result:=L_Clase.Cre_Crono_G_Vcmtos_Fec_valor(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Crono_G_Vcmtos_Cuota_Incorporada(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CRONO_G_VCMTOS;
begin
    L_Clase:=TD_CRE_CRONO_G_VCMTOS.create;
    try
      Result:=L_Clase.Cre_Crono_G_Vcmtos_Cuota_Incorporada(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Nombre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Nombre(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Asesor(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Asesor(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_DEL_Fecha(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_DEL_Fecha(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Reg_Pago(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Reg_Pago(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Pagos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Pagos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Datos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Datos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Datos_PreCodigo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Datos_PreCodigo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Update_Verif(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Update_Verif(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Update_Export(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Update_Export(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Get_Creditos_Caja(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_Creditos_Caja(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Pre_Cobranza_Imp_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Imp_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_Get_imp(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Get_imp(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_Update_PagoCaja(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Update_PagoCaja(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_Genera_Cob(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Genera_Cob(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_existe_estado_mayor_a_1(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_existe_estado_mayor_a_1(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_del_credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_del_credito(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_existe_estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_existe_estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Pre_Cobranza_Cobrado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Pre_Cobranza;
begin
    L_Clase:=TD_Cre_Pre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Pre_Cobranza_Cobrado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_User_Sentinel_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_User_Sentinel;
begin
    L_Clase:=TD_ADM_User_Sentinel.create;
    try
      Result:=L_Clase.ADM_User_Sentinel_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_User_Sentinel_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_User_Sentinel;
begin
    L_Clase:=TD_ADM_User_Sentinel.create;
    try
      Result:=L_Clase.ADM_User_Sentinel_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_User_Sentinel_Delete(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_User_Sentinel;
begin
    L_Clase:=TD_ADM_User_Sentinel.create;
    try
      Result:=L_Clase.ADM_User_Sentinel_Delete(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_User_Sentinel_Activo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_User_Sentinel;
begin
    L_Clase:=TD_ADM_User_Sentinel.create;
    try
      Result:=L_Clase.ADM_User_Sentinel_Activo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_WS_Sentinel_GetData_Dcto(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_WS_Sentinel;
begin
    L_Clase:=TD_WS_Sentinel.create;
    try
      Result:=L_Clase.WS_Sentinel_GetData_Dcto(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_WS_Sentinel_GetData_Dcto_Sabio(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_WS_Sentinel;
begin
    L_Clase:=TD_WS_Sentinel.create;
    try
      Result:=L_Clase.WS_Sentinel_GetData_Dcto_Sabio(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_WS_Sentinel_GetData_Dcto_2(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_WS_Sentinel_2;
begin
    L_Clase:=TD_WS_Sentinel_2.create;
    try
      Result:=L_Clase.WS_Sentinel_GetData_Dcto_2(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CRiesgo_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CRiesgo;
begin
    L_Clase:=TD_Cre_CRiesgo.create;
    try
      Result:=L_Clase.Cre_CRiesgo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CRiesgo_GetSol(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CRiesgo;
begin
    L_Clase:=TD_Cre_CRiesgo.create;
    try
      Result:=L_Clase.Cre_CRiesgo_GetSol(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CRiesgo_GetSol_SinJSon(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CRiesgo;
begin
    L_Clase:=TD_Cre_CRiesgo.create;
    try
      Result:=L_Clase.Cre_CRiesgo_GetSol_SinJSon(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CRiesgo_Get_score(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CRiesgo;
begin
    L_Clase:=TD_Cre_CRiesgo.create;
    try
      Result:=L_Clase.Cre_CRiesgo_Get_score(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_CRiesgo_GetFecRep(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CRiesgo;
begin
    L_Clase:=TD_Cre_CRiesgo.create;
    try
      Result:=L_Clase.Cre_CRiesgo_GetFecRep(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_BioVerif_Send_Mp4(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_BioVerif;
begin
    L_Clase:=TD_BioVerif.create;
    try
      Result:=L_Clase.BioVerif_Send_Mp4(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Gar_Cliente_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Cliente;
begin
    L_Clase:=TD_Cre_Gar_Cliente.create;
    try
      Result:=L_Clase.Cre_Gar_Cliente_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Gar_Cliente_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Cliente;
begin
    L_Clase:=TD_Cre_Gar_Cliente.create;
    try
      Result:=L_Clase.Cre_Gar_Cliente_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Gar_Cliente_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Cliente;
begin
    L_Clase:=TD_Cre_Gar_Cliente.create;
    try
      Result:=L_Clase.Cre_Gar_Cliente_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Gar_Cliente_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Cliente;
begin
    L_Clase:=TD_Cre_Gar_Cliente.create;
    try
      Result:=L_Clase.Cre_Gar_Cliente_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Trabajo_Dia_REG_usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Trabajo_Dia;
begin
    L_Clase:=TD_Plan_Trabajo_Dia.create;
    try
      Result:=L_Clase.Plan_Trabajo_Dia_REG_usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Plan_Trabajo_Dia_GET_usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Trabajo_Dia;
begin
    L_Clase:=TD_Plan_Trabajo_Dia.create;
    try
      Result:=L_Clase.Plan_Trabajo_Dia_GET_usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Trabajo_Dia_DEL_usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Trabajo_Dia;
begin
    L_Clase:=TD_Plan_Trabajo_Dia.create;
    try
      Result:=L_Clase.Plan_Trabajo_Dia_DEL_usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Trabajo_Dia_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Trabajo_Dia;
begin
    L_Clase:=TD_Plan_Trabajo_Dia.create;
    try
      Result:=L_Clase.Plan_Trabajo_Dia_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Plan_Trabajo_Dia_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Plan_Trabajo_Dia;
begin
    L_Clase:=TD_Plan_Trabajo_Dia.create;
    try
      Result:=L_Clase.Plan_Trabajo_Dia_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Gar_Pres_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Pres;
begin
    L_Clase:=TD_Cre_Gar_Pres.create;
    try
      Result:=L_Clase.Cre_Gar_Pres_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Gar_Pres_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Pres;
begin
    L_Clase:=TD_Cre_Gar_Pres.create;
    try
      Result:=L_Clase.Cre_Gar_Pres_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Gar_Pres_Delete(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Pres;
begin
    L_Clase:=TD_Cre_Gar_Pres.create;
    try
      Result:=L_Clase.Cre_Gar_Pres_Delete(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Gar_Pres_Existe_Enlace(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Gar_Pres;
begin
    L_Clase:=TD_Cre_Gar_Pres.create;
    try
      Result:=L_Clase.Cre_Gar_Pres_Existe_Enlace(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Garantias_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Garantias;
begin
    L_Clase:=TD_Cre_Garantias.create;
    try
      Result:=L_Clase.Cre_Garantias_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Tipo_Garantias_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Tipo_Garantias;
begin
    L_Clase:=TD_Cre_Tipo_Garantias.create;
    try
      Result:=L_Clase.Cre_Tipo_Garantias_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_BIO_Historial_GET: TJSONValue;
var
  L_Clase:TD_Bio_Historial;
begin
    L_Clase:=TD_Bio_Historial.create;
    try
      Result:=L_Clase.BIO_Historial_GET;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_BIO_Historial_Control_Asistencia(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Bio_Historial;
begin
    L_Clase:=TD_Bio_Historial.create;
    try
      Result:=L_Clase.BIO_Historial_Control_Asistencia(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_BIO_Historial_clientes_verificados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Bio_Historial;
begin
    L_Clase:=TD_Bio_Historial.create;
    try
      Result:=L_Clase.BIO_Historial_clientes_verificados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_BIO_Historial_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Bio_Historial;
begin
    L_Clase:=TD_Bio_Historial.create;
    try
      Result:=L_Clase.BIO_Historial_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_BIO_Model_Registrado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Bio_Model;
begin
    L_Clase:=TD_Bio_Model.create;
    try
      Result:=L_Clase.BIO_Model_Registrado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Registra_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Registra_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Consulta_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Consulta_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Registra_Indiv(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Registra_Indiv(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Consulta_Autoriza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Consulta_Autoriza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Pendiente_Lista_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Pendiente_Lista_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Pendiente_Lista_Comite_Grupo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Pendiente_Lista_Comite_Grupo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Comite_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Decision;
begin
    L_Clase:=TD_Cre_Decision.create;
    try
      Result:=L_Clase.CRE_Decision_Comite_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_cre_acta_ind(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Tmp_cre_acta;
begin
    L_Clase:=TD_Tmp_cre_acta.create;
    try
      Result:=L_Clase.Tmp_cre_acta_ind(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_cre_acta_grupal(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Tmp_cre_acta;
begin
    L_Clase:=TD_Tmp_cre_acta.create;
    try
      Result:=L_Clase.Tmp_cre_acta_grupal(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_cre_acta_grupal_Detalle(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Tmp_cre_acta;
begin
    L_Clase:=TD_Tmp_cre_acta.create;
    try
      Result:=L_Clase.Tmp_cre_acta_grupal_Detalle(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CR_Califica_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CR_Califica;
begin
    L_Clase:=TD_Cre_CR_Califica.create;
    try
      Result:=L_Clase.Cre_CR_Califica_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CR_Califica_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CR_Califica;
begin
    L_Clase:=TD_Cre_CR_Califica.create;
    try
      Result:=L_Clase.Cre_CR_Califica_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_CR_Califica_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_CR_Califica;
begin
    L_Clase:=TD_Cre_CR_Califica.create;
    try
      Result:=L_Clase.Cre_CR_Califica_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Registrados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Registrados(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CRE_Decision_Grupo_Requeridos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Requeridos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Comite_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Comite_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Consulta_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Consulta_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Nuevo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Nuevo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_MaxComite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_MaxComite(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Update_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Update_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_DesPendiente(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_DesPendiente(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Get_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Get_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Get_Count_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Get_Count_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Update_OBS(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Update_OBS(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Get_IndDecision(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Get_IndDecision(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Estado_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo;
begin
    L_Clase:=TD_CRE_Decision_Grupo.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Estado_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Grupos_Ciclo_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Grupos_Ciclo_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Grupos_Ciclo_Get_Lin_Moneda(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Get_Lin_Moneda(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Grupos_Ciclo_Get_FecGiro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Get_FecGiro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Grupos_Ciclo_Get_Cuotas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Get_Cuotas(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Grupos_Ciclo_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Grupos_Ciclo_Get_Linea(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Grupos_Ciclo;
begin
    L_Clase:=TD_CRE_Grupos_Ciclo.create;
    try
      Result:=L_Clase.CRE_Grupos_Ciclo_Get_Linea(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_Contratos_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONTRATOS;
begin
    L_Clase:=TD_TMP_CRE_CONTRATOS.create;
    try
      Result:=L_Clase.Tmp_Cre_Contratos_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_Contratos_GRP_Var(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONTRATOS;
begin
    L_Clase:=TD_TMP_CRE_CONTRATOS.create;
    try
      Result:=L_Clase.Tmp_Cre_Contratos_GRP_Var(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_Contratos_Var(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONTRATOS;
begin
    L_Clase:=TD_TMP_CRE_CONTRATOS.create;
    try
      Result:=L_Clase.Tmp_Cre_Contratos_Var(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Tmp_Cre_Contratos_Procesa_Cargo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONTRATOS;
begin
    L_Clase:=TD_TMP_CRE_CONTRATOS.create;
    try
      Result:=L_Clase.Tmp_Cre_Contratos_Procesa_Cargo(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_CTACAJA_Registra (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_CTACAJA;
begin
    L_Clase:=TD_CRE_LINEAS_CTACAJA.create;
    try
      Result:=L_Clase.CRE_LINEAS_CTACAJA_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_CTACAJA_Elimina (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_CTACAJA;
begin
    L_Clase:=TD_CRE_LINEAS_CTACAJA.create;
    try
      Result:=L_Clase.CRE_LINEAS_CTACAJA_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_LINEAS_CTACAJA_Obtener (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_CTACAJA;
begin
    L_Clase:=TD_CRE_LINEAS_CTACAJA.create;
    try
      Result:=L_Clase.CRE_LINEAS_CTACAJA_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Con_PC_Consulta_Tree(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_PC;
begin
    L_Clase:=TD_Con_PC.create;
    try
      Result:=L_Clase.Con_PC_Consulta_Tree(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_PC_ExisteCta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_PC;
begin
    L_Clase:=TD_Con_PC.create;
    try
      Result:=L_Clase.CON_PC_ExisteCta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_PC_DesCta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_PC;
begin
    L_Clase:=TD_Con_PC.create;
    try
      Result:=L_Clase.CON_PC_DesCta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_ENT_LINEAS_Registra (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_ENT_LINEAS;
begin
    L_Clase:=TD_CRE_ENT_LINEAS.create;
    try
      Result:=L_Clase.CRE_ENT_LINEAS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_ENT_LINEAS_Elimina (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_ENT_LINEAS;
begin
    L_Clase:=TD_CRE_ENT_LINEAS.create;
    try
      Result:=L_Clase.CRE_ENT_LINEAS_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_ENT_LINEAS_Obtener_entidades (L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_ENT_LINEAS;
begin
    L_Clase:=TD_CRE_ENT_LINEAS.create;
    try
      Result:=L_Clase.CRE_ENT_LINEAS_Obtener_entidades(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Crono_G_Vcmtos_Comite(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Crono_G_Vcmtos;
begin
    L_Clase:=TD_Cre_Crono_G_Vcmtos.create;
    try
      Result:=L_Clase.Cre_Crono_G_Vcmtos_Comite(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Det_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Det_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Det_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Det_Registrados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Registrados(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_Decision_Grupo_Det_Requeridos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Requeridos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Det_Comite_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Comite_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_Decision_Grupo_Det_Consulta_Credito(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Decision_Grupo_Det;
begin
    L_Clase:=TD_CRE_Decision_Grupo_Det.create;
    try
      Result:=L_Clase.CRE_Decision_Grupo_Det_Consulta_Credito(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_SESIONES_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_SESIONES;
begin
    L_Clase:=TD_ADM_SESIONES.create;
    try
      Result:=L_Clase.ADM_SESIONES_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_SESIONES_Update_Entidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_SESIONES;
begin
    L_Clase:=TD_ADM_SESIONES.create;
    try
      Result:=L_Clase.ADM_SESIONES_Update_Entidad(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_SESIONES_Finaliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_SESIONES;
begin
    L_Clase:=TD_ADM_SESIONES.create;
    try
      Result:=L_Clase.ADM_SESIONES_Finaliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_SESIONES_Update_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_SESIONES;
begin
    L_Clase:=TD_ADM_SESIONES.create;
    try
      Result:=L_Clase.ADM_SESIONES_Update_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_BD_Fec_Sistema(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM;
begin
    L_Clase:=TD_ADM.create;
    try
      Result:=L_Clase.ADM_BD_Fec_Sistema(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_BD_Hora_Sistema(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM;
begin
    L_Clase:=TD_ADM.create;
    try
      Result:=L_Clase.ADM_BD_Hora_Sistema(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_Get_Licencia(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM;
begin
    L_Clase:=TD_ADM.create;
    try
      Result:=L_Clase.ADM_Get_Licencia(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_Get_Schema(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM;
begin
    L_Clase:=TD_ADM.create;
    try
      Result:=L_Clase.ADM_Get_Schema(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_CTAPARAM_Entidad_FecCierre(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CON_CTAPARAM;
begin
    L_Clase:=TD_CON_CTAPARAM.create;
    try
      Result:=L_Clase.CON_CTAPARAM_Entidad_FecCierre(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_CTAPARAM_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CON_CTAPARAM;
begin
    L_Clase:=TD_CON_CTAPARAM.create;
    try
      Result:=L_Clase.CON_CTAPARAM_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_TC_Get_Datos_Fecha(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CON_TC;
begin
    L_Clase:=TD_CON_TC.create;
    try
      Result:=L_Clase.CON_TC_Get_Datos_Fecha(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_TIPCOB_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_TIPCOB;
begin
    L_Clase:=TD_CRE_TIPCOB.create;
    try
      Result:=L_Clase.CRE_TIPCOB_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_TIPCOB_Get_Importe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_TIPCOB;
begin
    L_Clase:=TD_CRE_TIPCOB.create;
    try
      Result:=L_Clase.CRE_TIPCOB_Get_Importe(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_ADM_PANT_USER_Modulos_Movil_User(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Modulos_Movil_User(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_USER_Consulta_Modulos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Consulta_Modulos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_USER_Get_usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Get_usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_USER_Clonar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Clonar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_USER_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_USER_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_USER_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_USER;
begin
    L_Clase:=TD_ADM_PANT_USER.create;
    try
      Result:=L_Clase.ADM_PANT_USER_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Migracion_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Migracion_Consulta_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Consulta_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Migracion_Consulta_Estado_det(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Consulta_Estado_Det(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Migracion_Consulta_Estado_Resumen(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Consulta_Estado_Resumen(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Migracion_Consulta_Creditos_Girados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Consulta_Creditos_Girados(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Migracion_Consulta_Conta_Resumen(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Consulta_Conta_Resumen(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Migracion_Consulta_Conta_Asientos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Migracion;
begin
    L_Clase:=TD_Cre_Migracion.create;
    try
      Result:=L_Clase.Cre_Migracion_Consulta_Conta_Asientos(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_SUPERVISION_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SUPERVISION_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SUPERVISION_Cargos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Cargos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SUPERVISION_Areas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Areas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SUPERVISION_Cargos_x_Areas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Cargos_x_Areas(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SUPERVISION_Get: TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Get;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SUPERVISION_Usuarios(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SUPERVISION;
begin
    L_Clase:=TD_SUPERVISION.create;
    try
      Result:=L_Clase.SUPERVISION_Usuarios(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PERFILES_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PERFILES;
begin
    L_Clase:=TD_ADM_PERFILES.create;
    try
      Result:=L_Clase.ADM_PERFILES_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PERFILES_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PERFILES;
begin
    L_Clase:=TD_ADM_PERFILES.create;
    try
      Result:=L_Clase.ADM_PERFILES_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PERFILES_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PERFILES;
begin
    L_Clase:=TD_ADM_PERFILES.create;
    try
      Result:=L_Clase.ADM_PERFILES_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PERFILES_Pantallas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PERFILES;
begin
    L_Clase:=TD_ADM_PERFILES.create;
    try
      Result:=L_Clase.ADM_PERFILES_Pantallas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PANT_PERFIL_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_PERFIL;
begin
    L_Clase:=TD_ADM_PANT_PERFIL.create;
    try
      Result:=L_Clase.ADM_PANT_PERFIL_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PANT_PERFIL_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_PERFIL;
begin
    L_Clase:=TD_ADM_PANT_PERFIL.create;
    try
      Result:=L_Clase.ADM_PANT_PERFIL_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PANT_PERFIL_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_PERFIL;
begin
    L_Clase:=TD_ADM_PANT_PERFIL.create;
    try
      Result:=L_Clase.ADM_PANT_PERFIL_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_PANT_PERFIL_Reg_Usuarios(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_PERFIL;
begin
    L_Clase:=TD_ADM_PANT_PERFIL.create;
    try
      Result:=L_Clase.ADM_PANT_PERFIL_Reg_Usuarios(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_PANT_PERFIL_Consulta_Modulos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_PANT_PERFIL;
begin
    L_Clase:=TD_ADM_PANT_PERFIL.create;
    try
      Result:=L_Clase.ADM_PANT_PERFIL_Consulta_Modulos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Cre_CRiesgo_Rep(L_Param:TJSONArray): TJSONValue;
var
  L_Clase:TD_Tmp_Cre_CRiesgo_Rep;
begin
    L_Clase:=TD_Tmp_Cre_CRiesgo_Rep.create;
    try
      Result:=L_Clase.Tmp_Cre_CRiesgo_Rep(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CONS_COB(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CONS_COB;
begin
    L_Clase:=TD_TMP_CRE_CONS_COB.create;
    try
      Result:=L_Clase.TMP_CRE_CONS_COB(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CASTIGOJUD_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CASTIGOJUD;
begin
    L_Clase:=TD_TMP_CRE_CASTIGOJUD.create;
    try
      Result:=L_Clase.TMP_CRE_CASTIGOJUD_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CASTIGOJUD_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CASTIGOJUD;
begin
    L_Clase:=TD_TMP_CRE_CASTIGOJUD.create;
    try
      Result:=L_Clase.TMP_CRE_CASTIGOJUD_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_CASTIGOJUD_Reporte(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CASTIGOJUD;
begin
    L_Clase:=TD_TMP_CRE_CASTIGOJUD.create;
    try
      Result:=L_Clase.TMP_CRE_CASTIGOJUD_Reporte(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_RANGOS_DET_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_RANGOS_DET;
begin
    L_Clase:=TD_CRE_RANGOS_DET.create;
    try
      Result:=L_Clase.CRE_RANGOS_DET_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_RANGOS_DET_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_RANGOS_DET;
begin
    L_Clase:=TD_CRE_RANGOS_DET.create;
    try
      Result:=L_Clase.CRE_RANGOS_DET_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_RANGOS_DET_Delete(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_RANGOS_DET;
begin
    L_Clase:=TD_CRE_RANGOS_DET.create;
    try
      Result:=L_Clase.CRE_RANGOS_DET_Delete(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_RANGOS_DET_001_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_RANGOS_DET;
begin
    L_Clase:=TD_CRE_RANGOS_DET.create;
    try
      Result:=L_Clase.CRE_RANGOS_DET_001_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_MORA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_MORA;
begin
    L_Clase:=TD_TMP_CRE_MORA.create;
    try
      Result:=L_Clase.TMP_CRE_MORA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_MORA_ESTA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_MORA_ESTA;
begin
    L_Clase:=TD_TMP_CRE_MORA_ESTA.create;
    try
      Result:=L_Clase.TMP_CRE_MORA_ESTA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_MORA_RESUMEN_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_MORA_RESUMEN;
begin
    L_Clase:=TD_TMP_CRE_MORA_RESUMEN.create;
    try
      Result:=L_Clase.TMP_CRE_MORA_RESUMEN_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_MORA_RESUMEN_Rangos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_MORA_RESUMEN;
begin
    L_Clase:=TD_TMP_CRE_MORA_RESUMEN.create;
    try
      Result:=L_Clase.TMP_CRE_MORA_RESUMEN_Rangos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Cobranza_Grupos_Conta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Cobranza;
begin
    L_Clase:=TD_Cre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Cobranza_Grupos_Conta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Cobranza_Cont_Castigo_Judicial(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Cobranza;
begin
    L_Clase:=TD_Cre_Cobranza.create;
    try
      Result:=L_Clase.Cre_Cobranza_Cont_Castigo_Judicial(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_ASESOR_Get_Activos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_ASESOR;
begin
    L_Clase:=TD_CRE_ASESOR.create;
    try
      Result:=L_Clase.CRE_ASESOR_Get_Activos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_ASESOR_Get_Supervisados(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_ASESOR;
begin
    L_Clase:=TD_CRE_ASESOR.create;
    try
      Result:=L_Clase.CRE_ASESOR_Get_Supervisados(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_LETRA_CAMBIO_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_LETRA_CAMBIO;
begin
    L_Clase:=TD_TMP_CRE_LETRA_CAMBIO.create;
    try
      Result:=L_Clase.TMP_CRE_LETRA_CAMBIO_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Creditos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Creditos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Clientes(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Clientes(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Prestamos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Prestamos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SOPORTE_CTA_INTERNA_Prestamos_CI(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Prestamos_CI(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SOPORTE_CTA_INTERNA_Prestamos_CI_Int(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Prestamos_CI_Int(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Contabilidad(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Contabilidad(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Crono(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Crono(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_CronoDet(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_CronoDet(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SOPORTE_CTA_INTERNA_Crono_G_Vcmtos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Crono_G_Vcmtos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SOPORTE_CTA_INTERNA_CI_Pre_Cronograma(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_CI_Pre_Cronograma(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SOPORTE_CTA_INTERNA_CI_Cronograma(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_CI_Cronograma(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_SOPORTE_CTA_INTERNA_Contabilidad_CI(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Contabilidad_CI(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Asientos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Asientos(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Cobranza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Cobranza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_SOPORTE_CTA_INTERNA_Cuentas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_SOPORTE_CTA_INTERNA;
begin
    L_Clase:=TD_SOPORTE_CTA_INTERNA.create;
    try
      Result:=L_Clase.SOPORTE_CTA_INTERNA_Cuentas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CI_REPMOV_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_REPMOV;
begin
    L_Clase:=TD_TMP_CI_REPMOV.create;
    try
      Result:=L_Clase.TMP_CI_REPMOV_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_FE_SUNAT_ENVIO(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_ENVIO(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_FE_SUNAT_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_FE_SUNAT_Config_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_Config_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.UPdate_FE_SUNAT_Config_COnsulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_Config_COnsulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_FE_SUNAT_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_FE_SUNAT_ENVIO_ANULA(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_ENVIO_ANULA(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_FE_SUNAT_Registra_update_Anulado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_FE_Sunat;
begin
    L_Clase:=TD_AUD_FE_Sunat.create;
    try
      Result:=L_Clase.FE_SUNAT_Registra_update_Anulado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Crono_Lista_Cro_Codigos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Crono;
begin
    L_Clase:=TD_CRE_Crono.create;
    try
      Result:=L_Clase.Cre_Crono_Lista_Cro_Codigos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Cre_Crono_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_Crono;
begin
    L_Clase:=TD_CRE_Crono.create;
    try
      Result:=L_Clase.Cre_Crono_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_SIRE_RegVenta_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CON_SIRE;
begin
    L_Clase:=TD_CON_SIRE.create;
    try
      Result:=L_Clase.CON_SIRE_RegVenta_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_SIRE_RegCompra_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CON_SIRE;
begin
    L_Clase:=TD_CON_SIRE.create;
    try
      Result:=L_Clase.CON_SIRE_RegCompra_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_SIRE_RegCompra_NODom_Proceso(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CON_SIRE;
begin
    L_Clase:=TD_CON_SIRE.create;
    try
      Result:=L_Clase.CON_SIRE_RegCompra_NODom_Proceso(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICACION_Reporte_06(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Reporte_06(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICACION_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICACION_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICACION_Contabiliza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Contabiliza(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICACION_tmp_Voucher(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_tmp_Voucher(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICACION_Genera_Consulta_01(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Genera_Consulta_01(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICACION_Genera_Consulta_02(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Genera_Consulta_02(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICACION_Genera_Consulta_03(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Genera_Consulta_03(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICACION_Genera_Consulta_04(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Genera_Consulta_04(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICACION_Genera_Consulta_05(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Genera_Consulta_05(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICACION_Persona_Entidades(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICACION;
begin
    L_Clase:=TD_CRE_CLASIFICACION.create;
    try
      Result:=L_Clase.CRE_CLASIFICACION_Persona_Entidades(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_CRE_CLASIFICA_PARAM_DIAS_Consulta: TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_DIAS;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_DIAS.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_DIAS_Consulta;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_DIAS_Cbo_Consulta: TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_DIAS;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_DIAS.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_DIAS_Cbo_Consulta;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_DIAS_Editar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_DIAS;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_DIAS.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_DIAS_Editar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_PROVNORMAL_Consulta: TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_PROVNORMAL;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_PROVNORMAL.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_PROVNORMAL_Consulta;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_PROVNORMAL_Cbo_Consulta: TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_PROVNORMAL;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_PROVNORMAL.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_PROVNORMAL_Cbo_Consulta;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_PROVNORMAL_Editar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_PROVNORMAL;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_PROVNORMAL.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_PROVNORMAL_Editar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_PROVOTROS_Consulta: TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_PROVOTROS;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_PROVOTROS.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_PROVOTROS_Consulta;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_PARAM_PROVOTROS_Editar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_PARAM_PROVOTROS;
begin
    L_Clase:=TD_CRE_CLASIFICA_PARAM_PROVOTROS.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_PARAM_PROVOTROS_Editar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_CLIENTE_Get_Basico(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_CLIENTE;
begin
    L_Clase:=TD_CRE_CLASIFICA_CLIENTE.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_CLIENTE_Get_Basico(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICA_CLIENTE_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA_CLIENTE;
begin
    L_Clase:=TD_CRE_CLASIFICA_CLIENTE.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_CLIENTE_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICA_Get_Basico(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA;
begin
    L_Clase:=TD_CRE_CLASIFICA.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_Get_Basico(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICA_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA;
begin
    L_Clase:=TD_CRE_CLASIFICA.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICA_Update_Clas(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICA;
begin
    L_Clase:=TD_CRE_CLASIFICA.create;
    try
      Result:=L_Clase.CRE_CLASIFICA_Update_Clas(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_CLASIFICADET_Get(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICADET;
begin
    L_Clase:=TD_CRE_CLASIFICADET.create;
    try
      Result:=L_Clase.CRE_CLASIFICADET_Get(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_CLASIFICADET_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_CLASIFICADET;
begin
    L_Clase:=TD_CRE_CLASIFICADET.create;
    try
      Result:=L_Clase.CRE_CLASIFICADET_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_BN_MOTIVOS_Obtener(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN_MOTIVOS;
begin
    L_Clase:=TD_CRE_BN_MOTIVOS.create;
    try
      Result:=L_Clase.CRE_BN_MOTIVOS_Obtener(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_BN_MOTIVOS_Consulta: TJSONValue;
var
  L_Clase:TD_CRE_BN_MOTIVOS;
begin
    L_Clase:=TD_CRE_BN_MOTIVOS.create;
    try
      Result:=L_Clase.CRE_BN_MOTIVOS_Consulta;
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_BN_MOTIVOS_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN_MOTIVOS;
begin
    L_Clase:=TD_CRE_BN_MOTIVOS.create;
    try
      Result:=L_Clase.CRE_BN_MOTIVOS_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_BN_MOTIVOS_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_BN_MOTIVOS;
begin
    L_Clase:=TD_CRE_BN_MOTIVOS.create;
    try
      Result:=L_Clase.CRE_BN_MOTIVOS_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;


Function TSM.Update_TMP_CRE_CLIENTES_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CLIENTES;
begin
    L_Clase:=TD_TMP_CRE_CLIENTES.create;
    try
      Result:=L_Clase.TMP_CRE_CLIENTES_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CLIENTES_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CLIENTES;
begin
    L_Clase:=TD_TMP_CRE_CLIENTES.create;
    try
      Result:=L_Clase.TMP_CRE_CLIENTES_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TD_Cre_TipCob_Credito_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_TipCob_Credito;
begin
    L_Clase:=TD_Cre_TipCob_Credito.create;
    try
      Result:=L_Clase.TD_Cre_TipCob_Credito_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TD_Cre_TipCob_Credito_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_TipCob_Credito;
begin
    L_Clase:=TD_Cre_TipCob_Credito.create;
    try
      Result:=L_Clase.TD_Cre_TipCob_Credito_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TD_Cre_TipCob_Credito_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_TipCob_Credito;
begin
    L_Clase:=TD_Cre_TipCob_Credito.create;
    try
      Result:=L_Clase.TD_Cre_TipCob_Credito_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_DISPO_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_DISPO;
begin
    L_Clase:=TD_ADM_USER_DISPO.create;
    try
      Result:=L_Clase.ADM_USER_DISPO_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_DISPO_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_DISPO;
begin
    L_Clase:=TD_ADM_USER_DISPO.create;
    try
      Result:=L_Clase.ADM_USER_DISPO_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_USER_DISPO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_USER_DISPO;
begin
    L_Clase:=TD_ADM_USER_DISPO.create;
    try
      Result:=L_Clase.ADM_USER_DISPO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_cli_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_Cre_Cli_consulta;
begin
    L_Clase:=TD_TMP_Cre_Cli_consulta.create;
    try
      Result:=L_Clase.Cre_cli_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_AUTORIZA_COMITE_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_AUTORIZA_COMITE;
begin
    L_Clase:=TD_TMP_CRE_AUTORIZA_COMITE.create;
    try
      Result:=L_Clase.TMP_CRE_AUTORIZA_COMITE_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_AUTORIZA_OMISION_COnsulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_AUTORIZA_OMISION;
begin
    L_Clase:=TD_TMP_CRE_AUTORIZA_OMISION.create;
    try
      Result:=L_Clase.TMP_CRE_AUTORIZA_OMISION_COnsulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_AUD_AUTORIZACIONES_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_AUD_AUTORIZACIONES;
begin
    L_Clase:=TD_AUD_AUD_AUTORIZACIONES.create;
    try
      Result:=L_Clase.AUD_AUTORIZACIONES_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_AUD_AUTORIZACIONES_TMP_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_AUD_AUD_AUTORIZACIONES;
begin
    L_Clase:=TD_AUD_AUD_AUTORIZACIONES.create;
    try
      Result:=L_Clase.AUD_AUTORIZACIONES_TMP_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_RESPONSABLES_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_RESPONSABLES;
begin
    L_Clase:=TD_CD_RESPONSABLES.create;
    try
      Result:=L_Clase.CD_RESPONSABLES_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CD_RESPONSABLES_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_RESPONSABLES;
begin
    L_Clase:=TD_CD_RESPONSABLES.create;
    try
      Result:=L_Clase.CD_RESPONSABLES_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_RESPONSABLES_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_RESPONSABLES;
begin
    L_Clase:=TD_CD_RESPONSABLES.create;
    try
      Result:=L_Clase.CD_RESPONSABLES_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_RESPONSABLES_Update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_RESPONSABLES;
begin
    L_Clase:=TD_CD_RESPONSABLES.create;
    try
      Result:=L_Clase.CD_RESPONSABLES_Update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CD_RESPONSABLES_Usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CD_RESPONSABLES;
begin
    L_Clase:=TD_CD_RESPONSABLES.create;
    try
      Result:=L_Clase.CD_RESPONSABLES_Usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_FR_ENTIDAD_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_FR_ENTIDAD;
begin
    L_Clase:=TD_CRE_LINEAS_FR_ENTIDAD.create;
    try
      Result:=L_Clase.CRE_LINEAS_FR_ENTIDAD_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_LINEAS_FR_ENTIDAD_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_LINEAS_FR_ENTIDAD;
begin
    L_Clase:=TD_CRE_LINEAS_FR_ENTIDAD.create;
    try
      Result:=L_Clase.CRE_LINEAS_FR_ENTIDAD_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_BIO_HisReg_GET(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_BIO_HisReg;
begin
    L_Clase:=TD_BIO_HisReg.create;
    try
      Result:=L_Clase.BIO_HisReg_GET(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_BIO_HisReg_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_BIO_HisReg;
begin
    L_Clase:=TD_BIO_HisReg.create;
    try
      Result:=L_Clase.BIO_HisReg_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_AD_Consulta_CajaUserPant(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_AD;
begin
    L_Clase:=TD_Con_AD.create;
    try
      Result:=L_Clase.CON_AD_Consulta_CajaUserPant(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_AD_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_AD;
begin
    L_Clase:=TD_Con_AD.create;
    try
      Result:=L_Clase.CON_AD_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_AD_Editable(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_AD;
begin
    L_Clase:=TD_Con_AD.create;
    try
      Result:=L_Clase.CON_AD_Editable(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CAJA_Generar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CAJA;
begin
    L_Clase:=TD_TMP_CRE_CAJA.create;
    try
      Result:=L_Clase.TMP_CRE_CAJA_Generar(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_CAJA_Generar_02(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CAJA;
begin
    L_Clase:=TD_TMP_CRE_CAJA.create;
    try
      Result:=L_Clase.TMP_CRE_CAJA_Generar_02(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_COBRADORES_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_COBRADORES_Lista_Creditos(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Lista_Creditos(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_COBRADORES_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CRE_COBRADORES_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.UPdate_CRE_COBRADORES_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_COBRADORES_Lista_filtro(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Lista_filtro(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CRE_COBRADORES_Credito_Asignado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CRE_COBRADORES;
begin
    L_Clase:=TD_CRE_COBRADORES.create;
    try
      Result:=L_Clase.CRE_COBRADORES_Credito_Asignado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_REGISTRO_PLANTILLA_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla;
begin
    L_Clase:=TD_Con_Registro_Plantilla.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_REGISTRO_PLANTILLA_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla;
begin
    L_Clase:=TD_Con_Registro_Plantilla.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_REGISTRO_PLANTILLA_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla;
begin
    L_Clase:=TD_Con_Registro_Plantilla.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_REGISTRO_PLANTILLA_Consulta_Lupa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla;
begin
    L_Clase:=TD_Con_Registro_Plantilla.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_Consulta_Lupa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_REGISTRO_PLANTILLA_DET_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla_Det;
begin
    L_Clase:=TD_Con_Registro_Plantilla_Det.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_DET_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_REGISTRO_PLANTILLA_DET_Eliminar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla_Det;
begin
    L_Clase:=TD_Con_Registro_Plantilla_Det.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_DET_Eliminar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_REGISTRO_PLANTILLA_DET_Registrar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_Registro_Plantilla_Det;
begin
    L_Clase:=TD_Con_Registro_Plantilla_Det.create;
    try
      Result:=L_Clase.CON_REGISTRO_PLANTILLA_DET_Registrar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_COBCOMP_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_COBCOMP;
begin
    L_Clase:=TD_TMP_CRE_COBCOMP.create;
    try
      Result:=L_Clase.TMP_CRE_COBCOMP_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_ADUser_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_ADUser;
begin
    L_Clase:=TD_Con_ADUser.create;
    try
      Result:=L_Clase.CON_ADUser_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_ADUser_Consulta_x_usuario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_ADUser;
begin
    L_Clase:=TD_Con_ADUser.create;
    try
      Result:=L_Clase.CON_ADUser_Consulta_x_usuario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CON_ADUser_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_ADUser;
begin
    L_Clase:=TD_Con_ADUser.create;
    try
      Result:=L_Clase.CON_ADUser_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_ADUser_Elimina(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_ADUser;
begin
    L_Clase:=TD_Con_ADUser.create;
    try
      Result:=L_Clase.CON_ADUser_Elimina(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_CON_DifCambio_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Con_DifCambio;
begin
    L_Clase:=TD_Con_DifCambio.create;
    try
      Result:=L_Clase.CON_DifCambio_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_VOUCHER_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_VOUCHER;
begin
    L_Clase:=TD_TMP_VOUCHER.create;
    try
      Result:=L_Clase.TMP_VOUCHER_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_CodGen_Datos_RepVoucher(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_CodGen_Datos;
begin
    L_Clase:=TD_CodGen_Datos.create;
    try
      Result:=L_Clase.CodGen_Datos_RepVoucher(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.UPdate_TMP_CON_ACUENTA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_ACUENTA;
begin
    L_Clase:=TD_TMP_CON_ACUENTA.create;
    try
      Result:=L_Clase.TMP_CON_ACUENTA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Cre_Crono_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Cre_Crono_det;
begin
    L_Clase:=TD_Cre_Crono_det.create;
    try
      Result:=L_Clase.Cre_Crono_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Ci_Cronograma_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Ci_Cronograma;
begin
    L_Clase:=TD_Ci_Cronograma.create;
    try
      Result:=L_Clase.Ci_Cronograma_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Plan_Activ_Clientes_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Tmp_Plan_Activ_Clientes;
begin
    L_Clase:=TD_Tmp_Plan_Activ_Clientes.create;
    try
      Result:=L_Clase.Tmp_Plan_Activ_Clientes_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Tmp_Rep_Solicitud_Genera(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_REP_SOLICITUD;
begin
    L_Clase:=TD_TMP_REP_SOLICITUD.create;
    try
      Result:=L_Clase.Tmp_Rep_Solicitud_Genera(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_BLOQUEO_CRE_Registra(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_BLOQUEO_CRE;
begin
    L_Clase:=TD_ADM_BLOQUEO_CRE.create;
    try
      Result:=L_Clase.ADM_BLOQUEO_CRE_Registra(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_ADM_BLOQUEO_CRE_Get_Cod_Bloqueo(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_BLOQUEO_CRE;
begin
    L_Clase:=TD_ADM_BLOQUEO_CRE.create;
    try
      Result:=L_Clase.ADM_BLOQUEO_CRE_Get_Cod_Bloqueo(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGO_USUARIOS_ENT_Lista(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_CARGO_USUARIOS_ENT;
begin
    L_Clase:=TD_ADM_CARGO_USUARIOS_ENT.create;
    try
      Result:=L_Clase.ADM_CARGO_USUARIOS_ENT_Lista(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_ADM_CARGO_USUARIOS_ENT_Actualiza(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_ADM_CARGO_USUARIOS_ENT;
begin
    L_Clase:=TD_ADM_CARGO_USUARIOS_ENT.create;
    try
      Result:=L_Clase.ADM_CARGO_USUARIOS_ENT_Actualiza(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CI_COBRANZA_CTAEXTERNA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_COBRANZA_CTAEXTERNA;
begin
    L_Clase:=TD_TMP_CI_COBRANZA_CTAEXTERNA.create;
    try
      Result:=L_Clase.TMP_CI_COBRANZA_CTAEXTERNA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CI_REP_CAPITALIZA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CI_REP_CAPITALIZA;
begin
    L_Clase:=TD_TMP_CI_REP_CAPITALIZA.create;
    try
      Result:=L_Clase.TMP_CI_REP_CAPITALIZA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Foto_Existe(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Foto;
begin
    L_Clase:=TD_Persona_Foto.create;
    try
      Result:=L_Clase.Persona_Foto_Existe(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_Persona_Foto_Estado(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Foto;
begin
    L_Clase:=TD_Persona_Foto.create;
    try
      Result:=L_Clase.Persona_Foto_Estado(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_Persona_Foto_Estado_update(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Persona_Foto;
begin
    L_Clase:=TD_Persona_Foto.create;
    try
      Result:=L_Clase.Persona_Foto_Estado_update(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_BIO_Consulta(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_BIO_Consulta;
begin
    L_Clase:=TD_TMP_BIO_Consulta.create;
    try
      Result:=L_Clase.TMP_BIO_Consulta(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_MON_Avance(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Monitoreo;
begin
    L_Clase:=TD_Monitoreo.create;
    try
      Result:=L_Clase.MON_Avance(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_MON_Info(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Monitoreo;
begin
    L_Clase:=TD_Monitoreo.create;
    try
      Result:=L_Clase.MON_Info(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_MON_Cancelar(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_Monitoreo;
begin
    L_Clase:=TD_Monitoreo.create;
    try
      Result:=L_Clase.MON_Cancelar(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CARTERA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CARTERA;
begin
    L_Clase:=TD_TMP_CRE_CARTERA.create;
    try
      Result:=L_Clase.TMP_CRE_CARTERA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CRE_CARTERA_ESTA_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CARTERA;
begin
    L_Clase:=TD_TMP_CRE_CARTERA.create;
    try
      Result:=L_Clase.TMP_CRE_CARTERA_ESTA_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CRE_CARTERA_Castigo_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CRE_CARTERA;
begin
    L_Clase:=TD_TMP_CRE_CARTERA.create;
    try
      Result:=L_Clase.TMP_CRE_CARTERA_Castigo_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CON_BALANCE_Procesa(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_BALANCE;
begin
    L_Clase:=TD_TMP_CON_BALANCE.create;
    try
      Result:=L_Clase.TMP_CON_BALANCE_Procesa(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CON_BALANCE_8COLUMNAS(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_BALANCE;
begin
    L_Clase:=TD_TMP_CON_BALANCE.create;
    try
      Result:=L_Clase.TMP_CON_BALANCE_8COLUMNAS(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CON_BALANCE_IB(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_BALANCE;
begin
    L_Clase:=TD_TMP_CON_BALANCE.create;
    try
      Result:=L_Clase.TMP_CON_BALANCE_IB(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CONAD_Detalle(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CONAD;
begin
    L_Clase:=TD_TMP_CONAD.create;
    try
      Result:=L_Clase.TMP_CONAD_Detalle(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CON_LD_LDiario_Excel(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_LD;
begin
    L_Clase:=TD_TMP_CON_LD.create;
    try
      Result:=L_Clase.TMP_CON_LD_LDiario_Excel(L_Param);
    finally
      L_Clase.free;
    end;
end;

Function TSM.Update_TMP_CON_LD_LDiario(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_LD;
begin
    L_Clase:=TD_TMP_CON_LD.create;
    try
      Result:=L_Clase.TMP_CON_LD_LDiario(L_Param);
    finally
      L_Clase.free;
    end;
end;
Function TSM.Update_TMP_CON_LD_LDiario_02(L_Param:TJSONObject): TJSONValue;
var
  L_Clase:TD_TMP_CON_LD;
begin
    L_Clase:=TD_TMP_CON_LD.create;
    try
      Result:=L_Clase.TMP_CON_LD_LDiario_02(L_Param);
    finally
      L_Clase.free;
    end;
end;

end.




