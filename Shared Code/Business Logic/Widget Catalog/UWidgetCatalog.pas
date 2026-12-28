unit UWidgetCatalog;

{ TMS FNC Dashboard Pack demos - the widgets of the Widget Explorer and their settings

  A setting is the path of a property and its value, both as text: 'Arc.StartAngle' and '180'. The explorer changes the
  widgets with settings, so one list of settings is an example, the code to show and what to put back. }

interface

uses
  {$IFNDEF WEBLIB}
  System.SysUtils, System.Classes, System.TypInfo, System.StrUtils;
  {$ELSE}
  SysUtils, Classes, TypInfo, StrUtils;
  {$ENDIF}

type
  TWidgetEntry = record
    Group: string;
    { the name of the control on the form }
    Control: string;
    Title: string;
    About: string;
    { 'Name:setting;setting|Name:setting' with a setting as 'path=value' }
    Examples: string;
  end;

const
  CWidgets: array[0..24] of TWidgetEntry = (
    (Group: 'Scales'; Control: 'Gauge'; Title: 'Gauge';
     About: 'A dial for one value on a scale, with colored bands and extra needles.';
     Examples: 'Half round:DialShape=gdsHalf|Three quarters:Arc.StartAngle=135;Arc.StopAngle=405|' +
       'Quarter:Arc.StartAngle=180;Arc.StopAngle=270|Fine scale:DivisionCount=5;SubDivisionCount=9|' +
       'Arrow needle:Needle.Shape=gnsArrow'),
    (Group: ''; Control: 'DualGauge'; Title: 'Dual gauge';
     About: 'Two values on two scales in one dial, each with its own needle.';
     Examples: 'Few steps:OuterScale.DivisionCount=4;InnerScale.DivisionCount=2|' +
       'No numbers inside:InnerScale.ShowLabels=False|Fast:OuterScale.Value=210;InnerScale.Value=6.5|Percent:OuterScale.UnitText=%;OuterScale.Maximum=100'),
    (Group: ''; Control: 'LinearGauge'; Title: 'Linear gauge';
     About: 'A value on a straight scale: a thermometer, a tank or a column.';
     Examples: 'Thermometer:Kind=lgkThermometer|Tank:Kind=lgkTank|Column:Kind=lgkColumn|' +
       'Lying down:Orientation=wsoHorizontal|Fine scale:TickCount=10'),
    (Group: ''; Control: 'BulletGraph'; Title: 'Bullet graph';
     About: 'A value against its target in little room, with the ranges behind it.';
     Examples: 'Lying down:Orientation=wsoHorizontal|Upright:Orientation=wsoVertical|Target 60:Target=60|' +
       'Fine scale:TickCount=10|In percent:Formatting.Suffix= %'),
    (Group: ''; Control: 'SetPointRing'; Title: 'Set point';
     About: 'A value on its way to the value you ask for, such as a thermostat.';
     Examples: 'Drag it:AllowSetPointDrag=True|Set to 80:SetPoint=80|Whole ring:CircleOptions.StartAngle=0;' +
       'CircleOptions.EndAngle=360|Thick ring:CircleOptions.Thickness=24|Degrees:Formatting.Suffix= °'),
    (Group: ''; Control: 'Arrow'; Title: 'Arrow';
     About: 'An arrow that turns with the value: up at zero, right above it, left below it.';
     Examples: 'Right:Value=90|Straight up:Value=0|Left:Value=-90|Wide:ArrowOptions.Width=60|Degrees:Formatting.Suffix= °'),
    (Group: ''; Control: 'Compass'; Title: 'Compass';
     About: 'A direction as a needle, or as a mark at the edge around a value: the wind and its speed.';
     Examples: 'Needle:Kind=wcoNeedle|Degrees:ShowDegrees=True|From the north:Heading=0|Only the direction:ShowValue=False|' +
       'In knots:ValueUnit=kn'),
    (Group: 'Progress'; Control: 'Progress'; Title: 'Progress';
     About: 'A ring that fills up to the value, with a text in the middle.';
     Examples: 'Thin ring:CircleOptions.Thickness=8|Thick ring:CircleOptions.Thickness=40|' +
       'Half ring:CircleOptions.StartAngle=180;CircleOptions.EndAngle=360|Dot:ValueIndicator.Kind=piDot|' +
       'With a text:CaptionOptions.Text=complete'),
    (Group: ''; Control: 'MultiProgress'; Title: 'Multi progress';
     About: 'Several values as rings in each other, with a legend.';
     Examples: 'Thin rings:CircleOptions.Thickness=8|Thick rings:CircleOptions.Thickness=30|' +
       'More room:CircleOptions.Gap=14|Half rings:CircleOptions.StartAngle=180;CircleOptions.EndAngle=360'),
    (Group: ''; Control: 'MarqueeProgress'; Title: 'Marquee progress';
     About: 'A ring that keeps turning while you do not know how long it takes.';
     Examples: 'Thin ring:CircleOptions.Thickness=10|Thick ring:CircleOptions.Thickness=50|' +
       'Fast:MarqueeAnimation.Interval=10|Slow:MarqueeAnimation.Interval=80'),
    (Group: ''; Control: 'MarqueeContinuous'; Title: 'Continuous marquee';
     About: 'Blocks that run around a ring while your program is busy.';
     Examples: 'Few blocks:MarqueeAnimation.SectionCount=6|Many blocks:MarqueeAnimation.SectionCount=24|Thin ring:CircleOptions.Thickness=10|' +
       'Loading:CenterText=Loading'),
    (Group: 'Figures'; Control: 'KPICard'; Title: 'KPI card';
     About: 'One figure with its change and its history, for the top row of a dashboard.';
     Examples: 'With a target:ShowTarget=True;Target=75|Without change:ShowDelta=False|' +
       'Change in numbers:DeltaKind=kdkAbsolute|Lower is better:HigherIsBetter=False|In euro:Formatting.Prefix=€ '),
    (Group: ''; Control: 'Sparkline'; Title: 'Sparkline';
     About: 'A small chart of the last values, without axes.';
     Examples: 'Value on hover:ShowHoverValue=True|Area:Appearance.Kind=spkArea|Bars:Appearance.Kind=spkBars|' +
       'Win and loss:Appearance.Kind=spkWinLoss|Highest and lowest:Appearance.ShowMinimum=True;' +
       'Appearance.ShowMaximum=True'),
    (Group: ''; Control: 'Trend'; Title: 'Trend indicator';
     About: 'A figure, a short text and the way it went, next to each other.';
     Examples: 'Line:GraphType=gtLine|Bars:GraphType=gtBar|Highest and lowest:ShowMinimum=True;ShowMaximum=True|' +
       'Value on hover:ShowHoverValue=True'),
    (Group: ''; Control: 'Distribution'; Title: 'Distribution';
     About: 'The parts of a whole: a donut, a pie, a funnel or one bar.';
     Examples: 'Value on hover:DistributionType=dtDonut;ShowHoverValue=True|Pie:DistributionType=dtPie|Funnel:DistributionType=dtFunnel|' +
       'One bar:DistributionType=dtHorizontalBar|Upright bar:DistributionType=dtVerticalBar'),
    (Group: ''; Control: 'Ranking'; Title: 'Ranking list';
     About: 'Who is first? The highest or the lowest values, with the change in rank.';
     Examples: 'Lowest first:Order=wroAscending|Best three:MaxCount=3|Without the others:MaxCount=3;ShowOther=False|' +
       'Without change:ShowChange=False|In euro:Formatting.Prefix=€ '),
    (Group: 'Status and displays'; Control: 'StatusLight'; Title: 'Status light';
     About: 'Good, warning or bad at a glance: a dot, a traffic light or a row of lamps.';
     Examples: 'Traffic light:Kind=wslTrafficLight|Dot:Kind=wslDot|Row of lamps:Kind=wslLampRow|' +
       'With a text:Text=Running|Blinking:Blink=True'),
    (Group: ''; Control: 'StatusStrip'; Title: 'Status strip';
     About: 'One block per hour or day: when was it good, and when was it not?';
     Examples: 'Round blocks:Rounding=6|Close together:BlockGap=1|More room:BlockGap=6|Another text:Caption=Server 1|' +
       'With a key:ShowLegend=True'),
    (Group: ''; Control: 'StateTimeline'; Title: 'State timeline';
     About: 'When was each machine running, slow or stopped? One row for each of them.';
     Examples: 'Thin bars:BarHeight=12|Thick bars:BarHeight=32|Square:Rounding=0|Without a key:ShowLegend=False'),
    (Group: ''; Control: 'AlarmList'; Title: 'Alarm list';
     About: 'The alarms that are open, the newest first; one click says that you have seen it.';
     Examples: 'Only to read:AllowAcknowledge=False|Another button text:AcknowledgeText=Seen|Without a header:ShowHeader=False'),
    (Group: ''; Control: 'Clock'; Title: 'Clock';
     About: 'The time here or in another city, or the time that is left.';
     Examples: 'All digits:ShowAllDigits=True|No second hand:ShowSeconds=False|' +
       'Tokyo:UseTimeOffset=True;TimeOffset=540;Caption=Tokyo|' +
       'Countdown:Kind=wckCountdown;Duration=1200;Remaining=744|' +
       'Almost done:Kind=wckCountdown;Duration=1200;WarningTime=120;' +
       'Remaining=90'),
    (Group: ''; Control: 'LCDLabel'; Title: 'LCD label';
     About: 'Digits as on a digital clock, for a number or a time.';
     Examples: 'Number:Caption.ValueType=vtNormal|Time:Caption.ValueType=vtDateTime'),
    (Group: ''; Control: 'LEDBar'; Title: 'LED bar';
     About: 'A row of lamps that lights up to the value.';
     Examples: 'Close together:Spacing=1|More room:Spacing=8|All lamps:Value=20|Half:Value=10'),
    (Group: ''; Control: 'LEDScope'; Title: 'LED scope';
     About: 'Columns of lamps, as on a sound system.';
     Examples: 'Few columns:Count=6|Many columns:Count=24'),
    (Group: ''; Control: 'MatrixLabel'; Title: 'Matrix label';
     About: 'Text of dots, as on a board in a station; it can scroll.';
     Examples: 'Small dots:Appearance.LedStyle=mls9x13|Large dots:Appearance.LedStyle=mls14x20|' +
       'Scrolling:Scroll.Enabled=True|Another text:Text=ON TIME'));

