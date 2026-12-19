inherited PCTSecureForm1: TPCTSecureForm1
  Left = 1908
  Top = 53
  Caption = 'PCTSecureForm1'
  ClientHeight = 836
  ClientWidth = 766
  ExplicitLeft = 1908
  ExplicitTop = 53
  ExplicitWidth = 776
  ExplicitHeight = 865
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 871
    Width = 766
    Height = 2
    ExplicitTop = 871
    ExplicitWidth = 766
    ExplicitHeight = 2
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 817
    Width = 766
    ExplicitTop = 817
    ExplicitWidth = 766
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 766
    Height = 39
    ButtonHeight = 39
    Caption = 'ToolBar1'
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 766
    Height = 124
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object lblJobName: TLabel
      Left = 38
      Top = 59
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object lblJobNum: TLabel
      Left = 57
      Top = 32
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object lblPart: TLabel
      Left = 149
      Top = 32
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object lblContractor: TLabel
      Left = 33
      Top = 88
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object lblBuyer: TLabel
      Left = 299
      Top = 32
      Width = 28
      Height = 13
      Caption = 'Buyer'
    end
    object lblRegion: TLabel
      Left = 294
      Top = 59
      Width = 33
      Height = 13
      Caption = 'Region'
    end
    object lblLocation: TLabel
      Left = 267
      Top = 86
      Width = 60
      Height = 13
      Caption = 'Job Location'
    end
    object lblStreetNum: TLabel
      Left = 533
      Top = 32
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object lblStreetName: TLabel
      Left = 514
      Top = 59
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object lblLotNum: TLabel
      Left = 548
      Top = 86
      Width = 26
      Height = 13
      Caption = 'Lot #'
    end
    object edJobName: TcxDBTextEdit
      Left = 91
      Top = 56
      TabOrder = 0
      Width = 125
    end
    object edJobNum: TcxDBTextEdit
      Left = 91
      Top = 29
      TabOrder = 1
      Width = 52
    end
    object edPart: TcxDBTextEdit
      Left = 175
      Top = 29
      TabOrder = 2
      Width = 41
    end
    object edContractor: TcxDBTextEdit
      Left = 91
      Top = 83
      TabOrder = 3
      Width = 125
    end
    object edBuyer: TcxDBTextEdit
      Left = 333
      Top = 29
      TabOrder = 4
      Width = 125
    end
    object edRegion: TcxDBTextEdit
      Left = 333
      Top = 56
      TabOrder = 5
      Width = 125
    end
    object edJobLocation: TcxDBTextEdit
      Left = 333
      Top = 83
      TabOrder = 6
      Width = 125
    end
    object edStreetNum: TcxDBTextEdit
      Left = 580
      Top = 29
      TabOrder = 7
      Width = 121
    end
    object edStreetName: TcxDBTextEdit
      Left = 580
      Top = 56
      TabOrder = 8
      Width = 121
    end
    object edLotNum: TcxDBTextEdit
      Left = 580
      Top = 83
      TabOrder = 9
      Width = 121
    end
  end
  object pnlDocumentation: TJvCaptionPanel [4]
    Left = 0
    Top = 753
    Width = 766
    Height = 118
    Align = alTop
    Buttons = []
    Caption = 'Documentation'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
  end
  object pnlAccounting: TJvCaptionPanel [5]
    Left = 0
    Top = 635
    Width = 766
    Height = 118
    Align = alTop
    Buttons = []
    Caption = 'Accounting'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 4
  end
  object pnlWorkOrderHistory: TJvCaptionPanel [6]
    Left = 0
    Top = 263
    Width = 766
    Height = 156
    Align = alTop
    Buttons = []
    Caption = 'Work Order History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 5
    object cxGrid1: TcxGrid
      Left = 381
      Top = 20
      Width = 378
      Height = 129
      Align = alLeft
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = True
        NavigatorButtons.PriorPage.Visible = True
        NavigatorButtons.Prior.Visible = True
        NavigatorButtons.Next.Visible = True
        NavigatorButtons.NextPage.Visible = True
        NavigatorButtons.Last.Visible = True
        NavigatorButtons.Insert.Visible = True
        NavigatorButtons.Append.Visible = False
        NavigatorButtons.Delete.Visible = True
        NavigatorButtons.Edit.Visible = True
        NavigatorButtons.Post.Visible = True
        NavigatorButtons.Cancel.Visible = True
        NavigatorButtons.Refresh.Visible = True
        NavigatorButtons.SaveBookmark.Visible = True
        NavigatorButtons.GotoBookmark.Visible = True
        NavigatorButtons.Filter.Visible = True
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxGrid2: TcxGrid
      Left = 1
      Top = 20
      Width = 380
      Height = 129
      Align = alLeft
      TabOrder = 1
      object cxGridDBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = True
        NavigatorButtons.PriorPage.Visible = True
        NavigatorButtons.Prior.Visible = True
        NavigatorButtons.Next.Visible = True
        NavigatorButtons.NextPage.Visible = True
        NavigatorButtons.Last.Visible = True
        NavigatorButtons.Insert.Visible = True
        NavigatorButtons.Append.Visible = False
        NavigatorButtons.Delete.Visible = True
        NavigatorButtons.Edit.Visible = True
        NavigatorButtons.Post.Visible = True
        NavigatorButtons.Cancel.Visible = True
        NavigatorButtons.Refresh.Visible = True
        NavigatorButtons.SaveBookmark.Visible = True
        NavigatorButtons.GotoBookmark.Visible = True
        NavigatorButtons.Filter.Visible = True
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
  end
  object pnlInstall: TJvCaptionPanel [7]
    Left = 0
    Top = 163
    Width = 766
    Height = 100
    Align = alTop
    Buttons = []
    Caption = 'Install'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 6
    object lblDateShipped: TLabel
      Left = 21
      Top = 33
      Width = 64
      Height = 13
      Caption = 'Date Shipped'
    end
    object lblInstallCrew: TLabel
      Left = 28
      Top = 63
      Width = 57
      Height = 13
      Caption = 'Install Crew'
    end
    object lblDateInstalled: TLabel
      Left = 260
      Top = 33
      Width = 67
      Height = 13
      Caption = 'Date Installed'
    end
    object lbl: TLabel
      Left = 296
      Top = 62
      Width = 10
      Height = 13
      Caption = 'lbl'
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 91
      Top = 60
      TabOrder = 0
      Width = 125
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 333
      Top = 30
      TabOrder = 1
      Width = 125
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 333
      Top = 60
      TabOrder = 2
      Width = 125
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 91
      Top = 30
      TabOrder = 3
      Width = 125
    end
  end
  object Notes: TJvCaptionPanel [8]
    Left = 0
    Top = 419
    Width = 766
    Height = 216
    Align = alTop
    Buttons = []
    Caption = 'Notes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 7
    object Label1: TLabel
      Left = 54
      Top = 33
      Width = 31
      Height = 13
      Caption = 'Label1'
    end
    object Label2: TLabel
      Left = 296
      Top = 33
      Width = 31
      Height = 13
      Caption = 'Label1'
    end
    object Label3: TLabel
      Left = 539
      Top = 33
      Width = 31
      Height = 13
      Caption = 'Label1'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 91
      Top = 29
      TabOrder = 0
      Width = 125
    end
    object cxDBMemo1: TcxDBMemo
      Left = 333
      Top = 30
      TabOrder = 1
      Height = 57
      Width = 125
    end
    object cxDBMemo2: TcxDBMemo
      Left = 576
      Top = 33
      TabOrder = 2
      Height = 54
      Width = 125
    end
    object cxGrid3: TcxGrid
      Left = 1
      Top = 93
      Width = 758
      Height = 116
      Align = alCustom
      TabOrder = 3
      object cxGridDBTableView2: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = True
        NavigatorButtons.PriorPage.Visible = True
        NavigatorButtons.Prior.Visible = True
        NavigatorButtons.Next.Visible = True
        NavigatorButtons.NextPage.Visible = True
        NavigatorButtons.Last.Visible = True
        NavigatorButtons.Insert.Visible = True
        NavigatorButtons.Append.Visible = False
        NavigatorButtons.Delete.Visible = True
        NavigatorButtons.Edit.Visible = True
        NavigatorButtons.Post.Visible = True
        NavigatorButtons.Cancel.Visible = True
        NavigatorButtons.Refresh.Visible = True
        NavigatorButtons.SaveBookmark.Visible = True
        NavigatorButtons.GotoBookmark.Visible = True
        NavigatorButtons.Filter.Visible = True
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
      end
      object cxGridLevel2: TcxGridLevel
        GridView = cxGridDBTableView2
      end
    end
  end
end
