object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Dashboard Pack - Progress'
  ClientHeight = 698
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
      Width = 110
      Height = 56
      Caption = 'Release 2.4.1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object StartedLabel: TLabel
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 150
      Top = 0
      Width = 280
      Height = 56
      Caption = 'Pipeline started 10:12 by the nightly schedule'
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
      Width = 358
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
      object PauseButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Left = 136
        Top = 12
        Width = 90
        Height = 32
        Caption = 'Pause'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = PauseButtonClick
      end
      object RunButton: TButton
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 12
        Left = 234
        Top = 12
        Width = 100
        Height = 32
        Caption = 'Run again'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = RunButtonClick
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
  object StepBar: TPanel
    Align = alTop
    Left = 0
    Top = 57
    Width = 1280
    Height = 64
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object Step1Badge: TPanel
      Left = 24
      Top = 20
      Width = 24
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object Step1Mark: TLabel
        Align = alClient
        Left = 0
        Top = 0
        Width = 24
        Height = 24
        AutoSize = False
        Caption = '1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Alignment = taCenter
      end
    end
    object Step1Name: TLabel
      Left = 56
      Top = 20
      Width = 84
      Height = 24
      AutoSize = False
      Caption = 'Checkout'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object Step1Line: TPanel
      Left = 148
      Top = 31
      Width = 108
      Height = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 5
    end
    object Step2Badge: TPanel
      Left = 272
      Top = 20
      Width = 24
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object Step2Mark: TLabel
        Align = alClient
        Left = 0
        Top = 0
        Width = 24
        Height = 24
        AutoSize = False
        Caption = '2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Alignment = taCenter
      end
    end
    object Step2Name: TLabel
      Left = 304
      Top = 20
      Width = 84
      Height = 24
      AutoSize = False
      Caption = 'Build'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object Step2Line: TPanel
      Left = 396
      Top = 31
      Width = 108
      Height = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 6
    end
    object Step3Badge: TPanel
      Left = 520
      Top = 20
      Width = 24
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 2
      object Step3Mark: TLabel
        Align = alClient
        Left = 0
        Top = 0
        Width = 24
        Height = 24
        AutoSize = False
        Caption = '3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Alignment = taCenter
      end
    end
    object Step3Name: TLabel
      Left = 552
      Top = 20
      Width = 84
      Height = 24
      AutoSize = False
      Caption = 'Tests'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object Step3Line: TPanel
      Left = 644
      Top = 31
      Width = 108
      Height = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 7
    end
    object Step4Badge: TPanel
      Left = 768
      Top = 20
      Width = 24
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 3
      object Step4Mark: TLabel
        Align = alClient
        Left = 0
        Top = 0
        Width = 24
        Height = 24
        AutoSize = False
        Caption = '4'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Alignment = taCenter
      end
    end
    object Step4Name: TLabel
      Left = 800
      Top = 20
      Width = 84
      Height = 24
      AutoSize = False
      Caption = 'Package'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object Step4Line: TPanel
      Left = 892
      Top = 31
      Width = 108
      Height = 2
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 8
    end
    object Step5Badge: TPanel
      Left = 1016
      Top = 20
      Width = 24
      Height = 24
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 4
      object Step5Mark: TLabel
        Align = alClient
        Left = 0
        Top = 0
        Width = 24
        Height = 24
        AutoSize = False
        Caption = '5'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Alignment = taCenter
      end
    end
    object Step5Name: TLabel
      Left = 1048
      Top = 20
      Width = 84
      Height = 24
      AutoSize = False
      Caption = 'Deploy'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
  end
  object StepBarLine: TPanel
    Align = alTop
    Left = 0
    Top = 121
    Width = 1280
    Height = 1
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 3
  end
  object BoardScroll: TScrollBox
    Align = alClient
    Left = 0
    Top = 122
    Width = 1280
    Height = 576
    BorderStyle = bsNone
    Color = clWindow
    TabOrder = 4
    object Board: TTMSFNCDashboardBoard
      Align = alTop
      Left = 0
      Top = 0
      Width = 1280
      Height = 576
      Tiles = <
        item
          Control = OverallPanel
          ColSpan = 2
          Title = 'Overall'
        end
        item
          Control = StagesPanel
          Row = 2
          ColSpan = 2
          Title = 'Stages'
        end
        item
          Control = UploadProgress
          Column = 2
          ColSpan = 1
          Title = 'Upload artifacts'
        end
        item
          Control = DeployProgress
          Column = 3
          ColSpan = 1
          Title = 'Deploy window'
        end
        item
          Control = AgentMarquee
          Column = 2
          Row = 2
          ColSpan = 1
          Title = 'Waiting for a test agent'
        end
        item
          Control = IndexMarquee
          Column = 3
          Row = 2
          ColSpan = 1
          Title = 'Indexing symbols'
        end>
      Columns = 4
      RowHeight = 120
      OnAfterDrawTile = BoardAfterDrawTile
      TabOrder = 0
      Breakpoints = <
        item
          Columns = 1
        end
        item
          MaxWidth = 1000
          Columns = 2
        end>
      object OverallPanel: TPanel
        Left = 36
        Top = 72
        Width = 584
        Height = 196
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object StagesProgress: TTMSFNCWidgetMultiProgress
          Align = alLeft
          Left = 0
          Top = 0
          Width = 240
          Height = 196
          TabOrder = 0
          Border.Kind = gskNone
          Legend.Position = lpOnCircle
          CircleOptions.Thickness = 10
          CircleOptions.Gap = 4
          CircleItems = <
            item
              Caption = 'Checkout'
            end
            item
              Caption = 'Build'
            end
            item
              Caption = 'Tests'
            end
            item
              Caption = 'Package'
            end
            item
              Caption = 'Deploy'
            end>
        end
        object OverallValueLabel: TLabel
          Left = 264
          Top = 48
          Width = 280
          Height = 44
          AutoSize = False
          Caption = '0 %'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -28
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
        end
        object OverallNoteLabel: TLabel
          Left = 264
          Top = 96
          Width = 280
          Height = 20
          AutoSize = False
          Caption = 'Multi progress: one ring per stage'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
        end
      end
      object StagesPanel: TPanel
        Left = 36
        Top = 344
        Width = 584
        Height = 196
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 3
        object Stage1Row: TPanel
          Align = alTop
          Left = 0
          Top = 0
          Width = 584
          Height = 40
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 0
          object Stage1Rule: TPanel
            Align = alBottom
            Left = 0
            Top = 39
            Width = 584
            Height = 1
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 2
          end
          object Stage1Dot: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 0
            Top = 16
            Width = 8
            Height = 7
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
          end
          object Stage1Name: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 20
            Top = 0
            Width = 120
            Height = 39
            AutoSize = False
            Caption = 'Checkout'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Stage1State: TLabel
            Align = alRight
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 484
            Top = 0
            Width = 100
            Height = 39
            AutoSize = False
            Caption = 'Waiting'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Stage1Track: TPanel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 17
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 152
            Top = 17
            Width = 320
            Height = 6
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 1
            object Stage1Fill: TPanel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 0
              Height = 6
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
            end
          end
        end
        object Stage2Row: TPanel
          Align = alTop
          Left = 0
          Top = 40
          Width = 584
          Height = 40
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 1
          object Stage2Rule: TPanel
            Align = alBottom
            Left = 0
            Top = 39
            Width = 584
            Height = 1
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 2
          end
          object Stage2Dot: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 0
            Top = 16
            Width = 8
            Height = 7
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
          end
          object Stage2Name: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 20
            Top = 0
            Width = 120
            Height = 39
            AutoSize = False
            Caption = 'Build'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Stage2State: TLabel
            Align = alRight
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 484
            Top = 0
            Width = 100
            Height = 39
            AutoSize = False
            Caption = 'Waiting'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Stage2Track: TPanel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 17
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 152
            Top = 17
            Width = 320
            Height = 6
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 1
            object Stage2Fill: TPanel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 0
              Height = 6
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
            end
          end
        end
        object Stage3Row: TPanel
          Align = alTop
          Left = 0
          Top = 80
          Width = 584
          Height = 40
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 2
          object Stage3Rule: TPanel
            Align = alBottom
            Left = 0
            Top = 39
            Width = 584
            Height = 1
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 2
          end
          object Stage3Dot: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 0
            Top = 16
            Width = 8
            Height = 7
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
          end
          object Stage3Name: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 20
            Top = 0
            Width = 120
            Height = 39
            AutoSize = False
            Caption = 'Tests'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Stage3State: TLabel
            Align = alRight
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 484
            Top = 0
            Width = 100
            Height = 39
            AutoSize = False
            Caption = 'Waiting'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Stage3Track: TPanel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 17
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 152
            Top = 17
            Width = 320
            Height = 6
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 1
            object Stage3Fill: TPanel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 0
              Height = 6
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
            end
          end
        end
        object Stage4Row: TPanel
          Align = alTop
          Left = 0
          Top = 120
          Width = 584
          Height = 40
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 3
          object Stage4Rule: TPanel
            Align = alBottom
            Left = 0
            Top = 39
            Width = 584
            Height = 1
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 2
          end
          object Stage4Dot: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 0
            Top = 16
            Width = 8
            Height = 7
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
          end
          object Stage4Name: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 20
            Top = 0
            Width = 120
            Height = 39
            AutoSize = False
            Caption = 'Package'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Stage4State: TLabel
            Align = alRight
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 484
            Top = 0
            Width = 100
            Height = 39
            AutoSize = False
            Caption = 'Waiting'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Stage4Track: TPanel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 17
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 152
            Top = 17
            Width = 320
            Height = 6
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 1
            object Stage4Fill: TPanel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 0
              Height = 6
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
            end
          end
        end
        object Stage5Row: TPanel
          Align = alTop
          Left = 0
          Top = 160
          Width = 584
          Height = 40
          BorderStyle = bsNone
          ShowCaption = False
          TabOrder = 4
          object Stage5Dot: TPanel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 0
            Top = 16
            Width = 8
            Height = 7
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 0
          end
          object Stage5Name: TLabel
            Align = alLeft
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 20
            Top = 0
            Width = 120
            Height = 39
            AutoSize = False
            Caption = 'Deploy'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
          end
          object Stage5State: TLabel
            Align = alRight
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Left = 484
            Top = 0
            Width = 100
            Height = 39
            AutoSize = False
            Caption = 'Waiting'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            Alignment = taRightJustify
          end
          object Stage5Track: TPanel
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 12
            Margins.Top = 17
            Margins.Right = 0
            Margins.Bottom = 16
            Left = 152
            Top = 17
            Width = 320
            Height = 6
            BorderStyle = bsNone
            ShowCaption = False
            TabOrder = 1
            object Stage5Fill: TPanel
              Align = alLeft
              Left = 0
              Top = 0
              Width = 0
              Height = 6
              BorderStyle = bsNone
              ShowCaption = False
              TabOrder = 0
            end
          end
        end
      end
      object UploadProgress: TTMSFNCWidgetProgress
        Left = 660
        Top = 72
        Width = 272
        Height = 196
        Hint = 'Progress'
        CircleOptions.Thickness = 14
        CircleOptions.UnfinishedThickness = 14
        ValueIndicator.Kind = piNone
        Tickmarks.Count = 0
        ValueFormat = '%.0f%%'
        CaptionOptions.Text = '0.00 of 1.4 GB'
        ValueAnimation.Active = True
        TabOrder = 1
      end
      object DeployProgress: TTMSFNCWidgetProgress
        Left = 972
        Top = 72
        Width = 272
        Height = 196
        TabOrder = 2
        Hint = 'Progress, time left'
        CircleOptions.Thickness = 10
        CircleOptions.UnfinishedThickness = 10
        ValueIndicator.Kind = piNone
        Tickmarks.Count = 12
        ValueFormat = '%.0f%%'
        CaptionOptions.Text = '45 min left'
        ValueAnimation.Active = True
        Bands.Items = <
          item
            StartValue = 0.000000000000000000
            EndValue = 70.000000000000000000
            Kind = wbkGood
          end
          item
            StartValue = 70.000000000000000000
            EndValue = 90.000000000000000000
            Kind = wbkWarning
          end
          item
            StartValue = 90.000000000000000000
            EndValue = 100.000000000000000000
            Kind = wbkBad
          end>
      end
      object AgentMarquee: TTMSFNCWidgetMarqueeProgress
        Left = 660
        Top = 344
        Width = 272
        Height = 196
        Hint = 'Marquee progress'
        Value = 30.000000000000000000
        MarqueeAnimation.Active = True
        MarqueeAnimation.Step = 4
        CircleOptions.Thickness = 12
        CaptionOptions.Position = cpBottom
        CaptionOptions.Text = '6 jobs queued'
        ValueFormat = ''
        TabOrder = 4
      end
      object IndexMarquee: TTMSFNCWidgetMarqueeContinuousProgress
        Left = 972
        Top = 344
        Width = 272
        Height = 196
        Hint = 'Continuous marquee'
        MarqueeAnimation.Active = True
        MarqueeAnimation.SectionCount = 24
        MarqueeAnimation.SectionGapAngle = 3
        CircleOptions.Thickness = 14
        CenterText = '0.0k'
        CaptionOptions.Position = cpNone
        TabOrder = 5
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 1180
    Top = 620
  end
  object PipelineTimer: TTimer
    Interval = 500
    OnTimer = PipelineTimerTimer
    Left = 1220
    Top = 620
  end
end