{ the first of APaths ('MinimumValue|Minimum') that AWidget has; empty when it has none }
function SettingPath(AWidget: TObject; const APaths: string): string;
function SettingText(AWidget: TObject; const APath: string): string;
function SettingNumber(AWidget: TObject; const APath: string): Double;
procedure ChangeSetting(AWidget: TObject; const APath, AText: string);
{ the line of Delphi code that does the same as ChangeSetting }
function SettingCode(AWidget: TComponent; const APath, AText: string): string;
{ and back; 0 for a text that is no number }
function TextNumber(const AText: string): Double;
{ a number as text with a point, whatever the system uses }
function NumberText(AValue: Double): string;

implementation

type
  TSettingKind = (skNone, skNumber, skWhole, skName, skSwitch, skText);

function KindOf(AOwner: TObject; const AName: string): TSettingKind;
begin
  if not Assigned(AOwner) or not IsPublishedProp(AOwner, AName) then
    Exit(skNone);
  case PropType(AOwner, AName) of
    tkInteger:
      Result := skWhole;
    tkEnumeration:
      Result := skName;
    {$IFDEF WEBLIB}
    tkBool:
      Result := skSwitch;
    tkDouble:
      Result := skNumber;
    tkString:
      Result := skText;
    {$ELSE}
    tkFloat:
      Result := skNumber;
    tkUString:
      Result := skText;
    {$ENDIF}
  else
    Result := skNone;
  end;
  {$IFNDEF WEBLIB}
  if (Result = skName) and (GetPropInfo(AOwner, AName).PropType^ = TypeInfo(Boolean)) then
    Result := skSwitch;
  {$ENDIF}
