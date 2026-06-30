unit JOC.Conexion2;

interface

uses
  System.SysUtils, System.Classes, System.Json,
  Datasnap.DSServer, Datasnap.DSAuth,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.Oracle, FireDAC.Phys.OracleDef,
  FireDAC.VCLUI.Wait, FireDAC.Comp.Client, FireDAC.DApt;

type
  TConexion = class
  private
    FDC: TFDConnection;
    class var FDriverLink: TFDPhysOracleDriverLink;
    class var FDriverInitialized: Boolean;
    class procedure InitializeDriver;
    class procedure FinalizeDriver;
    procedure ConfigureConnection;
  public
    constructor Create;
    destructor Destroy; override;
    function Get_Conexion: TFDConnection;
    procedure BeginTrans;
    procedure CommitTrans;
    procedure RollbackTrans;
  end;

implementation

uses UG_Global;

const
  POOL_NAME = 'Oracle_Pool2';
  ORACLE_HOME = 'C:\Oracle_Drivers_19';

class procedure TConexion.InitializeDriver;
begin
  if not FDriverInitialized then
  begin
    // Inicializar el driver Oracle una sola vez para toda la aplicación
    FDriverLink := TFDPhysOracleDriverLink.Create(nil);
    FDriverLink.NLSLang := 'AMERICAN_AMERICA.WE8ISO8859P15';
    FDriverLink.VendorHome := ORACLE_HOME;
    FDriverLink.tnsAdmin := ORACLE_HOME;

    // Configurar FDManager
    if not FDManager.Active then
    begin
      // Verificar si la definición ya existe
      if FDManager.ConnectionDefs.FindConnectionDef(POOL_NAME) = nil then
      begin
        with FDManager.ConnectionDefs.AddConnectionDef do
        begin
          Name := POOL_NAME;
          Params.DriverID := 'Ora';
          Params.Database := 'JOC';
        {$IFDEF DEBUG}
          Params.UserName := 'SIFPRUEBA';
          Params.Password := 'sifprueba';
         {$ELSE}
          Params.UserName := 'SIFARARIWA';
          Params.Password := 'sifarariwa';
         {$ENDIF }


          // Configurar parámetros de pooling optimizados
          Params.Add('Pooled=True');
          Params.Add('POOL_MaximumItems=50');
          Params.Add('POOL_CleanupTimeout=60000');    // 60 segundos para limpieza
          Params.Add('POOL_ExpireTimeout=120000');    // 2 minutos para expiración
          Params.Add('POOL_ExpirationCheck=120000');  // Verificar cada 2 minutos
          Params.Add('POOL_AcquireRetryCount=3');     // Reintentos si no hay conexiones disponibles
          Params.Add('POOL_AcquireRetryDelay=200');   // Milisegundos entre reintentos

          // Optimización de rendimiento
          Params.Add('FetchOptions.Mode=fmAll');      // Optimización para grandes conjuntos de datos
          Params.Add('ResourceOptions.DirectExecute=True'); // Ejecución directa cuando sea posible
        end;
      end;
      FDManager.Active := True;
    end;

    FDriverInitialized := True;
  end;
end;

class procedure TConexion.FinalizeDriver;
begin
  if FDriverInitialized then
  begin
    if Assigned(FDriverLink) then
      FreeAndNil(FDriverLink);
    FDriverInitialized := False;
  end;
end;

procedure TConexion.ConfigureConnection;
begin
  FDC := TFDConnection.Create(nil);
  FDC.ConnectionDefName := POOL_NAME;
  FDC.LoginPrompt := False;

  // Configuración para optimizar el rendimiento
  FDC.ResourceOptions.AutoConnect := False;  // Conexión explícita
  FDC.TxOptions.Isolation := xiReadCommitted; // Nivel de aislamiento
  FDC.ResourceOptions.AutoReconnect := True;  // Reconexión automática
  FDC.ResourceOptions.KeepConnection := True; // Mantener la conexión

  // Configuración de transacciones
  FDC.TxOptions.EnableNested := False;       // No permitir transacciones anidadas
  //FDC.TxOptions.StopOnAError := True;        // Detener en error de auto-confirmación

  FDC.Connected := True;
end;

constructor TConexion.Create;
begin
  inherited Create;

  // Inicializar el driver si no está inicializado
  InitializeDriver;

  // Configurar la conexión
  ConfigureConnection;
end;

destructor TConexion.Destroy;
begin
  if Assigned(FDC) then
  begin
    try
      if FDC.InTransaction then
        FDC.Rollback;
      FDC.Connected := False;
    except
      // Ignora errores de desconexión
    end;
    FreeAndNil(FDC);
  end;

  inherited;
end;

function TConexion.Get_Conexion: TFDConnection;
begin
  // Verificar si la conexión se perdió y reconectar si es necesario
  if Assigned(FDC) and (not FDC.Connected) then
    FDC.Connected := True;

  Result := FDC;
end;

procedure TConexion.BeginTrans;
begin
  if not FDC.InTransaction then
    FDC.StartTransaction;
end;

procedure TConexion.CommitTrans;
begin
  if FDC.InTransaction then
    FDC.Commit;
end;

procedure TConexion.RollbackTrans;
begin
  if FDC.InTransaction then
    FDC.Rollback;
end;

initialization
  TConexion.FDriverInitialized := False;

finalization
  // Liberar recursos al finalizar
  TConexion.FinalizeDriver;
  if FDManager.Active then
    FDManager.Active := False;

end.


