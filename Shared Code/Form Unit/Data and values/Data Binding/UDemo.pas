unit UDemo;

{ TMS FNC Dashboard Pack - Data Binding

  A gauge, a bullet graph and a sparkline that read one data set. Move to another row, change a number or add a row,
  and the widgets follow.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetSparkline,
  VCL.TMSFNCDataBinding, Data.DB,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCTypes,
  FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCTheme, FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetGauge,
  FMX.TMSFNCWidgetGraphicsTypes, FMX.TMSFNCWidgetSparkline, FMX.TMSFNCDataBinding, Data.DB,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetSparkline, WEBLib.TMSFNCDataBinding, DB,
  {$ENDIF}
  UDemoPage, UDemoData;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Binder: TTMSFNCDataBinder;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    Side: TDemoBar;
    SideLine: TDemoBar;
    SidePanel: TDemoPanel;
    DataLabel: TLabel;
    DataBox: TPaintBox;
    EditRow: TDemoPanel;
    ValueLabel: TLabel;
    ValueEdit: TEdit;
    TargetLabel: TLabel;
    TargetEdit: TEdit;
    ButtonRow: TDemoPanel;
    PreviousButton: TButton;
    NextButton: TButton;
    AddButton: TButton;
    HintBar: TDemoBar;
    HintLabel: TLabel;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    Dial: TTMSFNCWidgetGauge;
    Bullet: TTMSFNCWidgetBulletGraph;
    Spark: TTMSFNCWidgetSparkline;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure DataBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure DataBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
    procedure NumberEditChange(Sender: TObject);
    procedure PreviousButtonClick(Sender: TObject);
    procedure NextButtonClick(Sender: TObject);
    procedure AddButtonClick(Sender: TObject);
  private
    FPage: TDemoPage;
    FData: TDemoDataSet;
    FSource: TDataSource;
    // the texts of the table, a row per record
    FRows: array of array of string;
    // the edits are filled from the current row, not typed in
    FShowing: Boolean;
    procedure CreateData;
    procedure ConnectWidgets;
    procedure AddRow(const AMonth: string; AValue, ATarget: Double);
    procedure DataScrolled(DataSet: TDataSet);
    procedure ReadRows;
    function RowHeight: Single;
    procedure SetNumber(const AField, AText: string);
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ELSE}
{$R *.dfm}
{$ENDIF}

const
  CAccent = $3F5BA9;
  // the header and twelve months
  CTableRows = 13;
  CMonths: array[0..11] of string = ('January', 'February', 'March', 'April', 'May', 'June', 'July', 'August',
    'September', 'October', 'November', 'December');
  CValues: array[0..5] of Double = (420, 468, 455, 512, 540, 498);
  CTargets: array[0..5] of Double = (400, 420, 440, 460, 480, 500);

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  CreateData;
  ConnectWidgets;
  ReadRows;
end;

procedure TForm1.CreateData;
var
  I: Integer;
begin
  FData := NewDemoDataSet(Self);
  FData.FieldDefs.Add('Month', ftString, 20);
  FData.FieldDefs.Add('Value', ftFloat);
  FData.FieldDefs.Add('Target', ftFloat);
  OpenDemoDataSet(FData);
  for I := 0 to High(CValues) do
    AddRow(CMonths[I], CValues[I], CTargets[I]);
  FSource := NewDemoSource(Self, FData);
  FData.AfterScroll := {$IFDEF WEBLIB}@{$ENDIF}DataScrolled;
end;

procedure TForm1.AddRow(const AMonth: string; AValue, ATarget: Double);
begin
  FData.Append;
  FData.FieldByName('Month').AsString := AMonth;
  FData.FieldByName('Value').AsFloat := AValue;
  FData.FieldByName('Target').AsFloat := ATarget;
  FData.Post;
end;

