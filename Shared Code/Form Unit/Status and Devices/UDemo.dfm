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
      TabOrder = 3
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
    object FullScreenButton: TButton
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 12
      Margins.Right = 24
      Margins.Bottom = 12
      Left = 1146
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
    object DarkButton: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 1074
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
    object LightButton: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 12
      Left = 1014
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
    object Body: TPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 703
      BorderStyle = bsNone
      ShowCaption = False
      Padding.Left = 24
      Padding.Top = 24
      Padding.Right = 24
      Padding.Bottom = 24
      TabOrder = 0
      object Row1: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 16
        Left = 24
        Top = 24
        Width = 1232
        Height = 196
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object SignTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 400
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 0
          object SignTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 376
            Height = 16
            AutoSize = False
            Caption = 'GATE SIGN '#183' MATRIX LABEL'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object GateSign: TTMSFNCWidgetMatrixLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 376
            Height = 148
            Text = 'B12 FN1234 AMSTERDAM BOARDING'
            Leds = 14
            Appearance.LedStyle = mls19x27
            Scroll.Enabled = True
            Scroll.Interval = 150
            TabOrder = 0
          end
        end
        object ClockTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 416
          Top = 0
          Width = 250
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 1
          object ClockTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 226
            Height = 16
            AutoSize = False
            Caption = 'LOCAL TIME '#183' LCD LABEL'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object ClockLCD: TTMSFNCWidgetLCDLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 226
            Height = 148
            Caption.ValueType = vtDateTime
            Caption.TimeFormat = 'hh:nn:ss'
            TabOrder = 0
          end
        end
        object ScannedTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 682
          Top = 0
          Width = 250
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 2
          object ScannedTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 226
            Height = 16
            AutoSize = False
            Caption = 'UNITS SCANNED '#183' LCD LABEL'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object ScannedLCD: TTMSFNCWidgetLCDLabel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 226
            Height = 148
            Caption.Format = '00000'
            Caption.Value = 1268.000000000000000000
            ValueAnimation.Active = True
            TabOrder = 0
          end
        end
        object BoardingTile: TPanel
          Align = alClient
          Left = 948
          Top = 0
          Width = 284
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 3
          object BoardingTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 260
            Height = 16
            AutoSize = False
            Caption = 'BOARDING '#183' STATUS LIGHT'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object BoardingLight: TTMSFNCWidgetStatusLight
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 260
            Height = 148
            Orientation = wsoHorizontal
            Text = 'Boarding'
            State = wssGood
            TabOrder = 0
          end
        end
      end
      object Row2: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 16
        Left = 24
        Top = 236
        Width = 1232
        Height = 196
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 1
        object FlowTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 250
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 0
          object FlowTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 226
            Height = 16
            AutoSize = False
            Caption = 'PASSENGER FLOW '#183' LED SCOPE'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object FlowScope: TTMSFNCWidgetLEDScope
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 226
            Height = 148
            TabOrder = 0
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
        end
        object Belt3Tile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 266
          Top = 0
          Width = 250
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 1
          object Belt3Title: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 226
            Height = 16
            AutoSize = False
            Caption = 'BELT 3 LOAD '#183' LED BAR'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Belt3Bar: TTMSFNCWidgetLEDBar
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 226
            Height = 148
            TabOrder = 0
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
        end
        object SystemsTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 532
          Top = 0
          Width = 240
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 2
          object SystemsTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 216
            Height = 16
            AutoSize = False
            Caption = 'SYSTEMS '#183' STATUS LIGHTS'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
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
          end
        end
        object CheckinTile: TPanel
          Align = alClient
          Left = 788
          Top = 0
          Width = 444
          Height = 196
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 3
          object CheckinTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 420
            Height = 16
            AutoSize = False
            Caption = 'CHECK-IN API '#183' STATUS STRIP'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object CheckinStrip: TTMSFNCWidgetStatusStrip
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 420
            Height = 148
            TabOrder = 0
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
        end
      end
      object Row3: TPanel
        Align = alClient
        Left = 24
        Top = 448
        Width = 1232
        Height = 231
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 2
        object BackupsTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 400
          Height = 231
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 0
          object BackupsTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 376
            Height = 16
            AutoSize = False
            Caption = 'BACKUPS '#183' STATUS STRIP'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object BackupsStrip: TTMSFNCWidgetStatusStrip
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 376
            Height = 183
            TabOrder = 0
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
        end
        object PaTile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 416
          Top = 0
          Width = 290
          Height = 231
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 1
          object PaTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 266
            Height = 16
            AutoSize = False
            Caption = 'PA SYSTEM '#183' LED BAR'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object PaBar: TTMSFNCWidgetLEDBar
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 266
            Height = 183
            TabOrder = 0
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
              end>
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
        end
        object Belt4Tile: TPanel
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Left = 722
          Top = 0
          Width = 190
          Height = 231
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 2
          object Belt4Title: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 166
            Height = 16
            AutoSize = False
            Caption = 'BELT 4 '#183' STATUS LIGHT'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Belt4Light: TTMSFNCWidgetStatusLight
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 166
            Height = 183
            Kind = wslLampRow
            Text = 'Belt 4'
            State = wssGood
            TabOrder = 0
          end
        end
        object UpsTile: TPanel
          Align = alClient
          Left = 928
          Top = 0
          Width = 304
          Height = 231
          BorderStyle = bsNone
          ShowCaption = False
          Padding.Left = 12
          Padding.Top = 12
          Padding.Right = 12
          Padding.Bottom = 12
          TabOrder = 3
          object UpsTitle: TLabel
            Align = alTop
            Left = 12
            Top = 12
            Width = 280
            Height = 16
            AutoSize = False
            Caption = 'UPS BATTERY '#183' LED BAR'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object UpsBar: TTMSFNCWidgetLEDBar
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 12
            Top = 36
            Width = 280
            Height = 183
            TabOrder = 0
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
              end>
            Bands.Items = <
              item
                StartValue = 0.000000000000000000
                EndValue = 2.000000000000000000
                Kind = wbkBad
              end
              item
                StartValue = 2.000000000000000000
                EndValue = 4.000000000000000000
                Kind = wbkWarning
              end
              item
                StartValue = 4.000000000000000000
                EndValue = 10.000000000000000000
                Kind = wbkGood
              end>
          end
        end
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
