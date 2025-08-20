program ISF;

uses
  System.StartUpCopy,
  FMX.Forms,
  umain in 'umain.pas' {fmain},
  Diretory in 'Diretory.pas',
  Request in 'Request.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(Tfmain, fmain);
  Application.Run;
end.
