unit UDemo;

{ TMS FNC Dashboard Pack - Ranges and Bands

  One list of bands gives every widget its good, warning and bad ranges. Move the value, or change the bands in the
  editor that comes with the pack.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetBulletGraph, VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes, VCL.TMSFNCWidgetLinearGauge,
  VCL.TMSFNCWidgetStatusLight, VCL.TMSFNCWidgetBandsEditor,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetBulletGraph, FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes,
  FMX.TMSFNCWidgetLinearGauge, FMX.TMSFNCWidgetStatusLight, FMX.TMSFNCWidgetBandsEditor,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetBulletGraph, WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes,
  WEBLib.TMSFNCWidgetLinearGauge, WEBLib.TMSFNCWidgetStatusLight, WEBLib.TMSFNCWidgetBandsEditor,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    BandsEditor: TTMSFNCWidgetBandsEditor;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    BandsPanel: TDemoBar;
    BandsBox: TPaintBox;
    BandsRow: TDemoPanel;
    EditButton: TButton;
    ResetButton: TButton;
    ValuePanel: TDemoBar;
    ValueLabel: TLabel;
    ValueBar: TTrackBar;
    BandLabel: TLabel;
    Dial: TTMSFNCWidgetGauge;
    Linear: TTMSFNCWidgetLinearGauge;
    Bullet: TTMSFNCWidgetBulletGraph;
    Light: TTMSFNCWidgetStatusLight;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure BandsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
    procedure EditButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure ValueBarChange(Sender: TObject);
  private
    FPage: TDemoPage;
    procedure ShareBands;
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
  CAccent = $5B5FC7;
  // the header and room for four bands
  CTableRows = 5;
  CKindTexts: array[TTMSFNCWidgetBandKind] of string = ('Good', 'Warning', 'Bad', 'Custom');

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
  FPage.OnThemeChanged := {$IFDEF WEBLIB}@{$ENDIF}ValueBarChange;
  ShareBands;
end;

{ the bands of the gauge go to every widget: all of them have the same Bands property }
procedure TForm1.ShareBands;
begin
  Linear.Bands.Assign(Dial.Bands);
  Bullet.Bands.Assign(Dial.Bands);
  Light.Bands.Assign(Dial.Bands);
  BandsBox.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
  ValueBarChange(Self);
end;

procedure TForm1.ValueBarChange(Sender: TObject);
var
  v: Double;
  band: TTMSFNCWidgetBand;
  text: string;
  color: TTMSFNCGraphicsColor;
begin
  v := TrackValue(ValueBar);
  Dial.Value := v;
  Linear.Value := v;
  Bullet.Value := v;
  Light.Value := v;
  band := Dial.Bands.BandAt(v);
  text := '';
  if Assigned(band) then
    text := band.Text;
  color := Dial.Bands.ColorAt(v, DemoColor(ttText));
  SetText(BandLabel, Format('%.0f %s', [v, text]));
  BandLabel.{$IFDEF FMX}TextSettings.FontColor{$ELSE}Font.Color{$ENDIF} := color;
  if text = '' then
    SetText(ValueLabel, Format('%.0f, in no band', [v]))
  else
    SetText(ValueLabel, Format('%.0f, in the band %s', [v, text]));
end;

{ the editor your users can open too }
procedure TForm1.EditButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  // a dialog in the browser does not wait: the bands are shared when it closes
  BandsEditor.Execute(Dial.Bands, 0, 100,
    procedure(AResult: TModalResult)
    begin
      ShareBands;
    end);
  {$ELSE}
  BandsEditor.Execute(Dial.Bands, 0, 100);
  ShareBands;
  {$ENDIF}
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  Dial.Bands.Items.Clear;
  Dial.Bands.Add(0, 60, wbkGood).Text := 'Normal';
  Dial.Bands.Add(60, 80, wbkWarning).Text := 'High';
  Dial.Bands.Add(80, 100, wbkBad).Text := 'Too high';
  ShareBands;
end;

procedure TForm1.BandsBoxPaint(Sender: TObject{$IFDEF FMX}; Canvas: TCanvas{$ENDIF});
var
  g: TTMSFNCGraphics;
  I: Integer;
  band: TTMSFNCWidgetBand;
  rowHeight: Single;
begin
  rowHeight := BandsBox.Height / CTableRows;
  g := TTMSFNCGraphics.Create({$IFNDEF FMX}BandsBox.{$ENDIF}Canvas);
  try
    DrawTableRow(g, BandsBox.Width, rowHeight, 0, ['From', 'To', 'Kind', 'Text'], 'R1R1P2L2', False, gcNull);
    for I := 0 to Min(Dial.Bands.Items.Count, CTableRows - 1) - 1 do
    begin
      band := Dial.Bands.Items[I];
      DrawTableRow(g, BandsBox.Width, rowHeight, I + 1, [Format('%g', [band.StartValue]), Format('%g', [band.EndValue]),
        CKindTexts[band.Kind], band.Text], 'R1R1P2L2', False,
        Dial.Bands.ColorAt((band.StartValue + band.EndValue) / 2, DemoColor(ttText)));
    end;
  finally
    g.Free;
  end;
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
