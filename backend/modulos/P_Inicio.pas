unit P_Inicio;

interface

uses
  Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.AppEvnts, Vcl.StdCtrls, IdHTTPWebBrokerBridge, IdGlobal, Web.HTTPApp,
  dxGDIPlusClasses, Vcl.ExtCtrls, Vcl.Imaging.pngimage;

type
  TFrm_Server = class(TForm)
    ButtonStart: TButton;
    ButtonStop: TButton;
    EditPort: TEdit;
    Label1: TLabel;
    ApplicationEvents1: TApplicationEvents;
    ButtonOpenBrowser: TButton;
    Image1: TImage;
    Lbl_Version: TLabel;
    Lbl_Produccion: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure ApplicationEvents1Idle(Sender: TObject; var Done: Boolean);
    procedure ButtonStartClick(Sender: TObject);
    procedure ButtonStopClick(Sender: TObject);
    procedure ButtonOpenBrowserClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FServer: TIdHTTPWebBrokerBridge;
    procedure StartServer;
    procedure StoptServer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frm_Server: TFrm_Server;

implementation

{$R *.dfm}

uses
  WinApi.Windows, Winapi.ShellApi, Datasnap.DSSession, UG_Global;

procedure TFrm_Server.ApplicationEvents1Idle(Sender: TObject; var Done: Boolean);
begin
  ButtonStart.Enabled := not FServer.Active;
  ButtonStop.Enabled := FServer.Active;
  EditPort.Enabled := not FServer.Active;
end;

procedure TFrm_Server.ButtonOpenBrowserClick(Sender: TObject);
var
  LURL: string;
begin
  StartServer;
  LURL := Format('http://localhost:%s', [EditPort.Text]);
  ShellExecute(0,
        nil,
        PChar(LURL), nil, nil, SW_SHOWNOACTIVATE);
end;

procedure TFrm_Server.ButtonStartClick(Sender: TObject);
begin
  StartServer;
  if gb_produccion then
     self.Color:=$00403c38//clWebGreenYellow
  else
     self.Color:=clGreen;
end;

procedure TerminateThreads;
begin
  if TDSSessionManager.Instance <> nil then
    TDSSessionManager.Instance.TerminateAllSessions;
end;

procedure TFrm_Server.ButtonStopClick(Sender: TObject);
begin
  StoptServer;
end;

procedure TFrm_Server.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 StoptServer;
end;

procedure TFrm_Server.FormCreate(Sender: TObject);
begin
  /////////////////////////
  Gb_Produccion:=true;
  ////////////////////////
  if Gb_produccion then
  begin
    editport.Text:='8081';
    lbl_produccion.Caption:='PRODUCCIÓN';
  end else
  begin
    editport.Text:='8085';
    lbl_produccion.Caption:='REVISION-PRUEBAS';
  end;
  self.Color:=$00403c38;
  FServer := TIdHTTPWebBrokerBridge.Create(Self);
  LBl_Version.Caption:=Gs_App_Update;
  //'04/03/2025-1000';

  StartServer;
  if gb_produccion then
     self.Color:=$00403c38//clWebGreenYellow
  else
     self.Color:=clGreen;

end;

procedure TFrm_Server.StoptServer;
begin
  TerminateThreads;
  FServer.Active := False;
  FServer.Bindings.Clear;
  self.Color:=clred;
end;

procedure TFrm_Server.StartServer;
begin
  if not FServer.Active then
  begin
    FServer.Bindings.Clear;
    FServer.DefaultPort := StrToInt(EditPort.Text);
    FServer.KeepAlive:=false;
    FServer.Active := True;
  end;
end;

end.
