program TMSWeb_FNCGaugesAndScales;

uses
  WEBLib.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Widgets\Gauges and Scales\UDemo.pas' {Form1: TWebForm} {*.html},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
