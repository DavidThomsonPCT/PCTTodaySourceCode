object frmBidLogDEF: TfrmBidLogDEF
  Left = 2656
  Top = 22
  Caption = 'Bid Log Data Entry'
  ClientHeight = 785
  ClientWidth = 1520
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
  object Splitter1: TSplitter
    Left = 1091
    Top = 297
    Height = 488
    Align = alRight
    ExplicitLeft = 832
    ExplicitTop = 48
    ExplicitHeight = 100
  end
  object pnlRight: TPanel
    Left = 1094
    Top = 297
    Width = 426
    Height = 488
    Align = alRight
    TabOrder = 0
    object sbCabinets: TScrollBox
      Left = 1
      Top = 1
      Width = 424
      Height = 486
      Align = alClient
      TabOrder = 0
      object pnlCabinets: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 420
        Height = 321
        Align = alTop
        Buttons = []
        Caption = 'Cabinets Process'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object Label1: TLabel
          Left = 39
          Top = 60
          Width = 54
          Height = 13
          Caption = 'Bid Amount'
        end
        object Label2: TLabel
          Left = 47
          Top = 68
          Width = 54
          Height = 13
          Caption = 'Bid Amount'
        end
        object Label3: TLabel
          Left = 36
          Top = 60
          Width = 54
          Height = 13
          Caption = 'Bid Amount'
        end
        object pnlProdCabBidProposal: TJvCaptionPanel
          Left = 1
          Top = 169
          Width = 412
          Height = 128
          Align = alTop
          Buttons = []
          BorderStyle = bsNone
          Caption = 'Bid/Proposal'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object LabelProd45: TLabel
            Left = 42
            Top = 25
            Width = 40
            Height = 13
            Caption = 'Bid Date'
          end
          object LabelProd46: TLabel
            Left = 28
            Top = 52
            Width = 54
            Height = 13
            Caption = 'Bid Amount'
          end
          object LabelProd5: TLabel
            Left = 54
            Top = 79
            Width = 28
            Height = 13
            Caption = 'Bid LF'
          end
          object LabelProd6: TLabel
            Left = 21
            Top = 106
            Width = 61
            Height = 13
            Caption = 'Bid Price / LF'
          end
          object LabelProd203: TLabel
            Left = 247
            Top = 25
            Width = 40
            Height = 13
            Caption = 'Login By'
          end
          object edtProdBidSubmitted: TcxDBDateEdit
            Tag = 2
            Left = 88
            Top = 22
            DataBinding.DataField = 'bidsubmitted'
            DataBinding.DataSource = dsCabinets
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.OnChange = edtBidSubmittedPropertiesChange
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 100
          end
          object edtProdBidAmount: TcxDBCurrencyEdit
            Tag = 2
            Left = 88
            Top = 49
            DataBinding.DataField = 'bidamount'
            DataBinding.DataSource = dsCabinets
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '$,0;($,0)'
            Properties.ReadOnly = False
            Properties.OnChange = edtBidAmountPropertiesChange
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 100
          end
          object edtProdBidLFbid: TcxDBCurrencyEdit
            Tag = 2
            Left = 88
            Top = 76
            DataBinding.DataField = 'LFbid'
            DataBinding.DataSource = dsCabinets
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            Properties.ReadOnly = False
            Properties.OnChange = edtBidAmountPropertiesChange
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 100
          end
          object edtProdBidPricePerLF: TcxCurrencyEdit
            Left = 88
            Top = 103
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 100
          end
          object edtProdCabBidBy: TcxDBTextEdit
            Left = 293
            Top = 22
            DataBinding.DataField = 'BidBy'
            DataBinding.DataSource = dsCabinets
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 83
          end
        end
        object pnlCabJobDescription: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 412
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Cabinet Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object edtCabDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsCabinets
            ParentShowHint = False
            Properties.ScrollBars = ssVertical
            ShowHint = False
            TabOrder = 0
            Height = 114
            Width = 404
          end
        end
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 297
    Width = 1091
    Height = 488
    Align = alClient
    TabOrder = 1
    object pnlFollowUp: TJvCaptionPanel
      Left = 1
      Top = 205
      Width = 1089
      Height = 282
      Align = alClient
      Buttons = []
      Caption = 'Follow-Up Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdFollowUps: TcxGrid
        Left = 1
        Top = 24
        Width = 1081
        Height = 251
        Align = alClient
        TabOrder = 0
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvFollowUps: TcxGridDBTableView
          OnCanFocusRecord = tvFollowUpsCanFocusRecord
          OnEditing = tvFollowUpsEditing
          OnEditKeyDown = tvFollowUpsEditKeyDown
          DataController.DataSource = dsFollowUp
          DataController.DetailKeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
          NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentOdd = dmProdSchedule.styOddRow
          OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
          OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
          object tvFollowUpsLogin_Date: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'datelogged'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            SortIndex = 0
            SortOrder = soDescending
            Width = 75
          end
          object tvFollowUpsUser_Name: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'userlogged'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 75
          end
          object tvFollowUpsFollowUpSource: TcxGridDBColumn
            Caption = 'Team'
            DataBinding.FieldName = 'FollowUpSource'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Cab'
              'APP'
              'SS'
              'FL'
              'DS'
              'WC')
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvFollowUpsContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvFollowUpsComments: TcxGridDBColumn
            Caption = 'Comments'
            DataBinding.FieldName = 'why'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 392
          end
          object tvFollowUpsActionTaken: TcxGridDBColumn
            Caption = 'Action Taken'
            DataBinding.FieldName = 'ActionTaken'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownWidth = 150
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'ActionTaken'
              end>
            Properties.ListSource = dsActionTaken
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvFollowUpsFollowUp_Date: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'changeto'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
        end
        object lvFollowUps: TcxGridLevel
          GridView = tvFollowUps
        end
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1089
      Height = 204
      Align = alTop
      Buttons = []
      BorderStyle = bsNone
      Caption = 'Job Contacts'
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
        Width = 1087
        Height = 179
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
          Styles.ContentOdd = dmProdSchedule.styOddRow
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
  end
  object pnlTop: TPanel
    Left = 0
    Top = 41
    Width = 1520
    Height = 256
    Align = alTop
    TabOrder = 2
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1518
      Height = 254
      Align = alClient
      Buttons = []
      Caption = 'Job Information:'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label4: TLabel
        Left = 573
        Top = 35
        Width = 43
        Height = 13
        Caption = 'Architect'
      end
      object Label20: TLabel
        Left = 574
        Top = 63
        Width = 42
        Height = 13
        Caption = 'Designer'
      end
      object lblJobnum: TcxLabel
        Left = 38
        Top = 33
        Caption = 'Job #'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        Transparent = True
        AnchorX = 70
      end
      object edJobnum: TcxDBTextEdit
        Left = 76
        Top = 32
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
        TabOrder = 0
        Width = 75
      end
      object lblPart: TcxLabel
        Left = 190
        Top = 33
        Caption = 'Part'
        TabOrder = 2
        Transparent = True
      end
      object lblContractor: TcxLabel
        Left = 14
        Top = 60
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        Transparent = True
        AnchorX = 70
      end
      object edtContractor: TcxDBTextEdit
        Left = 76
        Top = 59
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
        TabOrder = 4
        Width = 190
      end
      object lblJobName: TcxLabel
        Left = 19
        Top = 87
        Caption = 'Job Name'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        Transparent = True
        AnchorX = 70
      end
      object edJobName: TcxDBTextEdit
        Left = 76
        Top = 86
        TabStop = False
        DataBinding.DataField = 'Job_Name'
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
        TabOrder = 6
        Width = 190
      end
      object edPart: TcxDBTextEdit
        Left = 220
        Top = 32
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
        TabOrder = 7
        Width = 46
      end
      object cxLabel1: TcxLabel
        Left = 6
        Top = 114
        Caption = 'Job Location'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        Transparent = True
        AnchorX = 70
      end
      object edJobLocation: TcxDBTextEdit
        Left = 76
        Top = 113
        TabStop = False
        DataBinding.DataField = 'Job_Location'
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
        TabOrder = 9
        Width = 190
      end
      object cxLabel2: TcxLabel
        Left = 38
        Top = 141
        Caption = 'Stage'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        Transparent = True
        AnchorX = 70
      end
      object cxLabel3: TcxLabel
        Left = 346
        Top = 33
        Caption = '# of Units'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 11
        Transparent = True
      end
      object edNumUnits: TcxDBTextEdit
        Left = 404
        Top = 32
        DataBinding.DataField = 'Number_Of_Units'
        DataBinding.DataSource = dsCustomTeamLog
        Properties.Alignment.Horz = taCenter
        TabOrder = 12
        Width = 100
      end
      object cxLabel4: TcxLabel
        Left = 345
        Top = 60
        Caption = '# of Plans'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 13
        Transparent = True
      end
      object edNumPlans: TcxDBTextEdit
        Left = 404
        Top = 59
        DataBinding.DataField = 'NumOfPlans'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        TabOrder = 14
        Width = 100
      end
      object edNumModels: TcxDBTextEdit
        Left = 404
        Top = 86
        DataBinding.DataField = 'NumOfModels'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        TabOrder = 15
        Width = 100
      end
      object cxLabel6: TcxLabel
        Left = 337
        Top = 87
        Caption = '# of Models'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 16
        Transparent = True
      end
      object dbModelHome: TcxDBDateEdit
        Left = 404
        Top = 167
        DataBinding.DataField = 'ModelHomeStart'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 17
        Width = 100
      end
      object cxLabel7: TcxLabel
        Left = 309
        Top = 168
        Caption = 'Model Home Start'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 18
        Transparent = True
        AnchorX = 398
      end
      object cxLabel11: TcxLabel
        Left = 297
        Top = 114
        Caption = 'Home Sq. Ft. Range'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 19
        Transparent = True
      end
      object edHomeRange: TcxDBTextEdit
        Left = 404
        Top = 113
        DataBinding.DataField = 'HomeSqFtRange'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        TabOrder = 20
        Width = 100
      end
      object cxLabel12: TcxLabel
        Left = 287
        Top = 141
        Caption = 'Est. Sales Price Range'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 21
        Transparent = True
      end
      object edSalesRange: TcxDBTextEdit
        Left = 404
        Top = 140
        DataBinding.DataField = 'SalesPriceRange'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        TabOrder = 22
        Width = 100
      end
      object cbProdSalesInitial: TcxDBComboBox
        Left = 404
        Top = 194
        DataBinding.DataField = 'ProposalSalesInitial'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'JB'
          'PT')
        TabOrder = 23
        Width = 100
      end
      object cxLabel14: TcxLabel
        Left = 303
        Top = 195
        Caption = 'Project Sales Initial'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 24
        Transparent = True
        AnchorX = 398
      end
      object edtStage: TcxDBLookupComboBox
        Left = 76
        Top = 140
        DataBinding.DataField = 'Stage'
        DataBinding.DataSource = dsProductionProcess
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Name'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsStages
        TabOrder = 25
        Width = 190
      end
      object gbProductLines: TGroupBox
        Left = 1096
        Top = 24
        Width = 415
        Height = 223
        Align = alRight
        Caption = 'Product Lines Summary'
        TabOrder = 26
        object grdPLSummary: TcxGrid
          Left = 2
          Top = 15
          Width = 411
          Height = 206
          Align = alClient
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
            object tvPLSummaryProductSalesRep: TcxGridDBColumn
              Caption = 'Rep'
              DataBinding.FieldName = 'ProductSalesRep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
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
              Caption = 'Stage Date'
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
              Width = 110
            end
            object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
              Caption = 'Cmitd Delv'
              DataBinding.FieldName = 'CommittedDeliveryDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
          end
          object lvPLSummary: TcxGridLevel
            GridView = tvPLSummary
          end
        end
      end
      object cxLabel40: TcxLabel
        Left = 2
        Top = 168
        Caption = 'Project Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 27
        Transparent = True
      end
      object cbProjectID: TcxDBLookupComboBox
        Left = 76
        Top = 167
        DataBinding.DataField = 'ProjectID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectName'
          end>
        Properties.ListSource = dsProjectList
        TabOrder = 28
        Width = 190
      end
      object cbArchitectID: TcxDBLookupComboBox
        Left = 622
        Top = 32
        DataBinding.DataField = 'ArchitectID'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsArchitects
        StyleDisabled.TextColor = clWindowText
        TabOrder = 29
        Width = 190
      end
      object cbDesignerID: TcxDBLookupComboBox
        Left = 622
        Top = 59
        DataBinding.DataField = 'DesignerID'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDesigners
        StyleDisabled.TextColor = clWindowText
        TabOrder = 30
        Width = 190
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1520
    Height = 41
    Align = alTop
    TabOrder = 3
    DesignSize = (
      1520
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 274
      Height = 39
      Hint = 'View Designer'
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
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
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton5: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 26
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Hint = 'Admin'
        Caption = 'Admin'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton4: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnContractor: TToolButton
        Left = 141
        Top = 0
        Hint = 'View Contractor'
        Caption = 'View Contractor'
        ImageIndex = 32
        ParentShowHint = False
        ShowHint = True
        OnClick = btnContractorClick
      end
      object ToolButton2: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 25
        Style = tbsSeparator
      end
      object btnArcitect: TToolButton
        Left = 188
        Top = 0
        Hint = 'View Architect'
        Caption = 'View Architect'
        ImageIndex = 31
        OnClick = btnArcitectClick
      end
      object ToolButton3: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 27
        Style = tbsSeparator
      end
      object btnDesigner: TToolButton
        Left = 235
        Top = 0
        Hint = 'View Designer'
        Caption = 'View Designer'
        ImageIndex = 33
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDesignerClick
      end
    end
    object btnJobFolderLink: TButton
      Left = 295
      Top = 5
      Width = 65
      Height = 30
      Caption = 'Job Folder Link'
      TabOrder = 1
      WordWrap = True
      OnClick = btnJobFolderLinkClick
    end
    object btnCloseOut: TButton
      Left = 1400
      Top = 5
      Width = 65
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Close Out'
      TabOrder = 2
      OnClick = btnCloseOutClick
    end
  end
  object spUpdateProductionStages: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spUpdateProductionStages;1'
    Parameters = <>
    Left = 152
    Top = 672
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 555
    Top = 169
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 408
    Top = 8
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
  object qryActionTaken: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM FollowupActions'
      'ORDER BY ActionTaken')
    Left = 672
    Top = 594
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 672
    Top = 650
  end
  object datFollowUp: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 'SELECT * '#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 352372
      end>
    Left = 168
    Top = 492
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 168
    Top = 548
  end
  object qryStages: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT Name '#13#10'FROM Production_Reference '#13#10'WHERE Step is NULL '#13#10'O' +
      'RDER BY Stage, Step'
    Parameters = <>
    Left = 576
    Top = 596
  end
  object dsStages: TDataSource
    DataSet = qryStages
    Left = 576
    Top = 652
  end
  object datProductionProcess: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datProductionProcessNewRecord
    CommandText = 'SELECT * '#13#10'FROM Production_Process '#13#10'WHERE JobID = :JobID'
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
    Left = 56
    Top = 492
  end
  object dsProductionProcess: TDataSource
    DataSet = datProductionProcess
    Left = 56
    Top = 548
  end
  object datJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Job_Name'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Arc' +
      'hitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.Job_Location'#13#10#9',JD.JobFolderLink' +
      #13#10#9',CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Stree' +
      't_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10 +
      #9',CTL.Zip'#13#10#9',CTL.Comments'#13#10#9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CT' +
      'L.bidamount'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',CTL.lo' +
      'ggedin'#13#10#9',CTL.LoggedInBy'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customt' +
      'eamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ' +
      'ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 266
    Top = 70
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 266
    Top = 117
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT JobNum, Number_Of_Units, LFBid '#13#10'FROM customteamlog'#13#10'WHER' +
      'E JobNum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 264
    Top = 492
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 264
    Top = 548
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLineswithAM;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 40616
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Prepared = True
    Left = 556
    Top = 121
  end
  object srProductLines: TcxStyleRepository
    Left = 644
    Top = 128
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
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
  object cxEditRepository1: TcxEditRepository
    Left = 384
    Top = 686
    PixelsPerInch = 96
  end
  object qryJobContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC.Billi' +
      'ngContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts ' +
      'LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELE' +
      'CT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',L' +
      'C.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'C' +
      'ustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID ' +
      '= JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13 +
      #10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Ph' +
      'one'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSu' +
      'per'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJo' +
      'bData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role' +
      '_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID' +
      #13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',L' +
      'C.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS Role' +
      'Type'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9 +
      'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHE' +
      'RE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',' +
      'LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.E' +
      'mail'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS S' +
      'ort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN' +
      ' Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS Sort'#13#10#9#9',LC.Bi' +
      'llingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contac' +
      'ts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'S' +
      'ELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 280
    Top = 340
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 280
    Top = 388
  end
  object pmClearContacts: TPopupMenu
    Left = 352
    Top = 369
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmProdSchedule.dbMPCS
    Parameters = <>
    Left = 384
    Top = 367
  end
  object datCabinets: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datCabinetsAfterOpen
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
        Value = Null
      end>
    Left = 801
    Top = 128
  end
  object dsCabinets: TDataSource
    DataSet = datCabinets
    Left = 801
    Top = 184
  end
  object qryProductLineRole: TADODataSet
    Connection = dmProdSchedule.dbMPCS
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
    Left = 96
    Top = 219
  end
  object qryProjectList: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ProjectName'#13#10#9',BuilderID'#13#10'FROM ProductProjects'#13#10 +
      'WHERE BuilderID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 377
    Top = 328
  end
  object dsProjectList: TDataSource
    DataSet = qryProjectList
    Left = 376
    Top = 368
  end
  object qryArchitects: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, BusinessTypeID '#13#10'FROM Contractor'#13#10'WHERE Busines' +
      'sTypeID = 2 '#13#10'ORDER BY Name'
    Parameters = <>
    Left = 657
    Top = 386
  end
  object dsArchitects: TDataSource
    DataSet = qryArchitects
    Left = 689
    Top = 386
  end
  object qryDesigners: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, BusinessTypeID '#13#10'FROM Contractor'#13#10'WHERE Busines' +
      'sTypeID = 3'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 657
    Top = 442
  end
  object dsDesigners: TDataSource
    DataSet = qryDesigners
    Left = 689
    Top = 442
  end
end
