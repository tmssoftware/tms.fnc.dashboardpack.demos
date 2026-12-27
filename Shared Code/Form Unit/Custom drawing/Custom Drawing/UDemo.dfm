object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Custom Drawing'
  ClientHeight = 540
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
      Width = 140
      Height = 56
      Caption = 'Custom drawing'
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
  object Side: TPanel
    Align = alRight
    Left = 1010
    Top = 57
    Width = 270
    Height = 563
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object SideLine: TPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 1
      Height = 563
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
    end
    object SidePanel: TPanel
      Align = alClient
      Left = 1
      Top = 0
      Width = 269
      Height = 563
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object StepsLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 18
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 18
        Width = 233
        Height = 20
        Caption = 'Drawing steps'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object FaceCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 10
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 48
        Width = 233
        Height = 24
        TabOrder = 0
        Caption = 'Own face'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = StepChanged
      end
      object RimCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 6
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 78
        Width = 233
        Height = 24
        TabOrder = 1
        Caption = 'Own rim'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = StepChanged
      end
      object NumbersCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 6
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 108
        Width = 233
        Height = 24
        TabOrder = 2
        Caption = 'Own numbers'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = StepChanged
      end
      object NeedleCheck: TCheckBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 6
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 138
        Width = 233
        Height = 24
        TabOrder = 3
        Caption = 'Own needle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Checked = True
        State = cbChecked
        OnClick = StepChanged
      end
      object StepsLine: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 176
        Width = 233
        Height = 1
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 4
      end
      object ValueLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 191
        Width = 233
        Height = 18
        Tag = 1
        Caption = 'Value '#183' 62'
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
        Margins.Top = 2
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 211
        Width = 233
        Height = 28
        TabOrder = 5
        Min = 0
        Max = 100
        Position = 62
        OnChange = ValueBarChange
      end
      object ValueLine: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 253
        Width = 233
        Height = 1
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 6
      end
      object CodeBox: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 18
        Margins.Top = 14
        Margins.Right = 18
        Margins.Bottom = 0
        Left = 18
        Top = 268
        Width = 233
        Height = 120
        Tag = 5
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 7
        object CodeLabel: TLabel
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 8
          Margins.Right = 12
          Margins.Bottom = 8
          Left = 12
          Top = 8
          Width = 208
          Height = 104
          Caption = 'OnBeforeDraw sets ADefaultDraw to False and draws the face, the rim, the numbers and the needle. Without a step the gauge draws itself.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlTop
          WordWrap = True
        end
      end
    end
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 57
    Width = 1010
    Height = 480
    BorderStyle = bsNone
    TabOrder = 3
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1010
      Height = 480
      TabOrder = 0
      Tiles = <
        item
          Control = PlainGauge
          ColSpan = 1
          RowSpan = 1
          Title = 'As it comes'
        end
        item
          Control = OwnGauge
          Column = 1
          ColSpan = 1
          RowSpan = 1
          Title = 'Drawn by the demo'
        end>
      Columns = 2
      RowHeight = 440
      Margin = 20
      Breakpoints = <
        item
          MaxWidth = 620
          Columns = 1
        end>
      object PlainGauge: TTMSFNCWidgetGauge
        Left = 40
        Top = 80
        Width = 430
        Height = 380
        TabOrder = 0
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
      end
      object OwnGauge: TTMSFNCWidgetGauge
        Left = 530
        Top = 80
        Width = 430
        Height = 380
        TabOrder = 1
        Value = 62.000000000000000000
        OnBeforeDraw = OwnGaugeBeforeDraw
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 40
    Top = 480
  end
end
