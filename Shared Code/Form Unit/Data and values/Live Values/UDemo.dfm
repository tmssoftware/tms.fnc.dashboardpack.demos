object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Live Values'
  ClientHeight = 697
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
      Width = 250
      Height = 56
      Caption = 'Live values and animation'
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
      Left = 1060
      Top = 0
      Width = 220
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object RunButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 80
        Height = 32
        Tag = 1
        TabOrder = 0
        Caption = 'Stop'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = RunButtonClick
      end
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 104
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
    Height = 640
    BorderStyle = bsNone
    TabOrder = 2
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 640
      TabOrder = 0
      Tiles = <
        item
          Control = Spark
          ColSpan = 12
          RowSpan = 1
          Title = 'Newest values'
        end
        item
          Control = Dial
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Gauge'
        end
        item
          Control = Scope
          Column = 3
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'LED scope'
        end
        item
          Control = Ring
          Column = 6
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Progress'
        end
        item
          Control = SettingsPanel
          Column = 9
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Settings'
        end>
      Columns = 12
      RowHeight = 290
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 6
        end>
      object Spark: TTMSFNCWidgetSparkline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'one more on every tick of the timer'
        TabOrder = 0
        Appearance.Kind = spkArea
        Appearance.ShowLast = True
        MaxCount = 60
        Border.Kind = gskNone
      end
      object Dial: TTMSFNCWidgetGauge
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'animated'
        TabOrder = 1
        ValueFormat = '0'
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
      end
      object Scope: TTMSFNCWidgetLEDScope
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 2
        DefaultChannel.Steps = 12
        Count = 12
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 8.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 8.000000000000000000
            EndValue = 10.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 10.000000000000000000
            EndValue = 12.000000000000000000
            Kind = wbkBad
          end>
      end
      object Ring: TTMSFNCWidgetProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'animated'
        TabOrder = 3
        ValueFormat = '%.0f %%'
        CaptionOptions.Position = cpNone
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object SettingsPanel: TPanel
        Left = 0
        Top = 0
        Width = 270
        Height = 240
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 4
        object IntervalLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 4
          Width = 270
          Height = 18
          Tag = 1
          Caption = 'A new value every 1.0 s'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object IntervalBar: TTrackBar
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 26
          Width = 270
          Height = 28
          TabOrder = 0
          Min = 1
          Max = 30
          Position = 10
          OnChange = IntervalBarChange
        end
        object AnimateCheck: TCheckBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 8
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 62
          Width = 270
          Height = 24
          TabOrder = 1
          Caption = 'Animate changes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Checked = True
          State = cbChecked
          OnClick = AnimateCheckChange
        end
        object KeepCheck: TCheckBox
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 92
          Width = 270
          Height = 24
          TabOrder = 2
          Caption = 'Keep the last 60 values'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Checked = True
          State = cbChecked
          OnClick = KeepCheckChange
        end
        object OneButton: TButton
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 14
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 130
          Width = 270
          Height = 32
          TabOrder = 3
          Caption = 'One value now'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = OneButtonClick
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 637
  end
  object Timer: TTimer
    Interval = 1000
    OnTimer = TimerTimer
    Left = 130
    Top = 637
  end
end
