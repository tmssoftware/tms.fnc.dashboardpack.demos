program TMSWeb_FNCFinanceSalesCockpit;

uses
  WEBLib.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Real-world cases\Finance and Sales Cockpit\UDemo.pas' {Form1: TWebForm} {*.html},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas',
  USalesData in '..\..\..\Shared Code\Business Logic\Sales Data\USalesData.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
