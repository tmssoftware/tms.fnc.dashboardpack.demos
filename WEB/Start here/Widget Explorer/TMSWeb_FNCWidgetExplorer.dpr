program TMSWeb_FNCWidgetExplorer;

uses
  WEBLib.Forms,
  UDemo in '..\..\..\Shared Code\Form Unit\Start here\Widget Explorer\UDemo.pas' {Form1: TWebForm} {*.html},
  UDemoPage in '..\..\..\Shared Code\Business Logic\Demo Page\UDemoPage.pas',
  UWidgetCatalog in '..\..\..\Shared Code\Business Logic\Widget Catalog\UWidgetCatalog.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
