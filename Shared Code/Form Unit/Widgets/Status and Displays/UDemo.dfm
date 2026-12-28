object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Status and Displays'
  ClientHeight = 660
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
      Width = 190
      Height = 56
      Caption = 'Status and displays'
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
      Left = 1152
      Top = 0
      Width = 128
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ThemeButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 20
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 96
        Height = 32
        TabOrder = 0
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
    Height = 600
    BorderStyle = bsNone
    TabOrder = 2
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 600
      TabOrder = 0
      Tiles = <
        item
          Control = Light
          ColSpan = 3
          RowSpan = 1
          Title = 'Status light'
        end
        item
          Control = LightList
          Column = 3
          ColSpan = 3
          RowSpan = 1
          Title = 'Status light'
        end
        item
          Control = StripPanel
          Column = 6
          ColSpan = 6
          RowSpan = 1
          Title = 'Status strip'
        end
        item
          Control = DisplaysBoard
          Row = 1
          ColSpan = 12
          RowSpan = 1
          Title = 'Displays'
        end
        item
          Control = Timeline
          Row = 2
          ColSpan = 6
          RowSpan = 1
          Title = 'State timeline'
        end
        item
          Control = Alarms
          Column = 6
          Row = 2
          ColSpan = 6
          RowSpan = 1
          Title = 'Alarm list'
        end>
      Columns = 12
      RowHeight = 260
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 6
        end>
      object Light: TTMSFNCWidgetStatusLight
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'one lit lamp'
        TabOrder = 0
        State = wssGood
        Stroke.Kind = gskNone
      end
      object LightList: TPanel
        Left = 0
        Top = 0
        Width = 240
        Height = 200
        Hint = 'a list'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 1
        object LightA: TTMSFNCWidgetStatusLight
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 6
          Width = 240
          Height = 36
          TabOrder = 0
          Kind = wslDot
          Text = 'Item A'
          State = wssGood
          Orientation = wsoHorizontal
          Stroke.Kind = gskNone
        end
        object LightB: TTMSFNCWidgetStatusLight
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 48
          Width = 240
          Height = 36
          TabOrder = 1
          Kind = wslDot
          Text = 'Item B'
          State = wssWarning
          Orientation = wsoHorizontal
          Stroke.Kind = gskNone
        end
        object LightC: TTMSFNCWidgetStatusLight
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 90
          Width = 240
          Height = 36
          TabOrder = 2
          Kind = wslDot
          Text = 'Item C'
          State = wssBad
          Orientation = wsoHorizontal
          Stroke.Kind = gskNone
        end
      end
      object StripPanel: TPanel
        Left = 0
        Top = 0
        Width = 580
        Height = 200
        Hint = 'one block per hour, click a block'
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 2
        object Strip: TTMSFNCWidgetStatusStrip
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 4
          Width = 580
          Height = 130
          TabOrder = 0
          Caption = 'Last 24 hours'
          SummaryFormat = '%.0f of 24 good'
          MaxCount = 24
          Stroke.Kind = gskNone
          OnItemClick = StripItemClick
        end
        object StateRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 10
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 144
          Width = 580
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 1
          object GoodButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 0
            Width = 80
            Height = 32
            TabOrder = 0
            Caption = 'Good'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = StateButtonClick
          end
          object WarningButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 88
            Top = 0
            Width = 80
            Height = 32
            TabOrder = 1
            Caption = 'Warning'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = StateButtonClick
          end
          object ErrorButton: TButton
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 176
            Top = 0
            Width = 80
            Height = 32
            TabOrder = 2
            Caption = 'Error'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = StateButtonClick
          end
          object StateLabel: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 264
            Top = 0
            Width = 240
            Height = 32
            Tag = 1
            Caption = 'sets the last block'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            AutoSize = False
            Layout = tlCenter
          end
        end
      end
      object DisplaysBoard: TTMSFNCDashboardBoard
        Left = 0
        Top = 0
        Width = 100
        Height = 24
        Hint = 'LED and LCD look, the same in every theme'
        TabOrder = 3
        Tiles = <
          item
            Control = LCDPanel
            ColSpan = 1
            RowSpan = 1
            Title = 'LCD label'
          end
          item
            Control = LEDBarPanel
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = 'LED bar'
          end
          item
            Control = ScopePanel
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = 'LED scope'
          end
          item
            Control = MatrixPanel
            Column = 3
            ColSpan = 1
            RowSpan = 1
            Title = 'Matrix label'
          end>
        Columns = 4
        RowHeight = 210
        Gap = 12
        Margin = 0
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Appearance.TileFill.Kind = gfkNone
        Appearance.TileStroke.Kind = gskNone
        Appearance.TilePadding = 0
        Appearance.HeaderHeight = 20
        object LCDPanel: TPanel
          Left = 0
          Top = 0
          Width = 280
          Height = 220
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object LCD: TTMSFNCWidgetLCDLabel
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 4
            Width = 280
            Height = 120
            TabOrder = 0
            Caption.ValueType = vtDateTime
            Caption.TimeFormat = 'hh:nn'
            Caption.TimeValue = 0.531250000000000000
          end
          object LCDTextLabel: TLabel
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 10
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 134
            Width = 280
            Height = 18
            Tag = 1
            Caption = 'Text: a time or a number'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            AutoSize = False
            Layout = tlCenter
          end
          object LCDEdit: TEdit
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 156
            Width = 280
            Height = 28
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Text = '12:45'
            OnChange = LCDEditChange
          end
        end
        object LEDBarPanel: TPanel
          Left = 0
          Top = 0
          Width = 280
          Height = 220
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 1
          object Bar: TTMSFNCWidgetLEDBar
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 4
            Width = 280
            Height = 60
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
            Value = 13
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
            ValueAnimation.Active = True
          end
          object BarLabel: TLabel
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 40
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 104
            Width = 280
            Height = 18
            Tag = 1
            Caption = 'Value '#183' 65 %'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            AutoSize = False
            Layout = tlCenter
          end
          object BarBar: TTrackBar
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 126
            Width = 280
            Height = 28
            TabOrder = 1
            Min = 0
            Max = 100
            Position = 65
            OnChange = BarBarChange
          end
        end
        object ScopePanel: TPanel
          Left = 0
          Top = 0
          Width = 280
          Height = 220
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 2
          object Scope: TTMSFNCWidgetLEDScope
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 4
            Width = 280
            Height = 120
            TabOrder = 0
            DefaultChannel.Steps = 12
            Count = 14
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
        object MatrixPanel: TPanel
          Left = 0
          Top = 0
          Width = 280
          Height = 220
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 3
          object Matrix: TTMSFNCWidgetMatrixLabel
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 4
            Width = 280
            Height = 60
            TabOrder = 0
            Text = 'HELLO'
            Leds = 6
            Appearance.LedStyle = mls14x20
            Scroll.Interval = 200
          end
          object MatrixTextLabel: TLabel
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 40
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 104
            Width = 280
            Height = 18
            Tag = 1
            Caption = 'Text'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            AutoSize = False
            Layout = tlCenter
          end
          object MatrixEdit: TEdit
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 126
            Width = 280
            Height = 28
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Text = 'HELLO'
            OnChange = MatrixEditChange
          end
          object ScrollCheck: TCheckBox
            Align = alTop
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 8
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 0
            Top = 162
            Width = 280
            Height = 24
            TabOrder = 2
            Caption = 'Scroll'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = ScrollCheckChange
          end
        end
      end
      object Timeline: TTMSFNCWidgetStateTimeline
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 4
        Hint = 'point at a bar'
        States = <
          item
            Name = 'Running'
          end
          item
            Name = 'Slow'
            Kind = wbkWarning
          end
          item
            Name = 'Stopped'
            Kind = wbkBad
          end>
        Rows = <
          item
            Caption = 'Press 1'
            Items = <
              item
                StartTime = 46388.000000000000000000
                EndTime = 46388.375000000000000000
                State = 'Running'
              end
              item
                StartTime = 46388.375000000000000000
                EndTime = 46388.437500000000000000
                State = 'Slow'
              end
              item
                StartTime = 46388.437500000000000000
                EndTime = 46389.000000000000000000
                State = 'Running'
              end>
          end
          item
            Caption = 'Press 2'
            Items = <
              item
                StartTime = 46388.000000000000000000
                EndTime = 46388.541667000000000000
                State = 'Running'
              end
              item
                StartTime = 46388.541667000000000000
                EndTime = 46388.604167000000000000
                State = 'Stopped'
              end
              item
                StartTime = 46388.604167000000000000
                EndTime = 46389.000000000000000000
                State = 'Running'
              end>
          end
          item
            Caption = 'Oven'
            Items = <
              item
                StartTime = 46388.000000000000000000
                EndTime = 46388.666667000000000000
                State = 'Running'
              end
              item
                StartTime = 46388.666667000000000000
                EndTime = 46388.791667000000000000
                State = 'Slow'
              end
              item
                StartTime = 46388.791667000000000000
                EndTime = 46389.000000000000000000
                State = 'Running'
              end>
          end>
      end
      object Alarms: TTMSFNCWidgetAlarmList
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        TabOrder = 5
        Hint = 'click Acknowledge'
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 600
  end
  object Timer: TTimer
    Interval = 400
    OnTimer = TimerTimer
    Left = 130
    Top = 600
  end
end
