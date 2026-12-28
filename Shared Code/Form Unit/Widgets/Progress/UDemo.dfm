object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Progress'
  ClientHeight = 700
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
      Width = 120
      Height = 56
      Caption = 'Progress'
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
          Control = Ring
          ColSpan = 4
          RowSpan = 1
          Title = 'Progress'
        end
        item
          Control = Rings
          Column = 4
          ColSpan = 4
          RowSpan = 1
          Title = 'Multi progress'
        end
        item
          Control = Marquee
          Column = 8
          ColSpan = 4
          RowSpan = 1
          Title = 'Marquee'
        end
        item
          Control = Continuous
          Row = 1
          ColSpan = 4
          RowSpan = 1
          Title = 'Continuous marquee'
        end
        item
          Control = TryIt
          Column = 4
          Row = 1
          ColSpan = 8
          RowSpan = 1
          Title = 'Try it'
        end>
      Columns = 12
      RowHeight = 290
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 760
          Columns = 4
        end>
      object Ring: TTMSFNCWidgetProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'one value'
        TabOrder = 0
        Value = 62.000000000000000000
        ValueFormat = '%.0f %%'
        CaptionOptions.Text = 'complete'
        Border.Kind = gskNone
        ValueAnimation.Active = True
      end
      object Rings: TTMSFNCWidgetMultiProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'several values'
        TabOrder = 1
        CircleItems = <
          item
            Value = 80.000000000000000000
            Caption = 'Part A'
          end
          item
            Value = 62.000000000000000000
            Caption = 'Part B'
          end
          item
            Value = 35.000000000000000000
            Caption = 'Part C'
          end>
        Legend.Position = lpBottomRight
        CaptionOptions.Position = cpNone
        Border.Kind = gskNone
      end
      object Marquee: TTMSFNCWidgetMarqueeProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'length unknown'
        TabOrder = 2
        Value = 30.000000000000000000
        MarqueeAnimation.Active = True
        CaptionOptions.Position = cpNone
        Border.Kind = gskNone
        OnGetCenterPositionText = MarqueeGetCenterPositionText
      end
      object Continuous: TTMSFNCWidgetMarqueeContinuousProgress
        Left = 0
        Top = 0
        Width = 240
        Height = 160
        Hint = 'steps'
        TabOrder = 3
        MarqueeAnimation.Active = True
        CenterText = 'Busy'
        CaptionOptions.Position = cpNone
        Border.Kind = gskNone
      end
      object TryIt: TPanel
        Left = 0
        Top = 0
        Width = 800
        Height = 260
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 4
        object ProgressLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 2
          Width = 800
          Height = 18
          Tag = 1
          Caption = 'Progress '#183' 62 %'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object ProgressBar: TTrackBar
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 22
          Width = 800
          Height = 28
          TabOrder = 0
          Min = 0
          Max = 100
          Position = 62
          OnChange = ProgressBarChange
        end
        object PartsBoard: TTMSFNCDashboardBoard
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 8
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 58
          Width = 800
          Height = 50
          TabOrder = 1
          Tiles = <
            item
              Control = PartAPanel
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = PartBPanel
              Column = 1
              ColSpan = 1
              RowSpan = 1
            end
            item
              Control = PartCPanel
              Column = 2
              ColSpan = 1
              RowSpan = 1
            end>
          Columns = 3
          RowHeight = 50
          Gap = 12
          Margin = 0
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Appearance.TileFill.Kind = gfkNone
          Appearance.TileStroke.Kind = gskNone
          Appearance.TilePadding = 0
          Appearance.HeaderHeight = 20
          object PartAPanel: TPanel
            Left = 0
            Top = 0
            Width = 230
            Height = 50
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
            object PartALabel: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 0
              Width = 230
              Height = 18
              Tag = 1
              Caption = 'Part A '#183' 80 %'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              AutoSize = False
              Layout = tlCenter
            end
            object PartABar: TTrackBar
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 2
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 20
              Width = 230
              Height = 28
              TabOrder = 0
              Min = 0
              Max = 100
              Position = 80
              OnChange = PartBarChange
            end
          end
          object PartBPanel: TPanel
            Left = 0
            Top = 0
            Width = 230
            Height = 50
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 1
            object PartBLabel: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 0
              Width = 230
              Height = 18
              Tag = 1
              Caption = 'Part B '#183' 62 %'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              AutoSize = False
              Layout = tlCenter
            end
            object PartBBar: TTrackBar
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 2
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 20
              Width = 230
              Height = 28
              TabOrder = 0
              Min = 0
              Max = 100
              Position = 62
              OnChange = PartBarChange
            end
          end
          object PartCPanel: TPanel
            Left = 0
            Top = 0
            Width = 230
            Height = 50
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 2
            object PartCLabel: TLabel
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 0
              Width = 230
              Height = 18
              Tag = 1
              Caption = 'Part C '#183' 35 %'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              AutoSize = False
              Layout = tlCenter
            end
            object PartCBar: TTrackBar
              Align = alTop
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 2
              Margins.Right = 0
              Margins.Bottom = 0
              Left = 0
              Top = 20
              Width = 230
              Height = 28
              TabOrder = 0
              Min = 0
              Max = 100
              Position = 35
              OnChange = PartBarChange
            end
          end
        end
        object ThicknessLabel: TLabel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 10
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 118
          Width = 800
          Height = 18
          Tag = 1
          Caption = 'Ring thickness'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object ThicknessBar: TTrackBar
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 138
          Width = 800
          Height = 28
          TabOrder = 2
          Min = 4
          Max = 40
          Position = 18
          OnChange = ThicknessBarChange
        end
        object ButtonRow: TPanel
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 12
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 178
          Width = 800
          Height = 32
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 3
          object StartButton: TButton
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
            Tag = 1
            TabOrder = 0
            Caption = 'Start'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = StartButtonClick
          end
          object PauseButton: TButton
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
            Caption = 'Pause'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = PauseButtonClick
          end
          object ResetButton: TButton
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
            Caption = 'Reset'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            OnClick = ResetButtonClick
          end
          object AnimateCheck: TCheckBox
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 264
            Top = 0
            Width = 160
            Height = 32
            TabOrder = 3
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
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 640
  end
  object Timer: TTimer
    Enabled = False
    Interval = 200
    OnTimer = TimerTimer
    Left = 130
    Top = 640
  end
end
