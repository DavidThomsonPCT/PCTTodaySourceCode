object frmWorkorderScorecard: TfrmWorkorderScorecard
  Left = 476
  Top = 211
  Caption = 'Workorder Scorecard'
  ClientHeight = 680
  ClientWidth = 1190
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1190
    Height = 247
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionColor = clHighlight
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 0
    object lblSiteReady: TLabel
      Left = 54
      Top = 86
      Width = 52
      Height = 13
      Caption = 'Site Ready'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblMfgStart: TLabel
      Left = 61
      Top = 116
      Width = 45
      Height = 13
      Caption = 'Mfg Start'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblCommittedDelivery: TLabel
      Left = 399
      Top = 86
      Width = 93
      Height = 13
      Alignment = taRightJustify
      Caption = 'Committed Delivery'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
      WordWrap = True
    end
    object lblPlannedInstall: TLabel
      Left = 824
      Top = 88
      Width = 70
      Height = 13
      Caption = 'Planned Install'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblDriver: TLabel
      Left = 985
      Top = 32
      Width = 29
      Height = 13
      Caption = 'Driver'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblShipped: TLabel
      Left = 454
      Top = 116
      Width = 38
      Height = 13
      Caption = 'Shipped'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblCommittedInstallComp: TLabel
      Left = 763
      Top = 116
      Width = 131
      Height = 13
      Alignment = taRightJustify
      Caption = 'Committed Install Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
      WordWrap = True
    end
    object lblRegion: TLabel
      Left = 861
      Top = 60
      Width = 33
      Height = 13
      Caption = 'Region'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblInstallCrew: TLabel
      Left = 957
      Top = 60
      Width = 57
      Height = 13
      Caption = 'Install Crew'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblLFSizeFinal: TLabel
      Left = 836
      Top = 32
      Width = 58
      Height = 13
      Caption = 'LF Size Final'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblJobLocation: TLabel
      Left = 432
      Top = 60
      Width = 60
      Height = 13
      Caption = 'Job Location'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblJobName: TLabel
      Left = 445
      Top = 30
      Width = 47
      Height = 13
      Caption = 'Job Name'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblSalesRep: TLabel
      Left = 240
      Top = 32
      Width = 47
      Height = 13
      Caption = 'Sales Rep'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblPart: TLabel
      Left = 171
      Top = 32
      Width = 20
      Height = 13
      Caption = 'Part'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblJobNum: TLabel
      Left = 78
      Top = 32
      Width = 28
      Height = 13
      Caption = 'Job #'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object lblContractor: TLabel
      Left = 54
      Top = 60
      Width = 52
      Height = 13
      Caption = 'Contractor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Date: TLabel
      Left = 12
      Top = 144
      Width = 94
      Height = 13
      Alignment = taRightJustify
      Caption = 'Mfg Closed Date'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 236
      Top = 136
      Width = 67
      Height = 26
      Alignment = taRightJustify
      Caption = 'Mfg Closed Logged By'
      Transparent = True
      WordWrap = True
    end
    object Label2: TLabel
      Left = 420
      Top = 136
      Width = 72
      Height = 26
      Alignment = taRightJustify
      Caption = 'Mfg Closed Logged Date'
      Transparent = True
      WordWrap = True
    end
    object edPlannedInstallDate: TcxDBDateEdit
      Left = 900
      Top = 86
      DataBinding.DataField = 'planned_install_date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 0
      Width = 100
    end
    object edDriver: TcxDBTextEdit
      Left = 1020
      Top = 29
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Style.BorderStyle = ebsSingle
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.BorderStyle = ebsSingle
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      StyleReadOnly.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
      Width = 109
    end
    object edShipped: TcxDBDateEdit
      Left = 498
      Top = 113
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 2
      Width = 100
    end
    object edSiteReady: TcxDBDateEdit
      Left = 112
      Top = 83
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 3
      Width = 102
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 498
      Top = 83
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 4
      Width = 100
    end
    object edCommCabInst: TcxDBDateEdit
      Left = 900
      Top = 113
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 5
      Width = 100
    end
    object edInstallCrew: TcxDBComboBox
      Left = 1020
      Top = 57
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 6
      Width = 109
    end
    object edRegion: TcxDBTextEdit
      Left = 900
      Top = 57
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 7
      Width = 46
    end
    object edMfgStart: TcxDBDateEdit
      Left = 112
      Top = 113
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 8
      Width = 102
    end
    object edJobName: TcxDBTextEdit
      Left = 498
      Top = 29
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 214
    end
    object edJobLocation: TcxDBTextEdit
      Left = 498
      Top = 57
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 214
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 900
      Top = 29
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 46
    end
    object edContractor: TcxDBTextEdit
      Left = 112
      Top = 57
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 211
    end
    object edJobnum: TcxDBTextEdit
      Left = 112
      Top = 29
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 54
    end
    object edPart: TcxDBTextEdit
      Left = 197
      Top = 29
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 36
    end
    object edSalesRep: TcxDBTextEdit
      Left = 293
      Top = 29
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 30
    end
    object cxLabel17: TcxLabel
      Left = 23
      Top = 169
      Caption = 'Master Schedule Comments'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Properties.WordWrap = True
      TabOrder = 16
      Transparent = True
      Width = 83
      AnchorX = 106
      AnchorY = 184
    end
    object memComments: TcxDBMemo
      Left = 112
      Top = 169
      DataBinding.DataField = 'MasterSchedule_Comment'
      DataBinding.DataSource = dsJobInfo
      StyleDisabled.TextColor = clBtnText
      TabOrder = 17
      Height = 61
      Width = 488
    end
    object edShopComplete: TcxDBDateEdit
      Left = 112
      Top = 141
      DataBinding.DataField = 'Closed_by_Mfg'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnCloseUp = edShopCompletePropertiesCloseUp
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 18
      Width = 102
    end
    object edShopCompleteBy: TcxDBTextEdit
      Left = 309
      Top = 141
      DataBinding.DataField = 'ClosedByMfg_LogBy'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Style.BorderStyle = ebsSingle
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.BorderStyle = ebsSingle
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      StyleReadOnly.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 19
      Width = 85
    end
    object edShopCompleteDate: TcxDBDateEdit
      Left = 498
      Top = 141
      DataBinding.DataField = 'ClosedByMfg_LogDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 20
      Width = 102
    end
  end
  object pnlWorkOrders: TJvCaptionPanel
    Left = 0
    Top = 288
    Width = 1190
    Height = 392
    Align = alClient
    Buttons = []
    Caption = 'Workorders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdWO: TcxGrid
      Left = 1
      Top = 24
      Width = 1182
      Height = 361
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitLeft = -2
      object tvWO: TcxGridDBTableView
        OnDblClick = tvWODblClick
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        DataController.DataSource = dsWorkOrders
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvWOWoNum
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = tvWOWoNum
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMfgQuantities.styOdder
        object tvWOID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWOWoNum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'WONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWOType: TcxGridDBColumn
          DataBinding.FieldName = 'Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWOTarget_Shop_Complete: TcxGridDBColumn
          Caption = 'Target Shop Complete'
          DataBinding.FieldName = 'woTargetedShopComplete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOWO_Commit_Delivery: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'WO_Commit_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOWO_Commit_Install: TcxGridDBColumn
          Caption = 'Committed Install'
          DataBinding.FieldName = 'WO_Commit_Install'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOMissing_Items: TcxGridDBColumn
          Caption = '# of Items'
          DataBinding.FieldName = 'Missing_Items'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWOMissing_Comments: TcxGridDBColumn
          Caption = 'Missing Items Descriptions'
          DataBinding.FieldName = 'Missing_Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 289
        end
        object tvWOReceived: TcxGridDBColumn
          DataBinding.FieldName = 'Received'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOEngineered: TcxGridDBColumn
          DataBinding.FieldName = 'Engineered'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOManufactured: TcxGridDBColumn
          DataBinding.FieldName = 'Manufactured'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOFinished: TcxGridDBColumn
          DataBinding.FieldName = 'Finished'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOCompleted: TcxGridDBColumn
          DataBinding.FieldName = 'Completed'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOCrew_Delivery: TcxGridDBColumn
          Caption = 'Delivery Crew'
          DataBinding.FieldName = 'Crew_Delivery'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWOCrew_Install: TcxGridDBColumn
          Caption = 'Install Crew'
          DataBinding.FieldName = 'Crew_Install'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOCrew_Tech: TcxGridDBColumn
          Caption = 'CS Tech'
          DataBinding.FieldName = 'Crew_Tech'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOWO_Delivery_Complete: TcxGridDBColumn
          Caption = 'Delivered'
          DataBinding.FieldName = 'WO_Delivery_Complete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOWO_Install_Complete: TcxGridDBColumn
          Caption = 'Installed'
          DataBinding.FieldName = 'WO_Install_Complete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOWO_LoggedInBy: TcxGridDBColumn
          Caption = 'WO Logged In By'
          DataBinding.FieldName = 'WO_LoggedInBy'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOWO_LoggedInDate: TcxGridDBColumn
          Caption = 'WO Logged In Date'
          DataBinding.FieldName = 'WO_LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvWO: TcxGridLevel
        GridView = tvWO
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1190
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 208
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAddWO: TToolButton
        Left = 98
        Top = 0
        Action = acNewWO
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 139
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnGoldenKey: TToolButton
        Left = 147
        Top = 0
        Caption = 'Golden Key'
        Enabled = False
        ImageIndex = 3
        Style = tbsCheck
        OnClick = btnGoldenKeyClick
      end
    end
  end
  object cmdInsertWorkOrder: TADOCommand
    CommandText = 
      'DECLARE @WONUM VARCHAR(50) = :WONum'#13#10'DECLARE @JOBNUM INT = :JobN' +
      'um'#13#10'DECLARE @PART VARCHAR(50) = :Part'#13#10'DECLARE @JOBID INT = :Job' +
      'ID'#13#10'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @CLASS VARCHA' +
      'R(20) = :Class'#13#10'DECLARE @TARGET DATETIME = :Target'#13#10#13#10'INSERT INT' +
      'O WorkOrder '#13#10#9'(wonum,'#13#10#9' jobnum,'#13#10#9' part,'#13#10#9' woJobID, '#13#10#9' cs_lo' +
      'ggedinby,'#13#10#9' cs_loggedindate,'#13#10#9' woCreatedBy,'#13#10#9' wologgedin,'#13#10#9' ' +
      'woclass,'#13#10#9' mfg_CommitDate,'#13#10#9' woTargetedShopComplete)'#13#10'VALUES'#13#10 +
      #9'(@WONUM,'#13#10#9' @JOBNUM,'#13#10#9' @PART,'#13#10#9' @JOBID,'#13#10#9' @USERID,'#13#10#9' GETDAT' +
      'E(),'#13#10#9' @USERID,'#13#10#9' GETDATE(),'#13#10#9'@CLASS,'#13#10#9'@TARGET,'#13#10#9'@TARGET)'#13#10
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'WONum'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'JobNum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Class'
        DataType = ftString
        Size = 20
        Value = Null
      end
      item
        Name = 'Target'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 160
    Top = 402
  end
  object datJobInfo: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT'#13#10#9'JobNum'#13#10#9',Part'#13#10#9',Sales_Initial'#13#10#9',Contractor'#13#10#9',Site_R' +
      'eady_Date'#13#10#9',Mfg_Start'#13#10#9',Closed_by_Mfg'#13#10#9',ClosedByMfg_LogBy'#13#10#9',' +
      'MasterSchedule_Comment'#13#10#9',Job_Name'#13#10#9',Job_Location'#13#10#9',Committed_' +
      'Delivery_Date'#13#10#9',Shipped'#13#10#9',ClosedByMfg_LogDate'#13#10#9',LF_Size_Final' +
      #13#10#9',Region'#13#10#9',planned_install_date'#13#10#9',Committed_CabInstall'#13#10#9',Dr' +
      'iver'#13#10#9',InstallCrew'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4016590000c
      end>
    Left = 320
    Top = 338
  end
  object qryWorkOrders: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT '#13#10#9'ID'#13#10#9',ID AS WONum'#13#10#9',[Typ' +
      'e] '#13#10#9',WO_Commit_Delivery'#13#10#9',WO_Commit_Install'#13#10#9',Missing_Items'#13 +
      #10#9',Missing_Comments'#13#10#9',Received'#13#10#9',Engineered'#13#10#9',Manufactured'#13#10#9 +
      ',Finished'#13#10#9',Completed'#13#10#9',Crew_Delivery'#13#10#9',Crew_Install'#13#10#9',Crew_' +
      'Tech'#13#10#9',WO_Delivery_Complete'#13#10#9',NULL AS woTargetedShopComplete'#13#10 +
      #9',WO_Install_Complete'#13#10#9',WO_LoggedInBy'#13#10#9',WO_LoggedInDate'#13#10#9',Typ' +
      'e AS Class'#13#10'FROM Workorders '#13#10'WHERE JobID = @JOBID'#13#10'UNION ALL'#13#10'S' +
      'ELECT '#13#10#9'WO.ID'#13#10#9',wonum'#13#10#9',woClass'#13#10#9',woCommitDelivery AS WO_Com' +
      'mit_Delivery'#13#10#9',woCommitInstall AS WO_Commit_Install'#13#10#9',Quantity' +
      #13#10#9',COALESCE(wo.wodescription, woComments)'#13#10#9',wo.woReceived'#13#10#9',w' +
      'o.woEngineered'#13#10#9',wo.woManufactured'#13#10#9',wo.woFinished'#13#10#9',wo.mfg_c' +
      'ompletedate'#13#10#9',NULL AS Crew_Delivery'#13#10#9',NULL AS Crew_Install'#13#10#9',' +
      'NULL AS Crew_Tech'#13#10#9',NULL AS WO_Delivery_Complete'#13#10#9',Wo.woTarget' +
      'edShopComplete'#13#10#9',woInstallCompleted'#13#10#9',cs_loggedinby'#13#10#9',cs_logg' +
      'edindate'#13#10#9',woClass'#13#10'FROM Workorder WO'#13#10'WHERE woJobID = @JOBID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 401335
      end>
    Left = 320
    Top = 402
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 408
    Top = 346
  end
  object dsWorkOrders: TDataSource
    DataSet = qryWorkOrders
    Left = 408
    Top = 402
  end
  object alDB: TActionList
    Images = imgList
    OnUpdate = alDBUpdate
    Left = 520
    Top = 344
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNewWO: TAction
      Category = 'DBAction'
      Caption = 'New WO'
      ImageIndex = 2
      OnExecute = acNewWOExecute
    end
  end
  object imgList: TImageList
    Height = 32
    Width = 32
    Left = 588
    Top = 340
    Bitmap = {
      494C010104003000040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000004000000001002000000000000080
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A00BDA59C000094000000940000009400000094000000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF00006B8C00006B9C00006BAD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5310000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000428C000073
      9400009CCE000094CE00006BA500007BBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6520000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000ADFF000073A50000A5
      DE0000BDEF0000B5EF000073A5000073AD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFFFF700FFFF
      F700FFFFF700FFFFF7000094000052EF8C004AE7840029C64A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000073AD00009C
      CE0000BDF70000C6F700009CCE000073A500007BB50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDED600009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000094CE000084BD00007BB5000073A5000063
      9C0000C6F70000C6F70000C6F700007BAD000073A50000009400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDED6000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000094D600008CC60000B5EF000073A500006BA50000AD
      E70000CEFF0000CEFF0000D6FF0000A5D6000073A5000073A5000073AD00007B
      BD00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDED6000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000009CDE000084BD0000CEFF0000CEFF00009CD60000BDEF0000CE
      FF0000CEFF0000CEFF0008D6FF0010D6FF00007BAD000073AD000094C6000073
      A500007BBD000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDED600009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000008CC60000B5E70000CEFF0000CEFF0000CEFF0008CE
      FF0010D6FF0010D6FF0018D6FF0029E7FF0010ADD6000094CE0000A5D600007B
      AD00006BA500006BAD0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDED600009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000009CDE00008CBD0000DEFF0008D6FF0010D6FF0018D6
      FF0021D6FF0029DEFF0031DEFF0042E7FF0018BDE70000A5DE0000BDF70000A5
      DE000073AD00006B9C0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDEDE00EFDED600EFDE
      D600EFDECE00EFDECE000094000063FF9C005AF78C0029CE4A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000008CC60010BDE70021DEFF0029DEFF0029DE
      FF0031DEFF0042E7FF0042DEFF0008ADDE0000ADE70000C6F70010D6FF0052F7
      FF0018A5CE00006BA50000000000000000000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECEC600DECEC600DECE
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE520000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000009CE700008CBD0039E7FF0039E7FF0042E7
      FF0052EFFF0031CEEF0000A5DE0000BDF70000CEFF0031DEFF0084FFFF00B5FF
      FF0052BDD600006BA50000000000000000000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D65A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      000000948C0000B5EF0000C6F700000000000000000000000000000000000000
      000000000000000000000000000000000000008CC60029C6E7005AEFFF005AEF
      FF0010B5E70000B5EF0000C6FF0021DEFF006BF7FF00ADFFFF007BE7EF00007B
      B500007BB500007BA50000000000000000000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500DEBD
      AD00DEBDAD00EFDECE000094000000940000009400000094000000940000BDA5
      9C000000000000000000000000000000000000000000000000000000000000C6
      FF0000ADE70000B5E70000B5E70000A5E70000ADEF0000D6CE00000000000000
      000000000000000000000000000000ADEF00008CBD000094C6004ADEF70000AD
      E70000BDF70008D6FF004AE7FF0094FFFF00A5FFFF0029A5CE00007BBD00008C
      CE00000000000000000000000000000000000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFFF700FFF7EF00BDA5
      9C0000000000000000000000000000000000000000000000000000B5EF0000AD
      DE0000ADE70000B5EF0000D6FF0008E7FF0008B5DE000094D60000B5F7000000
      0000000000000094EF0000A5DE000094C600009CD60000ADE70000BDEF0000CE
      FF0031DEFF007BFFFF00B5FFFF005AC6DE00007BB5000094D600000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000000000000000A5D60008B5
      E70000B5E70000ADDE00009CD60000BDEF0008DEFF0018C6EF00009CCE0000A5
      EF0000ADEF00009CCE000094CE0000ADDE0000B5EF0000C6FF0018D6FF0063EF
      FF00A5FFFF0084EFF7000894C6000084C60000ADF70000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A0000000000000000000000000000000000000000000000000000ADDE0018D6
      FF0008D6FF0010D6FF0000C6F700009CD60000B5EF0008DEFF0010BDE7000094
      CE000094CE0000A5D60000B5E70000C6F70008D6FF004AE7FF0094FFFF00A5FF
      FF0031B5DE00008CCE0000A5E700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A0000000000000000000000000000000000000000000000000000B5E70021DE
      FF0039E7FF0063EFFF005AEFFF0021D6FF00009CD60000BDF70000DEFF0000AD
      DE0000ADE70000BDF70000CEFF0031DEFF007BF7FF00B5FFFF0063D6EF000094
      C60000A5E7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6CE00E7CECE00DECE
      CE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEBDAD00DEBDAD00E7C6B500FFF7EF00FFF7F700F7E7DE008463
      520000000000000000000000000000000000000000000000000008B5E70029DE
      FF0029DEFF0042E7FF0042E7FF0052FFFF0021D6FF00009CD60000C6F70000B5
      E70000C6FF0018D6FF0063EFFF00A5FFFF0094FFFF0010ADD600009CDE0000B5
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7F700F7E7D6008463
      4A0000000000000000000000000000000000000000000000000000B5E70039E7
      FF0029DEFF0018C6EF0000529400000000004AFFFF0010B5E70000BDF70008D6
      FF004AE7FF0094FFFF00ADFFFF0039CEE70000A5CE0000B5EF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFFFF700FFFFF700F7E7DE008463
      520000000000000000000000000000000000000000000000000000ADE70039E7
      FF0031DEFF0021B5DE0010ADDE000000000042F7FF0031EFFF0031DEFF0084FF
      FF00B5FFFF006BE7F70000A5DE0000B5DE000000FF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000000000000000B5E70031DE
      FF0039DEFF0021B5DE0029E7FF00000000000000000039FFFF0021CEF70039C6
      EF0029DEFF0000A5DE0000ADEF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      840000000000000000000000000000000000000000000000000000BDFF0018CE
      FF004AE7FF0029B5DE0039DEFF00000000000000000000F7FF0031EFFF0010AD
      DE0021DEFF0010C6F70000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      00000000000000000000000000000000000000000000000000000000000000CE
      FF005AEFFF0031BDDE0031BDE70052FFFF00000000000000000031FFFF0029CE
      F70021CEF70021D6FF0000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C6000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      00000000000000000000000000000000000000000000000000000000000000E7
      FF0029DEFF004AD6EF0031BDDE0042D6F7005AFFFF000000000039FFFF0039E7
      FF0029C6EF0031E7FF0000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000D6FF0063EFFF0039BDDE0039BDDE0042D6F70039D6FF0042DEFF0042E7
      FF0031CEEF0042E7FF0000B5E70000A5FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000D6FF0018D6FF0063E7F70042BDDE0039BDDE0031BDDE0042D6F7004AE7
      FF0042DEFF0042E7FF0000BDFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000E7FF0042E7FF006BEFFF004ACEE7004ACEEF005AEFFF0052EF
      FF0052EFFF0042DEFF0000C6FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000E7FF004AEFFF007BFFFF006BF7FF0063EFFF005AEF
      FF005AEFFF0029CEF70000CEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000E7FF0031DEFF0084FFFF0084FFFF0084FF
      FF0063EFFF0000BDEF0000DEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000D6FF0000BDF70021CEF70018CE
      F70000B5EF0000CEFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000400000000100010000000000000400000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFF000000FFFFFE1FFFFE007FFF0FFF9FFF000000FFFFFC0FF
      FFE007FFE03FF07FF000000FFFFF80FFFFE007FFE01FE01FF000000FFFFFC07F
      FFE007FFC007C00FF0000001FFFE003FFFE007FFC0038007F0000001FFFC000F
      FFE007FFC0010007F0000001FFF80007FFE007FFE0000003F0000001FFFC0003
      FFE007FFE0000003F0000001FFFC0003FFE007FFE0000007F000000FFFFE0003
      C0000003E000000FF000000FFFFE0003C0000003F800003FF000000FF1FF0003
      C0000003FC00007FF000000FE03E000FC0000003FF0000FFF000000FC018003F
      C0000003FF8001FFF000000FC000007FC0000003FFC001FFF000000FC00001FF
      C0000003FF8000FFF000000FC00007FFC0000003FF80007FF000000FC0000FFF
      C0000003FF00003FF000000FC1003FFFC0000003FF00003FF000000FC1007FFF
      FFE007FFFE00001FF000000FC181FFFFFFE007FFFE00800FF000000FC181FFFF
      FFE007FFFE00C00FF000001FE0C1FFFFFFE007FFFC01E007F000003FE041FFFF
      FFE007FFFC03F003F000007FF000FFFFFFE007FFFC03F803F00000FFF001FFFF
      FFE007FFFE07FC03F00001FFF801FFFFFFE007FFFF07FE0FF00003FFFC01FFFF
      FFE007FFFFEFFF3FF00007FFFE01FFFFFFFFFFFFFFFFFFFFF0000FFFFF03FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object qryAllowWoSc: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID, ISNULL(AllowWoSc,0) AS AllowWoSc '#13#10'FROM gasBinder' +
      '.dbo.Users '#13#10'WHERE UserID = :UserID'#13#10
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 552
    Top = 492
  end
  object updAllTasksToComplete: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(20) = :User' +
      'ID'#13#10#13#10'UPDATE Manuf_Task_Quantities SET '#13#10'    CompletedQty = Tota' +
      'lQty'#13#10'    ,OldValue = TotalQty'#13#10'    ,LastUpdatedBy = @USERID'#13#10'  ' +
      '  ,LastUpdated_Date = GETDATE()'#13#10'    ,OldCompletedQty =  TotalQt' +
      'y'#13#10'    ,TaskCompleteDate = GETDATE()'#13#10'    ,PercentComplete = 1'#13#10 +
      'WHERE JobID = @JOBID '#13#10#9'AND RemainingQty <> 0'
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 320
    Top = 464
  end
end
