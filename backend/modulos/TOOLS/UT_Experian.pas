// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : https://servicesesb.experian.com.pe/dhws/services/DHService?wsdl
//  >Import : https://servicesesb.experian.com.pe/dhws/services/DHService?wsdl>0
// Encoding : UTF-8
// Version  : 1.0
// (27/01/2022 19:36:01 - - $Rev: 106319 $)
// ************************************************************************ //

unit UT_Experian;

interface

uses Soap.InvokeRegistry, Soap.SOAPHTTPClient, System.Types, Soap.XSBuiltIns,System.Classes;

type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Embarcadero types; however, they could also
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:string          - "http://schemas.xmlsoap.org/soap/encoding/"[]
  TWSDebugger = class(TObject)
  public
     procedure BeforeExecute(const MethodName: string; SOAPRequest: TStream);
  end;


  HCException          = class;                 { "http://exceptions.hc.util.dc.com"[Flt][GblCplx] }



  // ************************************************************************ //
  // XML       : HCException, global, <complexType>
  // Namespace : http://exceptions.hc.util.dc.com
  // Info      : Fault
  // ************************************************************************ //
  HCException = class(ERemotableException)
  private
  published
  end;


  // ************************************************************************ //
  // Namespace : http://ws.hc.dc.com
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : rpc
  // use       : encoded
  // binding   : ServicioHistoriaCreditoSoapBinding
  // service   : ServicioHistoriaCredito
  // port      : ServicioHistoriaCredito
  // URL       : https://servicesesb.experian.com.pe/dhws/services/DHService
  // ************************************************************************ //
  HCServiceImpl = interface(IInvokable)
  ['{4304E1AA-7B79-4FD2-EA24-4491DA273909}']
    function  customConsultar(const idsus: string; const clasus: string; const tipoid: string; const id: string; const papellido: string; const conf: string
                              ): string; stdcall;
    function  consultarNombres(const tipoid: string; const papellido: string; const sapellido: string; const pnombre: string; const snombre: string): string; stdcall;
    function  consultar(const idsus: string; const clasus: string; const tipoid: string; const id: string; const papellido: string; const paramFormulario: string
                        ): string; overload;  stdcall;
    function  consultar(const idsus: string; const clasus: string; const tipoid: string; const id: string; const papellido: string): string; overload;  stdcall;

  end;
//  procedure BeforeExecute(const MethodName: string; SOAPRequest: TStream);
  function GetHCServiceImpl(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): HCServiceImpl;



implementation
  uses System.SysUtils;

procedure TWSDebugger.BeforeExecute(const MethodName: string;
SOAPRequest: TStream);
// graba el debugger .pr.
var
   Xml:TStringList;
   ss: tstringstream;
begin
   Xml := TStringList.Create;
   ss := tStringStream.create('');
   try
      SOAPRequest.Position := 0;
      ss.CopyFrom(SOAPRequest, SOAPRequest.Size);
      Xml.text := ss.DataString;
      Xml.SaveToFile( 'c:\temp\send.xml' );
   except
   end;
   ss.free;
   Xml.Free;
end;

function GetHCServiceImpl(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): HCServiceImpl;
const
  defWSDL = 'https://servicesesb.experian.com.pe/dhws/services/DHService?wsdl';
  defURL  = 'https://servicesesb.experian.com.pe/dhws/services/DHService';
  defSvc  = 'ServicioHistoriaCredito';
  defPrt  = 'ServicioHistoriaCredito';
var
  RIO: THTTPRIO;
  MiWSFEDbg : TWSDebugger;
begin
  MiWSFEDbg := TWSDebugger.create;
  Result := nil;
  if (Addr = '') then
  begin
    if UseWSDL then
      Addr := defWSDL
    else
      Addr := defURL;
  end;
  if HTTPRIO = nil then
    RIO := THTTPRIO.Create(nil)
  else
    RIO := HTTPRIO;
  RIO.OnBeforeExecute := MiWSFEDbg.BeforeExecute;
  try
    Result := (RIO as HCServiceImpl);
    if UseWSDL then
    begin
      RIO.WSDLLocation := Addr;
      RIO.Service := defSvc;
      RIO.Port := defPrt;
    end else
      RIO.URL := Addr;
  finally
    if (Result = nil) and (HTTPRIO = nil) then
      RIO.Free;
  end;
end;



initialization
  { HCServiceImpl }
  InvRegistry.RegisterInterface(TypeInfo(HCServiceImpl), 'http://ws.hc.dc.com', 'UTF-8');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(HCServiceImpl), '');
  RemClassRegistry.RegisterXSClass(HCException, 'http://exceptions.hc.util.dc.com', 'HCException');

end.