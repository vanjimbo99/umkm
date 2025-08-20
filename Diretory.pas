unit Diretory;

interface

type
  TDiretory = class(TObject)
    class function ServiceWEB: String;
  end;

implementation

{ TDiretoryt }

uses umain;

class function TDiretory.ServiceWEB: String;
begin
  Result := 'http://localhost/umkm/';
end;

end.
