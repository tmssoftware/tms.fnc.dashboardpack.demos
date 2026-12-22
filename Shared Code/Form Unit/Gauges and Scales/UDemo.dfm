object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Gauges and Scales'
  ClientHeight = 845
  ClientWidth = 1280
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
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
      Margins.Left = 24
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 24
      Top = 0
      Width = 190
      Height = 56
      Caption = 'Engine test bench '#183' Cell 2'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object RunLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 230
      Top = 0
      Width = 150
      Height = 56
      Caption = 'Run 18 '#183' 00:00 elapsed'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object HeaderTools: TPanel
      Align = alRight
      Width = 260
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object LightButton: TPanel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 60
        Height = 32
        BorderStyle = bsNone
        Caption = 'Light'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = ThemeButtonClick
      end
      object DarkButton: TPanel
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 60
        Top = 0
        Width = 60
        Height = 32
        BorderStyle = bsNone
        Caption = 'Dark'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = ThemeButtonClick
      end
      object StopButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 12
        Left = 136
        Top = 12
        Width = 100
        Height = 32
        Caption = 'Stop run'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = StopButtonClick
      end
    end
  end
  object HeaderLine: TPanel
    Align = alTop
    Left = 0
    Top = 56
    Width = 1280
    Height = 1
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 1
  end
  object SidePanel: TPanel
    Align = alLeft
    Left = 0
    Top = 57
    Width = 280
    Height = 788
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object ProgramLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 24
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 24
      Width = 232
      Height = 20
      AutoSize = False
      Caption = 'Test program'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object ThrottleLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 60
      Width = 232
      Height = 18
      AutoSize = False
      Caption = 'Throttle '#183' 75 %'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object ThrottleBar: TTrackBar
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 6
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 84
      Width = 232
      Height = 28
      Max = 100
      Min = 0
      Position = 75
      TabOrder = 0
      OnChange = ProgramChanged
    end
    object BrakeLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 12
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 124
      Width = 232
      Height = 18
      AutoSize = False
      Caption = 'Brake load '#183' 40 %'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object BrakeBar: TTrackBar
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 6
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 148
      Width = 232
      Height = 28
      Max = 100
      Min = 0
      Position = 40
      TabOrder = 1
      OnChange = ProgramChanged
    end
    object CoolantLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 12
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 188
      Width = 232
      Height = 18
      AutoSize = False
      Caption = 'Coolant set point '#183' 23 '#176'C'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object CoolantBar: TTrackBar
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 6
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 212
      Width = 232
      Height = 28
      Max = 40
      Min = 10
      Position = 23
      TabOrder = 2
      OnChange = ProgramChanged
    end
    object ProgramLine: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 256
      Width = 232
      Height = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 3
    end
    object DisplayLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 273
      Width = 232
      Height = 20
      AutoSize = False
      Caption = 'Display'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object BandsRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 8
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 301
      Width = 232
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 4
      object BandsCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 20
        Height = 24
        Caption = ''
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = DisplayChanged
      end
      object BandsLabel: TLabel
        Align = alClient
        Left = 20
        Top = 0
        Width = 212
        Height = 24
        AutoSize = False
        Caption = 'Show good / warning / bad bands'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        FocusControl = BandsCheck
        OnClick = OptionLabelClick
      end
    end
    object AnimateRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 4
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 329
      Width = 232
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 5
      object AnimateCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 20
        Height = 24
        Caption = ''
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = DisplayChanged
      end
      object AnimateLabel: TLabel
        Align = alClient
        Left = 20
        Top = 0
        Width = 212
        Height = 24
        AutoSize = False
        Caption = 'Animate value changes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        FocusControl = AnimateCheck
        OnClick = OptionLabelClick
      end
    end
    object UnitsPanel: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 4
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 357
      Width = 232
      Height = 48
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 6
      object MetricRadio: TRadioButton
        Left = 0
        Top = 0
        Width = 20
        Height = 24
        Caption = ''
        Checked = True
        TabOrder = 0
        OnClick = DisplayChanged
      end
      object MetricLabel: TLabel
        Left = 20
        Top = 0
        Width = 200
        Height = 24
        AutoSize = False
        Caption = 'Metric units'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        FocusControl = MetricRadio
        OnClick = OptionLabelClick
      end
      object ImperialRadio: TRadioButton
        Left = 0
        Top = 24
        Width = 20
        Height = 24
        Caption = ''
        TabOrder = 1
        OnClick = DisplayChanged
      end
      object ImperialLabel: TLabel
        Left = 20
        Top = 24
        Width = 200
        Height = 24
        AutoSize = False
        Caption = 'Imperial units'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        FocusControl = ImperialRadio
        OnClick = OptionLabelClick
      end
    end
    object DisplayLine: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 421
      Width = 232
      Height = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 7
    end
    object InfoLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 438
      Width = 232
      Height = 64
      AutoSize = False
      Caption = 'Values come from a simulated run: move the throttle and the instruments follow, the bands turn amber and red past their limits.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
    end
    object NewRunButton: TButton
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 24
      Margins.Bottom = 0
      Left = 24
      Top = 518
      Width = 232
      Height = 32
      Caption = 'Start new run'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = NewRunButtonClick
    end
  end
  object SideLine: TPanel
    Align = alLeft
    Left = 280
    Top = 57
    Width = 1
    Height = 788
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 4
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 999
    Height = 788
    BorderStyle = bsNone
    Color = clWindow
    TabOrder = 3
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 999
      Height = 788
      Tiles = <
        item
          Control = RoadSpeedGauge
          ColSpan = 1
          RowSpan = 1
          Title = 'Road speed'
        end
        item
          Control = EngineSpeedGauge
          Column = 1
          ColSpan = 1
          RowSpan = 1
          Title = 'Engine speed'
        end
        item
          Control = CoolantGauge
          Column = 2
          ColSpan = 1
          RowSpan = 1
          Title = 'Coolant'
        end
        item
          Control = CruiseSetPoint
          Row = 1
          ColSpan = 1
          RowSpan = 1
          Title = 'Cruise control'
        end
        item
          Control = TyreSetPoint
          Column = 1
          Row = 1
          ColSpan = 1
          RowSpan = 1
          Title = 'Tyre pressure'
        end
        item
          Control = IntakeGauge
          Column = 2
          Row = 1
          ColSpan = 1
          RowSpan = 1
          Title = 'Intake air'
        end
        item
          Control = PowerBullet
          Row = 2
          ColSpan = 1
          RowSpan = 1
          Title = 'Power vs target'
        end
        item
          Control = TorqueBullet
          Column = 1
          Row = 2
          ColSpan = 1
          RowSpan = 1
          Title = 'Torque vs target'
        end
        item
          Control = BrakeGauge
          Column = 2
          Row = 2
          ColSpan = 1
          RowSpan = 1
          Title = 'Brake pressure'
        end>
      Columns = 3
      RowHeight = 236
      OnAfterDrawTile = BoardAfterDrawTile
      TabOrder = 0
      Breakpoints = <
        item
          Columns = 1
        end
        item
          MaxWidth = 900
          Columns = 2
        end>
      object RoadSpeedGauge: TTMSFNCWidgetGauge
        Left = 36
        Top = 72
        Width = 282
        Height = 176
        TabOrder = 0
        Hint = 'Gauge'
        MaximumValue = 240.000000000000000000
        DivisionCount = 8
        SubDivisionCount = 3
        DialText = 'km/h'
        ValueFormat = '000'
        GaugeValuesFormat = '0'
        Animation = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 130.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 130.000000000000000000
            EndValue = 180.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 180.000000000000000000
            EndValue = 240.000000000000000000
            Kind = wbkBad
          end>
      end
      object EngineSpeedGauge: TTMSFNCWidgetGauge
        Left = 358
        Top = 72
        Width = 282
        Height = 176
        TabOrder = 1
        Hint = 'Gauge'
        MaximumValue = 8.000000000000000000
        DivisionCount = 8
        SubDivisionCount = 5
        DialText = 'x1000 rpm'
        ValueFormat = '0.0'
        GaugeValuesFormat = '0'
        Animation = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 5.500000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 5.500000000000000000
            EndValue = 6.500000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 6.500000000000000000
            EndValue = 8.000000000000000000
            Kind = wbkBad
          end>
      end
      object CoolantGauge: TTMSFNCWidgetGauge
        Left = 681
        Top = 72
        Width = 282
        Height = 176
        TabOrder = 2
        Hint = 'Gauge'
        MaximumValue = 50.000000000000000000
        DivisionCount = 5
        SubDivisionCount = 2
        DialText = #176'C'
        ValueFormat = '0'
        GaugeValuesFormat = '0'
        Animation = True
        CircleStartValue = 180
        Arc.StartAngle = 180
        Arc.StopAngle = 360
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 10.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 10.000000000000000000
            EndValue = 32.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 32.000000000000000000
            EndValue = 40.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 40.000000000000000000
            EndValue = 50.000000000000000000
            Kind = wbkBad
          end>
      end
      object CruiseSetPoint: TTMSFNCWidgetSetPoint
        Left = 36
        Top = 324
        Width = 282
        Height = 176
        TabOrder = 3
        Hint = 'Set point'
        ValueOptions.Max = 200.000000000000000000
        ValueOptions.Step = 5.000000000000000000
        SetPoint = 120.000000000000000000
        Formatting.Decimals = 0
        Formatting.Suffix = ' km/h'
        CaptionOptions.Text = 'Road speed'
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 130.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 130.000000000000000000
            EndValue = 160.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 160.000000000000000000
            EndValue = 200.000000000000000000
            Kind = wbkBad
          end>
      end
      object TyreSetPoint: TTMSFNCWidgetSetPoint
        Left = 358
        Top = 324
        Width = 282
        Height = 176
        TabOrder = 4
        Hint = 'Set point'
        ValueOptions.Min = 1.500000000000000000
        ValueOptions.Max = 3.500000000000000000
        ValueOptions.Step = 0.100000000000000006
        SetPoint = 2.399999999999999911
        Formatting.Decimals = 1
        Formatting.Suffix = ' bar'
        CaptionOptions.Text = 'Front left'
        Bands.Items = <
          item
            StartValue = 1.500000000000000000
            EndValue = 2.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 2.000000000000000000
            EndValue = 2.200000000000000178
            Kind = wbkWarning
          end
          item
            StartValue = 2.200000000000000178
            EndValue = 2.700000000000000178
            Kind = wbkGood
          end
          item
            StartValue = 2.700000000000000178
            EndValue = 3.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 3.000000000000000000
            EndValue = 3.500000000000000000
            Kind = wbkBad
          end>
      end
      object IntakeGauge: TTMSFNCWidgetLinearGauge
        Left = 681
        Top = 324
        Width = 282
        Height = 176
        TabOrder = 5
        Hint = 'Linear gauge'
        Maximum = 60.000000000000000000
        Caption = 'Intake air'
        Formatting.Decimals = 0
        Formatting.Suffix = ' '#176'C'
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 40.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 40.000000000000000000
            EndValue = 50.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 50.000000000000000000
            EndValue = 60.000000000000000000
            Kind = wbkBad
          end>
      end
      object PowerBullet: TTMSFNCWidgetBulletGraph
        Left = 36
        Top = 576
        Width = 282
        Height = 176
        TabOrder = 6
        Hint = 'Bullet graph'
        Maximum = 200.000000000000000000
        Target = 150.000000000000000000
        Title = 'Power'
        Subtitle = 'target 150 kW'
        Formatting.Decimals = 0
        Formatting.Suffix = ' kW'
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 100.000000000000000000
            EndValue = 140.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 140.000000000000000000
            EndValue = 200.000000000000000000
            Kind = wbkGood
          end>
      end
      object TorqueBullet: TTMSFNCWidgetBulletGraph
        Left = 358
        Top = 576
        Width = 282
        Height = 176
        TabOrder = 7
        Hint = 'Bullet graph'
        Maximum = 400.000000000000000000
        Target = 300.000000000000000000
        Title = 'Torque'
        Subtitle = 'target 300 Nm'
        Formatting.Decimals = 0
        Formatting.Suffix = ' Nm'
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 200.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 200.000000000000000000
            EndValue = 270.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 270.000000000000000000
            EndValue = 400.000000000000000000
            Kind = wbkGood
          end>
      end
      object BrakeGauge: TTMSFNCWidgetLinearGauge
        Left = 681
        Top = 576
        Width = 282
        Height = 176
        TabOrder = 8
        Hint = 'Linear gauge'
        Kind = lgkColumn
        Orientation = wsoHorizontal
        Maximum = 160.000000000000000000
        Caption = 'Brake circuit'
        Formatting.Decimals = 0
        Formatting.Suffix = ' bar'
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 100.000000000000000000
            EndValue = 130.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 130.000000000000000000
            EndValue = 160.000000000000000000
            Kind = wbkBad
          end>
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 1180
    Top = 760
  end
  object BenchTimer: TTimer
    OnTimer = BenchTimerTimer
    Left = 1220
    Top = 760
  end
end
