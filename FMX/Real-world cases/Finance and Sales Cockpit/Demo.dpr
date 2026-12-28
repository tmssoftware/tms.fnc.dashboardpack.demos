program Demo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Real-world cases\Finance and Sales Cockpit\UDemo.pas' {Form1},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas',
  USalesData in '..\..\..\Shared Code\Business Logic\Sales Data\USalesData.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
