unit UT_Get_Datos;

interface
 uses Json,SysUtils,data.db,Datasnap.DBClient;

 Function F_GetDataset(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;Li_url:integer = 0):Tdataset;
 Function F_Execute(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;Li_url:integer = 0):integer;
 Function F_GetExecute(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var Ls_Param1:string;Li_url:integer = 0):integer;
 Function F_GetField(L_Datos:TJSONObject;Ls_Funcion:String):string;
 Function F_GetFieldPack(L_Datos:TJSONObject;Ls_Funcion:String):string;
 Function F_GetXMLWebservice(L_Datos:TJSONObject;Ls_Funcion:String):string;
 Function F_GetExecute_Arr2(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String;var Ls_Param1:string):integer;
 Function F_GetExecute_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String):integer;
 Function F_GetDataSet_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String):Tdataset;
 Function F_GetCLientDataset(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String):TClientDataSet;
 Function F_GetCLientDataset_Json(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
 Function F_GetExecute_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):integer;
 Function F_GetDataset_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):Tdataset;
 Function F_GetDataset_JSon_V2(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var L_OutDatos2:TJSONValue;var Ls_Mensaje:String):Tdataset;
 //Function F_GetDataset_GetJson(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):Tdataset;
 implementation

uses U_Response_Cliente;//, JsonToDataSet;

Function F_GetXMLWebservice(L_Datos:TJSONObject;Ls_Funcion:String):string;
var
  Li_Estado:Integer;
  Ls_Mensaje:String;
  L_JsonValue:TJSONValue;
  L_Response:TD_XResponse;
  L_JsonObj:TJSONObject;
begin
    result:='';
    L_Response:=TD_Xresponse.create;
    try
      Li_Estado:=L_Response.F_GetDatos_JsonValue(L_Datos,Ls_Funcion,Ls_Mensaje,L_JsonValue);
      if Li_Estado=1 then
      begin
            if Assigned(L_JSONValue) then
            begin
                L_JsonObj := L_JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  result:=L_JsonObj.Getvalue('datos').value;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end;
    finally
      L_Response.free;
    end;
end;


Function F_GetField(L_Datos:TJSONObject;Ls_Funcion:String):string;
var
  Ls_Mensaje:String;
  L_Response:TD_XResponse;
  L_DS:Tdataset;
  Ls_Dato:string;
begin
    Ls_Dato:='';
    result:='';
    L_Response:=TD_Xresponse.create;
    try
      L_DS:=L_Response.F_GetDatos_Dataset_V2(L_Datos,Ls_Funcion,Ls_Mensaje);
      try
        if not L_DS.eof then
        begin
           Ls_Dato:=L_Ds.fields[0].asstring;
        end
        else if Ls_Mensaje<>'' then
           //showmessage(L_Ds.FieldByName('MENSAJE').AsString);
      finally
        L_DS.free;
      end;
    finally
      L_Response.free;
    end;
    result:=Ls_Dato;
end;


Function F_GetFieldPack(L_Datos:TJSONObject;Ls_Funcion:String):string;
var
  Li_Estado:Integer;
  Ls_Mensaje:String;
  L_JsonValue:TJSONValue;
  L_Response:TD_XResponse;
  L_JsonObj:TJSONObject;
begin
    result:='';
    L_Response:=TD_Xresponse.create;
    try
      Li_Estado:=L_Response.F_GetDatos_JsonValue(L_Datos,Ls_Funcion,Ls_Mensaje,L_JsonValue);
      if Li_Estado=1 then
      begin
            if Assigned(L_JSONValue) then
            begin
                L_JsonObj := L_JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  result:=L_JsonObj.Getvalue('param1').value;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Ls_Mensaje:='Error: Response sin información';
            end;
      end;
    finally
      L_Response.free;
    end;
end;


Function F_Execute(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;Li_url:integer = 0):integer;
var
  Li_Estado:Integer;
  L_JsonValue:TJSONValue;
  L_Response:TD_XResponse;
  L_JsonObj:TJSONObject;
