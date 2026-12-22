object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Status and Devices'
  ClientHeight = 760
  ClientWidth = 1280
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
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
      Width = 260
      Height = 56
      AutoSize = True
      Caption = 'GATE OPERATIONS '#183' TERMINAL B'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object LiveBadge: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 18
      Margins.Right = 0
      Margins.Bottom = 18
      Left = 296
      Top = 18
      Width = 44
      Height = 20
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object LiveLabel: TLabel
        Align = alClient
        Left = 0
        Top = 0
        Width = 44
        Height = 20
        AutoSize = False
        Caption = 'LIVE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Alignment = taCenter
      end
    end
    object SubtitleLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 352
      Top = 0
      Width = 200
      Height = 56
      AutoSize = True
      Caption = 'Wall display '#183' refreshes every 2 s'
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
      Width = 266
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
        Top = 12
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
        Top = 12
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
      object FullScreenButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 12
        Left = 132
        Top = 12
        Width = 110
        Height = 32
        Caption = 'Full screen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = FullScreenButtonClick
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
  object BodyScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1280
    Height = 703
    BorderStyle = bsNone
    Color = clWindow
    TabOrder = 2
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 680
      TabOrder = 0
      Tiles = <
        item
          Control = GateSign
          ColSpan = 3
          RowSpan = 1
          Title = 'Gate sign'
        end
        item
          Control = ClockLCD
          Column = 3
          ColSpan = 3
          RowSpan = 1
          Title = 'Local time'
        end
        item
          Control = ScannedLCD
          Column = 6
          ColSpan = 3
          RowSpan = 1
          Title = 'Units scanned'
        end
        item
          Control = BoardingLight
          Column = 9
          ColSpan = 3
          RowSpan = 1
          Title = 'Boarding'
        end
        item
          Control = FlowScope
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Passenger flow'
        end
        item
          Control = Belt3Bar
          Column = 3
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Belt 3 load'
        end
        item
          Control = SystemsPanel
          Column = 6
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Systems'
        end
        item
          Control = CheckinStrip
          Column = 9
          Row = 1
          ColSpan = 3
          RowSpan = 1
          Title = 'Check-in API'
        end
        item
          Control = BackupsStrip
          Row = 2
          ColSpan = 3
          RowSpan = 1
          Title = 'Backups'
        end
        item
          Control = PaBar
          Column = 3
          Row = 2
          ColSpan = 3
          RowSpan = 1
          Title = 'PA system'
        end
        item
          Control = Belt4Light
          Column = 6
          Row = 2
          ColSpan = 3
          RowSpan = 1
          Title = 'Belt 4'
        end
        item
          Control = UpsBar
          Column = 9
          Row = 2
          ColSpan = 3
          RowSpan = 1
          Title = 'UPS battery'
        end>
      Columns = 12
      RowHeight = 200
      OnAfterDrawTile = BoardAfterDrawTile
      Breakpoints = <
        item
          Columns = 3
        end
        item
          MaxWidth = 1000
          Columns = 6
        end>
      object GateSign: TTMSFNCWidgetMatrixLabel
        Left = 36
        Top = 72
        Width = 272
        Height = 140
        Hint = 'Matrix label'
        TabOrder = 0
        Text = 'B12 FN1234 AMSTERDAM BOARDING'
        Leds = 14
        Appearance.LedStyle = mls19x27
        Scroll.Enabled = True
        Scroll.Interval = 150
      end
      object ClockLCD: TTMSFNCWidgetLCDLabel
        Left = 348
        Top = 72
        Width = 272
        Height = 140
        Hint = 'LCD label'
        TabOrder = 1
        Caption.ValueType = vtDateTime
        Caption.TimeFormat = 'hh:nn:ss'
      end
      object ScannedLCD: TTMSFNCWidgetLCDLabel
        Left = 660
        Top = 72
        Width = 272
        Height = 140
        Hint = 'LCD label'
        TabOrder = 2
        Caption.Format = '00000'
        Caption.Value = 1268.000000000000000000
        ValueAnimation.Active = True
      end
      object BoardingLight: TTMSFNCWidgetStatusLight
        Left = 972
        Top = 72
        Width = 272
        Height = 140
        Hint = 'Status light'
        TabOrder = 3
        Orientation = wsoHorizontal
        Text = 'Boarding'
        State = wssGood
      end
      object FlowScope: TTMSFNCWidgetLEDScope
        Left = 36
        Top = 288
        Width = 272
        Height = 140
        Hint = 'LED scope'
        TabOrder = 4
        DefaultChannel.Steps = 20
        Count = 8
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 12.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 12.000000000000000000
            EndValue = 16.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 16.000000000000000000
            EndValue = 20.000000000000000000
            Kind = wbkBad
          end>
      end
      object Belt3Bar: TTMSFNCWidgetLEDBar
        Left = 348
        Top = 288
        Width = 272
        Height = 140
        Hint = 'LED bar'
        TabOrder = 5
        Spacing = 3
        ValueAnimation.Active = True
        Leds = <
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end>
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 12.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 12.000000000000000000
            EndValue = 16.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 16.000000000000000000
            EndValue = 20.000000000000000000
            Kind = wbkBad
          end>
      end
      object SystemsPanel: TPanel
        Left = 660
        Top = 288
        Width = 272
        Height = 140
        Hint = 'Status lights'
        TabOrder = 6
        BorderStyle = bsNone
        ShowCaption = False
        object BaggageLight: TTMSFNCWidgetStatusLight
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 12
          Top = 32
          Width = 216
          Height = 36
          Kind = wslDot
          Text = 'Baggage handling'
          State = wssGood
          TabOrder = 0
          Stroke.Kind = gskNone
        end
        object DisplaysLight: TTMSFNCWidgetStatusLight
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 12
          Top = 72
          Width = 216
          Height = 36
          Kind = wslDot
          Text = 'Flight displays'
          State = wssGood
          TabOrder = 1
          Stroke.Kind = gskNone
        end
        object WifiLight: TTMSFNCWidgetStatusLight
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 12
          Top = 112
          Width = 216
          Height = 36
          Kind = wslDot
          Text = 'Passenger Wi-Fi'
          State = wssGood
          TabOrder = 2
          Stroke.Kind = gskNone
        end
      end
      object CheckinStrip: TTMSFNCWidgetStatusStrip
        Left = 972
        Top = 288
        Width = 272
        Height = 140
        Hint = 'Status strip'
        TabOrder = 7
        Caption = 'Response time'
        SummaryFormat = '%.0f ms'
        MaxCount = 30
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 300.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 300.000000000000000000
            EndValue = 700.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 700.000000000000000000
            EndValue = 100000.000000000000000000
            Kind = wbkBad
          end>
      end
      object BackupsStrip: TTMSFNCWidgetStatusStrip
        Left = 36
        Top = 504
        Width = 272
        Height = 140
        Hint = 'Status strip'
        TabOrder = 8
        Caption = 'Last 14 nights'
        SummaryFormat = '%.0f of 14 OK'
        Items = <
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssWarning
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssBad
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end
          item
            State = wssGood
          end>
      end
      object PaBar: TTMSFNCWidgetLEDBar
        Left = 348
        Top = 504
        Width = 272
        Height = 140
        Hint = 'LED bar'
        TabOrder = 9
        Spacing = 3
        Leds = <
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end>
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 13.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 13.000000000000000000
            EndValue = 17.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 17.000000000000000000
            EndValue = 20.000000000000000000
            Kind = wbkBad
          end>
      end
      object Belt4Light: TTMSFNCWidgetStatusLight
        Left = 660
        Top = 504
        Width = 272
        Height = 140
        Hint = 'Status light'
        TabOrder = 10
        Kind = wslLampRow
        Text = 'Belt 4'
        State = wssGood
      end
      object UpsBar: TTMSFNCWidgetLEDBar
        Left = 972
        Top = 504
        Width = 272
        Height = 140
        Hint = 'LED bar'
        TabOrder = 11
        Spacing = 3
        ValueAnimation.Active = True
        Leds = <
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end
          item
          end>
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 4.000000000000000000
            Kind = wbkBad
          end
          item
            StartValue = 4.000000000000000000
            EndValue = 8.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 8.000000000000000000
            EndValue = 20.000000000000000000
            Kind = wbkGood
          end>
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
  object LiveTimer: TTimer
    Interval = 2000
    OnTimer = LiveTimerTimer
  end
end
