program Demo;

uses
  Vcl.Forms,
  UDemo in '..\..\Shared Code\Form Unit\Operations Dashboard\UDemo.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
