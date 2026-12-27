unit UDemo;

{ TMS FNC Dashboard Pack - Custom Drawing

  A gauge as it comes beside one the demo draws itself, in the OnBeforeDraw event: its own face, rim, numbers and
  needle. Switch the steps on and off.

  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB); UDemoPage gives it the colors of the theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCDashboardBoard,
  VCL.TMSFNCWidgetGauge, VCL.TMSFNCWidgetGraphicsTypes,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.Controls.Presentation, FMX.TMSFNCTypes, FMX.TMSFNCUtils,
  FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCDashboardBoard, FMX.TMSFNCWidgetGauge, FMX.TMSFNCWidgetGraphicsTypes,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.ComCtrls, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCTheme, WEBLib.TMSFNCDashboardBoard,
  WEBLib.TMSFNCWidgetGauge, WEBLib.TMSFNCWidgetGraphicsTypes,
  {$ENDIF}
  UDemoPage;

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    TitleLabel: TLabel;
    HeaderTools: TDemoPanel;
    ThemeButton: TButton;
    HeaderLine: TDemoBar;
    Side: TDemoBar;
    SideLine: TDemoBar;
    SidePanel: TDemoPanel;
    StepsLabel: TLabel;
    FaceCheck: TCheckBox;
    RimCheck: TCheckBox;
    NumbersCheck: TCheckBox;
    NeedleCheck: TCheckBox;
    StepsLine: TDemoBar;
    ValueLabel: TLabel;
    ValueBar: TTrackBar;
    ValueLine: TDemoBar;
    CodeBox: TDemoBar;
    CodeLabel: TLabel;
    BoardScroll: TDemoScroll;
    Board: TTMSFNCDashboardBoard;
    PlainGauge: TTMSFNCWidgetGauge;
    OwnGauge: TTMSFNCWidgetGauge;
    procedure FormCreate(Sender: TObject);
    procedure ThemeButtonClick(Sender: TObject);
    procedure StepChanged(Sender: TObject);
    procedure ValueBarChange(Sender: TObject);
    procedure OwnGaugeBeforeDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      var ADefaultDraw: Boolean);
  private
    FPage: TDemoPage;
    procedure DrawFace(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
    procedure DrawRim(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
    procedure DrawNumbers(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
    procedure DrawNeedle(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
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
  CAccent = $B3173B;
  // the dial runs from 0 at the lower left to 100 at the lower right, over the top
  CStartAngle = 150;
  CSweepAngle = 240;
  CWarnFrom = 80;
  // the numbers as a part of the radius: FMX counts font sizes in pixels, VCL and WEB in points
  CNumberSize = {$IFDEF FMX}0.1{$ELSE}0.075{$ENDIF};

{ the point on the dial for a value, at a part of the radius }
function DialPoint(ACenter: TPointF; ARadius, AValue: Single): TPointF;
var
  a: Single;
begin
  a := DegToRad(CStartAngle + CSweepAngle * AValue / 100);
  Result := PointF(ACenter.X + ARadius * Cos(a), ACenter.Y + ARadius * Sin(a));
end;

function CircleRect(ACenter: TPointF; ARadius: Single): TRectF;
begin
  Result := RectF(ACenter.X - ARadius, ACenter.Y - ARadius, ACenter.X + ARadius, ACenter.Y + ARadius);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPage := TDemoPage.Create(Self, ThemeManager, CAccent);
end;

procedure TForm1.StepChanged(Sender: TObject);
begin
  OwnGauge.Invalidate;
end;

procedure TForm1.ValueBarChange(Sender: TObject);
begin
  PlainGauge.Value := TrackValue(ValueBar);
  OwnGauge.Value := TrackValue(ValueBar);
  SetText(ValueLabel, Format('Value · %.0f', [TrackValue(ValueBar)]));
end;

procedure TForm1.OwnGaugeBeforeDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
  var ADefaultDraw: Boolean);
var
  c: TPointF;
  r: Single;
begin
  if not (IsChecked(FaceCheck) or IsChecked(RimCheck) or IsChecked(NumbersCheck) or IsChecked(NeedleCheck)) then
    Exit;
  ADefaultDraw := False;
  c := PointF((ARect.Left + ARect.Right) / 2, (ARect.Top + ARect.Bottom) / 2);
  r := Min(ARect.Right - ARect.Left, ARect.Bottom - ARect.Top) / 2 - 4;
  // the card behind the dial, as the gauge itself would leave it
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := DemoColor(ttSurface);
  AGraphics.Stroke.Kind := gskNone;
  AGraphics.DrawRectangle(ARect);
  if IsChecked(FaceCheck) then
    DrawFace(AGraphics, c, r);
  if IsChecked(RimCheck) then
    DrawRim(AGraphics, c, r);
  if IsChecked(NumbersCheck) then
    DrawNumbers(AGraphics, c, r);
  if IsChecked(NeedleCheck) then
    DrawNeedle(AGraphics, c, r);
end;

procedure TForm1.DrawFace(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
begin
  AGraphics.Fill.Color := MakeGraphicsColor(247, 240, 227);
  AGraphics.DrawEllipse(CircleRect(ACenter, ARadius));
end;

procedure TForm1.DrawRim(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
begin
  AGraphics.Fill.Kind := gfkNone;
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Color := MakeGraphicsColor(176, 141, 87);
  AGraphics.Stroke.Width := ARadius * 0.03;
  AGraphics.DrawEllipse(CircleRect(ACenter, ARadius));
  AGraphics.Stroke.Color := MakeGraphicsColor(120, 110, 96);
  AGraphics.Stroke.Width := 1;
  AGraphics.DrawEllipse(CircleRect(ACenter, ARadius * 0.96));
  AGraphics.Fill.Kind := gfkSolid;
end;

procedure TForm1.DrawNumbers(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
var
  I: Integer;
  ink: TTMSFNCGraphicsColor;
  p: TPointF;
begin
  // on the cream face the ink is dark in both themes; without it the numbers follow the theme
  if IsChecked(FaceCheck) then
    ink := MakeGraphicsColor(36, 36, 36)
  else
    ink := DemoColor(ttText);
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Font.Name := 'Segoe UI';
  AGraphics.Font.Style := [TFontStyle.fsBold];
  AGraphics.Font.Size := Max(6, Round(ARadius * CNumberSize));
  AGraphics.Font.Color := ink;
  for I := 0 to 20 do
  begin
    if I * 5 >= CWarnFrom then
      AGraphics.Stroke.Color := MakeGraphicsColor(212, 58, 72)
    else
      AGraphics.Stroke.Color := ink;
    if I mod 4 = 0 then
    begin
      AGraphics.Stroke.Width := 2.5;
      AGraphics.DrawLine(DialPoint(ACenter, ARadius * 0.92, I * 5), DialPoint(ACenter, ARadius * 0.84, I * 5));
      p := DialPoint(ACenter, ARadius * 0.72, I * 5);
      AGraphics.DrawText(RectF(p.X - ARadius * 0.2, p.Y - ARadius * 0.1, p.X + ARadius * 0.2, p.Y + ARadius * 0.1),
        IntToStr(I * 5), False, gtaCenter, gtaCenter);
    end
    else
    begin
      AGraphics.Stroke.Width := 1;
      AGraphics.DrawLine(DialPoint(ACenter, ARadius * 0.92, I * 5), DialPoint(ACenter, ARadius * 0.88, I * 5));
    end;
  end;
  AGraphics.Font.Size := Max(9, Round(ARadius * 2 * CNumberSize));
  AGraphics.DrawText(RectF(ACenter.X - ARadius * 0.5, ACenter.Y + ARadius * 0.32, ACenter.X + ARadius * 0.5,
    ACenter.Y + ARadius * 0.58), Format('%.0f', [OwnGauge.Value]), False, gtaCenter, gtaCenter);
end;

procedure TForm1.DrawNeedle(AGraphics: TTMSFNCGraphics; ACenter: TPointF; ARadius: Single);
begin
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Color := MakeGraphicsColor(179, 23, 59);
  AGraphics.Stroke.Width := Max(2, ARadius * 0.025);
  AGraphics.DrawLine(DialPoint(ACenter, -ARadius * 0.12, OwnGauge.Value),
    DialPoint(ACenter, ARadius * 0.88, OwnGauge.Value));
  AGraphics.Stroke.Color := MakeGraphicsColor(176, 141, 87);
  AGraphics.Stroke.Width := 1.5;
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := MakeGraphicsColor(43, 43, 51);
  AGraphics.DrawEllipse(CircleRect(ACenter, ARadius * 0.06));
end;

procedure TForm1.ThemeButtonClick(Sender: TObject);
begin
  FPage.SwitchTheme;
end;

end.
