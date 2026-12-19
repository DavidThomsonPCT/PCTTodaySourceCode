object frmProjectDetails: TfrmProjectDetails
  Left = 274
  Top = 0
  Caption = 'Project Details'
  ClientHeight = 935
  ClientWidth = 1567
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
  object splContactsProductLines: TSplitter
    Left = 1564
    Top = 41
    Height = 894
    Align = alRight
    ExplicitLeft = 701
    ExplicitTop = 218
    ExplicitHeight = 730
  end
  object Label26: TLabel
    Left = 111
    Top = 91
    Width = 79
    Height = 13
    Alignment = taRightJustify
    Caption = 'Current Bid Sent'
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1567
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 329
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProdSchedule.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object ToolButton3: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin Mode'
        ImageIndex = 24
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton9: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnSilver: TToolButton
        Left = 141
        Top = 0
        Caption = 'Almost Admin'
        ImageIndex = 39
        Style = tbsCheck
      end
      object ToolButton5: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnContractor: TToolButton
        Left = 188
        Top = 0
        Hint = 'View Contractor'
        Caption = 'View Contractor'
        ImageIndex = 32
        ParentShowHint = False
        ShowHint = True
        OnClick = btnContractorClick
      end
      object ToolButton6: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnArcitect: TToolButton
        Left = 235
        Top = 0
        Hint = 'View Arcitect'
        Caption = 'View Architect'
        ImageIndex = 31
        ParentShowHint = False
        ShowHint = True
        OnClick = btnArcitectClick
      end
      object ToolButton8: TToolButton
        Left = 274
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnDesigner: TToolButton
        Left = 282
        Top = 0
        Hint = 'View Designer'
        Caption = 'View Designer'
        ImageIndex = 33
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDesignerClick
      end
      object ToolButton7: TToolButton
        Left = 321
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 15
        Style = tbsSeparator
      end
    end
    object btnDesignStandards: TcxButton
      Left = 1316
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Design Standards'
      TabOrder = 8
      OnClick = btnDesignStandardsClick
    end
    object btnCloseOut: TcxButton
      Left = 1038
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Close Out'
      TabOrder = 6
      Visible = False
      OnClick = btnCloseOutClick
    end
    object btnJobFolderLink: TcxButton
      Left = 345
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 1
      WordWrap = True
      OnClick = btnJobFolderLinkClick
      OnMouseDown = btnJobFolderLinkMouseDown
    end
    object btnProjectSetup: TcxButton
      Left = 622
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Project Setup'
      TabOrder = 3
      OnClick = btnProjectSetupClick
    end
    object btnProjectSchedule: TcxButton
      Left = 761
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Project Schedule'
      TabOrder = 4
      OnClick = btnProjectScheduleClick
    end
    object btnProjectPCOs: TcxButton
      Left = 900
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Project PCOs'
      TabOrder = 5
      OnClick = btnProjectPCOsClick
    end
    object btnConstructionDocs: TcxButton
      Left = 483
      Top = 9
      Width = 115
      Height = 25
      Hint = 'Right Click to Edit'
      Caption = 'Construction Docs'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnConstructionDocsClick
      OnMouseDown = btnConstructionDocsMouseDown
    end
    object btnProjectContacts: TcxButton
      Left = 1455
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Project Contacts'
      TabOrder = 9
      OnClick = btnProjectContactsClick
    end
    object btnOverview: TcxButton
      Left = 1177
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Project Overview'
      TabOrder = 7
      OnClick = btnOverviewClick
    end
  end
  object pnlLeft: TPanel
    Left = 0
    Top = 41
    Width = 1137
    Height = 894
    Align = alLeft
    TabOrder = 1
    object pnlJobInfoProduction: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1135
      Height = 176
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Job information'
      CaptionColor = 10213059
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label385: TLabel
        Left = 325
        Top = 116
        Width = 43
        Height = 13
        Caption = 'Architect'
      end
      object Label386: TLabel
        Left = 326
        Top = 147
        Width = 42
        Height = 13
        Caption = 'Designer'
      end
      object cxLabel3: TcxLabel
        Left = 57
        Top = 22
        Caption = 'Job #'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        Transparent = True
        AnchorX = 89
      end
      object edJobnum: TcxDBTextEdit
        Left = 95
        Top = 21
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 75
      end
      object cxLabel4: TcxLabel
        Left = 209
        Top = 22
        Caption = 'Part'
        TabOrder = 2
        Transparent = True
      end
      object edPart: TcxDBTextEdit
        Left = 239
        Top = 21
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 46
      end
      object cxLabel11: TcxLabel
        Left = 33
        Top = 46
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        Transparent = True
        AnchorX = 89
      end
      object edtContractor: TcxDBTextEdit
        Left = 95
        Top = 45
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 190
      end
      object cxLabel12: TcxLabel
        Left = 38
        Top = 71
        Caption = 'Job Name'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        Transparent = True
        AnchorX = 89
      end
      object edJobName: TcxDBTextEdit
        Left = 95
        Top = 69
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 190
      end
      object cxLabel13: TcxLabel
        Left = 25
        Top = 96
        Caption = 'Job Location'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        Transparent = True
        AnchorX = 89
      end
      object edJobLocation: TcxDBTextEdit
        Left = 95
        Top = 95
        TabStop = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clWindow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 190
      end
      object cxLabel40: TcxLabel
        Left = 21
        Top = 119
        Caption = 'Project Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 10
        Transparent = True
      end
      object cbProjectID: TcxDBLookupComboBox
        Left = 95
        Top = 119
        DataBinding.DataField = 'ProjectID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjectList
        TabOrder = 11
        Width = 190
      end
      object cxLabel15: TcxLabel
        Left = 316
        Top = 22
        Caption = '# of Units'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 14
        Transparent = True
      end
      object edNumUnits: TcxDBTextEdit
        Left = 374
        Top = 21
        DataBinding.DataField = 'Number_Of_Units'
        DataBinding.DataSource = dsProductionProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 100
      end
      object cxLabel16: TcxLabel
        Left = 315
        Top = 52
        Caption = '# of Plans'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 16
        Transparent = True
      end
      object edNumPlans: TcxDBTextEdit
        Left = 374
        Top = 51
        DataBinding.DataField = 'NumOfPlans'
        DataBinding.DataSource = dsProductionProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 100
      end
      object cxLabel17: TcxLabel
        Left = 307
        Top = 82
        Caption = '# of Models'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 18
        Transparent = True
      end
      object edNumModels: TcxDBTextEdit
        Left = 374
        Top = 82
        DataBinding.DataField = 'NumOfModels'
        DataBinding.DataSource = dsProductionProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 19
        Width = 100
      end
      object cxLabel18: TcxLabel
        Left = 540
        Top = 22
        Caption = 'Home Sq. Ft. Range'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 20
        Transparent = True
      end
      object cxLabel19: TcxLabel
        Left = 530
        Top = 52
        Caption = 'Est. Sales Price Range'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 28
        Transparent = True
      end
      object cxLabel20: TcxLabel
        Left = 552
        Top = 83
        Caption = 'Model Home Start'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 29
        Transparent = True
        AnchorX = 641
      end
      object dbModelHome: TcxDBDateEdit
        Left = 647
        Top = 82
        DataBinding.DataField = 'ModelHomeStart'
        DataBinding.DataSource = dsProductionProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        StyleDisabled.TextColor = clWindowText
        TabOrder = 25
        Width = 100
      end
      object cxLabel21: TcxLabel
        Left = 546
        Top = 114
        Caption = 'Project Sales Initial'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 30
        Transparent = True
        AnchorX = 641
      end
      object cbProdSalesInitial: TcxDBComboBox
        Left = 647
        Top = 113
        DataBinding.DataField = 'ProposalSalesInitial'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'JB'
          'PT')
        TabOrder = 26
        Width = 100
      end
      object cxLabel30: TcxLabel
        Left = 564
        Top = 147
        Caption = 'Bid && Merch PM'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 31
        Transparent = True
        AnchorX = 641
      end
      object cbBidMerchPM: TcxDBLookupComboBox
        Left = 647
        Top = 144
        DataBinding.DataField = 'BidMerchPM'
        DataBinding.DataSource = dsProjectData
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBidandMerch
        Properties.OnCloseUp = cbBidMerchPMPropertiesCloseUp
        Properties.OnInitPopup = cbBidMerchPMPropertiesInitPopup
        TabOrder = 27
        OnEnter = cbBidMerchPMPropertiesCloseUp
        Width = 100
      end
      object cbArchitectID: TcxDBLookupComboBox
        Left = 374
        Top = 113
        DataBinding.DataField = 'ArchitectID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsArchitects
        TabOrder = 21
        Width = 145
      end
      object cbDesignerID: TcxDBLookupComboBox
        Left = 374
        Top = 144
        DataBinding.DataField = 'DesignerID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDesigners
        TabOrder = 22
        Width = 145
      end
      object cxLabel1: TcxLabel
        Left = 8
        Top = 145
        Caption = 'Marketing Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 12
        Transparent = True
      end
      object edtMarketingName: TcxDBTextEdit
        Left = 95
        Top = 144
        DataBinding.DataField = 'MarketingName'
        DataBinding.DataSource = dsProductProject
        Properties.Alignment.Horz = taCenter
        TabOrder = 13
        Width = 190
      end
      object cxLabel2: TcxLabel
        Left = 764
        Top = 114
        Caption = 'Architectural Plan'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 32
        Transparent = True
        AnchorX = 852
      end
      object cxLabel5: TcxLabel
        Left = 783
        Top = 145
        Caption = 'Designer Plan'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 33
        Transparent = True
        AnchorX = 852
      end
      object edtArchitecturalDoc: TcxDBTextEdit
        Left = 858
        Top = 113
        DataBinding.DataField = 'ArchitecturalDoc'
        DataBinding.DataSource = dsArchitectDesignerPlans
        Properties.Alignment.Horz = taLeftJustify
        Style.Color = clBtnFace
        TabOrder = 38
        OnClick = edtArchitecturalDocClick
        Width = 257
      end
      object edtDesignerDoc: TcxDBTextEdit
        Left = 858
        Top = 144
        DataBinding.DataField = 'DesignerDoc'
        DataBinding.DataSource = dsArchitectDesignerPlans
        Properties.Alignment.Horz = taLeftJustify
        Style.Color = clBtnFace
        TabOrder = 39
        OnClick = edtArchitecturalDocClick
        Width = 257
      end
      object cxLabel6: TcxLabel
        Left = 780
        Top = 22
        Caption = 'Project Initials'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 40
        Transparent = True
        AnchorX = 852
      end
      object edtProjectAbbr: TcxDBTextEdit
        Left = 858
        Top = 21
        DataBinding.DataField = 'ProjectAbbr'
        DataBinding.DataSource = dsProjectData
        Properties.Alignment.Horz = taCenter
        TabOrder = 35
        Width = 100
      end
      object cxLabel7: TcxLabel
        Left = 973
        Top = 22
        Caption = 'Builder Initials'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 41
        Transparent = True
      end
      object edtBuilderInitials: TcxDBTextEdit
        Left = 1049
        Top = 21
        DataBinding.DataField = 'BuilderInitials'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 36
        Width = 65
      end
      object cxLabel8: TcxLabel
        Left = 777
        Top = 82
        Caption = 'Contract CO #'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 34
        Transparent = True
        AnchorX = 852
      end
      object edtChangeOrderFileName: TcxDBTextEdit
        Left = 858
        Top = 82
        DataBinding.DataField = 'ChangeOrderFileName'
        DataBinding.DataSource = dsChangeOrders
        Properties.Alignment.Horz = taLeftJustify
        Style.Color = clBtnFace
        TabOrder = 37
        OnClick = edtChangeOrderFileNameClick
        Width = 257
      end
      object cxLabel9: TcxLabel
        Left = 774
        Top = 52
        Caption = 'Proposal Rev #'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 42
        Transparent = True
        AnchorX = 852
      end
      object edtProposalFileName: TcxDBTextEdit
        Left = 858
        Top = 51
        DataBinding.DataField = 'FileName'
        DataBinding.DataSource = dsProjectBidRevision
        Properties.Alignment.Horz = taLeftJustify
        Style.Color = clBtnFace
        TabOrder = 43
        OnClick = edtProposalFileNameClick
        Width = 257
      end
      object edtAverageHomeSqFt: TcxDBCurrencyEdit
        Left = 647
        Top = 21
        DataBinding.DataField = 'AverageHomeSqFt'
        DataBinding.DataSource = dsProductionProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 23
        Width = 100
      end
      object edtSalesPriceRangeFrom: TcxDBCurrencyEdit
        Left = 647
        Top = 51
        DataBinding.DataField = 'SalesPriceRangeFrom'
        DataBinding.DataSource = dsProductionProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 24
        Width = 100
      end
    end
    object pnlContactsFollowUps: TPanel
      Left = 1
      Top = 177
      Width = 1135
      Height = 716
      Align = alClient
      TabOrder = 1
      object pnlContacts: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 1133
        Height = 206
        Align = alTop
        AutoDrag = False
        Buttons = []
        BorderStyle = bsNone
        Caption = 'Job Contacts'
        CaptionColor = 10213059
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object grdJobContacts: TcxGrid
          Left = 1
          Top = 24
          Width = 1131
          Height = 181
          Align = alClient
          TabOrder = 0
          object tvJobContacts: TcxGridDBTableView
            PopupMenu = pmClearContacts
            OnDblClick = tvJobContactsDblClick
            OnEditing = tvJobContactsEditing
            DataController.DataSource = dsJobContacts
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnSorting = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmProjectDetails.styOdd
            object tvJobContactsJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 62
            end
            object tvJobContactsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvJobContactsRoleType: TcxGridDBColumn
              Caption = 'Role'
              DataBinding.FieldName = 'RoleType'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvJobContactsFirst_Name: TcxGridDBColumn
              Caption = 'First Name'
              DataBinding.FieldName = 'First_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvJobContactsLast_Name: TcxGridDBColumn
              Caption = 'Last Name'
              DataBinding.FieldName = 'Last_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvJobContactsPhone: TcxGridDBColumn
              Caption = 'Office'
              DataBinding.FieldName = 'Phone'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 130
            end
            object tvJobContactsCell: TcxGridDBColumn
              DataBinding.FieldName = 'Cell'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 130
            end
            object tvJobContactsEmail: TcxGridDBColumn
              DataBinding.FieldName = 'Email'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.Prefix = 'mailto:'
              HeaderAlignmentHorz = taCenter
              Width = 225
            end
            object tvJobContactsName: TcxGridDBColumn
              DataBinding.FieldName = 'Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 119
            end
            object tvJobContactsTitle: TcxGridDBColumn
              DataBinding.FieldName = 'Title'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 145
            end
            object tvJobContactsSort: TcxGridDBColumn
              DataBinding.FieldName = 'Sort'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 33
            end
          end
          object lvJobContacts: TcxGridLevel
            GridView = tvJobContacts
          end
        end
      end
      object pnlFollowUp: TJvCaptionPanel
        Left = 1
        Top = 207
        Width = 1133
        Height = 508
        Align = alClient
        AutoDrag = False
        Buttons = []
        BorderStyle = bsNone
        Caption = 'Follow-Up'
        CaptionColor = 10213059
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object pcFollowUps: TcxPageControl
          Left = 1
          Top = 24
          Width = 1131
          Height = 483
          Align = alClient
          TabOrder = 0
          Properties.ActivePage = tsSales
          Properties.CustomButtons.Buttons = <>
          ClientRectBottom = 483
          ClientRectRight = 1131
          ClientRectTop = 24
          object tsSales: TcxTabSheet
            Caption = 'Sales FollowUps'
            ImageIndex = 0
            object grdFollowUps: TcxGrid
              Left = 0
              Top = 0
              Width = 1131
              Height = 459
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              object tvFollowUps: TcxGridDBTableView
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
                OnCanFocusRecord = tvFollowUpsCanFocusRecord
                OnEditing = tvFollowUpsEditing
                OnEditKeyDown = tvFollowUpsEditKeyDown
                DataController.DataSource = dsFollowUp
                DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvFollowUpsdatelogged
                  end>
                Filtering.ColumnFilteredItemsList = True
                NewItemRow.Visible = True
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.GoToNextCellOnEnter = True
                OptionsBehavior.IncSearch = True
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsSelection.HideFocusRectOnExit = False
                OptionsSelection.HideSelection = True
                OptionsView.CellAutoHeight = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                OptionsView.Indicator = True
                Styles.ContentOdd = dmProjectDetails.styOdd
                OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
                OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
                object tvFollowUpsAppID: TcxGridDBColumn
                  DataBinding.FieldName = 'AppID'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Visible = False
                  VisibleForCustomization = False
                end
                object tvFollowUpsdatelogged: TcxGridDBColumn
                  Caption = 'Logged In Date'
                  DataBinding.FieldName = 'datelogged'
                  PropertiesClassName = 'TcxDateEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = 'mm/dd/yy'
                  Properties.ReadOnly = True
                  Properties.ShowTime = False
                  FooterAlignmentHorz = taCenter
                  HeaderAlignmentHorz = taCenter
                  SortIndex = 0
                  SortOrder = soDescending
                  Width = 70
                end
                object tvFollowUpsuserlogged: TcxGridDBColumn
                  Caption = 'Logged In By'
                  DataBinding.FieldName = 'userlogged'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvFollowUpsTeamCombo: TcxGridDBColumn
                  Caption = 'Team'
                  DataBinding.FieldName = 'FollowUpSource'
                  PropertiesClassName = 'TcxComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items.Strings = (
                    'AM'
                    'Cab'
                    'APP'
                    'CF'
                    'SS'
                    'FL'
                    'DS'
                    'WC')
                  HeaderAlignmentHorz = taCenter
                  Styles.OnGetContentStyle = tvFollowUpsTeamTextStylesGetContentStyle
                  Width = 65
                end
                object tvFollowUpsTeamText: TcxGridDBColumn
                  Caption = 'Team'
                  DataBinding.FieldName = 'FollowUpSource'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  HeaderAlignmentHorz = taCenter
                  Styles.OnGetContentStyle = tvFollowUpsTeamTextStylesGetContentStyle
                  Width = 65
                end
                object tvFollowUpscontact: TcxGridDBColumn
                  DataBinding.FieldName = 'Contact'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 100
                end
                object tvFollowUpswhy: TcxGridDBColumn
                  Caption = 'Why'
                  DataBinding.FieldName = 'why'
                  PropertiesClassName = 'TcxTextEditProperties'
                  HeaderAlignmentHorz = taCenter
                  Width = 548
                end
                object tvFollowUpsactiontaken: TcxGridDBColumn
                  Caption = 'Contact Method'
                  DataBinding.FieldName = 'ActionTaken'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DropDownAutoSize = True
                  Properties.KeyFieldNames = 'ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'MethodOfContact'
                    end>
                  Properties.ListOptions.GridLines = glNone
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dsMethodOfContactJobs
                  HeaderAlignmentHorz = taCenter
                  Width = 100
                end
                object tvFollowUpschangeto: TcxGridDBColumn
                  Caption = 'Follow-Up Date'
                  DataBinding.FieldName = 'changeto'
                  PropertiesClassName = 'TcxDateEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DateButtons = [btnClear, btnToday]
                  Properties.DisplayFormat = 'mm/dd/yy'
                  Properties.ImmediatePost = True
                  HeaderAlignmentHorz = taCenter
                  Width = 70
                end
                object tvFollowUpsProductType: TcxGridDBColumn
                  Caption = 'Product Type'
                  DataBinding.FieldName = 'ProductType'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 85
                end
              end
              object lvFollowUps: TcxGridLevel
                GridView = tvFollowUps
              end
            end
          end
          object tsOperations: TcxTabSheet
            Caption = 'Operations FollowUps'
            ImageIndex = 1
            object grdOPSFollowUp: TcxGrid
              Left = 0
              Top = 0
              Width = 1131
              Height = 459
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              object tvOPSFollowUp: TcxGridDBTableView
                OnCanFocusRecord = tvOPSFollowUpCanFocusRecord
                OnEditing = tvOPSFollowUpEditing
                OnEditKeyDown = tvFollowUpsEditKeyDown
                DataController.DataSource = dsOPSFollowUps
                DataController.DetailKeyFieldNames = 'ID'
                NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
                NewItemRow.Visible = True
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.FocusFirstCellOnNewRecord = True
                OptionsBehavior.GoToNextCellOnEnter = True
                OptionsBehavior.FocusCellOnCycle = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsData.Inserting = False
                OptionsSelection.InvertSelect = False
                OptionsView.CellAutoHeight = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmApplianceTracking.styOddRow
                OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
                OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
                object tvOPSFollowUpID: TcxGridDBColumn
                  DataBinding.FieldName = 'ID'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 45
                end
                object tvOPSFollowUpLoggedInDate: TcxGridDBColumn
                  Caption = 'Log In Date'
                  DataBinding.FieldName = 'LoggedInDate'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  SortIndex = 0
                  SortOrder = soDescending
                  Width = 85
                end
                object tvOPSFollowUpLoggedInBy: TcxGridDBColumn
                  Caption = 'Logged In By'
                  DataBinding.FieldName = 'LoggedInBy'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 76
                end
                object tvOPSFollowUpProductLineID: TcxGridDBColumn
                  Caption = 'Product Line'
                  DataBinding.FieldName = 'ProductLineID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.KeyFieldNames = 'ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'ProductLine'
                    end>
                  Properties.ListOptions.GridLines = glNone
                  Properties.ListOptions.ShowHeader = False
                  HeaderAlignmentHorz = taCenter
                  Styles.OnGetContentStyle = tvOPSFollowUpProductLineIDStylesGetContentStyle
                  Width = 80
                end
                object tvOPSFollowUpFollowUpSource: TcxGridDBColumn
                  Caption = 'Team'
                  DataBinding.FieldName = 'FollowUpSource'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  HeaderAlignmentHorz = taCenter
                  Width = 45
                end
                object tvOPSFollowUpType: TcxGridDBColumn
                  Caption = 'Source'
                  DataBinding.FieldName = 'Type'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                end
                object tvOPSFollowUpContact: TcxGridDBColumn
                  DataBinding.FieldName = 'Contact'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 96
                end
                object tvOPSFollowUpFollowUpNotes: TcxGridDBColumn
                  Caption = 'Follow-Up Comments'
                  DataBinding.FieldName = 'FollowUpNotes'
                  PropertiesClassName = 'TcxMemoProperties'
                  HeaderAlignmentHorz = taCenter
                  Width = 421
                end
                object tvOPSFollowUpActionTaken: TcxGridDBColumn
                  Caption = 'Contact Method'
                  DataBinding.FieldName = 'ActionTakenID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.KeyFieldNames = 'ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'MethodOfContact'
                    end>
                  Properties.ListOptions.GridLines = glNone
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dsMethodOfContactJobs
                  HeaderAlignmentHorz = taCenter
                  Width = 172
                end
                object tvOPSFollowUpNextFollowUp: TcxGridDBColumn
                  Caption = 'Next Follow-Up'
                  DataBinding.FieldName = 'FollowUpDate'
                  PropertiesClassName = 'TcxDateEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DateButtons = [btnClear, btnToday]
                  Properties.DisplayFormat = 'mm/dd/yy'
                  Properties.ShowTime = False
                  HeaderAlignmentHorz = taCenter
                  Width = 85
                end
              end
              object lvOPSFollowUp: TcxGridLevel
                GridView = tvOPSFollowUp
              end
            end
          end
        end
      end
    end
  end
  object pnl1CabinetPRD: TJvCaptionPanel
    Left = 1137
    Top = 41
    Width = 427
    Height = 894
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = '                          Cabinets Process (Production)'
    CaptionColor = 10213059
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object pnlCabJobDescriptionPRD: TJvCaptionPanel
      Left = 1
      Top = 213
      Width = 419
      Height = 168
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Cabinet Job Description'
      CaptionColor = 10213059
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -12
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object edtCabDescriptionPRD: TcxDBMemo
        Left = 1
        Top = 24
        Align = alClient
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsCabinet
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = False
        TabOrder = 0
        ExplicitHeight = 162
        Height = 137
        Width = 411
      end
    end
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 381
      Width = 419
      Height = 506
      Align = alClient
      TabOrder = 1
      Properties.ActivePage = tsNewStages
      Properties.CustomButtons.Buttons = <>
      ExplicitTop = 406
      ExplicitHeight = 481
      ClientRectBottom = 506
      ClientRectRight = 419
      ClientRectTop = 24
      object tsOldStages: TcxTabSheet
        Caption = 'Old Stages'
        ImageIndex = 0
        ExplicitHeight = 457
        object sbProcess: TScrollBox
          Left = 0
          Top = 0
          Width = 419
          Height = 482
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbProcessMouseWheel
          ExplicitHeight = 457
          object pnlCabinetQualifyingPRD: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = '1 - Qualifying'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label45: TLabel
              Left = 143
              Top = 135
              Width = 39
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid Sent'
            end
            object Label203: TLabel
              Left = 128
              Top = 162
              Width = 54
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid Sent By'
            end
            object Label46: TLabel
              Left = 128
              Top = 190
              Width = 54
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid Amount'
            end
            object Label47: TLabel
              Left = 154
              Top = 217
              Width = 28
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid LF'
            end
            object Label387: TLabel
              Left = 121
              Top = 244
              Width = 61
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid Price / LF'
            end
            object Label71: TLabel
              Left = 50
              Top = 29
              Width = 132
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer && Project Viability'
            end
            object Label72: TLabel
              Left = 72
              Top = 55
              Width = 110
              Height = 13
              Alignment = taRightJustify
              Caption = 'LF Analytics && Tak-offs'
            end
            object Label73: TLabel
              Left = 89
              Top = 81
              Width = 93
              Height = 13
              Alignment = taRightJustify
              Caption = 'Design Suggestions'
            end
            object Label152: TLabel
              Left = 46
              Top = 109
              Width = 136
              Height = 13
              Alignment = taRightJustify
              Caption = 'Merchandising Opportunities'
            end
            object Label161: TLabel
              Left = 111
              Top = 271
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
            end
            object Label162: TLabel
              Left = 306
              Top = 271
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
            end
            object btnProductBidsPRD: TButton
              Left = 297
              Top = 37
              Width = 93
              Height = 25
              Caption = 'Product Line Bids'
              TabOrder = 0
              Visible = False
              OnClick = btnProductBidsPRDClick
            end
            object edtProdBidDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 133
              DataBinding.DataField = 'bidsubmitted'
              DataBinding.DataSource = dsCabinet
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = True
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtProdCabBidBy: TcxDBTextEdit
              Left = 188
              Top = 160
              DataBinding.DataField = 'BidBy'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtProdBidAmount: TcxDBCurrencyEdit
              Tag = 2
              Left = 188
              Top = 187
              DataBinding.DataField = 'bidamount'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '$,0;($,0)'
              Properties.ReadOnly = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtProdBidLF: TcxDBCurrencyEdit
              Left = 188
              Top = 214
              DataBinding.DataField = 'LFbid'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              Properties.ReadOnly = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object edtProdBidPricePerLF: TcxCurrencyEdit
              Left = 188
              Top = 241
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 100
            end
            object edtMerchandisingOpportunities: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 106
              DataBinding.DataField = 'MerchandisingOpportunities'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 100
            end
            object edtDesignSuggestions: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 79
              DataBinding.DataField = 'DesignSuggestions'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 100
            end
            object edtLFAnalyticsTakeoffs: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 52
              DataBinding.DataField = 'LFAnalyticsTakeoffs'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 100
            end
            object edtCustomerProjectViability: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 25
              DataBinding.DataField = 'CustomerProjectViability'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 100
            end
            object edtQualifyStageCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 268
              DataBinding.DataField = 'QualifyStageCompleteDate'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              Properties.OnCloseUp = edtQualifyStageCompleteDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
              OnExit = edtQualifyStageCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtQualifyStageCompleteBy: TcxDBTextEdit
              Left = 324
              Top = 268
              DataBinding.DataField = 'QualifyStageCompleteBy'
              DataBinding.DataSource = dsProjectData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 11
              Width = 65
            end
          end
          object pnlCabBidPRD: TJvCaptionPanel
            Left = 0
            Top = 22
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = '2 - Bid'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label389: TLabel
              Left = 88
              Top = 266
              Width = 94
              Height = 13
              Alignment = taRightJustify
              Caption = 'Approved Drawings'
            end
            object Label390: TLabel
              Left = 61
              Top = 292
              Width = 121
              Height = 13
              Alignment = taRightJustify
              Caption = 'Preliminary Option Pricing'
            end
            object Label391: TLabel
              Left = 107
              Top = 320
              Width = 75
              Height = 13
              Alignment = taRightJustify
              Caption = 'Letter of Intent'
            end
            object Label392: TLabel
              Left = 111
              Top = 347
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
            end
            object Label393: TLabel
              Left = 306
              Top = 347
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
            end
            object Label6: TLabel
              Left = 106
              Top = 29
              Width = 76
              Height = 13
              Alignment = taRightJustify
              Caption = 'Current Bid Rev'
            end
            object Label20: TLabel
              Left = 88
              Top = 56
              Width = 94
              Height = 13
              Alignment = taRightJustify
              Caption = 'Current Bid Amount'
            end
            object Label23: TLabel
              Left = 103
              Top = 83
              Width = 79
              Height = 13
              Alignment = taRightJustify
              Caption = 'Current Bid Sent'
            end
            object Label29: TLabel
              Left = 132
              Top = 112
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Comments'
            end
            object edtApprovedDrawings: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 263
              DataBinding.DataField = 'ApprovedDrawings'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 100
            end
            object edtPreliminaryOptionPricing: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 290
              DataBinding.DataField = 'PreliminaryOptionPricing'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtLetterOfIntent: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 317
              DataBinding.DataField = 'LetterOfIntent'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtBidStageCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 344
              DataBinding.DataField = 'BidStageCompleteDate'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              Properties.OnCloseUp = edtBidStageCompleteDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtBidStageCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtBidStageCompleteBy: TcxDBTextEdit
              Left = 324
              Top = 344
              DataBinding.DataField = 'BidStageCompleteBy'
              DataBinding.DataSource = dsProjectData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 65
            end
            object edtBidRevision: TcxDBCurrencyEdit
              Left = 188
              Top = 26
              DataBinding.DataField = 'BidRevision'
              DataBinding.DataSource = dsProjectBidRevision
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 100
            end
            object edtBidAmount: TcxDBCurrencyEdit
              Left = 188
              Top = 53
              DataBinding.DataField = 'BidAmount'
              DataBinding.DataSource = dsProjectBidRevision
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 2
              Properties.DisplayFormat = '$,0;($,0)'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 100
            end
            object edtBidDate: TcxDBDateEdit
              Left = 188
              Top = 80
              DataBinding.DataField = 'BidDate'
              DataBinding.DataSource = dsProjectBidRevision
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 100
            end
            object mComments: TcxDBMemo
              Left = 16
              Top = 131
              DataBinding.DataField = 'Comments'
              DataBinding.DataSource = dsProjectBidRevision
              Properties.ReadOnly = True
              Properties.ScrollBars = ssBoth
              Style.Color = clBtnFace
              Style.ReadOnly = True
              TabOrder = 8
              Height = 89
              Width = 361
            end
            object btnBidHistory: TcxButton
              Left = 80
              Top = 229
              Width = 249
              Height = 25
              Caption = 'Bid History (0)'
              TabOrder = 9
              OnClick = btnBidHistoryClick
            end
          end
          object pnlCabSoldPRD: TJvCaptionPanel
            Left = 0
            Top = 44
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = '3 - Sold'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Label394: TLabel
              Left = 68
              Top = 29
              Width = 114
              Height = 13
              Alignment = taRightJustify
              Caption = 'Approve Base Drawings'
            end
            object Label395: TLabel
              Left = 117
              Top = 55
              Width = 65
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sign Contract'
            end
            object Label396: TLabel
              Left = 60
              Top = 81
              Width = 122
              Height = 13
              Alignment = taRightJustify
              Caption = 'Load Lots into PCT Today'
            end
            object Label399: TLabel
              Left = 306
              Top = 109
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
            end
            object Label400: TLabel
              Left = 111
              Top = 109
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
            end
            object edtApprovedBaseDrawings: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 25
              DataBinding.DataField = 'ApprovedBaseDrawings'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 100
            end
            object edtSignContract: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 52
              DataBinding.DataField = 'SignContract'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtintoPCTToday: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 79
              DataBinding.DataField = 'LoadLotsintoPCTToday'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtSoldStageCompleteBy: TcxDBTextEdit
              Left = 324
              Top = 106
              DataBinding.DataField = 'SoldStageCompleteBy'
              DataBinding.DataSource = dsProjectData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 65
            end
            object edtSoldStageCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 106
              DataBinding.DataField = 'SoldStageCompleteDate'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              Properties.OnCloseUp = edtSoldStageCompleteDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              OnExit = edtSoldStageCompleteDatePropertiesCloseUp
              Width = 100
            end
          end
          object pnlPCOInfoPRD: TJvCaptionPanel
            Left = 0
            Top = 66
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = 'PCO Information'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Label30: TLabel
              Left = 176
              Top = 30
              Width = 53
              Height = 13
              Alignment = taRightJustify
              Caption = 'Select PCO'
            end
            object Label31: TLabel
              Left = 6
              Top = 39
              Width = 77
              Height = 13
              Alignment = taRightJustify
              Caption = 'PCO Description'
            end
            object mPCODescription: TcxDBMemo
              Left = 6
              Top = 54
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsPCOs
              Properties.ReadOnly = True
              Properties.ScrollBars = ssVertical
              TabOrder = 0
              Height = 91
              Width = 307
            end
            object cbProjectPCOs: TcxLookupComboBox
              Left = 235
              Top = 27
              Properties.Alignment.Horz = taCenter
              Properties.DropDownListStyle = lsFixedList
              Properties.GridMode = True
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'PCONumber'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsPCOs
              Properties.OnChange = cbProjectPCOsPropertiesChange
              TabOrder = 1
              Width = 78
            end
          end
          object pnlFrontEndPRD: TJvCaptionPanel
            Left = 0
            Top = 88
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Front End'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Label32: TLabel
              Left = 50
              Top = 26
              Width = 117
              Height = 13
              Alignment = taRightJustify
              Caption = 'Assign PCO to Lots Date'
            end
            object Label33: TLabel
              Left = 73
              Top = 52
              Width = 52
              Height = 13
              Alignment = taCenter
              Caption = 'Category'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label34: TLabel
              Left = 168
              Top = 52
              Width = 42
              Height = 13
              Alignment = taCenter
              Caption = 'Version'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label35: TLabel
              Left = 249
              Top = 52
              Width = 37
              Height = 13
              Alignment = taCenter
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label36: TLabel
              Left = 41
              Top = 97
              Width = 116
              Height = 13
              Alignment = taRightJustify
              Caption = 'Load Base House Pricing'
            end
            object Label37: TLabel
              Left = 54
              Top = 70
              Width = 103
              Height = 13
              Alignment = taRightJustify
              Caption = 'Base House Drawings'
            end
            object Label38: TLabel
              Left = 33
              Top = 124
              Width = 124
              Height = 13
              Alignment = taRightJustify
              Caption = 'Options Program && Pricing'
            end
            object Label39: TLabel
              Left = 42
              Top = 151
              Width = 115
              Height = 13
              Alignment = taRightJustify
              Caption = 'Merchandising Drawings'
            end
            object Label40: TLabel
              Left = 69
              Top = 205
              Width = 88
              Height = 13
              Alignment = taRightJustify
              Caption = 'APC Specifications'
            end
            object Label41: TLabel
              Left = 49
              Top = 178
              Width = 108
              Height = 13
              Alignment = taRightJustify
              Caption = 'Buyer Options Catalog'
            end
            object cxDBCurrencyEdit1: TcxDBCurrencyEdit
              Left = 163
              Top = 94
              DataBinding.DataField = 'ContractAddendum'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit2: TcxDBCurrencyEdit
              Left = 163
              Top = 67
              DataBinding.DataField = 'ApprovedDrawings'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              OnClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit3: TcxDBCurrencyEdit
              Left = 163
              Top = 121
              DataBinding.DataField = 'OptionsPricing'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              OnClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit4: TcxDBCurrencyEdit
              Left = 163
              Top = 148
              DataBinding.DataField = 'MerchandisingDrawings'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit5: TcxDBCurrencyEdit
              Left = 163
              Top = 202
              DataBinding.DataField = 'APCSpecifications'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit6: TcxDBCurrencyEdit
              Left = 163
              Top = 175
              DataBinding.DataField = 'BuyerOptionsProgram'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              OnClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 226
              Top = 94
              DataBinding.DataField = 'ContractAddendumStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              OnClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit2: TcxDBTextEdit
              Left = 226
              Top = 67
              DataBinding.DataField = 'ApprovedDrawingsStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              OnClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit3: TcxDBTextEdit
              Left = 226
              Top = 121
              DataBinding.DataField = 'OptionsPricingStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              OnClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit4: TcxDBTextEdit
              Left = 226
              Top = 148
              DataBinding.DataField = 'MerchandisingDrawingsStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              OnClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit5: TcxDBTextEdit
              Left = 226
              Top = 202
              DataBinding.DataField = 'APCSpecificationsStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
              OnClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit6: TcxDBTextEdit
              Left = 226
              Top = 175
              DataBinding.DataField = 'BuyerOptionsStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 11
              OnClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object edtPCOAssignedDate: TcxDBDateEdit
              Left = 173
              Top = 23
              DataBinding.DataField = 'PCOAssignedDate'
              DataBinding.DataSource = dsPCOs
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 12
              Width = 121
            end
          end
          object pnlBackEndPRD: TJvCaptionPanel
            Left = 0
            Top = 110
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Back End'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 5
            object Label43: TLabel
              Left = 73
              Top = 21
              Width = 52
              Height = 13
              Alignment = taCenter
              Caption = 'Category'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label44: TLabel
              Left = 168
              Top = 21
              Width = 42
              Height = 13
              Alignment = taCenter
              Caption = 'Version'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label49: TLabel
              Left = 249
              Top = 21
              Width = 37
              Height = 13
              Alignment = taCenter
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label50: TLabel
              Left = 79
              Top = 39
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = 'Master Contract'
            end
            object Label51: TLabel
              Left = 60
              Top = 66
              Width = 97
              Height = 13
              Alignment = taRightJustify
              Caption = 'Master Cabinet Files'
            end
            object Label52: TLabel
              Left = 60
              Top = 93
              Width = 97
              Height = 13
              Alignment = taRightJustify
              Caption = 'Field Measure Books'
            end
            object cxDBCurrencyEdit7: TcxDBCurrencyEdit
              Left = 163
              Top = 36
              DataBinding.DataField = 'MasterContract'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnDblClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit8: TcxDBCurrencyEdit
              Left = 163
              Top = 63
              DataBinding.DataField = 'MasterCabinetFile'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              OnDblClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBCurrencyEdit9: TcxDBCurrencyEdit
              Left = 163
              Top = 90
              DataBinding.DataField = 'FieldMeasureBooks'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              OnDblClick = cxDBCurrencyEdit1Click
              Width = 57
            end
            object cxDBTextEdit7: TcxDBTextEdit
              Left = 226
              Top = 36
              DataBinding.DataField = 'MasterContractStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnDblClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit8: TcxDBTextEdit
              Left = 226
              Top = 62
              DataBinding.DataField = 'MasterCabinetFileStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              OnDblClick = cxDBCurrencyEdit1Click
              Width = 88
            end
            object cxDBTextEdit9: TcxDBTextEdit
              Left = 226
              Top = 90
              DataBinding.DataField = 'FieldMeasureBooksStatus'
              DataBinding.DataSource = dsFrontBackEnd
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit1PropertiesChange
              Style.Color = clBtnFace
              Style.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnDblClick = cxDBCurrencyEdit1Click
              Width = 88
            end
          end
          object pnlPCOCompletePRD: TJvCaptionPanel
            Left = 0
            Top = 132
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = 'PCO Complete'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 6
            object Label42: TLabel
              Left = 43
              Top = 26
              Width = 95
              Height = 13
              Alignment = taRightJustify
              Caption = 'PCO Complete Date'
            end
            object edtPCOCompleteDate: TcxDBDateEdit
              Left = 144
              Top = 23
              DataBinding.DataField = 'CompleteDate'
              DataBinding.DataSource = dsPCOs
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 121
            end
          end
          object pnlProjectClosedPRD: TJvCaptionPanel
            Left = 0
            Top = 154
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Project Closed'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 7
            object Label53: TLabel
              Left = 30
              Top = 26
              Width = 108
              Height = 13
              Alignment = taRightJustify
              Caption = 'Project Complete Date'
            end
            object edtProjectCompleteDate: TcxDBDateEdit
              Left = 144
              Top = 23
              DataBinding.DataField = 'CompleteDate'
              DataBinding.DataSource = dsProductProject
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 121
            end
          end
          object pnlCabModelsPRD: TJvCaptionPanel
            Left = 0
            Top = 176
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = '4 - Models'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 8
            object Label3: TLabel
              Left = 76
              Top = 29
              Width = 106
              Height = 13
              Alignment = taRightJustify
              Caption = 'Lots Specific Drawings'
            end
            object Label5: TLabel
              Left = 9
              Top = 55
              Width = 173
              Height = 13
              Alignment = taRightJustify
              Caption = 'Frame Walk && Architectural Updates'
            end
            object Label8: TLabel
              Left = 118
              Top = 82
              Width = 64
              Height = 13
              Alignment = taRightJustify
              Caption = 'Approved PO'
            end
            object Label9: TLabel
              Left = 111
              Top = 109
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
            end
            object Label10: TLabel
              Left = 306
              Top = 109
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
            end
            object edtLotsSpecificDrawings: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 25
              DataBinding.DataField = 'LotsSpecificDrawings'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 100
            end
            object edtModelFrameWalkArchitecturalUpdates: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 52
              DataBinding.DataField = 'ModelFrameWalkArchitecturalUpdates'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtApprovedPO: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 79
              DataBinding.DataField = 'ApprovedPO'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtModelStageCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 106
              DataBinding.DataField = 'ModelStageCompleteDate'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              Properties.OnCloseUp = edtModelStageCompleteDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              OnExit = edtModelStageCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtModelStageCompleteBy: TcxDBTextEdit
              Left = 324
              Top = 106
              DataBinding.DataField = 'ModelStageCompleteBy'
              DataBinding.DataSource = dsProjectData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 65
            end
          end
          object pnlCabFinalPRD: TJvCaptionPanel
            Left = 0
            Top = 198
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = '5 - Finalized Merchandising'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 9
            object Label11: TLabel
              Left = 18
              Top = 29
              Width = 164
              Height = 13
              Alignment = taRightJustify
              Caption = 'Option Program Pricing && Numbers'
            end
            object Label12: TLabel
              Left = 113
              Top = 55
              Width = 69
              Height = 13
              Alignment = taRightJustify
              Caption = 'Final Drawings'
            end
            object Label13: TLabel
              Left = 119
              Top = 81
              Width = 63
              Height = 13
              Alignment = taRightJustify
              Caption = 'ASC Program'
            end
            object Label14: TLabel
              Left = 60
              Top = 109
              Width = 122
              Height = 13
              Alignment = taRightJustify
              Caption = 'Option Program Selectors'
            end
            object Label15: TLabel
              Left = 139
              Top = 136
              Width = 43
              Height = 13
              Alignment = taRightJustify
              Caption = 'Cab Files'
            end
            object Label16: TLabel
              Left = 39
              Top = 163
              Width = 143
              Height = 13
              Alignment = taRightJustify
              Caption = 'Hand-off Meeting to Back End'
            end
            object Label17: TLabel
              Left = 307
              Top = 190
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
            end
            object Label19: TLabel
              Left = 111
              Top = 190
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
            end
            object edtOptionProgramPricingNumbers: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 25
              DataBinding.DataField = 'OptionProgramPricingNumbers'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 100
            end
            object edtFinalDrawings: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 52
              DataBinding.DataField = 'FinalDrawings'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtASCProgram: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 79
              DataBinding.DataField = 'ASCProgram'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtOptionProgramSelectors: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 106
              DataBinding.DataField = 'OptionProgramSelectors'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtCabFiles: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 133
              DataBinding.DataField = 'CabFiles'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object edtHandoffMeetingtoBackEnd: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 160
              DataBinding.DataField = 'HandoffMeetingtoBackEnd'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 100
            end
            object edtFinalMercStageCompleteBy: TcxDBTextEdit
              Left = 324
              Top = 187
              DataBinding.DataField = 'FinalMercStageCompleteBy'
              DataBinding.DataSource = dsProjectData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 65
            end
            object edtFinalMercStageCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 187
              DataBinding.DataField = 'FinalMercStageCompleteDate'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.OnCloseUp = edtFinalStageCompleteDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              OnExit = edtFinalStageCompleteDatePropertiesCloseUp
              Width = 100
            end
          end
          object pnlCabProjectPRD: TJvCaptionPanel
            Left = 0
            Top = 220
            Width = 415
            Height = 22
            Align = alTop
            AutoDrag = False
            Buttons = []
            BorderStyle = bsNone
            Caption = '6 - Project Maintenance'
            CaptionColor = 10213059
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 10
            object Label21: TLabel
              Left = 52
              Top = 29
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Load Lots Release into PCT'
            end
            object Label22: TLabel
              Left = 14
              Top = 55
              Width = 168
              Height = 13
              Alignment = taRightJustify
              Caption = 'Frame Walk && Architectural Update'
            end
            object Label24: TLabel
              Left = 69
              Top = 81
              Width = 113
              Height = 13
              Alignment = taRightJustify
              Caption = 'Merchandising Changes'
            end
            object Label25: TLabel
              Left = 76
              Top = 109
              Width = 106
              Height = 13
              Alignment = taRightJustify
              Caption = 'Phase Pricing Updates'
            end
            object Label27: TLabel
              Left = 95
              Top = 136
              Width = 87
              Height = 13
              Alignment = taRightJustify
              Caption = 'Drawing Revisions'
            end
            object Label28: TLabel
              Left = 112
              Top = 188
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
              Visible = False
            end
            object Label48: TLabel
              Left = 307
              Top = 188
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
              Visible = False
            end
            object Label7: TLabel
              Left = 111
              Top = 163
              Width = 71
              Height = 13
              Alignment = taRightJustify
              Caption = 'Complete Date'
            end
            object Label18: TLabel
              Left = 306
              Top = 163
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
            end
            object edtLoadLotReleasesintoPCT: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 25
              DataBinding.DataField = 'LoadLotReleasesintoPCT'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 100
            end
            object edtProjectFrameWalkArchitecturalUpdates: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 52
              DataBinding.DataField = 'ProjectFrameWalkArchitecturalUpdates'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtMerchandisingChanges: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 79
              DataBinding.DataField = 'MerchandisingChanges'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtPhasePricingUpdates: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 106
              DataBinding.DataField = 'PhasePricingUpdates'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtDrawingRevisions: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 133
              DataBinding.DataField = 'DrawingRevisions'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object edtProjectStageCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 189
              Top = 184
              DataBinding.DataField = 'ProjectStageCompleteDate'
              DataBinding.DataSource = dsProjectData
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              Properties.OnCloseUp = edtProjectStageCompleteDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Visible = False
              OnExit = edtProjectStageCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtProjectStageCompleteBy: TcxDBTextEdit
              Left = 324
              Top = 184
              DataBinding.DataField = 'ProjectStageCompleteBy'
              DataBinding.DataSource = dsProjectData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Visible = False
              Width = 65
            end
            object edtCompleteDate: TcxDBDateEdit
              Tag = 2
              Left = 188
              Top = 160
              DataBinding.DataField = 'CompleteDate'
              DataBinding.DataSource = dsProductProject
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = False
              Properties.UseNullString = True
              Properties.OnCloseUp = edtCompletedDatePropertiesCloseUp
              ShowHint = True
              Style.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              OnExit = edtCompletedDatePropertiesCloseUp
              Width = 100
            end
            object edtCompleteBy: TcxDBTextEdit
              Left = 323
              Top = 160
              DataBinding.DataField = 'CompleteBy'
              DataBinding.DataSource = dsProductProject
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 65
            end
          end
        end
      end
      object tsNewStages: TcxTabSheet
        Caption = 'New Stages'
        ImageIndex = 1
        ExplicitHeight = 457
        object pnlNewLead: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 419
          Height = 82
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '1 Lead'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object cxLabel10: TcxLabel
            Left = 59
            Top = 24
            Caption = 'Log In Date'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 119
          end
          object cxLabel14: TcxLabel
            Left = 44
            Top = 51
            Caption = 'Complete Date'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 1
            AnchorX = 119
          end
          object cxLabel22: TcxLabel
            Left = 263
            Top = 24
            Caption = 'By'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 279
          end
          object cxLabel23: TcxLabel
            Left = 262
            Top = 51
            Caption = 'By'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 3
            AnchorX = 278
          end
          object edtLeadLoginBy: TcxDBTextEdit
            Left = 285
            Top = 23
            DataBinding.DataField = 'LoggedInBy'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 65
          end
          object edtLeadLoginDate: TcxDBDateEdit
            Left = 125
            Top = 23
            DataBinding.DataField = 'loggedin'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            Width = 100
          end
          object edtLeadCompleteDate: TcxDBDateEdit
            Left = 125
            Top = 50
            DataBinding.DataField = 'LeadCompleteDate'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.OnCloseUp = edtLeadCompleteDatePropertiesCloseUp
            TabOrder = 6
            OnExit = edtLeadCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtLeadCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 50
            DataBinding.DataField = 'LeadCompleteBy'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 65
          end
        end
        object pnlNewBid: TJvCaptionPanel
          Left = 0
          Top = 188
          Width = 419
          Height = 81
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '4 Bid'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 3
          object Label1: TLabel
            Left = 48
            Top = 54
            Width = 71
            Height = 13
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label2: TLabel
            Left = 263
            Top = 54
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object Label65: TLabel
            Left = 41
            Top = 27
            Width = 78
            Height = 13
            Alignment = taRightJustify
            Caption = 'Sales Probability'
          end
          object edtNewBidStageCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 125
            Top = 50
            DataBinding.DataField = 'BidStageCompleteDate'
            DataBinding.DataSource = dsProjectData
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.UseNullString = True
            Properties.OnCloseUp = edtNewBidStageCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            OnExit = edtNewBidStageCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtNewBidStageCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 50
            DataBinding.DataField = 'BidStageCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 65
          end
          object cbSalesProbability: TcxDBComboBox
            Left = 125
            Top = 23
            DataBinding.DataField = 'SalesProbability'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '1-High'
              '2-Med'
              '3-Low')
            TabOrder = 0
            Width = 100
          end
        end
        object pnlNewQualifying: TJvCaptionPanel
          Left = 0
          Top = 82
          Width = 419
          Height = 53
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '2 Value Engineering'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label4: TLabel
            Left = 48
            Top = 26
            Width = 71
            Height = 13
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label54: TLabel
            Left = 263
            Top = 26
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object edtNewQualifyStageCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 125
            Top = 23
            DataBinding.DataField = 'QualifyStageCompleteDate'
            DataBinding.DataSource = dsProjectData
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.UseNullString = True
            Properties.OnCloseUp = edtNewQualifyStageCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnExit = edtNewQualifyStageCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtNewQualifyStageCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 23
            DataBinding.DataField = 'QualifyStageCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 65
          end
        end
        object pnlLetter: TJvCaptionPanel
          Left = 0
          Top = 269
          Width = 419
          Height = 53
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '5 Letter of Intent'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 4
          object Label55: TLabel
            Left = 48
            Top = 26
            Width = 71
            Height = 13
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label56: TLabel
            Left = 263
            Top = 26
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object edtNewSoldStageCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 125
            Top = 23
            DataBinding.DataField = 'SoldStageCompleteDate'
            DataBinding.DataSource = dsProjectData
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.UseNullString = True
            Properties.OnCloseUp = edtNewSoldStageCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnExit = edtNewSoldStageCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtNewSoldStageCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 23
            DataBinding.DataField = 'SoldStageCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 65
          end
        end
        object pnlActive: TJvCaptionPanel
          Left = 0
          Top = 375
          Width = 419
          Height = 53
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '7 Active'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 6
          object Label57: TLabel
            Left = 48
            Top = 26
            Width = 71
            Height = 13
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label58: TLabel
            Left = 263
            Top = 26
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object edtNewCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 125
            Top = 23
            DataBinding.DataField = 'CompleteDate'
            DataBinding.DataSource = dsProductProject
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.UseNullString = True
            Properties.OnCloseUp = edtNewCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnExit = edtNewCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtNewCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 23
            DataBinding.DataField = 'CompleteBy'
            DataBinding.DataSource = dsProductProject
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 65
          end
        end
        object pnlComplete: TJvCaptionPanel
          Left = 0
          Top = 428
          Width = 419
          Height = 53
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '8 Project Complete'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 7
          object Label59: TLabel
            Left = 11
            Top = 26
            Width = 108
            Height = 13
            Alignment = taRightJustify
            Caption = 'Project Complete Date'
          end
          object Label60: TLabel
            Left = 263
            Top = 26
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object edtNewProjectCompleteDate: TcxDBDateEdit
            Left = 125
            Top = 23
            DataBinding.DataField = 'ProjectStageCompleteDate'
            DataBinding.DataSource = dsProjectData
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 100
          end
          object edtNewProjectStageCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 23
            DataBinding.DataField = 'ProjectStageCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 65
          end
        end
        object pnlBidRequest: TJvCaptionPanel
          Left = 0
          Top = 135
          Width = 419
          Height = 53
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '3 Bid Request'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 2
          object Label61: TLabel
            Left = 48
            Top = 26
            Width = 71
            Height = 13
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label62: TLabel
            Left = 263
            Top = 26
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object edtBidRequestCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 125
            Top = 23
            DataBinding.DataField = 'BidRequestCompleteDate'
            DataBinding.DataSource = dsProjectData
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.UseNullString = True
            Properties.OnCloseUp = edtBidRequestCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnExit = edtBidRequestCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtBidRequestCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 23
            DataBinding.DataField = 'BidRequestCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 65
          end
        end
        object pnlProjectSetup: TJvCaptionPanel
          Left = 0
          Top = 322
          Width = 419
          Height = 53
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '6 Project Setup'
          CaptionColor = 10213059
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 5
          object Label63: TLabel
            Left = 48
            Top = 26
            Width = 71
            Height = 13
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label64: TLabel
            Left = 263
            Top = 26
            Width = 12
            Height = 13
            Alignment = taRightJustify
            Caption = 'By'
          end
          object edtProjectSetupCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 125
            Top = 23
            DataBinding.DataField = 'ProjectSetupCompleteDate'
            DataBinding.DataSource = dsProjectData
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.UseNullString = True
            Properties.OnCloseUp = edtProjectSetupCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnExit = edtProjectSetupCompleteDatePropertiesCloseUp
            Width = 100
          end
          object edtProjectSetupCompleteBy: TcxDBTextEdit
            Left = 284
            Top = 23
            DataBinding.DataField = 'ProjectSetupCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 65
          end
        end
      end
    end
    object pnlProductLinesSummary: TPanel
      Left = 1
      Top = 24
      Width = 419
      Height = 189
      Align = alTop
      TabOrder = 2
      object gbProductLines: TGroupBox
        Left = 1
        Top = 1
        Width = 417
        Height = 187
        Align = alClient
        Caption = 'Product Lines Summary'
        TabOrder = 0
        object grdPLSummary: TcxGrid
          Left = 19
          Top = 14
          Width = 377
          Height = 169
          TabOrder = 0
          object tvPLSummary: TcxGridDBTableView
            DataController.DataSource = dsProductLineSummary
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            object tvPLSummaryJobID: TcxGridDBColumn
              Caption = 'Job ID'
              DataBinding.FieldName = 'JobID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvPLSummaryProductLine: TcxGridDBColumn
              Caption = 'Product Line'
              DataBinding.FieldName = 'ProductLine'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
              Width = 100
            end
            object tvPLSummarySortOrder: TcxGridDBColumn
              Caption = 'Sort Order'
              DataBinding.FieldName = 'SortOrder'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvPLSummaryStageDate: TcxGridDBColumn
              Caption = 'Stage'
              DataBinding.FieldName = 'StageDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
            object tvPLSummaryStage: TcxGridDBColumn
              Caption = 'Current Stage'
              DataBinding.FieldName = 'Stage'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
              Caption = 'Commit.'
              DataBinding.FieldName = 'CommittedDeliveryDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
            object tvPLSummaryOffered: TcxGridDBColumn
              DataBinding.FieldName = 'Offered'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
          end
          object lvPLSummary: TcxGridLevel
            GridView = tvPLSummary
          end
        end
      end
    end
  end
  object qryJobContacts: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9',CASE WHEN JD.PCProjectTypeID =  1 THEN '#39'Sales ' +
      'Agent'#39' ELSE '#39'Owner'#39' END AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC.Billing' +
      'Contact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC' +
      ' ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'S' +
      'ELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9 +
      #9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9 +
      ',CASE WHEN JD.PCProjectTypeID =  1 THEN '#39'Purchasing Agent'#39' ELSE ' +
      #39'Contractor'#39' END AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.BillingContact' +
      #13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.' +
      'ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SEL' +
      'ECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',' +
      'LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39 +
      'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.BillingContact' +
      #13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.' +
      'ID = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13 +
      #10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name' +
      #13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13 +
      #10#9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.BillingContact'#13#10 +
      #9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID' +
      ' = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT ' +
      #13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.P' +
      'hone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobS' +
      'uper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJ' +
      'obData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Rol' +
      'e_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS Rol' +
      'eType'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9 +
      #9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WH' +
      'ERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9 +
      ',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.' +
      'Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS ' +
      'Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOI' +
      'N Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE JD.ID = @JO' +
      'BID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13 +
      #10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Na' +
      'me'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS Sort'#13#10#9#9',LC.B' +
      'illingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 384
    Top = 404
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 416
    Top = 404
  end
  object pmClearContacts: TPopupMenu
    Left = 632
    Top = 409
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmProjectDetails.conMPCS
    Parameters = <>
    Left = 600
    Top = 407
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 100
    Top = 626
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 524
    Top = 132
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsBusiness: TDataSource
    DataSet = qryBusiness
    Left = 513
    Top = 274
  end
  object qryBusiness: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'Select ID, Name'#13#10'From Contractor'#13#10'ORDER BY NAME'
    Parameters = <>
    Left = 480
    Top = 273
  end
  object datJobInfo: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Sales_Initial AS SalesRep'#13#10#9',JD.PDSSalesRep'#13#10#9',JD.Job_Name'#13#10#9 +
      ',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor' +
      #13#10#9',C.BuilderInitials'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.J' +
      'ob_Location'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Target_GrnFldr_Complete_' +
      'DT'#13#10#9',JD.Customer_Expected_Delivery'#13#10#9',JD.Committed_Delivery_Dat' +
      'e'#13#10#9',JD.Target_Finalized_Amount'#13#10#9',JD.Target_Final_LF'#13#10#9',JD.JobS' +
      'tatus'#13#10#9',JD.RequestApplianceBid'#13#10#9',JD.NoApplianceBidReasonID'#13#10#9',' +
      'JD.ReasonForNoApplianceBid'#13#10#9',JD.RequestCounterTopBid'#13#10#9',JD.NoCo' +
      'unterTopBidReasonID'#13#10#9',JD.ReasonForNoCounterTopBid'#13#10#9',JD.Request' +
      'TileBid'#13#10#9',JD.NoTileBidReasonID'#13#10#9',JD.ReasonForNoTileBid'#13#10#9',JD.R' +
      'equestFloorBid'#13#10#9',JD.NoFloorBidReasonID'#13#10#9',JD.ReasonForNoFloorBi' +
      'd'#13#10#9',JD.RequestDesignBid'#13#10#9',JD.NoDesignBidReasonID'#13#10#9',JD.ReasonF' +
      'orNoDesignBid'#13#10#9',JD.RequestWindowBid'#13#10#9',JD.NoWindowBidReasonID'#13#10 +
      #9',JD.ReasonForNoWindowBid'#13#10#9',JD.CabinetBudget'#13#10#9',JD.Deposit_Rece' +
      'ived'#13#10#9',JD.Deposit_Amount'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Approved_Sale' +
      's'#13#10#9',JD.Green_Folder_Completed'#13#10#9',JD.JobFolderLink'#13#10#9',JD.PriceSc' +
      'heduleID'#13#10#9',JD.BillingContactID'#13#10#9',JD.AccountManagerID'#13#10#9',JD.Rol' +
      'e_Contractor'#13#10#9',JD.ProjectID'#13#10#9',JD.pd_pctPM'#13#10#9',JD.LF_SIZE'#13#10#9',JD.' +
      'PCProjectTypeID'#13#10#9',JD.SalesProbability'#13#10#9',ROUND(CAST(DATEDIFF(DD' +
      ', GETDATE(),JD.Customer_Expected_Delivery) AS FLOAT)/ 7,1,1) AS ' +
      'CustExpDelvWks '#13#10#9',CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',CTL.Street_N' +
      'um'#13#10#9',CTL.Street_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus' +
      #13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10#9',CTL.Comments'#13#10#9',CTL.LFbid'#13#10#9',CTL.bid' +
      'submitted'#13#10#9',CTL.BidBy'#13#10#9',CTL.bidamount'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL' +
      '.Closet_Bid_Amount'#13#10#9',CTL.loggedin'#13#10#9',CTL.LoggedInBy'#13#10#9',CTL.Lead' +
      'LoginBy'#13#10#9',CTL.LeadLoginDate'#13#10#9',CTL.LeadCompleteBy'#13#10#9',CTL.LeadCo' +
      'mpleteDate'#13#10#9',CTL.AccountManagerNotes'#13#10#9',CTL.bidresultdate'#13#10#9',CT' +
      'L.Number_Of_Units'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog ' +
      'CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID' +
      ' = JD.ContractorID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 50
    Top = 294
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 50
    Top = 346
  end
  object datFollowUp: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    AfterPost = datFollowUpAfterPost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 
      'SELECT '#13#10#9' ID'#13#10#9',fielda'#13#10#9',JobID'#13#10#9',datelogged'#13#10#9',userlogged'#13#10#9',' +
      'chagefrom'#13#10#9',Contact'#13#10#9',why'#13#10#9',changeto'#13#10#9',wonum'#13#10#9',StatusID'#13#10#9',' +
      'Blank'#13#10#9',JobID_New'#13#10#9',ActionTaken'#13#10#9',FollowUpSource'#13#10#9',ProductTy' +
      'pe'#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = :JobID'#13#10'ORDER BY datelogge' +
      'd DESC'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 103
    Top = 591
  end
  object datCabinet: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    AfterOpen = datCabinetAfterOpen
    OnNewRecord = datCabinetNewRecord
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contractor'#13#10#9',JD.Desc' +
      'ription'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.deposit_received' +
      #13#10#9',JD.sales_Field_Measure'#13#10#9',JD.final_Field_Measure'#13#10#9',JD.role_' +
      'contractor'#13#10#9',JD.role_Buyer'#13#10#9',JD.role_Owner'#13#10#9',JD.role_JobSuper' +
      #13#10#9',JD.Role_Designer'#13#10#9',JD.ContractorID'#13#10#9',JD.Sales_amount'#13#10#9',JD' +
      '.LF_Size'#13#10#9',JD.Customer_Expected_Delivery'#13#10#9',JD.Target_GrnFldr_C' +
      'omplete_DT'#13#10#9',JD.Target_Finalized_Amount'#13#10#9',JD.Target_Final_LF'#13#10 +
      #9',JD.Design_Deposit_Received'#13#10#9',JD.Design_Deposit_Amount'#13#10#9',JD.D' +
      'eposit_Invoiced'#13#10#9',JD.Deposit_Amount'#13#10#9',JD.Approved_Sales'#13#10#9',JD.' +
      'CabinetBudget'#13#10#9',JD.InstallScorecardDate'#13#10#9',JD.Shipped'#13#10#9',JD.Com' +
      'mitted_Delivery_Date'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Finalized_Sales_Amoun' +
      't'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Green_Folder_Completed'#13#10#9',JD.Close' +
      'd_by_Mfg'#13#10#9',JD.ApplianceProviderID'#13#10#9',JD.PriceScheduleID'#13#10#9',JD.S' +
      'alesProbability'#13#10#9',JD.BillingContactID'#13#10#9',CTL.Comments'#13#10#9',CTL.bi' +
      'dlogtype'#13#10#9',CTL.BidBy'#13#10#9',CTL.BidDueDate'#13#10#9',CTL.bidsubmitted'#13#10#9',C' +
      'TL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Am' +
      'ount'#13#10#9',CTL.LeadLoginDate'#13#10#9',CTL.LeadLoginBy'#13#10#9',CTL.LeadComplete' +
      'By'#13#10#9',CTL.LeadCompleteDate'#13#10#9',CTL.AccountManagerNotes'#13#10#9',CTL.log' +
      'gedin'#13#10#9',CTL.LoggedInBy'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customte' +
      'amlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 106
    Top = 294
  end
  object dsCabinet: TDataSource
    DataSet = datCabinet
    Left = 106
    Top = 346
  end
  object qryProductLineRole: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(25) = :UserID'#13#10'SELECT '#13#10#9'CASE '#13#10#9#9'WHEN I' +
      'SNULL(U.AllowProductLine,0) = 1 THEN '#39'IsSupervisor'#39#13#10#9#9'WHEN SR.U' +
      'serID IS NOT NULL THEN '#39'IsSales'#39#13#10#9'END AS ProductLineRole'#13#10'FROM ' +
      'gasBinder.dbo.Users U'#13#10#9'LEFT OUTER JOIN mpcs.dbo.SalesReps SR ON' +
      ' SR.UserID = U.UserID'#13#10'WHERE U.UserID = @USERID AND U.Status = '#39 +
      'Enabled'#39#13#10#9'AND (CASE '#13#10#9#9'WHEN ISNULL(U.AllowProductLine,0) = 1 T' +
      'HEN '#39'IsSupervisor'#39#13#10#9#9'WHEN SR.UserID IS NOT NULL THEN '#39'IsSales'#39#13 +
      #10#9'END'#13#10') IS NOT NULL '
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 6
        Value = 'DavidT'
      end>
    Left = 56
    Top = 523
  end
  object qryJobStatus: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT JobStatus '#13#10'FROM JobStatus'#13#10'ORDER BY SortOrder'
    Parameters = <>
    Left = 213
    Top = 728
  end
  object dsJobStatus: TDataSource
    DataSet = qryJobStatus
    Left = 245
    Top = 728
  end
  object qryMethodOfContactJobs: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactJobs'#13#10
    Parameters = <>
    Left = 384
    Top = 640
  end
  object dsMethodOfContactJobs: TDataSource
    DataSet = qryMethodOfContactJobs
    Left = 416
    Top = 640
  end
  object qryContractorInfo: TADODataSet
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Contractor'#13#10'WHERE ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 280
    Top = 233
  end
  object qryRecipients: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT eMail'#13#10'FROM gasBinder.dbo.Users '#13#10'WHERE Status = '#39'ENABLED' +
      #39' AND eMail IS NOT NULL '#13#10#9'AND ((UserInitials = :UserID) OR (Not' +
      'ifyNewJob = 1 )) '
    Parameters = <
      item
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 5
        Value = Null
      end>
    Left = 408
    Top = 569
  end
  object qryContactInfo: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 448
    Top = 569
  end
  object datOPSFollowUps: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    BeforePost = datOPSFollowUpsBeforePost
    OnNewRecord = datOPSFollowUpsNewRecord
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',JobID'#13#10#9',ProductLineID'#13#10#9',LoggedInBy'#13#10#9',LoggedIn' +
      'Date'#13#10#9',Contact'#13#10#9',FollowUpDate'#13#10#9',FollowUpNotes'#13#10#9',FollowUpSour' +
      'ce'#13#10#9',ActionTakenID'#13#10'FROM Operations_FollowUp'#13#10'WHERE JobID = :Jo' +
      'bID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 591
  end
  object dsOPSFollowUps: TDataSource
    DataSet = datOPSFollowUps
    Left = 136
    Top = 623
  end
  object qrySpecHome: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM SpecHome'
    Parameters = <>
    Left = 320
    Top = 391
  end
  object dsSpecHome: TDataSource
    DataSet = qrySpecHome
    Left = 352
    Top = 391
  end
  object qryPaidAmount: TADODataSet
    LockType = ltReadOnly
    CommandText = 
      'SELECT SUM(Amount) AS PaidAmount'#13#10'FROM CustomerPayments'#13#10'WHERE P' +
      'roductLineID = :ProductLineID AND ProductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 232
    Top = 428
  end
  object qryProjectList: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ProjectName'#13#10#9',BuilderID'#13#10'FROM ProductProjects'#13#10 +
      'WHERE BuilderID = :ContractorID '#13#10#9'OR ID IN (2,371,373)'#13#10'ORDER B' +
      'Y ProjectName'#13#10#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 529
    Top = 544
  end
  object dsProjectList: TDataSource
    DataSet = qryProjectList
    Left = 528
    Top = 576
  end
  object datProductionProcess: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    OnNewRecord = datProductionProcessNewRecord
    CommandText = 
      'SELECT PP.* , CTL.Number_Of_Units'#13#10'FROM Production_Process PP'#13#10#9 +
      'INNER JOIN customteamlog CTL ON CTL.jobnum = PP.JobID'#13#10'WHERE PP.' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 672
    Top = 268
  end
  object dsProductionProcess: TDataSource
    DataSet = datProductionProcess
    Left = 672
    Top = 324
  end
  object datProjectData: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    OnNewRecord = datProjectDataNewRecord
    CommandText = 'SELECT *'#13#10'FROM PCProjectData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 202
    Top = 350
  end
  object dsProjectData: TDataSource
    DataSet = datProjectData
    Left = 202
    Top = 402
  end
  object qryBidandMerch: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    Filter = 'EmployeeStatus = '#39'Active'#39
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',EL.Fi' +
      'rstName'#13#10#9',EL.FullName'#13#10#9',EL.Department'#13#10#9',EL.JobTitle'#13#10#9',ISNULL' +
      '(U.ProductionBidandMerch,0) AS BidandMerchPM'#13#10#9',ISNULL(U.Product' +
      'ionOP,0) AS OrderProcessingPM'#13#10#9',ISNULL(U.ProductionDES,0) AS PC' +
      'TDesigner'#13#10#9',EL.EmployeeStatus'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INN' +
      'ER JOIN HR.dbo.vEmployeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHE' +
      'RE ISNULL(U.ProductionBidandMerch,0) = 1 AND  EL.ID IN (SELECT E' +
      'mployeeID FROM DesEngDeptEmployees WHERE DepartmentID = 11)'#13#10'ORD' +
      'ER BY EL.PCTUserID'#13#10
    Parameters = <>
    Left = 200
    Top = 107
  end
  object dsBidandMerch: TDataSource
    DataSet = qryBidandMerch
    Left = 232
    Top = 107
  end
  object updCustomTeamLog: TADOCommand
    CommandText = 
      'UPDATE CustomTeamLog '#13#10#9'SET NextFollowupDate = :Date '#13#10'WHERE Job' +
      'Num = :JobID'
    Connection = dmProjectDetails.conMPCS
    Parameters = <
      item
        Name = 'Date'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 329
    Top = 291
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 797
    Top = 305
    PixelsPerInch = 96
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styPCOStatus: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  object qryAllowSilver: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(AllowLotSales,0) AS AllowLotSales'#13#10'FROM gasBinder.' +
      'dbo.Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 473
    Top = 125
  end
  object qryArchitects: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, Customer_Type '#13#10'FROM Contractor '#13#10'WHERE Custome' +
      'r_Type = '#39'Architect'#39#13#10'ORDER BY Name'
    Parameters = <>
    Left = 489
    Top = 341
  end
  object dsArchitects: TDataSource
    DataSet = qryArchitects
    Left = 545
    Top = 341
  end
  object qryDesigners: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, Customer_Type '#13#10'FROM Contractor '#13#10'WHERE Custome' +
      'r_Type = '#39'Designer'#39#13#10'ORDER BY Name'
    Parameters = <>
    Left = 489
    Top = 397
  end
  object dsDesigners: TDataSource
    DataSet = qryDesigners
    Left = 545
    Top = 397
  end
  object datProductProject: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM ProductProjects'#13#10'WHERE ID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 305
    Top = 349
  end
  object dsProductProject: TDataSource
    DataSet = datProductProject
    Left = 305
    Top = 405
  end
  object qryArchitectDesignerPlans: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'DECLARE @ARCHIDOC VARCHAR(500)'#13#10'D' +
      'ECLARE @DESINDOC VARCHAR(500)'#13#10#13#10'SELECT TOP 1 @ARCHIDOC = FileNa' +
      'me'#13#10'FROM ArchitectDesignerPlans'#13#10'WHERE JobID = @JOBID '#13#10#9'AND Pla' +
      'nType = '#39'Architectural'#39#13#10'ORDER BY DocumentDate DESC'#13#10#13#10'SELECT TO' +
      'P 1 @DESINDOC = FileName'#13#10'FROM ArchitectDesignerPlans'#13#10'WHERE Job' +
      'ID = @JOBID '#13#10#9'AND PlanType = '#39'Designer'#39#13#10'ORDER BY DocumentDate ' +
      'DESC'#13#10#13#10'SELECT @ARCHIDOC AS ArchitecturalDoc, @DESINDOC AS Desig' +
      'nerDoc'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 416124
      end>
    Left = 409
    Top = 265
  end
  object dsArchitectDesignerPlans: TDataSource
    DataSet = qryArchitectDesignerPlans
    Left = 441
    Top = 265
  end
  object qryProjectBidRevision: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 JobID'#13#10#9',BidRevision'#13#10#9',BidDate'#13#10#9',BidAmount'#13#10#9',Bid' +
      'LF'#13#10#9',CASE WHEN ISNULL(BidLF,0) = 0 THEN NULL ELSE BidAmount / B' +
      'idLF END AS BidPricePerLF'#13#10#9',ArchitectDesignerPlansID'#13#10#9',TakeOff' +
      'Set'#13#10#9',Proposal'#13#10#9',FileName'#13#10#9',Comments'#13#10'FROM ProjectBidRevision' +
      's'#13#10'WHERE JobID = :JobID'#13#10'ORDER BY BidRevision DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 227
    Top = 617
  end
  object dsProjectBidRevision: TDataSource
    DataSet = qryProjectBidRevision
    Left = 227
    Top = 673
  end
  object qryBidRevisionCount: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT COUNT(ID) AS BidRevisionCoun' +
      't'#13#10'FROM ProjectBidRevisions'#13#10'WHERE JobID = @JOBID'
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end>
    Left = 267
    Top = 625
  end
  object qryChangeOrders: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'SELECT TOP 1 FileName AS ChangeOr' +
      'derFileName'#13#10'FROM ChangeOrders'#13#10'WHERE JobID = @JOBID '#13#10'ORDER BY ' +
      'DocumentDate DESC'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 416124
      end>
    Left = 409
    Top = 321
  end
  object dsChangeOrders: TDataSource
    DataSet = qryChangeOrders
    Left = 441
    Top = 321
  end
  object qryPCProjectData: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobID, ConstructionDocs'#13#10'FROM PCProjectData'#13#10'WHERE JobID ' +
      '= :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 547
    Top = 657
  end
  object datPCOs: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ID'#13#10#9',ProjectID'#13#10#9',Description'#13#10#9',PCONumber'#13#10#9',CompleteDa' +
      'te'#13#10#9',PCOAssignedDate'#13#10#9',ROW_NUMBER() OVER(ORDER BY ID) - 1 AS i' +
      'dx'#13#10'FROM PCOs'#13#10'WHERE ProjectID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1041
    Top = 546
  end
  object dsPCOs: TDataSource
    DataSet = datPCOs
    Left = 1073
    Top = 546
  end
  object datProductionData: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT JobID'#13#10#9',PCOID'#13#10#9',PlanID'#13#10'FROM PCProductionData'#13#10'WHERE Jo' +
      'bID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1019
    Top = 721
  end
  object dsProductionData: TDataSource
    DataSet = datProductionData
    Left = 1067
    Top = 721
  end
  object qryFrontBackEnd: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID'#13#10'DECLARE @PCOID INT = :PCOID' +
      #13#10#13#10'SELECT *'#13#10'FROM vPCOCategoryStatus'#13#10'WHERE ProjectID = @PROJEC' +
      'TID'#13#10#9'AND PCOID = @PCOID'
    Parameters = <
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = 29
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        Size = -1
        Value = 100
      end>
    Left = 1024
    Top = 664
  end
  object dsFrontBackEnd: TDataSource
    DataSet = qryFrontBackEnd
    Left = 1064
    Top = 664
  end
  object qryPCOStatus: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PCOProjectStatus'
    Parameters = <>
    Left = 800
    Top = 600
  end
  object qryProductLineSummary: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT =  :JobID'#13#10'DECLARE @PRODUCTS TABLE (JobID INT' +
      ', ProductLine VARCHAR(50), SortOrder INT, Offered BIT)'#13#10#13#10'INSERT' +
      ' INTO @PRODUCTS VALUES (@JOBID, '#39'Design Service'#39',1,0)'#13#10'INSERT IN' +
      'TO @PRODUCTS VALUES (@JOBID, '#39'Cabinets'#39',2,0)'#13#10'INSERT INTO @PRODU' +
      'CTS VALUES (@JOBID, '#39'Solid Surface'#39',3,0)'#13#10'INSERT INTO @PRODUCTS ' +
      'VALUES (@JOBID, '#39'Tile'#39',4,0)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBI' +
      'D, '#39'Wood'#39',5,0)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID, '#39'Carpet'#39',6' +
      ',0)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID, '#39'Appliance'#39',7,0)'#13#10'INS' +
      'ERT INTO @PRODUCTS VALUES (@JOBID, '#39'Window Covering'#39',8,0)'#13#10#13#10'SEL' +
      'ECT PL.JobID'#13#10#9',PL.ProductLine'#13#10#9',PL.SortOrder'#13#10#9',ISNULL(RECS.St' +
      'age, '#39'No Bid'#39') As Stage'#13#10#9',RECS.StageDate'#13#10#9',RECS.CommittedDeliv' +
      'eryDate'#13#10#9',CASE '#13#10#9#9'WHEN PL.ProductLine = '#39'Design Service'#39' THEN ' +
      'PP.DesignServicesOffered '#13#10#9#9'WHEN PL.ProductLine = '#39'Cabinets'#39' TH' +
      'EN PP.CabinetsOffered '#13#10#9#9'WHEN PL.ProductLine = '#39'Solid Surface'#39' ' +
      'THEN PP.SolidSurfacesOffered '#13#10#9#9'WHEN PL.ProductLine = '#39'Tile'#39' TH' +
      'EN PP.TileOffered '#13#10#9#9'WHEN PL.ProductLine = '#39'Wood'#39' THEN PP.WoodO' +
      'ffered '#13#10#9#9'WHEN PL.ProductLine = '#39'Carpet'#39' THEN PP.CarpetOffered ' +
      #13#10#9#9'WHEN PL.ProductLine = '#39'Appliance'#39' THEN PP.AppliancesOffered ' +
      #13#10#9#9'WHEN PL.ProductLine = '#39'Window Covering'#39' THEN PP.WindowCoveri' +
      'ngsOffered '#13#10#9'END AS Offered'#13#10'FROM @PRODUCTS PL'#13#10#9'LEFT OUTER JOI' +
      'N Production_Process PP ON PP.JobID = @JOBID'#13#10#9'LEFT OUTER JOIN'#13#10 +
      #9#9'('#13#10#9#9'SELECT '#13#10#9#9#9' JD.ID AS JobID'#13#10#9#9#9',CS.CabinetJobStage AS St' +
      'age'#13#10#9#9#9',CS.CabinetJobStageDate AS StageDate'#13#10#9#9#9','#39'Cabinets'#39' AS ' +
      'ProductLine'#13#10#9#9#9',JD.Committed_Delivery_Date AS CommittedDelivery' +
      'Date'#13#10#9#9'FROM PCJobData JD'#13#10#9#9#9'INNER JOIN vCabinetStage CS ON CS.' +
      'ID = JD.ID'#13#10#9#9'WHERE JD.ID = @JOBID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9' ' +
      'AJ.JobID'#13#10#9#9#9',S.ApplianceStage'#13#10#9#9#9',S.ApplianceStageDate'#13#10#9#9#9','#39'A' +
      'ppliance'#39#13#10#9#9#9',AJ.DeliveryInstall_Scheduled'#13#10#9#9'FROM Appliance_Jo' +
      'bs AJ'#13#10#9#9#9'INNER JOIN vApplianceStage S ON S.App_Job_ID = AJ.App_' +
      'Job_ID'#13#10#9#9'WHERE AJ.JobID = @JOBID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9' C' +
      'T.JobID'#13#10#9#9#9',S.CounterTopStage'#13#10#9#9#9',S.CounterTopStageDate'#13#10#9#9#9','#39 +
      'Solid Surface'#39#13#10#9#9#9',CT.DeliveryInstall_Scheduled'#13#10#9#9'FROM Counter' +
      'Top_Jobs CT'#13#10#9#9#9'INNER JOIN vCounterTopStage S ON S.ID = CT.ID'#13#10#9 +
      #9'WHERE CT.JobID = @JOBID'#13#10#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9' CT.JobID' +
      #13#10#9#9#9',S.TileStage'#13#10#9#9#9',S.TileStageDate'#13#10#9#9#9','#39'Tile'#39#13#10#9#9#9',CT.Deliv' +
      'eryInstall_Scheduled'#13#10#9#9'FROM Tile_Jobs CT'#13#10#9#9#9'INNER JOIN vTileSt' +
      'age S ON S.ID = CT.ID'#13#10#9#9'WHERE CT.JobID = @JOBID'#13#10#13#10#9#9'UNION ALL'#13 +
      #10#9#9'SELECT '#13#10#9#9#9' CT.JobID'#13#10#9#9#9',S.WoodStage'#13#10#9#9#9',S.WoodStageDate'#13#10 +
      #9#9#9','#39'Wood'#39#13#10#9#9#9',CT.DeliveryInstall_Scheduled'#13#10#9#9'FROM Wood_Jobs C' +
      'T'#13#10#9#9#9'INNER JOIN vWoodStage S ON S.ID = CT.ID'#13#10#9#9'WHERE CT.JobID ' +
      '= @JOBID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9' CT.JobID'#13#10#9#9#9',S.CarpetStag' +
      'e'#13#10#9#9#9',S.CarpetStageDate'#13#10#9#9#9','#39'Carpet'#39#13#10#9#9#9',CT.DeliveryInstall_S' +
      'cheduled'#13#10#9#9'FROM Carpet_Jobs CT'#13#10#9#9#9'INNER JOIN vCarpetStage S ON' +
      ' S.ID = CT.ID'#13#10#9#9'WHERE CT.JobID = @JOBID'#13#10#13#10#9#9'UNION ALL'#13#10#9#9'SELEC' +
      'T '#13#10#9#9#9' CT.JobID'#13#10#9#9#9',S.WindowStage'#13#10#9#9#9',S.WindowStageDate'#13#10#9#9#9',' +
      #39'Window Covering'#39#13#10#9#9#9',CT.DeliveryInstall_Scheduled'#13#10#9#9'FROM Wind' +
      'ow_Jobs CT'#13#10#9#9#9'INNER JOIN vWindowStage S ON S.ID = CT.ID'#13#10#9#9'WHER' +
      'E CT.JobID = @JOBID'#13#10#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9' CT.JobID'#13#10#9#9#9 +
      ',S.WindowStage'#13#10#9#9#9',S.WindowStageDate'#13#10#9#9#9','#39'Design Service'#39#13#10#9#9#9 +
      ',CT.DeliveryInstall_Scheduled'#13#10#9#9'FROM Design_Jobs CT'#13#10#9#9#9'INNER J' +
      'OIN vWindowStage S ON S.ID = CT.ID'#13#10#9#9'WHERE CT.JobID = @JOBID'#13#10#9 +
      #9') RECS ON RECS.JobID = PL.JobID AND RECS.ProductLine = PL.Produ' +
      'ctLine'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 402717
      end>
    Left = 1291
    Top = 113
  end
  object dsProductLineSummary: TDataSource
    DataSet = qryProductLineSummary
    Left = 1291
    Top = 177
  end
  object srProductLines: TcxStyleRepository
    Left = 1371
    Top = 120
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
  end
  object qryDecision: TADODataSet
    Connection = dmProjectDetails.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PD.JobID'#13#10#9',PD.Decision'#13#10'FROM PCProjectData PD'#13#10'WHERE ' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 770
    Top = 387
  end
end