begin
    Li_Estado:=0;
    L_Response:=TD_Xresponse.create;
    try
      Li_Estado:=L_Response.F_GetDatos_JsonValue(L_Datos,Ls_Funcion,Ls_Mensaje,L_JsonValue,Li_url);
      if Li_Estado=1 then
      begin
          L_JsonObj := L_JsonValue as TJSONObject;
          if Assigned(L_JsonObj) then
          begin
            Li_Estado:=strtointdef(L_JsonObj.GetValue('estado').value,0);
            Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
          end;
      end;
    finally
      L_Response.free;
    end;
  result:=Li_Estado;
end;

Function F_GetExecute(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;var Ls_Param1:string;Li_url:integer = 0):integer;
var
  Li_Estado:Integer;
  L_JsonValue:TJSONValue;
  L_Response:TD_XResponse;
  L_JsonObj:TJSONObject;
begin
    Li_Estado:=0;
    L_Response:=TD_Xresponse.create;
    try
      Li_Estado:=L_Response.F_GetDatos_JsonValue(L_Datos,Ls_Funcion,Ls_Mensaje,L_JsonValue,Li_Url);
      if Li_Estado=1 then
      begin
            if Assigned(L_JSONValue) then
            begin
                L_JsonObj := L_JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  Ls_Param1:=L_JsonObj.Getvalue('param1').value;
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end;
    finally
      L_Response.free;
    end;
  result:=Li_Estado;
end;

Function F_GetExecute_Arr2(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String;var Ls_Param1:string):integer;
var
  Li_Estado:Integer;
  L_JsonValue:TJSONValue;
  L_Response:TD_XResponse;
  L_JsonObj:TJSONObject;
begin
    Li_Estado:=0;
    L_Response:=TD_Xresponse.create;
    try
      Li_Estado:=L_Response.F_GetDatos_JsonValue_Arr(L_Datos,Ls_Funcion,Ls_Mensaje,L_JsonValue);
      if Li_Estado=1 then
      begin
            if Assigned(L_JSONValue) then
            begin
                L_JsonObj := L_JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  Ls_Param1:=L_JsonObj.Getvalue('param1').value;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end;
    finally
      L_Response.free;
    end;
  result:=Li_Estado;
end;

Function F_GetExecute_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String):integer;
var
  Li_Estado:Integer;
  L_JsonValue:TJSONValue;
  L_Response:TD_XResponse;
  L_JsonObj:TJSONObject;
begin
    Li_Estado:=0;
    L_Response:=TD_Xresponse.create;
    try
      Li_Estado:=L_Response.F_GetDatos_JsonValue_Arr(L_Datos,Ls_Funcion,Ls_Mensaje,L_JsonValue);
      if Li_Estado=1 then
      begin
            if Assigned(L_JSONValue) then
            begin
                L_JsonObj := L_JSONValue as TJSONObject;
                if L_JsonObj.Getvalue('estado').value='1' then
                begin
                  //Ls_Param1:=L_JsonObj.Getvalue('param1').value;
                  Li_Estado:=1;
                end else
                  Ls_Mensaje:=L_JsonObj.GetValue('mensaje').value;
            end else
            begin
             Li_Estado:=0;
             Ls_Mensaje:='Error: Response sin información';
            end;
      end;
    finally
      L_Response.free;
    end;
  result:=Li_Estado;
end;

Function F_GetDataSet_Arr(L_Datos:TJSONArray;Ls_Funcion:String;var Ls_Mensaje:String):Tdataset;
var
  L_Response:TD_XResponse;
  L_DS:Tdataset;
  Ls_Dato:string;
begin
  result:=nil;
  L_Response:=TD_Xresponse.create;
  try
    Result:=L_Response.F_GetDatos_Dataset_Arr(L_Datos,Ls_Funcion,Ls_Mensaje);
  finally
    L_Response.free;
  end;