end;

{ walks from the widget to the object the property is in: for 'Arc.StartAngle' that is Arc, and AName is StartAngle }
function FindOwner(AWidget: TObject; const APath: string; out AName: string): TObject;
var
  p: Integer;
begin
  Result := AWidget;
  AName := APath;
  p := Pos('.', AName);
  while p > 0 do
  begin
    if not IsPublishedProp(Result, Copy(AName, 1, p - 1)) or
      (PropType(Result, Copy(AName, 1, p - 1)) <> tkClass) then
      Exit(nil);
    Result := GetObjectProp(Result, Copy(AName, 1, p - 1));
    AName := Copy(AName, p + 1, Length(AName));
    p := Pos('.', AName);
  end;
end;

function SettingPath(AWidget: TObject; const APaths: string): string;
var
  paths: TStringList;
  I: Integer;
  name: string;
begin
  Result := '';
  paths := TStringList.Create;
  try
    paths.Text := StringReplace(APaths, '|', sLineBreak, [rfReplaceAll]);
    for I := 0 to paths.Count - 1 do
      if KindOf(FindOwner(AWidget, paths[I], name), name) <> skNone then
        Exit(paths[I]);
  finally
    paths.Free;
  end;
end;

function NumberText(AValue: Double): string;
begin
  if Frac(AValue) = 0 then
    Result := IntToStr(Round(AValue))
  else
    Result := StringReplace(Format('%.2f', [AValue]), FormatSettings.DecimalSeparator, '.', []);
