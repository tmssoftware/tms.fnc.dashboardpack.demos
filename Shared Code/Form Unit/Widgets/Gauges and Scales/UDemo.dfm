object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Gauges and Scales'
  ClientHeight = 620
  ClientWidth = 1280
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object Header: TPanel
    Align = alTop
    Left = 0
    Top = 0
    Width = 1280
    Height = 56
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 0
    object TitleLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 20
      Top = 0
      Width = 170
      Height = 56
      Caption = 'Gauges and scales'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 990
      Top = 0
      Width = 290
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ValuePanel: TPanel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 6
        Left = 12
        Top = 0
        Width = 150
        Height = 44
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object ValueLabel: TLabel
          Align = alTop
          Left = 0
          Top = 0
          Width = 150
          Height = 16
          Tag = 1
          Caption = 'Value '#183' 62'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object ValueBar: TTrackBar
          Align = alTop
          Left = 0
          Top = 16
          Width = 150
          Height = 28
          TabOrder = 0
          Min = 0
          Max = 100
          Position = 62
          OnChange = ValueBarChange
        end
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 174
        Top = 0
        Width = 96
        Height = 32
        TabOrder = 1
        Caption = 'Light / dark'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = ThemeButtonClick
      end
    end
  end
  object HeaderLine: TPanel
    Align = alTop
    Left = 0
    Top = 56
    Width = 1280
    Height = 1
    Tag = 1
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 1
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 560
    BorderStyle = bsNone
    TabOrder = 2
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 560
      TabOrder = 0
      Tiles = <
        item
          Control = FullGauge
          ColSpan = 5
          RowSpan = 1
          Title = 'Full dial'
        end
        item
          Control = HalfGauge
          Column = 5
          ColSpan = 5
          RowSpan = 1
          Title = 'Half dial'
        end
        item
          Control = LogGauge
          Column = 10
          ColSpan = 5
          RowSpan = 1
          Title = 'Logarithmic'
        end
        item
          Control = TwoGauge
          Column = 15
          ColSpan = 5
          RowSpan = 1
          Title = 'Two needles'
        end
        item
          Control = Thermometer
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Linear gauge'
        end
        item
          Control = Tank
          Column = 4
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Linear gauge'
        end
        item
          Control = Bullet
          Column = 8
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Bullet graph'
        end
        item
          Control = SetPointRing
          Column = 12
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Set point'
        end
        item
          Control = Arrow
          Column = 16
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Arrow'
        end
        item
          Control = Dual
          Row = 2
          ColSpan = 10
          RowSpan = 1
          Title = 'Dual gauge'
        end
        item
          Control = Course
          Column = 10
          Row = 2
          ColSpan = 10
          RowSpan = 1
          Title = 'Compass'
        end>
      Columns = 20
      RowHeight = 250
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 560
          Columns = 4
        end
        item
          MaxWidth = 1000
          Columns = 10
        end>
      object FullGauge: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = '240 degrees'
        TabOrder = 0
        Value = 62.000000000000000000
        ValueFormat = '0'
        GaugeValuesFormat = '0'
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
        Arc.StartAngle = 150
        Arc.StopAngle = 390
      end
      object HalfGauge: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = '180 degrees'
        TabOrder = 1
        Needle.Shape = gnsTapered
        Value = 62.000000000000000000
        ValueFormat = '0'
        GaugeValuesFormat = '0'
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
        DialShape = gdsHalf
      end
      object LogGauge: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = '1 to 10,000'
        TabOrder = 2
        Needle.Shape = gnsArrow
        Value = 2.479999999999999982
        ValueFormat = '0'
        GaugeValuesFormat = '0'
        Logarithmic = True
        MinimumValue = 0.000000000000000000
        MaximumValue = 4.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 2.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 2.000000000000000000
            EndValue = 3.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 3.000000000000000000
            EndValue = 4.000000000000000000
            Kind = wbkBad
          end>
      end
      object TwoGauge: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'value and highest'
        TabOrder = 3
        Value = 62.000000000000000000
        ValueFormat = '0'
        GaugeValuesFormat = '0'
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
        ExtraNeedles = <
          item
            Value = 85.000000000000000000
            Shape = gnsMarker
          end>
        DialText = 'highest 85'
      end
      object Thermometer: TTMSFNCWidgetLinearGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'thermometer'
        TabOrder = 4
        Look = lkClassic
        Value = 62.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 60.000000000000000000
            EndValue = 80.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 80.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Tank: TTMSFNCWidgetLinearGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'tank'
        TabOrder = 5
        Kind = lgkTank
        Look = lkClassic
        Value = 62.000000000000000000
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Bullet: TTMSFNCWidgetBulletGraph
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'value and target'
        TabOrder = 6
        Title = 'Value'
        Value = 62.000000000000000000
        Target = 80.000000000000000000
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 50.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 50.000000000000000000
            EndValue = 75.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 75.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkGood
          end>
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object SetPointRing: TTMSFNCWidgetSetPoint
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'drag to set'
        TabOrder = 7
        Value = 62.000000000000000000
        SetPoint = 80.000000000000000000
        Formatting.Decimals = 0
        CaptionOptions.Position = cpNone
        AllowSetPointDrag = True
        OnSetPointChange = SetPointRingSetPointChange
      end
      object Arrow: TTMSFNCWidgetArrow
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'direction'
        TabOrder = 8
        Value = 62
        CaptionOptions.Position = cpNone
        Formatting.Decimals = 0
        Formatting.Suffix = #176
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Dual: TTMSFNCWidgetDualGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 9
        Hint = 'two scales'
        OuterScale.UnitText = '%'
        OuterScale.DivisionCount = 5
        OuterScale.Value = 62.000000000000000000
        InnerScale.Maximum = 40.000000000000000000
        InnerScale.UnitText = #176'C'
        InnerScale.Value = 24.800000000000000000
        ValueAnimation.Active = True
      end
      object Course: TTMSFNCWidgetCompass
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 10
        Hint = 'a full turn'
        Heading = 223.200000000000000000
        ShowDegrees = True
        ValueAnimation.Active = True
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 560
  end
end