end;

Function F_GetDataset_JSon_V2(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var L_OutDatos2:TJSONValue;var Ls_Mensaje:String):Tdataset;
var
  L_Response:TD_XResponse;
  L_DS:Tdataset;
  Ls_Dato:string;
begin
  result:=nil;
  L_Response:=TD_Xresponse.create;
  try
    Result:=L_Response.F_GetDatos_Dataset_Json_v2(L_Datos,Ls_Funcion,L_OutDatos,L_OutDatos2,Ls_Mensaje);
    L_OutDatos:=TJSONObject.ParseJSONValue(L_OutDatos.ToString) as TJSONValue;
    if L_OutDatos2<>nil then
       L_OutDatos2:=TJSONObject.ParseJSONValue(L_OutDatos2.ToString) as TJSONValue;
  finally
    L_Response.free;
  end;
end;

Function F_GetDataset_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):Tdataset;
var
  L_Response:TD_XResponse;
  L_DS:Tdataset;
  Ls_Dato:string;
begin
  result:=nil;
  L_Response:=TD_Xresponse.create;
  try
    Result:=L_Response.F_GetDatos_Dataset_Json(L_Datos,Ls_Funcion,L_OutDatos,Ls_Mensaje);
    L_OutDatos:=TJSONObject.ParseJSONValue(L_OutDatos.ToString) as TJSONValue;
  finally
    L_Response.free;
  end;
end;

Function F_GetDataset(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String;Li_url:integer = 0):Tdataset;
var
  L_Response:TD_XResponse;
  Ls_Dato:string;
begin
  result:=nil;
  L_Response:=TD_Xresponse.create;
  try
    Result:=L_Response.F_GetDatos_Dataset_V2(L_Datos,Ls_Funcion,Ls_Mensaje,Li_url);
  finally
    L_Response.free;
  end;
end;

Function F_GetCLientDataset(L_Datos:TJSONObject;Ls_Funcion:String;var Ls_Mensaje:String):TClientDataSet;
var
  L_Response:TD_XResponse;
  L_DS:Tdataset;
  Ls_Dato:string;
begin
  result:=nil;
  L_Response:=TD_Xresponse.create;
  try
    Result:=L_Response.F_GetDatos_Dataset_V2(L_Datos,Ls_Funcion,Ls_Mensaje);
  finally
    L_Response.free;
  end;
end;

Function F_GetCLientDataset_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):TClientDataSet;
var
  L_Response:TD_XResponse;
  L_DS:Tdataset;
  Ls_Dato:string;
begin
  result:=nil;
  L_Response:=TD_Xresponse.create;
  try
    Result:=L_Response.F_GetDatos_ClientDataset_Json(L_Datos,Ls_Funcion,L_OutDatos,Ls_Mensaje);
  finally
    L_Response.free;
  end;
end;

Function F_GetExecute_JSon(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):integer;

var
  L_Response:TD_XResponse;
begin
    L_Response:=TD_Xresponse.create;
    try
      Result:=L_Response.F_GetExecute_Json(L_Datos,Ls_Funcion,L_OutDatos,Ls_Mensaje);
      if L_OutDatos<>nil then
         L_OutDatos:=TJSONObject.ParseJSONValue(L_OutDatos.ToString) as TJSONValue;
    finally
      L_Response.free;
    end;
end;

//Function F_GetDataset_GetJson(L_Datos:TJSONObject;Ls_Funcion:String;var L_OutDatos:TJSONValue;var Ls_Mensaje:String):Tdataset;
//var
//  L_Response:TD_XResponse;
//  L_DS:Tdataset;
//  Ls_Dato:string;
//begin
//  result:=nil;
//  L_Response:=TD_Xresponse.create;
//  try
//    Result:=L_Response.F_GetDataset_GetJson(L_Datos,Ls_Funcion,L_OutDatos,Ls_Mensaje);
//  finally
//    L_Response.free;
//  end;
//end;

end.

