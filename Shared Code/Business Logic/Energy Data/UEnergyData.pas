unit UEnergyData;

{ TMS FNC Dashboard Pack demos - the sample data of the Energy Control Room: sites, alarms and signals }

interface

type
  TSite = record
    Name: string;
    { the power now and the plan, in MW }
    Power, Plan: Double;
    { the wind in m/s and its angle to the rotor; the oil in degrees }
    Wind, Angle, Oil: Double;
    { the share of the last 30 days the site was available }
    Available: Double;
    { the power of its eight units: 0 is stopped, below CReduced is reduced }
    Units: array[0..7] of Double;
  end;

  TAlarmLevel = (alHigh, alMedium, alClosed);

  TAlarm = record
    Level: TAlarmLevel;
    Today: Boolean;
    Time, Site, Text, Lasted, Seen: string;
  end;

  TSignal = record
    Name, UnitText: string;
    Minimum, Maximum, Value: Double;
    { where the warning and the bad range start }
    Warning, Bad: Double;
  end;

const
  CReduced = 0.7;

  CLevelTexts: array[TAlarmLevel] of string = ('High', 'Medium', 'Closed');

  CSites: array[0..4] of TSite = (
    (Name: 'Dune solar park'; Power: 21.3; Plan: 20; Wind: 6.2; Angle: 0; Oil: 41; Available: 99.1;
     Units: (2.7, 2.7, 2.6, 2.7, 2.6, 2.7, 2.6, 2.7)),
    (Name: 'North Sea wind farm'; Power: 31.4; Plan: 36; Wind: 11.6; Angle: -12; Oil: 78; Available: 97.4;
     Units: (4.8, 4.6, 4.9, 3.1, 4.7, 0, 4.8, 4.5)),
    (Name: 'Hill wind farm'; Power: 39.8; Plan: 38; Wind: 13.1; Angle: 8; Oil: 58; Available: 98.8;
     Units: (5.0, 4.9, 5.1, 4.9, 5.0, 5.0, 4.9, 5.0)),
    (Name: 'Canal solar park'; Power: 17.1; Plan: 18; Wind: 4.4; Angle: 0; Oil: 39; Available: 99.6;
     Units: (2.1, 2.2, 2.1, 2.1, 2.2, 2.1, 2.1, 2.2)),
    (Name: 'Harbour battery'; Power: 8.6; Plan: 8; Wind: 7.0; Angle: 0; Oil: 35; Available: 99.9;
     Units: (1.1, 1.1, 1.0, 1.1, 1.1, 1.1, 1.0, 1.1)));

  CAlarms: array[0..8] of TAlarm = (
    (Level: alHigh; Today: True; Time: '14:29'; Site: 'North Sea, unit 6'; Text: 'Generator stopped, too hot';
     Lasted: '12 min'; Seen: ''),
    (Level: alMedium; Today: True; Time: '14:21'; Site: 'North Sea, unit 4'; Text: 'Gearbox oil above 75 °C';
     Lasted: '20 min'; Seen: ''),
    (Level: alMedium; Today: True; Time: '13:58'; Site: 'Harbour battery'; Text: 'Cell pack 7 out of balance';
     Lasted: '43 min'; Seen: ''),
    (Level: alClosed; Today: True; Time: '12:40'; Site: 'Dune solar park'; Text: 'Inverter 3 lost connection';
     Lasted: '6 min'; Seen: 'By itself'),
    (Level: alClosed; Today: True; Time: '11:15'; Site: 'Hill wind farm'; Text: 'Wind above the limit';
     Lasted: '31 min'; Seen: 'Omar'),
    (Level: alClosed; Today: True; Time: '09:02'; Site: 'Canal solar park'; Text: 'Low current in string 12';
     Lasted: '1 h 12 min'; Seen: 'Lena'),
    (Level: alClosed; Today: False; Time: 'Yesterday'; Site: 'Hill wind farm'; Text: 'Unit 2 stopped for service';
     Lasted: '3 h 5 min'; Seen: 'Omar'),
    (Level: alClosed; Today: False; Time: 'Thursday'; Site: 'Harbour battery'; Text: 'Cooling fan slow';
     Lasted: '25 min'; Seen: 'Lena'),
    (Level: alClosed; Today: False; Time: 'Wednesday'; Site: 'Dune solar park'; Text: 'Line voltage low';
     Lasted: '9 min'; Seen: 'By itself'));

  CSignals: array[0..6] of TSignal = (
    (Name: 'Grid frequency'; UnitText: 'Hz'; Minimum: 49.5; Maximum: 50.5; Value: 50.02; Warning: 50.05; Bad: 50.3),
    (Name: 'Wind speed'; UnitText: 'm/s'; Minimum: 0; Maximum: 25; Value: 11.6; Warning: 15; Bad: 20),
    (Name: 'Gearbox oil'; UnitText: '°C'; Minimum: 0; Maximum: 95; Value: 78; Warning: 59; Bad: 71),
    (Name: 'Battery charge'; UnitText: '%'; Minimum: 0; Maximum: 100; Value: 64; Warning: 70; Bad: 90),
    (Name: 'Transformer load'; UnitText: 'MVA'; Minimum: 0; Maximum: 120; Value: 70; Warning: 78; Bad: 102),
    (Name: 'Inverter heat'; UnitText: '°C'; Minimum: 0; Maximum: 90; Value: 37; Warning: 45; Bad: 67),
    (Name: 'Line voltage'; UnitText: 'kV'; Minimum: 140; Maximum: 160; Value: 151; Warning: 154; Bad: 158));

{ the power of a site over the last 24 hours, in MW }
function SitePower(ASite, AHour: Integer): Double;

implementation

{$IFNDEF WEBLIB}
uses
  System.Math;
{$ELSE}
uses
  Math;
{$ENDIF}

function SitePower(ASite, AHour: Integer): Double;
begin
  // the last hour is the power of now
  if AHour = 23 then
    Exit(Round(CSites[ASite].Power));
  Result := CSites[ASite].Power * (0.8 + 0.2 * Sin((AHour + ASite * 5) / 3.6) + 0.06 * Sin(AHour * 1.9 + ASite));
end;

end.
