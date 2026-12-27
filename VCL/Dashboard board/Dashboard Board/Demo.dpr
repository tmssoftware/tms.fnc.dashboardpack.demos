program Demo;

uses
  Vcl.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Dashboard board\Dashboard Board\UDemo.pas' {Form1},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
