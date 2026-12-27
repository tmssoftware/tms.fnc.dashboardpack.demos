program TMSWeb_FNCEnergyControlRoom;

uses
  WEBLib.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Real-world cases\Energy Control Room\UDemo.pas' {Form1: TWebForm} {*.html},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas',
  UEnergyData in '..\..\..\Shared Code\Business Logic\Energy Data\UEnergyData.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