{ all it takes: the widget, its property and the field }
procedure TForm1.ConnectWidgets;
begin
  Binder.ConnectSingle(Dial, FSource, 'Value', 'Value').ReadOnly := True;
  Binder.ConnectSingle(Bullet, FSource, 'Value', 'Value').ReadOnly := True;
  Binder.ConnectSingle(Bullet, FSource, 'Target', 'Target').ReadOnly := True;
  Binder.ConnectSingle(Bullet, FSource, 'Title', 'Month').ReadOnly := True;
  // a list property gets an item for every row
  Binder.ConnectList(Spark, FSource, 'Values', ['Value'], ['Value']);
  Binder.Active := True;
end;

{ the data set moved to another row: the table and the edits follow, the widgets do so by themselves }
procedure TForm1.DataScrolled(DataSet: TDataSet);
begin
  FShowing := True;
  try
    ValueEdit.Text := FData.FieldByName('Value').AsString;
    TargetEdit.Text := FData.FieldByName('Target').AsString;
  finally
    FShowing := False;
  end;
  RedrawBox(DataBox);
end;

{ reads the rows once, after a change: a paint event must not move the data set }
procedure TForm1.ReadRows;
var
  current, I: Integer;
begin
  current := FData.RecNo;
  FData.AfterScroll := nil;
  FData.DisableControls;
  try
    SetLength(FRows, FData.RecordCount);
    for I := 0 to High(FRows) do
    begin
      FData.RecNo := I + 1;
      SetLength(FRows[I], 3);
      FRows[I][0] := FData.FieldByName('Month').AsString;
      FRows[I][1] := FData.FieldByName('Value').AsString;
      FRows[I][2] := FData.FieldByName('Target').AsString;
    end;
  finally
    FData.RecNo := current;
    FData.EnableControls;
    FData.AfterScroll := {$IFDEF WEBLIB}@{$ENDIF}DataScrolled;
  end;
  DataScrolled(FData);
end;

function TForm1.RowHeight: Single;
begin
  Result := DataBox.Height / CTableRows;
end;

procedure TForm1.DataBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
var
  g: TTMSFNCGraphics;
  I: Integer;
begin
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}DataBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, DataBox.Width, RowHeight, 0, ['Month', 'Value', 'Target'], 'L2R1R1', False, gcNull);
    for I := 0 to High(FRows) do
      DrawTableRow(g, DataBox.Width, RowHeight, I + 1, FRows[I], 'L2R1R1', I + 1 = FData.RecNo, gcNull);
  finally
    g.Free;
  end;
end;

procedure TForm1.DataBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: TDemoPixel);
var
  row: Integer;
begin
  row := Trunc(Y / RowHeight);
  if (row >= 1) and (row <= FData.RecordCount) then
    FData.RecNo := row;
end;

procedure TForm1.SetNumber(const AField, AText: string);
var
  number: Double;
begin
  if not TryStrToFloat(AText, number) or (number = FData.FieldByName(AField).AsFloat) then
    Exit;
  FData.Edit;
  FData.FieldByName(AField).AsFloat := number;
  FData.Post;
  ReadRows;
end;

procedure TForm1.NumberEditChange(Sender: TObject);
begin
  if FShowing or not Assigned(FData) then
    Exit;
  if Sender = ValueEdit then
    SetNumber('Value', ValueEdit.Text)
  else
    SetNumber('Target', TargetEdit.Text);
end;

procedure TForm1.PreviousButtonClick(Sender: TObject);
begin
  if FData.RecNo > 1 then
    FData.Prior;
end;

procedure TForm1.NextButtonClick(Sender: TObject);
begin
  if FData.RecNo < FData.RecordCount then
    FData.Next;
end;

{ the next month, until the year is full }
procedure TForm1.AddButtonClick(Sender: TObject);
begin
  if FData.RecordCount < Length(CMonths) then
    AddRow(CMonths[FData.RecordCount], 440 + Random(160), 400 + 20 * FData.RecordCount);
  ReadRows;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
