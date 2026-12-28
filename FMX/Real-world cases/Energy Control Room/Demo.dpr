program Demo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Real-world cases\Energy Control Room\UDemo.pas' {Form1},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas',
  UEnergyData in '..\..\..\Shared Code\Business Logic\Energy Data\UEnergyData.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
