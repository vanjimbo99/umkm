unit Request;

interface

uses Diretory, System.Net.HttpClientComponent,System.Net.HttpClient,System.Net.URLClient, system.Classes;

type
  TRequest = class(TObject)
  public
  var
    HTTP: TNetHTTPClient;
    constructor create();

    function GET(service: string;token:string): string;
    function DELETE(service: string;token:String): string;
    function POST(service: string; parameter: TStringList;token:String): string;
    function PUT(service: string;parameter: TStringStream;token:String):string;
  end;

implementation

{ TRequest }

constructor TRequest.create;
begin
  HTTP := TNetHTTPClient.create(nil);
end;



function TRequest.GET(service: string;token:string): string;
var
  mymem: TStringStream;
begin
      mymem := TStringStream.Create;
      try
        HTTP.CustomHeaders['xsig']:='vj '+token;
        HTTP.GET(TDiretory.ServiceWEB + service,mymem,nil);
        Result:=mymem.DataString;
      finally
         mymem.Free;
      end;
end;



function TRequest.POST(service: string; parameter: TStringList;token:String): string;
var
  mymem: TStringStream;
begin
try
 mymem := TStringStream.Create;
 try
    HTTP.CustomHeaders['xtoken']:='vj '+token;
    HTTP.Post(TDiretory.ServiceWEB + service, parameter, mymem,nil);
    Result := mymem.DataString;
  finally
     mymem.Free;
  end;
finally
  HTTP.Free;
end;
end;


function TRequest.PUT(service: string; parameter: TStringStream;token:String): string;
var
  mymem: TStringStream;
begin
 try
   HTTP.ContentType:='application/x-www-form-urlencoded';

   mymem := TStringStream.Create;
  try
    HTTP.CustomHeaders['xtoken']:='vj '+token;
    HTTP.PUT(TDiretory.ServiceWEB + service, parameter, mymem,nil);
    Result := mymem.DataString;
  finally
     mymem.Free;
  end;
 finally
   HTTP.Free;
 end;
end;

function TRequest.DELETE(service: string;token:String): string;
var
  mymem: TStringStream;
begin
 try
  mymem := TStringStream.Create;
  try
    HTTP.CustomHeaders['xtoken']:='vj '+token;
    HTTP.DELETE(TDiretory.ServiceWEB + service,mymem,nil);
    Result := mymem.DataString;
  finally
     mymem.Free;
  end;
 finally
   HTTP.Free;
 end;
end;
end.
