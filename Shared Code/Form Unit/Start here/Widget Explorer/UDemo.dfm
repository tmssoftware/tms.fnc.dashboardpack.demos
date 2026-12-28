object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Widget Explorer'
  ClientHeight = 760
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
      Width = 150
      Height = 56
      Caption = 'Widget explorer'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object ViewSwitch: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 190
      Top = 0
      Width = 330
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object ViewOneWidgetButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 90
        Height = 32
        Tag = 4
        BorderStyle = bsNone
        Caption = 'One widget'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = ViewButtonClick
      end
      object ViewAllWidgetsButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 90
        Top = 0
        Width = 90
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'All widgets'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = ViewButtonClick
      end
      object ViewThemesSideBySideButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 180
        Top = 0
        Width = 150
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Themes side by side'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = ViewButtonClick
      end
    end
    object LookSwitch: TPanel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 560
      Top = 0
      Width = 200
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object LookClassicLookButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 0
        Top = 0
        Width = 100
        Height = 32
        Tag = 3
        BorderStyle = bsNone
        Caption = 'Classic look'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = LookButtonClick
      end
      object LookModernLookButton: TPanel
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 100
        Top = 0
        Width = 100
        Height = 32
        Tag = 4
        BorderStyle = bsNone
        Caption = 'Modern look'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = LookButtonClick
      end
    end
    object HeaderTools: TPanel
      Align = alRight
      Left = 990
      Top = 0
      Width = 290
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 2
      object ThemeCombo: TComboBox
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 12
        Top = 0
        Width = 150
        Height = 32
        TabOrder = 0
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        ItemIndex = 0
        Text = 'Fluent Light'
        Items.Strings = (
          'Fluent Light'
          'Fluent Dark'
          'Microsoft 365'
          'Material 3'
          'Office 2019'
          'High contrast')
        OnChange = ThemeComboChange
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
  object WidgetSide: TPanel
    Align = alLeft
    Left = 0
    Top = 57
    Width = 220
    Height = 703
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object WidgetSideLine: TPanel
      Align = alRight
      Left = 219
      Top = 0
      Width = 1
      Height = 703
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
    end
    object WidgetSidePanel: TPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 219
      Height = 703
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object FindEdit: TEdit
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 16
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 16
        Width = 183
        Height = 28
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Text = ''
        TextHint = 'Find a widget'
        OnChange = FindEditChange
      end
      object WidgetBox: TPaintBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 10
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 54
        Width = 183
        Height = 598
        OnPaint = WidgetBoxPaint
        OnMouseDown = WidgetBoxMouseDown
      end
    end
  end
  object Side: TPanel
    Align = alRight
    Left = 990
    Top = 57
    Width = 290
    Height = 703
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 3
    object SideLine: TPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 1
      Height = 703
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
    end
    object SidePanel: TPanel
      Align = alClient
      Left = 1
      Top = 0
      Width = 289
      Height = 703
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object SettingsLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 14
        Width = 253
        Height = 20
        Caption = 'Settings'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object ValueLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 2
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 36
        Width = 253
        Height = 18
        Tag = 1
        Caption = 'Value'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object ValueBar: TTrackBar
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 0
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 54
        Width = 253
        Height = 28
        TabOrder = 0
        Min = 0
        Max = 100
        Position = 62
        OnChange = SettingBarChange
      end
      object MinimumLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 2
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 84
        Width = 253
        Height = 18
        Tag = 1
        Caption = 'Minimum'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object MinimumBar: TTrackBar
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 0
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 102
        Width = 253
        Height = 28
        TabOrder = 1
        Min = -100
        Max = 50
        Position = 0
        OnChange = SettingBarChange
      end
      object MaximumLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 2
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 132
        Width = 253
        Height = 18
        Tag = 1
        Caption = 'Maximum'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object MaximumBar: TTrackBar
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 0
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 150
        Width = 253
        Height = 28
        TabOrder = 2
        Min = 60
        Max = 500
        Position = 100
        OnChange = SettingBarChange
      end
      object StartLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 2
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 180
        Width = 253
        Height = 18
        Tag = 1
        Caption = 'Start angle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object StartBar: TTrackBar
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 0
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 198
        Width = 253
        Height = 28
        TabOrder = 3
        Min = 0
        Max = 360
        Position = 150
        OnChange = SettingBarChange
      end
      object SweepLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 2
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 228
        Width = 253
        Height = 18
        Tag = 1
        Caption = 'Sweep'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object SweepBar: TTrackBar
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 0
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 246
        Width = 253
        Height = 28
        TabOrder = 4
        Min = 30
        Max = 360
        Position = 240
        OnChange = SettingBarChange
      end
      object ShowLine: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 10
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 284
        Width = 253
        Height = 1
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 5
      end
      object BandsCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 3
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 288
        Width = 253
        Height = 24
        TabOrder = 6
        Caption = 'Bands'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = ShowCheckChange
      end
      object NumbersCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 3
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 315
        Width = 253
        Height = 24
        TabOrder = 7
        Caption = 'Numbers on the scale'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = ShowCheckChange
      end
      object NeedleCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 3
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 342
        Width = 253
        Height = 24
        TabOrder = 8
        Caption = 'Second needle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = ShowCheckChange
      end
      object MarkCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 3
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 369
        Width = 253
        Height = 24
        TabOrder = 9
        Caption = 'Threshold mark'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = ShowCheckChange
      end
      object LogarithmicCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 3
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 396
        Width = 253
        Height = 24
        TabOrder = 10
        Caption = 'Logarithmic scale'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = ShowCheckChange
      end
      object AnimateCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 3
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 423
        Width = 253
        Height = 24
        TabOrder = 11
        Caption = 'Animate changes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = ShowCheckChange
      end
      object FormatLine: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 8
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 455
        Width = 253
        Height = 1
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 12
      end
      object FormatLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 8
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 464
        Width = 253
        Height = 18
        Tag = 1
        Caption = 'Number format'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object FormatEdit: TEdit
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 4
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 486
        Width = 253
        Height = 28
        TabOrder = 13
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Text = ''
        OnChange = FormatEditChange
      end
      object BandsButton: TButton
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 8
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 522
        Width = 253
        Height = 32
        TabOrder = 14
        Caption = 'Ranges and bands...'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        OnClick = BandsButtonClick
      end
      object CodeLine: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 10
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 564
        Width = 253
        Height = 1
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 15
      end
      object CodeTitleLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 8
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 573
        Width = 253
        Height = 18
        Caption = 'What you changed'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object CodeBar: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 6
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 597
        Width = 253
        Height = 56
        Tag = 5
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 16
        object CodeLabel: TLabel
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 6
          Margins.Right = 8
          Margins.Bottom = 6
          Left = 8
          Top = 6
          Width = 240
          Height = 44
          Caption = ''
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlTop
          WordWrap = True
        end
      end
      object CodeRow: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 8
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 661
        Width = 253
        Height = 32
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 17
        object CopyButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 100
          Height = 32
          TabOrder = 0
          Caption = 'Copy code'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = CopyButtonClick
        end
        object ResetButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 108
          Top = 0
          Width = 80
          Height = 32
          TabOrder = 1
          Caption = 'Reset'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          OnClick = ResetButtonClick
        end
      end
    end
  end
  object CenterBar: TPanel
    Align = alClient
    Left = 220
    Top = 57
    Width = 770
    Height = 703
    Tag = 2
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 4
    object AboutBar: TPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 770
      Height = 64
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object NameLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 20
        Margins.Top = 10
        Margins.Right = 20
        Margins.Bottom = 0
        Left = 20
        Top = 10
        Width = 690
        Height = 26
        Caption = 'Gauge'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object AboutLabel: TLabel
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 20
        Margins.Top = 0
        Margins.Right = 20
        Margins.Bottom = 0
        Left = 20
        Top = 38
        Width = 690
        Height = 22
        Tag = 1
        Caption = ''
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
    end
    object ExamplePanel: TPanel
      Align = alBottom
      Left = 0
      Top = 560
      Width = 730
      Height = 200
      Tag = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object ExampleLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 20
        Margins.Top = 10
        Margins.Right = 20
        Margins.Bottom = 0
        Left = 20
        Top = 10
        Width = 690
        Height = 22
        Caption = 'Ready-made examples. Click one to load it.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object ExampleBoard: TTMSFNCDashboardBoard
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 8
        Left = 8
        Top = 34
        Width = 714
        Height = 150
        TabOrder = 0
        Columns = 5
        RowHeight = 140
        Margin = 6
        Gap = 10
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Appearance.TilePadding = 6
        Tiles = <
          item
            ColSpan = 1
            RowSpan = 1
            Title = 'Example'
          end
          item
            Column = 1
            ColSpan = 1
            RowSpan = 1
            Title = 'Example'
          end
          item
            Column = 2
            ColSpan = 1
            RowSpan = 1
            Title = 'Example'
          end
          item
            Column = 3
            ColSpan = 1
            RowSpan = 1
            Title = 'Example'
          end
          item
            Column = 4
            ColSpan = 1
            RowSpan = 1
            Title = 'Example'
          end>
      end
    end
    object BoardScroll: TScrollBox
      Align = alClient
      Left = 0
      Top = 57
      Width = 730
      Height = 640
      BorderStyle = bsNone
      TabOrder = 2
      object Board: TTMSFNCDashboardBoard
        Align = alTop
        Left = 0
        Top = 0
        Width = 730
        Height = 640
        TabOrder = 0
        Tiles = <
          item
            Control = Gauge
            ColSpan = 3
            RowSpan = 1
            Title = 'Gauge'
          end
          item
            Control = DualGauge
            Column = 3
            ColSpan = 3
            RowSpan = 1
            Title = 'Dual gauge'
          end
          item
            Control = LinearGauge
            Column = 6
            ColSpan = 3
            RowSpan = 1
            Title = 'Linear gauge'
          end
          item
            Control = BulletGraph
            Column = 9
            ColSpan = 3
            RowSpan = 1
            Title = 'Bullet graph'
          end
          item
            Control = SetPointRing
            Row = 1
            ColSpan = 3
            RowSpan = 1
            Title = 'Set point'
          end
          item
            Control = Arrow
            Column = 3
            Row = 1
            ColSpan = 3
            RowSpan = 1
            Title = 'Arrow'
          end
          item
            Control = Compass
            Column = 6
            Row = 1
            ColSpan = 3
            RowSpan = 1
            Title = 'Compass'
          end
          item
            Control = Progress
            Column = 9
            Row = 1
            ColSpan = 3
            RowSpan = 1
            Title = 'Progress'
          end
          item
            Control = MultiProgress
            Row = 2
            ColSpan = 3
            RowSpan = 1
            Title = 'Multi progress'
          end
          item
            Control = MarqueeProgress
            Column = 3
            Row = 2
            ColSpan = 3
            RowSpan = 1
            Title = 'Marquee progress'
          end
          item
            Control = MarqueeContinuous
            Column = 6
            Row = 2
            ColSpan = 3
            RowSpan = 1
            Title = 'Continuous marquee'
          end
          item
            Control = KPICard
            Column = 9
            Row = 2
            ColSpan = 3
            RowSpan = 1
            Title = 'KPI card'
          end
          item
            Control = Sparkline
            Row = 3
            ColSpan = 3
            RowSpan = 1
            Title = 'Sparkline'
          end
          item
            Control = Trend
            Column = 3
            Row = 3
            ColSpan = 3
            RowSpan = 1
            Title = 'Trend indicator'
          end
          item
            Control = Distribution
            Column = 6
            Row = 3
            ColSpan = 3
            RowSpan = 1
            Title = 'Distribution'
          end
          item
            Control = Ranking
            Column = 9
            Row = 3
            ColSpan = 3
            RowSpan = 1
            Title = 'Ranking list'
          end
          item
            Control = StatusLight
            Row = 4
            ColSpan = 3
            RowSpan = 1
            Title = 'Status light'
          end
          item
            Control = StatusStrip
            Column = 3
            Row = 4
            ColSpan = 3
            RowSpan = 1
            Title = 'Status strip'
          end
          item
            Control = StateTimeline
            Column = 6
            Row = 4
            ColSpan = 3
            RowSpan = 1
            Title = 'State timeline'
          end
          item
            Control = AlarmList
            Column = 9
            Row = 4
            ColSpan = 3
            RowSpan = 1
            Title = 'Alarm list'
          end
          item
            Control = Clock
            Row = 5
            ColSpan = 3
            RowSpan = 1
            Title = 'Clock'
          end
          item
            Control = LCDLabel
            Column = 3
            Row = 5
            ColSpan = 3
            RowSpan = 1
            Title = 'LCD label'
          end
          item
            Control = LEDBar
            Column = 6
            Row = 5
            ColSpan = 3
            RowSpan = 1
            Title = 'LED bar'
          end
          item
            Control = LEDScope
            Column = 9
            Row = 5
            ColSpan = 3
            RowSpan = 1
            Title = 'LED scope'
          end
          item
            Control = MatrixLabel
            Row = 6
            ColSpan = 3
            RowSpan = 1
            Title = 'Matrix label'
          end>
        Columns = 12
        RowHeight = 190
        Margin = 20
        Breakpoints = <
          item
            MaxWidth = 500
            Columns = 6
          end>
        OnResize = BoardResize
        object Gauge: TTMSFNCWidgetGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 0
          Value = 62.000000000000000000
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
        object LinearGauge: TTMSFNCWidgetLinearGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 1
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
        end
        object BulletGraph: TTMSFNCWidgetBulletGraph
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 2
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
        end
        object SetPointRing: TTMSFNCWidgetSetPoint
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 3
          Value = 62.000000000000000000
          SetPoint = 80.000000000000000000
          Formatting.Decimals = 0
          CaptionOptions.Position = cpNone
        end
        object Arrow: TTMSFNCWidgetArrow
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 4
          Value = 62
          Formatting.Decimals = 0
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
        end
        object Progress: TTMSFNCWidgetProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 5
          Value = 62.000000000000000000
          ValueFormat = '%.0f %%'
          Border.Kind = gskNone
        end
        object MultiProgress: TTMSFNCWidgetMultiProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 6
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
          Legend.Position = lpNone
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
        end
        object MarqueeProgress: TTMSFNCWidgetMarqueeProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 7
          Value = 30.000000000000000000
          MarqueeAnimation.Active = True
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
        end
        object MarqueeContinuous: TTMSFNCWidgetMarqueeContinuousProgress
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 8
          MarqueeAnimation.Active = True
          CenterText = 'Busy'
          CaptionOptions.Position = cpNone
          Border.Kind = gskNone
        end
        object KPICard: TTMSFNCWidgetKPICard
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 9
          Title = 'Revenue'
          Value = 62.000000000000000000
          PreviousValue = 55.000000000000000000
          DeltaCaption = 'vs May'
          AddToHistory = False
          History = <
            item
              Value = 36.000000000000000000
            end
            item
              Value = 38.000000000000000000
            end
            item
              Value = 37.000000000000000000
            end
            item
              Value = 41.000000000000000000
            end
            item
              Value = 40.000000000000000000
            end
            item
              Value = 43.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 52.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end>
          Stroke.Kind = gskNone
        end
        object Sparkline: TTMSFNCWidgetSparkline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 10
          Appearance.Kind = spkArea
          Values = <
            item
              Value = 34.000000000000000000
            end
            item
              Value = 42.000000000000000000
            end
            item
              Value = 31.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 51.000000000000000000
            end
            item
              Value = 26.000000000000000000
            end
            item
              Value = 37.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 52.000000000000000000
            end
            item
              Value = 58.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end
            item
              Value = 59.000000000000000000
            end
            item
              Value = 66.000000000000000000
            end>
          Border.Kind = gskNone
        end
        object Trend: TTMSFNCWidgetTrendIndicator
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 11
          Value = 62.000000000000000000
          ValueFormat = '%.0n'
          DescriptionText = '+4 % vs last week'
          Values = <
            item
              Value = 34.000000000000000000
            end
            item
              Value = 42.000000000000000000
            end
            item
              Value = 31.000000000000000000
            end
            item
              Value = 48.000000000000000000
            end
            item
              Value = 55.000000000000000000
            end
            item
              Value = 51.000000000000000000
            end
            item
              Value = 46.000000000000000000
            end
            item
              Value = 57.000000000000000000
            end
            item
              Value = 58.000000000000000000
            end
            item
              Value = 62.000000000000000000
            end>
          Border.Kind = gskNone
        end
        object Distribution: TTMSFNCWidgetDistributionIndicator
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 12
          Header.Visible = False
          Footer.Visible = False
          Values = <
            item
              Value = 41.000000000000000000
              Text = 'Shop'
            end
            item
              Value = 27.000000000000000000
              Text = 'Web'
            end
            item
              Value = 21.000000000000000000
              Text = 'Phone'
            end
            item
              Value = 11.000000000000000000
              Text = 'Partner'
            end>
          Border.Kind = gskNone
        end
        object StatusLight: TTMSFNCWidgetStatusLight
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 13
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
          Stroke.Kind = gskNone
        end
        object StatusStrip: TTMSFNCWidgetStatusStrip
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 14
          Caption = 'Last day'
          Summary = 99.799999999999997158
          SummaryFormat = '%.1f %%'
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
            end>
          Stroke.Kind = gskNone
        end
        object LCDLabel: TTMSFNCWidgetLCDLabel
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 15
          Caption.Value = 62.000000000000000000
          Caption.Format = '%.0f'
        end
        object LEDBar: TTMSFNCWidgetLEDBar
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 16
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
        end
        object LEDScope: TTMSFNCWidgetLEDScope
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 17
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
        object MatrixLabel: TTMSFNCWidgetMatrixLabel
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 18
          Text = 'HELLO'
          Leds = 6
          Appearance.LedStyle = mls14x20
        end
        object DualGauge: TTMSFNCWidgetDualGauge
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 19
          OuterScale.Maximum = 240.0
          OuterScale.DivisionCount = 6
          OuterScale.UnitText = 'km/h'
          OuterScale.Value = 96.0
          InnerScale.Maximum = 8.0
          InnerScale.UnitText = 'x1000 rpm'
          InnerScale.Value = 2.4
        end
        object Compass: TTMSFNCWidgetCompass
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 20
          Heading = 225.0
          Value = 18.0
          ValueUnit = 'km/h'
          Kind = wcoEdgeMark
        end
        object Ranking: TTMSFNCWidgetRanking
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 21
          Caption = 'Best sellers'
          Items = <
            item
              Text = 'Coffee'
              Value = 4820.0
              PreviousRank = 1
            end
            item
              Text = 'Tea'
              Value = 3910.0
              PreviousRank = 3
            end
            item
              Text = 'Juice'
              Value = 3150.0
              PreviousRank = 2
            end
            item
              Text = 'Water'
              Value = 1870.0
              PreviousRank = 4
            end
            item
              Text = 'Milk'
              Value = 1240.0
              PreviousRank = 5
            end>
        end
        object StateTimeline: TTMSFNCWidgetStateTimeline
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 22
          Caption = 'Machines today'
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
            end
            item
              Name = 'Cleaning'
              Kind = wbkCustom
              Color = 11829830
            end>
          Rows = <
            item
              Caption = 'Press 1'
              Items = <
                item
                  StartTime = 46388.000000
                  EndTime = 46388.375000
                  State = 'Running'
                end
                item
                  StartTime = 46388.375000
                  EndTime = 46388.437500
                  State = 'Slow'
                end
                item
                  StartTime = 46388.437500
                  EndTime = 46389.000000
                  State = 'Running'
                end>
            end
            item
              Caption = 'Press 2'
              Items = <
                item
                  StartTime = 46388.000000
                  EndTime = 46388.541667
                  State = 'Running'
                end
                item
                  StartTime = 46388.541667
                  EndTime = 46388.604167
                  State = 'Stopped'
                end
                item
                  StartTime = 46388.604167
                  EndTime = 46389.000000
                  State = 'Running'
                end>
            end
            item
              Caption = 'Oven'
              Items = <
                item
                  StartTime = 46388.000000
                  EndTime = 46388.666667
                  State = 'Running'
                end
                item
                  StartTime = 46388.666667
                  EndTime = 46388.750000
                  State = 'Cleaning'
                end
                item
                  StartTime = 46388.750000
                  EndTime = 46389.000000
                  State = 'Running'
                end>
            end>
        end
        object AlarmList: TTMSFNCWidgetAlarmList
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 23
          Caption = 'Alarms'
          Items = <
            item
              Severity = wasHigh
              Text = 'Temperature too high'
              Source = 'Oven'
            end
            item
              Severity = wasMedium
              Text = 'Oil change due'
              Source = 'Press 1'
            end
            item
              Severity = wasInfo
              Text = 'Shift changed'
              Source = 'Press 2'
              Acknowledged = True
            end>
        end
        object Clock: TTMSFNCWidgetClock
          Left = 0
          Top = 0
          Width = 240
          Height = 160
          TabOrder = 24
        end
      end
    end
    object ThemesScroll: TScrollBox
      Align = alClient
      Left = 0
      Top = 57
      Width = 730
      Height = 640
      Visible = False
      BorderStyle = bsNone
      TabOrder = 3
      object ThemesBoard: TTMSFNCDashboardBoard
        Align = alTop
        Left = 0
        Top = 0
        Width = 730
        Height = 640
        TabOrder = 0
        Columns = 2
        RowHeight = 260
        Margin = 20
        Breakpoints = <
          item
            MaxWidth = 460
            Columns = 1
          end>
        Appearance.TilePadding = 1
        Tiles = <
          item
            Control = Theme1Board
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme2Board
            Column = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme3Board
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme4Board
            Column = 1
            Row = 1
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme5Board
            Row = 2
            ColSpan = 1
            RowSpan = 1
          end
          item
            Control = Theme6Board
            Column = 1
            Row = 2
            ColSpan = 1
            RowSpan = 1
          end>
        object Theme1Board: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          TabOrder = 0
          Columns = 1
          RowHeight = 230
          Margin = 12
          Appearance.TileStroke.Kind = gskNone
          ThemeName = 'Fluent Light'
          Tiles = <
            item
              ColSpan = 1
              RowSpan = 1
              Title = 'Fluent Light'
            end>
        end
        object Theme2Board: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          TabOrder = 1
          Columns = 1
          RowHeight = 230
          Margin = 12
          Appearance.TileStroke.Kind = gskNone
          ThemeName = 'Fluent Dark'
          Tiles = <
            item
              ColSpan = 1
              RowSpan = 1
              Title = 'Fluent Dark'
            end>
        end
        object Theme3Board: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          TabOrder = 2
          Columns = 1
          RowHeight = 230
          Margin = 12
          Appearance.TileStroke.Kind = gskNone
          ThemeName = 'Microsoft 365 Light'
          Tiles = <
            item
              ColSpan = 1
              RowSpan = 1
              Title = 'Microsoft 365'
            end>
        end
        object Theme4Board: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          TabOrder = 3
          Columns = 1
          RowHeight = 230
          Margin = 12
          Appearance.TileStroke.Kind = gskNone
          ThemeName = 'Material 3 Light'
          Tiles = <
            item
              ColSpan = 1
              RowSpan = 1
              Title = 'Material 3'
            end>
        end
        object Theme5Board: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          TabOrder = 4
          Columns = 1
          RowHeight = 230
          Margin = 12
          Appearance.TileStroke.Kind = gskNone
          ThemeName = 'Office 2019 White'
          Tiles = <
            item
              ColSpan = 1
              RowSpan = 1
              Title = 'Office 2019'
            end>
        end
        object Theme6Board: TTMSFNCDashboardBoard
          Left = 0
          Top = 0
          Width = 100
          Height = 24
          TabOrder = 5
          Columns = 1
          RowHeight = 230
          Margin = 12
          Appearance.TileStroke.Kind = gskNone
          ThemeName = 'High Contrast'
          Tiles = <
            item
              ColSpan = 1
              RowSpan = 1
              Title = 'High contrast'
            end>
        end
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 700
  end
  object BandsEditor: TTMSFNCWidgetBandsEditor
    Left = 130
    Top = 700
  end
end
