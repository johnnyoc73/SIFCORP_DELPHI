unit UT_Tools;

interface
//uses SeBase64, SeAES256, SeEasyAES;

{$IFDEF MSWINDOWS}
  uses AESObj,miscobj,VCL.dialogs,Winapi.Windows,System.SysUtils,
  CryptBase, CryptoConst;
{$ENDIF}
{$IFDEF ANDROID}
  uses AESObj,miscobj,FMX.dialogs;
{$ENDIF}

type
  TT_Tools = class
  public
    Function Encripta(Ls_dato:String):String;
    Function DesEncripta(Ls_dato:String):String;
    Function DesEncripta2(Ls_dato:String;var Ls_desco:string):integer;
    Function Genera:String;
    Function SerialNum(FDrive:String) :String;
    constructor create;
  end;

implementation
const
  Fs='ABCDEFGHIJKLMNOPQRSTWYZ-0123456789XV';

constructor TT_Tools.create;
begin
inherited Create;
end;

Function TT_Tools.Genera:String;
var
Ls_NomEncripta:String;
begin

Ls_NomEncripta:=copy(Fs,10,1) + copy(Fs,25,1)+ copy(Fs,3,1)+
 copy(Fs,24,1)+ copy(Fs,1,1)+ copy(Fs,26,1)+ copy(Fs,25,1)+ copy(Fs,13,1)+
 copy(Fs,29,1)+ copy(Fs,28,1)+ copy(Fs,5,1)+ copy(Fs,33,1)+ copy(Fs,30,1)+
 copy(Fs,20,1)+ copy(Fs,27,1)+ copy(Fs,30,1)+ copy(Fs,19,1)+ copy(Fs,26,1)+
 copy(Fs,25,1)+ copy(Fs,18,1)+ copy(Fs,29,1)+ copy(Fs,28,1)+ copy(Fs,10,1)+
 copy(Fs,33,1)+ copy(Fs,30,1)+ copy(Fs,10,1)+ copy(Fs,27,1)+ copy(Fs,30,1)+
 copy(Fs,24,1)+ copy(Fs,10,1)+ copy(Fs,25,1)+ copy(Fs,3,1);

result:=Ls_NomEncripta;
end;

Function TT_Tools.Encripta(Ls_dato:String):String;
var
Aes: TAESEncryption;
Ls_Clave:String;
begin
  aes:= TAESEncryption.Create;
  try
  aes.AType:= atCBC;
  aes.KeyLength:= kl256;
  aes.Key:= Genera;
  aes.InputFormat:=TConvertType.raw;
  aes.OutputFormat:=TConvertType.base64;
  Ls_Clave:= aes.Encrypt(Ls_dato);
  result:=ls_Clave;
  finally
    aes.Free;
  end;
end;

Function TT_Tools.DesEncripta(Ls_dato:String):String;
var
 Laes: TAESEncryption;
 Ls_Clave: string;
 Conv: TConvert;
begin
    Laes:= TAESEncryption.Create;
    Conv := TConvert.Create();
    try
       try
        Laes.AType:=              atCBC;
        Laes.KeyLength:=          kl256;
        Laes.Unicode :=           yesUni;
        Laes.Key:=                Genera;
        Laes.inputFormat :=       TConvertType.base64;
        Laes.OutputFormat :=      TConvertType.raw;
        Laes.Decrypt( Ls_Dato,Ls_Clave);
       except
        showmessage('Licencia NO Reconocida');
       end;
    finally
      Conv.Free;
      Laes.Free;
    end;
    result:=Ls_Clave;
end;

Function TT_Tools.DesEncripta2(Ls_dato:String;var Ls_desco:string):integer;
var
Aes: TAESEncryption;
Li_Estado:integer;
begin
  Li_Estado:=1;
  try
    aes:= TAESEncryption.Create;
    try
      aes.AType:= atCBC;
      aes.KeyLength:= kl256;
      aes.Key:= Genera;
      aes.OutputFormat:=base64;
      Ls_Desco:= aes.Decrypt (Ls_dato);
    finally
      aes.Free;
    end;
    result:=Li_Estado;
  except
  on E:Exception do
    begin
       result:=0;
    end;
  end;
end;


Function TT_Tools.SerialNum(FDrive:String) :String;
Var
Serial:DWord;
DirLen,Flags: DWord;
DLabel : Array[0..11] of Char;
begin
Try
GetVolumeInformation(PChar(FDrive+':\'),dLabel,12,@Serial,DirLen,Flags,nil,0);
Result := IntToHex(Serial,8);
Except Result :='';
end;
end;


end.
