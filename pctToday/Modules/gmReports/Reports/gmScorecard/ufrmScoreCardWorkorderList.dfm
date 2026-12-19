object frmScoreCardWorkorderList: TfrmScoreCardWorkorderList
  Left = 2077
  Top = 20
  ClientHeight = 979
  ClientWidth = 1110
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1110
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmScorecard.imgLstButtonGlyphs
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
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 10
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 18
      Style = tbsSeparator
    end
    object brnMTO: TToolButton
      Left = 229
      Top = 0
      Hint = 'Materials Ordered'
      Caption = 'btnMTO'
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      OnClick = brnMTOClick
    end
    object btnDoors: TToolButton
      Left = 270
      Top = 0
      Caption = 'btnDoors'
      ImageIndex = 16
      OnClick = btnDoorsClick
    end
    object ToolButton5: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 19
      Style = tbsSeparator
    end
  end
  object pnlScheduling: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 1110
    Height = 134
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
    TabOrder = 1
    object Label10: TLabel
      Left = 54
      Top = 75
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
    object Label11: TLabel
      Left = 61
      Top = 101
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
    object Label12: TLabel
      Left = 370
      Top = 75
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
    object Label13: TLabel
      Left = 737
      Top = 75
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
    object Label14: TLabel
      Left = 898
      Top = 24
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
    object Label15: TLabel
      Left = 425
      Top = 101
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
    object Label16: TLabel
      Left = 676
      Top = 101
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
    object Label17: TLabel
      Left = 774
      Top = 49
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
    object Label18: TLabel
      Left = 870
      Top = 49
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
    object Label22: TLabel
      Left = 749
      Top = 24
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
    object Label23: TLabel
      Left = 403
      Top = 49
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
    object Label24: TLabel
      Left = 416
      Top = 24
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
    object Label25: TLabel
      Left = 235
      Top = 24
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
    object Label26: TLabel
      Left = 171
      Top = 24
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
    object Label27: TLabel
      Left = 78
      Top = 24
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
    object Label28: TLabel
      Left = 54
      Top = 49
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
    object edPlannedInstallDate: TcxDBDateEdit
      Left = 813
      Top = 72
      DataBinding.DataField = 'planned_install_date'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 0
      Width = 100
    end
    object edDriver: TcxDBTextEdit
      Left = 933
      Top = 21
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      Width = 150
    end
    object edShipped: TcxDBDateEdit
      Left = 469
      Top = 98
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 2
      Width = 100
    end
    object edSiteReady: TcxDBDateEdit
      Left = 112
      Top = 72
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 3
      Width = 100
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 469
      Top = 72
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 4
      Width = 100
    end
    object edCommCabInst: TcxDBDateEdit
      Left = 813
      Top = 98
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 5
      Width = 100
    end
    object edInstallCrew: TcxDBComboBox
      Left = 933
      Top = 46
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 6
      Width = 150
    end
    object edRegion: TcxDBTextEdit
      Left = 813
      Top = 46
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 7
      Width = 46
    end
    object edMfgStart: TcxDBDateEdit
      Left = 112
      Top = 98
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dmScorecard.dsInstall
      Enabled = False
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clWindowText
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 8
      Width = 100
    end
    object edJobName: TcxDBTextEdit
      Left = 469
      Top = 21
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 214
    end
    object edJobLocation: TcxDBTextEdit
      Left = 469
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 214
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 813
      Top = 21
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 46
    end
    object edContractor: TcxDBTextEdit
      Left = 112
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 211
    end
    object edJobnum: TcxDBTextEdit
      Left = 112
      Top = 21
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      Left = 195
      Top = 21
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 36
    end
    object edSalesRep: TcxDBTextEdit
      Left = 293
      Top = 21
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmScorecard.dsInstall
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 30
    end
  end
  object pnlWorkorders: TJvCaptionPanel
    Left = 0
    Top = 370
    Width = 1110
    Height = 244
    Align = alTop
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
    object grdWorkorders: TcxGrid
      Left = 1
      Top = 24
      Width = 1102
      Height = 213
      Align = alClient
      TabOrder = 0
      object tvWorkorders: TcxGridDBTableView
        OnDblClick = tvWorkordersDblClick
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
        OnEditing = tvWorkordersEditing
        DataController.DataSource = dmScorecard.dsWorkorders2
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvWorkordersWONum
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWorkordersWONum
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object tvWorkordersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvWorkordersWONum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'WONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkordersType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvWorkordersWO_Commit_Delivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'WO_Commit_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersWO_Commit_Install: TcxGridDBColumn
          Caption = 'Committed Install'
          DataBinding.FieldName = 'WO_Commit_Install'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersMissing_Items: TcxGridDBColumn
          Caption = '# of Items'
          DataBinding.FieldName = 'Missing_Items'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkordersMissing_Comments: TcxGridDBColumn
          Caption = 'Missing Items Descriptions'
          DataBinding.FieldName = 'Missing_Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 289
        end
        object tvWorkordersReceived: TcxGridDBColumn
          DataBinding.FieldName = 'Received'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersEngineered: TcxGridDBColumn
          DataBinding.FieldName = 'Engineered'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersManufactured: TcxGridDBColumn
          DataBinding.FieldName = 'Manufactured'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersFinished: TcxGridDBColumn
          DataBinding.FieldName = 'Finished'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersCompleted: TcxGridDBColumn
          DataBinding.FieldName = 'Completed'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersCrew_Delivery: TcxGridDBColumn
          Caption = 'Delivery Crew'
          DataBinding.FieldName = 'Crew_Delivery'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWorkordersCrew_Install: TcxGridDBColumn
          Caption = 'Install Crew'
          DataBinding.FieldName = 'Crew_Install'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersCrew_Tech: TcxGridDBColumn
          Caption = 'CS Tech'
          DataBinding.FieldName = 'Crew_Tech'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersWO_Delivery_Complete: TcxGridDBColumn
          Caption = 'Delivered'
          DataBinding.FieldName = 'WO_Delivery_Complete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersWO_Install_Complete: TcxGridDBColumn
          Caption = 'Installed'
          DataBinding.FieldName = 'WO_Install_Complete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersWO_LoggedInBy: TcxGridDBColumn
          Caption = 'WO Logged In By'
          DataBinding.FieldName = 'WO_LoggedInBy'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWorkordersWO_LoggedInDate: TcxGridDBColumn
          Caption = 'WO Logged In Date'
          DataBinding.FieldName = 'WO_LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvWorkorders: TcxGridLevel
        GridView = tvWorkorders
      end
    end
  end
  object pnlReWork: TJvCaptionPanel
    Left = 0
    Top = 614
    Width = 1110
    Height = 365
    Align = alClient
    Buttons = []
    Caption = 'Rework'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdRework: TcxGrid
      Left = 1
      Top = 73
      Width = 1102
      Height = 285
      Align = alClient
      TabOrder = 0
      object tvRework: TcxGridDBTableView
        OnDblClick = tvReworkDblClick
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
        OnEditing = tvReworkEditing
        DataController.DataSource = dmScorecard.dsRework
        DataController.KeyFieldNames = 'ErrorID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvReworkErrorID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvReworkErrorID
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object tvReworkErrorID: TcxGridDBColumn
          Caption = 'Error #'
          DataBinding.FieldName = 'ErrorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvReworkWonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'Wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvReworkMainDept: TcxGridDBColumn
          Caption = 'Main Dept'
          DataBinding.FieldName = 'MainDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvReworkSubDept: TcxGridDBColumn
          Caption = 'Sub Dept'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvReworkMainItem: TcxGridDBColumn
          Caption = 'Main Item'
          DataBinding.FieldName = 'MainItem'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvReworkMainError: TcxGridDBColumn
          Caption = 'Main Error'
          DataBinding.FieldName = 'MainError'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvReworkErrorCost: TcxGridDBColumn
          Caption = 'Error Cost'
          DataBinding.FieldName = 'ErrorCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvReworkErrorComments: TcxGridDBColumn
          Caption = 'Error Comments'
          DataBinding.FieldName = 'ErrorComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvReworkActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvReworkErrorDocLink: TcxGridDBColumn
          Caption = 'Error Docs'
          DataBinding.FieldName = 'ErrorDocLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          OnGetDisplayText = tvReworkErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvReworkLoginDate: TcxGridDBColumn
          Caption = 'Error Logged In'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReworkErrorEntryCompleteDate: TcxGridDBColumn
          Caption = 'Error Entry Complete'
          DataBinding.FieldName = 'ErrorEntryCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReworkReviewCompleteDate: TcxGridDBColumn
          Caption = 'Review Complete'
          DataBinding.FieldName = 'ReviewCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReworkAwarnessCompleteDate: TcxGridDBColumn
          Caption = 'Awareness Complete'
          DataBinding.FieldName = 'AwarnessCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReworkErrorCompleteDate: TcxGridDBColumn
          Caption = 'Error Complete'
          DataBinding.FieldName = 'ErrorCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvReworkLoginBy: TcxGridDBColumn
          Caption = 'Error Logged In By'
          DataBinding.FieldName = 'LoginBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvRework: TcxGridLevel
        GridView = tvRework
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 1102
      Height = 49
      Align = alTop
      TabOrder = 1
      object GroupBox1: TGroupBox
        Left = 6
        Top = 1
        Width = 265
        Height = 40
        Caption = 'Delivery'
        TabOrder = 0
        object cbDelSales: TcxDBCheckBox
          Left = 6
          Top = 16
          Caption = 'Custom Sales'
          DataBinding.DataField = 'Check_Sales'
          DataBinding.DataSource = dmScorecard.dsDelScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 0
          OnClick = cbDelSalesClick
        end
        object cbDelMfg: TcxDBCheckBox
          Left = 100
          Top = 16
          Caption = 'Manuf.'
          DataBinding.DataField = 'Check_Mfg'
          DataBinding.DataSource = dmScorecard.dsDelScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 1
          OnClick = cbDelMfgClick
        end
        object cbDelOS: TcxDBCheckBox
          Left = 162
          Top = 16
          Caption = 'Outside Services'
          DataBinding.DataField = 'Check_OS'
          DataBinding.DataSource = dmScorecard.dsDelScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 2
          OnClick = cbDelOSClick
        end
      end
      object GroupBox2: TGroupBox
        Left = 278
        Top = 1
        Width = 367
        Height = 40
        Caption = 'Install'
        TabOrder = 1
        object cbInstSales: TcxDBCheckBox
          Left = 6
          Top = 16
          Caption = 'Custom Sales'
          DataBinding.DataField = 'Check_Sales'
          DataBinding.DataSource = dmScorecard.dsInstScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 0
          OnClick = cbInstSalesClick
        end
        object cbInstMfg: TcxDBCheckBox
          Left = 103
          Top = 16
          Caption = 'Manufacturing'
          DataBinding.DataField = 'Check_Mfg'
          DataBinding.DataSource = dmScorecard.dsInstScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 1
          OnClick = cbInstMfgClick
        end
        object cbInstOS: TcxDBCheckBox
          Left = 198
          Top = 16
          Caption = 'Outside Services'
          DataBinding.DataField = 'Check_OS'
          DataBinding.DataSource = dmScorecard.dsInstScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 2
          OnClick = cbInstOSClick
        end
        object cbInstVendor: TcxDBCheckBox
          Left = 304
          Top = 16
          Caption = 'Vendor'
          DataBinding.DataField = 'Check_Vendor'
          DataBinding.DataSource = dmScorecard.dsInstScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 3
          OnClick = cbInstVendorClick
        end
      end
      object GroupBox3: TGroupBox
        Left = 652
        Top = 1
        Width = 387
        Height = 40
        Caption = 'Punchlist'
        TabOrder = 2
        object cbPunchSales: TcxDBCheckBox
          Left = 3
          Top = 16
          Caption = 'Custom Sales'
          DataBinding.DataField = 'Check_Sales'
          DataBinding.DataSource = dmScorecard.dsPunchScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 0
          OnClick = cbPunchSalesClick
        end
        object cbPunchMfg: TcxDBCheckBox
          Left = 91
          Top = 16
          Caption = 'Manuf.'
          DataBinding.DataField = 'Check_Mfg'
          DataBinding.DataSource = dmScorecard.dsPunchScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 1
          OnClick = cbPunchMfgClick
        end
        object cbPunchOS: TcxDBCheckBox
          Left = 150
          Top = 16
          Caption = 'Outside Services'
          DataBinding.DataField = 'Check_OS'
          DataBinding.DataSource = dmScorecard.dsPunchScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 2
          OnClick = cbPunchOSClick
        end
        object cbPunchCust: TcxDBCheckBox
          Left = 256
          Top = 16
          Caption = 'Customer'
          DataBinding.DataField = 'Check_Customer'
          DataBinding.DataSource = dmScorecard.dsPunchScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 3
        end
        object cbPunchVendor: TcxDBCheckBox
          Left = 329
          Top = 16
          Caption = 'Vendor'
          DataBinding.DataField = 'Check_Vendor'
          DataBinding.DataSource = dmScorecard.dsPunchScorecard
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 4
          OnClick = cbPunchVendorClick
        end
      end
      object btnErrors: TcxButton
        Left = 1045
        Top = 4
        Width = 41
        Height = 40
        LookAndFeel.Kind = lfUltraFlat
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00212121FF212121FF2121
          21FF212121FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00212121FF212121FF2121
          21FF212121FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF002121
          DEFF2121DEFF212121FF212121FFFF00FF00FF00FF0021219CFF21219CFF3131
          ADFF3131ADFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF002121
          DEFF2121DEFF212121FF212121FFFF00FF00FF00FF0021219CFF21219CFF3131
          ADFF3131ADFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
          FFFF0000FFFF2121DEFF2121DEFF848484FF848484FF0000FFFF0000FFFF4242
          BDFF4242BDFF313131FF313131FF21219CFF21219CFF3131ADFF3131ADFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
          FFFF0000FFFF2121DEFF2121DEFF848484FF848484FF0000FFFF0000FFFF4242
          BDFF4242BDFF313131FF313131FF21219CFF21219CFF3131ADFF3131ADFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF006363DEFF6363DEFF00007BFF00007BFF00007BFF00007BFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          BDFF0000BDFF2121DEFF2121DEFF0000FFFF0000FFFF00007BFF00007BFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF006363DEFF6363DEFF00007BFF00007BFF00007BFF00007BFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          BDFF0000BDFF2121DEFF2121DEFF0000FFFF0000FFFF00007BFF00007BFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00525252FF525252FF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF00007BFF00007BFF5252
          52FF525252FF424242FF424242FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00525252FF525252FF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF00007BFF00007BFF5252
          52FF525252FF424242FF424242FFFF00FF00FF00FF00FF00FF00FF00FF003131
          31FF313131FF424242FF424242FF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF42427BFF42427BFFFF00FF00FF00FF00FF00FF00FF00FF003131
          31FF313131FF424242FF424242FF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF42427BFF42427BFFFF00FF00FF00FF00424242FF424242FF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF007BFFFF007BFFFF007BFFFF007BFFFF0000
          BDFF0000BDFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          BDFF0000BDFFFF00FF00FF00FF00FF00FF00FF00FF00424242FF424242FF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF007BFFFF007BFFFF007BFFFF007BFFFF0000
          BDFF0000BDFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          BDFF0000BDFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
          39FF000039FF2121DEFF2121DEFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          BDFF0000BDFF000039FF000039FFFF00FF00FF00FF00FF00FF00FF00FF000000
          39FF000039FF2121DEFF2121DEFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          BDFF0000BDFF000039FF000039FFFF00FF00FF00FF00FF00FF00FF00FF002121
          5AFF21215AFF2121DEFF2121DEFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF52528CFF52528CFFFF00FF00FF00FF002121
          5AFF21215AFF2121DEFF2121DEFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF52528CFF52528CFF21215AFF21215AFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF2121
          9CFF21219CFF313131FF313131FFFF00FF00FF00FF0021215AFF21215AFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF2121
          9CFF21219CFF313131FF313131FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0052528CFF52528CFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF3131
          EFFF3131EFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0052528CFF52528CFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          7BFF00007BFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF3131
          EFFF3131EFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0021219CFF21219CFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          BDFF0000BDFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF21219CFF21219CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF0021219CFF21219CFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
          BDFF0000BDFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF21219CFF21219CFFFF00FF00FF00FF00FF00FF00FF00FF003131
          31FF313131FF2121DEFF2121DEFF3131ADFF3131ADFF0000BDFF0000BDFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00007BFF00007BFF0000
          7BFF00007BFF21215AFF21215AFFFF00FF00FF00FF00FF00FF00FF00FF003131
          31FF313131FF2121DEFF2121DEFF3131ADFF3131ADFF0000BDFF0000BDFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
          FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00007BFF00007BFF0000
          7BFF00007BFF21215AFF21215AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000007BFF00007BFF0000
          FFFF0000FFFF0000DEFF0000DEFF0000BDFF0000BDFF0000FFFF0000FFFF3131
          EFFF3131EFFF3131EFFF3131EFFF0000FFFF0000FFFFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000007BFF00007BFF0000
          FFFF0000FFFF0000DEFF0000DEFF0000BDFF0000BDFF0000FFFF0000FFFF3131
          EFFF3131EFFF3131EFFF3131EFFF0000FFFF0000FFFFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0021215AFF21215AFF3131
          EFFF3131EFFF000021FF000021FF525252FF525252FF0000FFFF0000FFFF5252
          52FF525252FFFF00FF00FF00FF0021215AFF21215AFF313131FF313131FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0021215AFF21215AFF3131
          EFFF3131EFFF000021FF000021FF525252FF525252FF0000FFFF0000FFFF5252
          52FF525252FFFF00FF00FF00FF0021215AFF21215AFF313131FF313131FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00313131FF313131FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008484BDFF8484BDFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00313131FF313131FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008484BDFF8484BDFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 3
        OnClick = btnErrorsClick
      end
    end
  end
  object pnlScorecard: TPanel
    Left = 0
    Top = 173
    Width = 1110
    Height = 197
    Align = alTop
    TabOrder = 4
    object pnlDelivery: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 368
      Height = 195
      Align = alLeft
      Buttons = []
      Caption = 'Delivery Scorecard'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Verdana'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label5: TLabel
        Left = 33
        Top = 117
        Width = 73
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Reason'
        Transparent = True
      end
      object Label6: TLabel
        Left = 24
        Top = 26
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = '100% Complete?'
        Transparent = True
      end
      object Label7: TLabel
        Left = 19
        Top = 51
        Width = 87
        Height = 13
        Caption = 'Delivery Complete'
        Transparent = True
      end
      object Label2: TLabel
        Left = 47
        Top = 165
        Width = 59
        Height = 13
        Caption = 'Scored Date'
      end
      object Label1: TLabel
        Left = 213
        Top = 165
        Width = 48
        Height = 13
        Caption = 'Scored By'
      end
      object Label35: TLabel
        Left = 19
        Top = 73
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Comments'
        Transparent = True
      end
      object edDelComplete: TcxDBDateEdit
        Left = 112
        Top = 48
        DataBinding.DataField = 'Closed_by_Delivery'
        DataBinding.DataSource = dmScorecard.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 0
        Width = 100
      end
      object edDelScore: TcxDBComboBox
        Left = 112
        Top = 23
        DataBinding.DataField = 'Complete'
        DataBinding.DataSource = dmScorecard.dsDelScorecard
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edDelScorePropertiesCloseUp
        Properties.OnEditValueChanged = edDelScorePropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 1
        Width = 100
      end
      object edDelReason: TcxDBMemo
        Left = 112
        Top = 117
        DataBinding.DataField = 'Missing_Reasons'
        DataBinding.DataSource = dmScorecard.dsDelScorecard
        Enabled = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 2
        Height = 40
        Width = 235
      end
      object btnAddDelivery: TcxButton
        Left = 227
        Top = 23
        Width = 120
        Height = 40
        Caption = 'WO'
        LookAndFeel.Kind = lfStandard
        LookAndFeel.SkinName = 'Caramel'
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FF846352FF84634AFF84634AFF84634AFF84634AFF8463
          4AFF84634AFF84634AFF84634AFF845A4AFF845A4AFF845A4AFF845A4AFF845A
          4AFF845A4AFF845A4AFFBDA59CFF009400FF009400FF009400FF009400FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFE7D6FFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DEC6FFF7DEC6FFF7EFDEFF009400FF31CE5AFF31CE5AFF18B531FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7E7FFFFF7E7FFFFF7E7FFFFF7
          E7FFFFF7E7FFFFF7E7FFFFF7EFFF009400FF52EF94FF4AEF8CFF29C652FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FF009400FF52EF8CFF4AE784FF29C64AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF52EF8CFF4AE784FF29C642FF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFDEBDADFFEFDED6FF0094
          00FF42DE6BFF39D65AFF31D65AFF39D663FF52EF84FF4AE784FF39DE6BFF21C6
          42FF29C64AFF29C64AFF18B531FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFF7EFFFFFF7EFFFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFEFDED6FF0094
          00FF63FFA5FF5AF794FF52EF8CFF52EF8CFF4AEF84FF4AE784FF4AE784FF4AE7
          84FF4AE784FF4AE78CFF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBDB5FFEFDED6FF0094
          00FF6BFFADFF63FF9CFF5AF79CFF52F78CFF52EF84FF4AEF84FF52EF84FF52EF
          8CFF52EF8CFF52EF94FF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF5AF794FF52EF8CFF39D65AFF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFEFDEDEFFEFDE
          D6FFEFDED6FFEFDECEFFEFDECEFF009400FF63FF9CFF5AF78CFF29CE4AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDECEC6FFDECEC6FFDECE
          C6FFDECEC6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF63FF9CFF5AF794FF31CE52FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF6BFFADFF63FFA5FF39D65AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          B5FFDEBDADFFDEBDADFFEFDECEFF009400FF009400FF009400FF009400FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDED6FFEFDECEFFEFDED6FFFFFFF7FFFFFFF7FFFFF7
          EFFFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7EFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFFFF7EFFFFFFFEFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7F7FFFFF7EFFFFFF7EFFFF7E7
          DEFF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFE7CECEFFE7D6CEFFE7CE
          CEFFDECECEFFDECECEFFDECECEFFDECEC6FFDECEC6FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEBDADFFDEBDADFFE7C6B5FFFFF7EFFFFFF7F7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7F7FFF7E7
          D6FF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFFFF7FFFFFFF7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFF7F7EFFFEFD6
          CEFF8C6352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE7DED6FFDECEC6FFE7D6CEFFDECEC6FFD6C6BDFFCEB5ADFFBDA59CFF9473
          63FFAD8C84FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFBDA594FFA58473FFA58C7BFFA5846BFFA57B63FFB58C63FF946B52FFA584
          7BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEB5ADFFC6AD9CFFFFF7E7FFFFE7BDFFFFD69CFFC69C6BFFA58C7BFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEBDB5FFBDA58CFFF7DEBDFFF7CE94FFC69C6BFF9C7B73FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6CEC6FFB58C73FFF7D69CFFCE9C6BFFA58473FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6C6BDFFB5946BFFCEA56BFFA58473FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          FFFFCEBDB5FFA57B5AFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFB5948CFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C73
          5AFF9C735AFF9C6B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B
          5AFFAD9484FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 3
        OnClick = btnAddDeliveryClick
      end
      object edDelLoggedIn: TcxDBDateEdit
        Left = 112
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInDate'
        DataBinding.DataSource = dmScorecard.dsDelScorecard
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 90
      end
      object edDelLoggedBy: TcxDBTextEdit
        Left = 267
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInBy'
        DataBinding.DataSource = dmScorecard.dsDelScorecard
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 80
      end
      object edDelMissingComments: TcxDBMemo
        Left = 112
        Top = 71
        DataBinding.DataField = 'Missing_Comments'
        DataBinding.DataSource = dmScorecard.dsDelScorecard
        Properties.ReadOnly = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        Style.Color = clWindow
        Style.TextColor = clWindowText
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 6
        Height = 40
        Width = 235
      end
    end
    object pnlInstall: TJvCaptionPanel
      Left = 369
      Top = 1
      Width = 371
      Height = 195
      Align = alLeft
      Buttons = []
      Caption = 'Install Scorecard'
      CaptionColor = clInactiveCaption
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Verdana'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      PopupMenu = pmEmailInstalled
      Resizable = False
      TabOrder = 1
      object Label3: TLabel
        Left = 33
        Top = 117
        Width = 73
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Reason'
        Transparent = True
      end
      object Label4: TLabel
        Left = 24
        Top = 26
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = '100% Complete?'
        Transparent = True
      end
      object Label8: TLabel
        Left = 26
        Top = 51
        Width = 80
        Height = 13
        Caption = 'Install Scordcard'
        Transparent = True
      end
      object Label9: TLabel
        Left = 47
        Top = 165
        Width = 59
        Height = 13
        Caption = 'Scored Date'
      end
      object Label29: TLabel
        Left = 213
        Top = 165
        Width = 48
        Height = 13
        Caption = 'Scored By'
      end
      object Label36: TLabel
        Left = 19
        Top = 73
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Comments'
        Transparent = True
      end
      object edInstallScorecardDate: TcxDBDateEdit
        Left = 112
        Top = 48
        DataBinding.DataField = 'InstallScorecardDate'
        DataBinding.DataSource = dmScorecard.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 0
        Width = 100
      end
      object edInstSCore: TcxDBComboBox
        Left = 112
        Top = 23
        DataBinding.DataField = 'Complete'
        DataBinding.DataSource = dmScorecard.dsInstScorecard
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edInstSCorePropertiesCloseUp
        Properties.OnEditValueChanged = edInstSCorePropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 1
        Width = 100
      end
      object edInstReason: TcxDBMemo
        Left = 112
        Top = 117
        DataBinding.DataField = 'Missing_Reasons'
        DataBinding.DataSource = dmScorecard.dsInstScorecard
        Enabled = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 2
        Height = 40
        Width = 235
      end
      object edInstLoggedIn: TcxDBDateEdit
        Left = 112
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInDate'
        DataBinding.DataSource = dmScorecard.dsInstScorecard
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 90
      end
      object edInstLoggedBy: TcxDBTextEdit
        Left = 267
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInBy'
        DataBinding.DataSource = dmScorecard.dsInstScorecard
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 80
      end
      object btnAddInstall: TcxButton
        Left = 227
        Top = 23
        Width = 120
        Height = 40
        Caption = 'WO'
        LookAndFeel.Kind = lfStandard
        LookAndFeel.SkinName = 'Caramel'
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FF846352FF84634AFF84634AFF84634AFF84634AFF8463
          4AFF84634AFF84634AFF84634AFF845A4AFF845A4AFF845A4AFF845A4AFF845A
          4AFF845A4AFF845A4AFFBDA59CFF009400FF009400FF009400FF009400FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFE7D6FFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DEC6FFF7DEC6FFF7EFDEFF009400FF31CE5AFF31CE5AFF18B531FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7E7FFFFF7E7FFFFF7E7FFFFF7
          E7FFFFF7E7FFFFF7E7FFFFF7EFFF009400FF52EF94FF4AEF8CFF29C652FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FF009400FF52EF8CFF4AE784FF29C64AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF52EF8CFF4AE784FF29C642FF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFDEBDADFFEFDED6FF0094
          00FF42DE6BFF39D65AFF31D65AFF39D663FF52EF84FF4AE784FF39DE6BFF21C6
          42FF29C64AFF29C64AFF18B531FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFF7EFFFFFF7EFFFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFEFDED6FF0094
          00FF63FFA5FF5AF794FF52EF8CFF52EF8CFF4AEF84FF4AE784FF4AE784FF4AE7
          84FF4AE784FF4AE78CFF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBDB5FFEFDED6FF0094
          00FF6BFFADFF63FF9CFF5AF79CFF52F78CFF52EF84FF4AEF84FF52EF84FF52EF
          8CFF52EF8CFF52EF94FF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF5AF794FF52EF8CFF39D65AFF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFEFDEDEFFEFDE
          D6FFEFDED6FFEFDECEFFEFDECEFF009400FF63FF9CFF5AF78CFF29CE4AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDECEC6FFDECEC6FFDECE
          C6FFDECEC6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF63FF9CFF5AF794FF31CE52FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF6BFFADFF63FFA5FF39D65AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          B5FFDEBDADFFDEBDADFFEFDECEFF009400FF009400FF009400FF009400FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDED6FFEFDECEFFEFDED6FFFFFFF7FFFFFFF7FFFFF7
          EFFFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7EFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFFFF7EFFFFFFFEFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7F7FFFFF7EFFFFFF7EFFFF7E7
          DEFF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFE7CECEFFE7D6CEFFE7CE
          CEFFDECECEFFDECECEFFDECECEFFDECEC6FFDECEC6FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEBDADFFDEBDADFFE7C6B5FFFFF7EFFFFFF7F7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7F7FFF7E7
          D6FF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFFFF7FFFFFFF7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFF7F7EFFFEFD6
          CEFF8C6352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE7DED6FFDECEC6FFE7D6CEFFDECEC6FFD6C6BDFFCEB5ADFFBDA59CFF9473
          63FFAD8C84FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFBDA594FFA58473FFA58C7BFFA5846BFFA57B63FFB58C63FF946B52FFA584
          7BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEB5ADFFC6AD9CFFFFF7E7FFFFE7BDFFFFD69CFFC69C6BFFA58C7BFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEBDB5FFBDA58CFFF7DEBDFFF7CE94FFC69C6BFF9C7B73FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6CEC6FFB58C73FFF7D69CFFCE9C6BFFA58473FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6C6BDFFB5946BFFCEA56BFFA58473FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          FFFFCEBDB5FFA57B5AFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFB5948CFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C73
          5AFF9C735AFF9C6B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B
          5AFFAD9484FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 5
        OnClick = btnAddInstallClick
      end
      object edInstMissingComments: TcxDBMemo
        Left = 112
        Top = 73
        DataBinding.DataField = 'Missing_Comments'
        DataBinding.DataSource = dmScorecard.dsInstScorecard
        Properties.ReadOnly = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        Style.Color = clWindow
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 6
        Height = 40
        Width = 235
      end
    end
    object pnlPunch: TJvCaptionPanel
      Left = 740
      Top = 1
      Width = 369
      Height = 195
      Align = alClient
      Buttons = []
      Caption = 'Punchlist Scorecard'
      CaptionColor = clInactiveCaption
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
      object Label30: TLabel
        Left = 33
        Top = 117
        Width = 73
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Reason'
        Transparent = True
      end
      object Label31: TLabel
        Left = 24
        Top = 26
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = '100% Complete?'
        Transparent = True
      end
      object Label32: TLabel
        Left = 16
        Top = 51
        Width = 90
        Height = 13
        Caption = 'Punchlist Complete'
        Transparent = True
      end
      object Label33: TLabel
        Left = 47
        Top = 165
        Width = 59
        Height = 13
        Caption = 'Scored Date'
      end
      object Label34: TLabel
        Left = 213
        Top = 165
        Width = 48
        Height = 13
        Caption = 'Scored By'
      end
      object Label37: TLabel
        Left = 19
        Top = 73
        Width = 87
        Height = 13
        Alignment = taRightJustify
        Caption = 'Missing Comments'
        Transparent = True
      end
      object edPunchComplete: TcxDBDateEdit
        Left = 112
        Top = 48
        DataBinding.DataField = 'Punch_Inst_CompleteDate'
        DataBinding.DataSource = dmScorecard.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.OnCloseUp = edPunchCompletePropertiesCloseUp
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 0
        Width = 100
      end
      object edPunchScore: TcxDBComboBox
        Left = 112
        Top = 23
        DataBinding.DataField = 'Complete'
        DataBinding.DataSource = dmScorecard.dsPunchScorecard
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edPunchScorePropertiesCloseUp
        Properties.OnEditValueChanged = edPunchScorePropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 1
        Width = 100
      end
      object edPunchReason: TcxDBMemo
        Left = 112
        Top = 117
        DataBinding.DataField = 'Missing_Reasons'
        DataBinding.DataSource = dmScorecard.dsPunchScorecard
        Enabled = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clWindowText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 2
        Height = 40
        Width = 235
      end
      object edPunchLoggedIn: TcxDBDateEdit
        Left = 112
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInDate'
        DataBinding.DataSource = dmScorecard.dsPunchScorecard
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 90
      end
      object edPunchLoggedBy: TcxDBTextEdit
        Left = 267
        Top = 162
        TabStop = False
        DataBinding.DataField = 'Score_LoggedInBy'
        DataBinding.DataSource = dmScorecard.dsPunchScorecard
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 80
      end
      object btnAddPunch: TcxButton
        Left = 227
        Top = 23
        Width = 120
        Height = 40
        Caption = 'WO'
        LookAndFeel.Kind = lfStandard
        LookAndFeel.SkinName = 'Caramel'
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FF846352FF84634AFF84634AFF84634AFF84634AFF8463
          4AFF84634AFF84634AFF84634AFF845A4AFF845A4AFF845A4AFF845A4AFF845A
          4AFF845A4AFF845A4AFFBDA59CFF009400FF009400FF009400FF009400FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFE7D6FFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DECEFFF7DE
          CEFFF7DEC6FFF7DEC6FFF7EFDEFF009400FF31CE5AFF31CE5AFF18B531FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7E7FFFFF7E7FFFFF7E7FFFFF7
          E7FFFFF7E7FFFFF7E7FFFFF7EFFF009400FF52EF94FF4AEF8CFF29C652FF0094
          00FFB5A59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7
          EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFF7EFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FF009400FF52EF8CFF4AE784FF29C64AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00846352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFDEC6B5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF52EF8CFF4AE784FF29C642FF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFF7FFFFF7EFFFFFF7EFFFDEC6B5FFDEC6B5FFDEC6
          B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFDEBDADFFEFDED6FF0094
          00FF42DE6BFF39D65AFF31D65AFF39D663FF52EF84FF4AE784FF39DE6BFF21C6
          42FF29C64AFF29C64AFF18B531FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFF7EFFFFFF7EFFFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEC6B5FFDEBDB5FFDEBDB5FFDEBDADFFEFDED6FF0094
          00FF63FFA5FF5AF794FF52EF8CFF52EF8CFF4AEF84FF4AE784FF4AE784FF4AE7
          84FF4AE784FF4AE78CFF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBDB5FFEFDED6FF0094
          00FF6BFFADFF63FF9CFF5AF79CFF52F78CFF52EF84FF4AEF84FF52EF84FF52EF
          8CFF52EF8CFF52EF94FF31CE5AFF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFEFDED6FF0094
          00FF009400FF009400FF009400FF009400FF5AF794FF52EF8CFF39D65AFF0094
          00FF009400FF009400FF009400FF009400FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFEFDEDEFFEFDE
          D6FFEFDED6FFEFDECEFFEFDECEFF009400FF63FF9CFF5AF78CFF29CE4AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDECEC6FFDECEC6FFDECE
          C6FFDECEC6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF63FF9CFF5AF794FF31CE52FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF008C6352FFFFFFFFFFFFFFF7FFFFFFF7FFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDECEFF009400FF6BFFADFF63FFA5FF39D65AFF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEBDB5FFDEBD
          B5FFDEBDADFFDEBDADFFEFDECEFF009400FF009400FF009400FF009400FF0094
          00FFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFEFDED6FFEFDECEFFEFDED6FFFFFFF7FFFFFFF7FFFFF7
          EFFFBDA59CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFDEC6C6FFDEC6C6FFDEC6
          C6FFDEC6BDFFDEC6BDFFDEC6BDFFDEC6BDFFDEC6B5FFDEC6B5FFDEBDB5FFDEBD
          ADFFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7EFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B52FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFFFF7EFFFFFFFEFFFF7E7
          D6FF845A4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          F7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFF7F7FFFFF7EFFFFFF7EFFFF7E7
          DEFF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFE7CECEFFE7D6CEFFE7CE
          CEFFDECECEFFDECECEFFDECECEFFDECEC6FFDECEC6FFDEC6BDFFDEC6BDFFDEC6
          BDFFDEC6B5FFDEC6B5FFDEBDADFFDEBDADFFE7C6B5FFFFF7EFFFFFF7F7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00946B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFF7EFFFFFF7F7FFF7E7
          D6FF84634AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFDECECEFFDECECEFFDECE
          CEFFDECEC6FFDECEC6FFDEC6C6FFDEC6C6FFDEC6BDFFDEC6BDFFDEC6B5FFDEBD
          B5FFDEBDADFFDEBDADFFDEBDA5FFDEBDA5FFDEBDADFFFFFFF7FFFFFFF7FFF7E7
          DEFF846352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFFF7FFFFFFF7FFFFF7EFFFF7F7EFFFEFD6
          CEFF8C6352FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C6B5AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE7DED6FFDECEC6FFE7D6CEFFDECEC6FFD6C6BDFFCEB5ADFFBDA59CFF9473
          63FFAD8C84FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFBDA594FFA58473FFA58C7BFFA5846BFFA57B63FFB58C63FF946B52FFA584
          7BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEB5ADFFC6AD9CFFFFF7E7FFFFE7BDFFFFD69CFFC69C6BFFA58C7BFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCEBDB5FFBDA58CFFF7DEBDFFF7CE94FFC69C6BFF9C7B73FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6CEC6FFB58C73FFF7D69CFFCE9C6BFFA58473FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFD6C6BDFFB5946BFFCEA56BFFA58473FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7FFFFFF
          FFFFCEBDB5FFA57B5AFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFB5948CFFA58473FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C735AFF9C73
          5AFF9C735AFF9C6B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B5AFF946B
          5AFFAD9484FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 5
        OnClick = btnAddPunchClick
      end
      object edPunchMissingComments: TcxDBMemo
        Left = 112
        Top = 73
        DataBinding.DataField = 'Missing_Comments'
        DataBinding.DataSource = dmScorecard.dsPunchScorecard
        Properties.ReadOnly = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edDelReasonPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        Style.Color = clWindow
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnShadow
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 6
        Height = 40
        Width = 235
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 614
    Top = 7
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45622.564281747680000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E310D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E340D0A62726E4D544F0D0A
        5043545072696E74310D0A5043545072696E7450726576696577310D0A504354
        506167655365747570310D0A546F6F6C427574746F6E320D0A}
      AggregatedReportLinks = {}
    end
  end
  object pmEmailInstalled: TPopupMenu
    Left = 584
    Top = 272
    object ViewRecipients1: TMenuItem
      Caption = 'View Recipients'
      OnClick = ViewRecipients1Click
    end
  end
  object qryEmailList: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT JD.ID AS JobID, O.eMail'#13#10'FROM PCJobData JD'#13#10#9'INN' +
      'ER JOIN SalesReps SR ON SR.SalesRep = JD.Sales_Initial'#13#10#9'INNER J' +
      'OIN gasBinder.dbo.Users U ON U.UserID = SR.UserID'#13#10#9'INNER JOIN (' +
      'SELECT * FROM gasBinder.dbo.Users) O ON O.UserInitials = JD.Sale' +
      's_Initial'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3894540000c
      end>
    Left = 616
    Top = 272
  end
  object cmdSendEmail: TADOCommand
    CommandText = 
      'DECLARE'#9'@EMAILTEMPLATEID INT = :EmailTemplateID'#13#10'DECLARE @JOBID ' +
      'INT = :JobID'#13#10'DECLARE @RECIPIENTS VARCHAR(MAX) =  :Recipients --' +
      #39'DavidThomson@precisioncabinets.com'#39#13#10#13#10'DECLARE @HTMLSTART'#9'VARCH' +
      'AR(MAX)'#13#10'DECLARE @HTMLMIDDLE'#9'VARCHAR(MAX)'#13#10'DECLARE @HTMLEND'#9'VARC' +
      'HAR(MAX)'#13#10'DECLARE @HTML'#9#9'VARCHAR(MAX)'#13#10'DECLARE @SUBJECT'#9'VARCHAR(' +
      '150)'#13#10#13#10'DECLARE @DATE VARCHAR(10)'#13#10'DECLARE @JOBNAME VARCHAR(150)' +
      #13#10'DECLARE @JOBLOCATION VARCHAR(150)'#13#10'DECLARE @JOBNUM VARCHAR(10)' +
      #13#10#13#10'SELECT '#13#10#9' @JOBNAME = Job_Name'#13#10#9',@JOBLOCATION = Job_Locatio' +
      'n'#13#10#9',@JOBNUM = JobNum'#13#10#9',@DATE = ISNULL(CONVERT(VARCHAR(10),Clos' +
      'ed_by_CabInstall,101),CONVERT(VARCHAR(10),GETDATE(),101))'#13#10'FROM ' +
      'PCJobData WHERE ID = @JOBID'#13#10#13#10'SELECT @HTMLSTART = '#13#10#9#39'<html><st' +
      'yle type="text/css">'#39'+ '#13#10#9#39'#emailalert {font-family:"Trebuchet M' +
      'S", Arial, Helvetica, sans-serif; width:100%; border-collapse:co' +
      'llapse;}'#39'+ '#13#10#9#39'#emailalert td, #emailalert th {font-size:1em; te' +
      'xt-align:center; border:1px solid #000099; padding:3px 7px 2px 7' +
      'px;}'#39'+ '#13#10#9#39'#emailalert th {font-size:1.1em; padding-top:5px; pad' +
      'ding-bottom:4px; background-color:#0066FF; color:#ffffff;}</styl' +
      'e>'#39'+'#13#10#9#39'<body>'#39#13#10#13#10'SELECT '#13#10#9' @SUBJECT = [Subject]'#13#10#9',@HTMLMIDDL' +
      'E = EmailBody'#13#10'FROM EmailTemplate '#13#10'WHERE EmailTemplateID = @EMA' +
      'ILTEMPLATEID'#13#10#9#9#13#10'IF @SUBJECT IS NOT NULL'#13#10'BEGIN'#13#10#9'SET @SUBJECT ' +
      '= REPLACE(@SUBJECT,'#39'<date>'#39', @DATE)'#13#10#9'SET @HTMLMIDDLE = REPLACE(' +
      '@HTMLMIDDLE,'#39'<JobName>'#39', @JOBNAME)'#13#10#9'SET @HTMLMIDDLE = REPLACE(@' +
      'HTMLMIDDLE,'#39'<JobLocation>'#39', @JOBLOCATION)'#13#10#9'SET @HTMLMIDDLE = RE' +
      'PLACE(@HTMLMIDDLE,'#39'<JobNum>'#39', @JOBNUM)'#13#10#13#10#9'SELECT @HTMLEND = '#39'</' +
      'body></html>'#39#13#10#13#10#9'SELECT @HTML = RTRIM(@HTMLSTART)+RTRIM(@HTMLMI' +
      'DDLE)+RTRIM(@HTMLEND)'#13#10#13#10#9'EXEC msdb.dbo.sp_send_dbmail '#13#10#9#9#9'@pro' +
      'file_name='#39'pctExchange'#39','#13#10#9#9#9'@recipients=@RECIPIENTS,'#13#10#9#9#9'@subje' +
      'ct = @SUBJECT,'#13#10#9#9#9'@body=@HTML,'#13#10#9#9#9'@body_format='#39'HTML'#39#13#10'END'#13#10
    Connection = dmScorecard.dbMPCS
    Parameters = <
      item
        Name = 'EmailTemplateID'
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'Recipients'
        Size = -1
        Value = Null
      end>
    Left = 552
    Top = 272
  end
  object cmdInsertWorkOrder: TADOCommand
    CommandText = 
      'DECLARE @WONUM VARCHAR(50) = :WONum'#13#10'DECLARE @JOBNUM INT = :JobN' +
      'um'#13#10'DECLARE @PART VARCHAR(50) = :Part'#13#10'DECLARE @JOBID INT = :Job' +
      'ID'#13#10'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @CLASS VARCHA' +
      'R(20) = :Class'#13#10'DECLARE @TARGET DATETIME = :Target'#13#10#13#10'INSERT INT' +
      'O WorkOrder '#13#10#9'(wonum,'#13#10#9'jobnum,'#13#10#9'part,'#13#10#9'woJobID, '#13#10#9'cs_logged' +
      'inby,'#13#10#9'cs_loggedindate,'#13#10#9'woCreatedBy,'#13#10#9'wologgedin,'#13#10#9'woclass,' +
      #13#10#9'mfg_CommitDate,'#13#10#9'woTargetedShopComplete)'#13#10'VALUES'#13#10#9'(@WONUM,'#13 +
      #10#9'@JOBNUM,'#13#10#9'@PART,'#13#10#9'@JOBID,'#13#10#9'@USERID,'#13#10#9'GETDATE(),'#13#10#9'@USERID,' +
      #13#10#9'GETDATE(),'#13#10#9'@CLASS,'#13#10#9'@TARGET,'#13#10#9'@TARGET)'#13#10
    Connection = dmScorecard.dbMPCS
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
    Left = 152
    Top = 442
  end
  object cmdUpdateScorecard: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @TYPE VARCHAR(20) = :Type'#13#10 +
      'DECLARE @DESCRIPTION VARCHAR(MAX)'#13#10#13#10'SELECT @DESCRIPTION = '#39#39#13#10'S' +
      'ELECT @DESCRIPTION = '#13#10#9'CASE @DESCRIPTION'#13#10#9#9'WHEN '#39#39' THEN ISNULL' +
      '(wodescription, '#39#39')'#13#10#9'ELSE @DESCRIPTION + '#39', '#39' + ISNULL(wodescri' +
      'ption, '#39#39')'#13#10#9'END'#13#10'FROM WORKORDER'#13#10'WHERE WOJOBID = @JOBID'#13#10'ORDER ' +
      'BY ID'#13#10'   '#13#10'UPDATE Scorecards'#13#10#9'SET Missing_Comments = @DESCRIPT' +
      'ION'#13#10'WHERE KeyID = @JOBID AND Type = @TYPE'
    Connection = dmScorecard.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Type'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 152
    Top = 490
  end
  object cmdJobPunchInst: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PUNCHINSTDATE DATETIME = :' +
      'PunchInstDate'#13#10#13#10'UPDATE PCJobData'#13#10'   SET Punch_Inst_CommitDate ' +
      '= @PUNCHINSTDATE, CabInstall_Complete = '#39'No'#39#13#10'WHERE ID = @JOBID'
    Connection = dmScorecard.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PunchInstDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 152
    Top = 538
  end
  object qryFindError: TADODataSet
    Connection = dmErrors.dbErrors
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ID INT = :ID'#13#10'DECLARE @LOOKFOR VARCHAR(10) = :LookFor'#13#10 +
      #13#10'SELECT DISTINCT '#13#10'ErrorID AS ID,'#13#10#9'CASE '#13#10#9#9'WHEN @LOOKFOR = '#39'E' +
      'rror'#39' THEN ErrorID'#13#10#9#9'WHEN @LOOKFOR = '#39'Job'#39' THEN JobNum'#13#10#9#9'WHEN ' +
      '@LOOKFOR = '#39'WO'#39' THEN WONum'#13#10#9' END AS IDAll'#13#10'FROM CompanyErrors'#13#10 +
      'WHERE (ErrorID = @ID AND @LOOKFOR = '#39'Error'#39') OR'#13#10#9'(JobNum = @ID ' +
      'AND @LOOKFOR = '#39'Job'#39') OR'#13#10#9'(WONum = @ID AND @LOOKFOR = '#39'WO'#39')'
    Parameters = <
      item
        Name = 'ID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LookFor'
        DataType = ftString
        Size = 10
        Value = Null
      end>
    Left = 464
    Top = 488
  end
end