end;

function TextNumber(const AText: string): Double;
var
  code: Integer;
begin
  Val(AText, Result, code);
  if code <> 0 then
    Result := 0;
end;

function SettingText(AWidget: TObject; const APath: string): string;
var
  owner: TObject;
  name: string;
begin
  Result := '';
  owner := FindOwner(AWidget, APath, name);
  case KindOf(owner, name) of
    skNumber:
      Result := NumberText(GetFloatProp(owner, name));
    skWhole:
      Result := IntToStr(GetOrdProp(owner, name));
    skName:
      Result := GetEnumProp(owner, name);
    skSwitch:
      Result := IfThen(GetOrdProp(owner, name) <> 0, 'True', 'False');
    skText:
      Result := GetStrProp(owner, name);
  end;
end;

function SettingNumber(AWidget: TObject; const APath: string): Double;
begin
  Result := TextNumber(SettingText(AWidget, APath));
end;

procedure ChangeSetting(AWidget: TObject; const APath, AText: string);
var
  owner: TObject;
  name: string;
begin
  owner := FindOwner(AWidget, APath, name);
  case KindOf(owner, name) of
    skNumber:
      SetFloatProp(owner, name, TextNumber(AText));
    skWhole:
      SetOrdProp(owner, name, Round(TextNumber(AText)));
    skName:
      SetEnumProp(owner, name, AText);
    skSwitch:
      SetOrdProp(owner, name, Ord(AText = 'True'));
    skText:
      SetStrProp(owner, name, AText);
  end;
end;

function SettingCode(AWidget: TComponent; const APath, AText: string): string;
var
  owner: TObject;
  name: string;
begin
  owner := FindOwner(AWidget, APath, name);
  Result := AText;
  if KindOf(owner, name) = skText then
    Result := QuotedStr(AText);
  Result := Format('%s.%s := %s;', [AWidget.Name, APath, Result]);
end;

end.
