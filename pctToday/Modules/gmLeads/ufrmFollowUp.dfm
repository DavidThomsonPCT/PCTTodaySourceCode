object frmSalesForm: TfrmSalesForm
  Left = 1746
  Top = 152
  Caption = 'Bid Follow Up'
  ClientHeight = 764
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 968
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 0
    object Separator1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'Separator1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Hint = 'Post Data to the Database'
      Enabled = False
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 50
      Top = 0
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object Separator2: TToolButton
      Left = 91
      Top = 0
      Width = 10
      Caption = 'Separator2'
      ImageIndex = 2
      Style = tbsSeparator
      Visible = False
    end
    object btnReopenBid: TToolButton
      Left = 101
      Top = 0
      Hint = 'Re-open Bid'
      Caption = 'btnReopenBid'
      Enabled = False
      ImageIndex = 28
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnReopenBidClick
    end
    object btnReassignSalesRep: TToolButton
      Left = 142
      Top = 0
      Hint = 'Re-assign Bid to another sales person'
      Caption = 'btnReassignSalesRep'
      ImageIndex = 30
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnReassignSalesRepClick
    end
    object ToolButton1: TToolButton
      Left = 183
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 26
      Style = tbsSeparator
    end
    object btnContractorFollowUp: TToolButton
      Left = 191
      Top = 0
      Hint = 'Show Contractor Data Entry Form'
      Caption = 'btnContractorFollowUp'
      ImageIndex = 25
      ParentShowHint = False
      ShowHint = True
      OnClick = btnContractorFollowUpClick
    end
  end
  object gbJobData: TGroupBox
    Left = 0
    Top = 47
    Width = 968
    Height = 114
    Align = alTop
    Caption = 'Job Data'
    TabOrder = 1
    object lblJobNum: TLabel
      Left = 34
      Top = 20
      Width = 27
      Height = 13
      Caption = 'Job #'
    end
    object lblBuyer: TLabel
      Left = 34
      Top = 45
      Width = 27
      Height = 13
      Caption = 'Buyer'
    end
    object lblContractor: TLabel
      Left = 10
      Top = 92
      Width = 49
      Height = 13
      Caption = 'Contractor'
    end
    object lblCity: TLabel
      Left = 372
      Top = 69
      Width = 17
      Height = 13
      Caption = 'City'
    end
    object lblAssigned_Sales_Person: TLabel
      Left = 617
      Top = 20
      Width = 108
      Height = 13
      Caption = 'Assigned Sales Person'
    end
    object lblProject_Type: TLabel
      Left = 664
      Top = 44
      Width = 60
      Height = 13
      Caption = 'Project Type'
    end
    object lblPart: TLabel
      Left = 150
      Top = 20
      Width = 19
      Height = 13
      Caption = 'Part'
    end
    object lblOwner: TLabel
      Left = 30
      Top = 69
      Width = 31
      Height = 13
      Caption = 'Owner'
    end
    object lblJob_Name: TLabel
      Left = 341
      Top = 92
      Width = 48
      Height = 13
      Caption = 'Job Name'
    end
    object lblteam: TLabel
      Left = 697
      Top = 69
      Width = 27
      Height = 13
      Caption = 'Team'
    end
    object lblSite_Ready_Date: TLabel
      Left = 646
      Top = 93
      Width = 78
      Height = 13
      Caption = 'Site Ready Date'
    end
    object lblStreet_Num: TLabel
      Left = 351
      Top = 19
      Width = 38
      Height = 13
      Caption = 'Street #'
    end
    object lblStreet_Name: TLabel
      Left = 330
      Top = 45
      Width = 59
      Height = 13
      Caption = 'Street Name'
    end
    object cbContractor: TcxDBComboBox
      Left = 71
      Top = 88
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 4
      Width = 175
    end
    object cbJob_Location: TcxDBComboBox
      Left = 401
      Top = 64
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 5
      Width = 150
    end
    object cbSales_Initial: TcxDBComboBox
      Left = 737
      Top = 16
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 7
      Width = 150
    end
    object edJobNum: TcxDBMaskEdit
      Left = 71
      Top = 16
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 0
      Width = 75
    end
    object edBuyer: TcxDBTextEdit
      Left = 71
      Top = 41
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 2
      Width = 175
    end
    object edPart: TcxDBMaskEdit
      Left = 176
      Top = 16
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 1
      Width = 70
    end
    object edOwner: TcxDBTextEdit
      Left = 71
      Top = 65
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 3
      Width = 175
    end
    object edJob_Name: TcxDBTextEdit
      Left = 401
      Top = 88
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 6
      Width = 150
    end
    object edteam: TcxDBTextEdit
      Left = 736
      Top = 65
      DataBinding.DataField = 'team'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 9
      Width = 150
    end
    object edSite_Ready_Date: TcxDBDateEdit
      Left = 736
      Top = 89
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Properties.ReadOnly = True
      Properties.OnInitPopup = edSite_Ready_DateEnter
      TabOrder = 10
      Width = 150
    end
    object cbProjectType: TcxDBComboBox
      Left = 737
      Top = 41
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 8
      Width = 150
    end
    object edStreet_Num: TcxDBTextEdit
      Left = 401
      Top = 16
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 11
      Width = 150
    end
    object edStreet_Name: TcxDBTextEdit
      Left = 401
      Top = 41
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 12
      Width = 150
    end
  end
  object gbFollowup: TGroupBox
    Left = 0
    Top = 529
    Width = 968
    Height = 235
    Align = alClient
    Caption = 'Follow-up Information'
    TabOrder = 4
    object grdFollowUp: TcxGrid
      Left = 2
      Top = 15
      Width = 964
      Height = 218
      Align = alClient
      TabOrder = 0
      object grdFollowUpDBTableView1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        OnEditing = grdPMFollowUpDBTableView1Editing
        DataController.DataSource = dmLeads.dsFollowUp
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        Styles.ContentOdd = styOddRow
        object grdFollowUpDBTableView1Login_Date: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'datelogged'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 132
        end
        object grdFollowUpDBTableView1User_Name: TcxGridDBColumn
          Caption = 'User Name'
          DataBinding.FieldName = 'userlogged'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Width = 112
        end
        object grdFollowUpDBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object grdFollowUpDBTableView1Comments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'why'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 501
        end
        object grdFollowUpDBTableView1FollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'changeto'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnEditValueChanged = grdFollowUpDBTableView1FollowUp_DatePropertiesEditValueChanged
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 85
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = grdFollowUpDBTableView1
      end
    end
  end
  object pnlBidInfo: TPanel
    Left = 0
    Top = 161
    Width = 968
    Height = 93
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object gbBidInfo: TGroupBox
      Left = 0
      Top = 0
      Width = 394
      Height = 93
      Align = alLeft
      Caption = 'Bid Information'
      TabOrder = 0
      object lblMarket: TLabel
        Left = 27
        Top = 19
        Width = 33
        Height = 13
        Caption = 'Market'
      end
      object lblNumberOfUnits: TLabel
        Left = 14
        Top = 44
        Width = 46
        Height = 13
        Caption = '# of Units'
      end
      object lblLFBid: TLabel
        Left = 229
        Top = 20
        Width = 30
        Height = 13
        Caption = 'Bid LF'
      end
      object lblBidDate: TLabel
        Left = 218
        Top = 44
        Width = 41
        Height = 13
        Caption = 'Bid Date'
      end
      object lblBidAmount: TLabel
        Left = 207
        Top = 68
        Width = 54
        Height = 13
        Caption = 'Bid Amount'
      end
      object lblBidType: TLabel
        Left = 18
        Top = 68
        Width = 42
        Height = 13
        Caption = 'Bid Type'
      end
      object edNumberOfUnits: TcxDBMaskEdit
        Left = 71
        Top = 40
        DataBinding.DataField = 'Number_Of_Units'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 1
        Width = 115
      end
      object edLFbid: TcxDBMaskEdit
        Left = 273
        Top = 16
        DataBinding.DataField = 'LFbid'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 3
        Width = 115
      end
      object edBidDate: TcxDBDateEdit
        Left = 273
        Top = 40
        DataBinding.DataField = 'bidsubmitted'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 4
        Width = 115
      end
      object edBidAmount: TcxDBCurrencyEdit
        Left = 273
        Top = 64
        DataBinding.DataField = 'bidamount'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.DecimalPlaces = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 5
        Width = 115
      end
      object cbMarkets: TcxDBComboBox
        Left = 71
        Top = 16
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 0
        Width = 115
      end
      object cbbidlogtype: TcxDBComboBox
        Left = 71
        Top = 64
        DataBinding.DataField = 'bidlogtype'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.Color = clBtnFace
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 2
        OnEditing = CannotEdit
        Width = 115
      end
    end
    object gbAwardedInformation: TGroupBox
      Left = 397
      Top = 0
      Width = 571
      Height = 93
      Align = alClient
      Caption = 'Close Bids'
      TabOrder = 1
      DesignSize = (
        571
        93)
      object lblBidResult: TLabel
        Left = 15
        Top = 20
        Width = 66
        Height = 13
        Caption = 'Close Reason'
      end
      object lblResultDate: TLabel
        Left = 29
        Top = 68
        Width = 52
        Height = 13
        Caption = 'Close Date'
      end
      object lblAwardedTo: TLabel
        Left = 275
        Top = 20
        Width = 58
        Height = 13
        Caption = 'Awarded To'
      end
      object lblAwardReason: TLabel
        Left = 284
        Top = 64
        Width = 49
        Height = 26
        Alignment = taRightJustify
        Caption = 'Close Comments'
        WordWrap = True
      end
      object cbBidResult: TcxDBComboBox
        Left = 89
        Top = 16
        DataBinding.DataField = 'bidresult'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.Items.Strings = (
          'Cont. Not Awarded'
          'Lost'
          'Never Built'
          'Never Bid'
          'Infill Sales'
          'Production Sales'
          'Transferred')
        Properties.OnChange = cbBidResultPropertiesChange
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 0
        OnClick = cbBidResultExit
        OnExit = cbBidResultExit
        Width = 115
      end
      object edResultDate: TcxDBDateEdit
        Left = 89
        Top = 64
        DataBinding.DataField = 'bidresultdate'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Properties.OnChange = edResultDatePropertiesChange
        Properties.OnPopup = edResultDatePropertiesPopup
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 1
        Width = 115
      end
      object memoAwardReason: TcxDBMemo
        Left = 340
        Top = 41
        Anchors = [akLeft, akTop, akRight]
        DataBinding.DataField = 'awardreason'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.ScrollBars = ssVertical
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 3
        OnExit = LostBidsExit
        Height = 46
        Width = 205
      end
      object cbAwardedTo: TcxDBComboBox
        Left = 339
        Top = 16
        DataBinding.DataField = 'awardedto'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.OnPopup = cbAwardedToPropertiesPopup
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 2
        OnClick = LostBidsExit
        OnEditing = cbAwardedToEditing
        OnExit = LostBidsExit
        Width = 150
      end
    end
    object JvxSplitter1: TJvxSplitter
      Left = 394
      Top = 0
      Width = 3
      Height = 93
      ControlFirst = gbBidInfo
      Align = alLeft
      BevelOuter = bvNone
    end
    object cbBidCloseDetail: TcxDBLookupComboBox
      Left = 486
      Top = 39
      DataBinding.DataField = 'Close_Detail_ID'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Detail'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmLeads.dsBidCloseDetail
      Properties.OnEditValueChanged = cbBidResultPropertiesChange
      Style.StyleController = cxEditStyleControllerNormal
      StyleHot.Color = clSkyBlue
      TabOrder = 3
      OnExit = cbBidCloseDetailExit
      Width = 163
    end
    object lblCloseDetail: TcxLabel
      Left = 418
      Top = 41
      Caption = 'Close Detail'
    end
  end
  object gbComments: TGroupBox
    Left = 0
    Top = 254
    Width = 968
    Height = 67
    Align = alTop
    Caption = 'Comments'
    TabOrder = 3
    object memoComments: TcxDBMemo
      Left = 2
      Top = 15
      Align = alClient
      DataBinding.DataField = 'comments'
      DataBinding.DataSource = dmLeads.dsJobInfo
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = memoCommentsPropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 0
      Height = 50
      Width = 964
    end
  end
  object gbContacts: TGroupBox
    Left = 0
    Top = 321
    Width = 968
    Height = 208
    Align = alTop
    Caption = 'Contact Information'
    TabOrder = 5
    object pnlColorDescriptions: TPanel
      Left = 2
      Top = 165
      Width = 964
      Height = 41
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 0
      object Shape1: TShape
        Left = 72
        Top = 6
        Width = 65
        Height = 30
        Brush.Color = clSkyBlue
      end
      object Shape2: TShape
        Left = 400
        Top = 6
        Width = 65
        Height = 30
        Brush.Color = clMoneyGreen
      end
      object lblContractorColor: TLabel
        Left = 144
        Top = 11
        Width = 166
        Height = 19
        Caption = '= Contractor'#39's Contacts'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblNewLeadColor: TLabel
        Left = 472
        Top = 11
        Width = 117
        Height = 19
        Caption = '= Job'#39's Contacts'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object grdContacts: TcxGrid
      Left = 2
      Top = 15
      Width = 964
      Height = 150
      Align = alClient
      TabOrder = 1
      object grdContactsDBTableView1: TcxGridDBTableView
        OnDblClick = grdContactsDBTableView1DblClick
        NavigatorButtons.ConfirmDelete = False
        OnCellClick = grdContactsDBTableView1CellClick
        OnEditing = grdContactsDBTableView1Editing
        DataController.DataSource = dmLeads.dsContacts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Contact'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.ScrollBars = ssVertical
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.OnGetContentStyle = grdContactsDBTableView1NameStylesGetContentStyle
        object grdContactsDBTableView1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 30
        end
        object grdContactsDBTableView1First_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 125
        end
        object grdContactsDBTableView1Last_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 125
        end
        object grdContactsDBTableView1Title: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 125
        end
        object grdContactsDBTableView1Phone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object grdContactsDBTableView1Cell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object grdContactsDBTableView1Fax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object grdContactsDBTableView1Email: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 250
        end
        object grdContactsDBTableView1LinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          Visible = False
          VisibleForCustomization = False
          Width = 30
        end
        object grdContactsDBTableView1CloseDate: TcxGridDBColumn
          DataBinding.FieldName = 'CloseDate'
          Visible = False
        end
        object grdContactsDBTableView1Contact_Type: TcxGridDBColumn
          DataBinding.FieldName = 'Contact_Type'
        end
      end
      object grdContactsDBTableView2: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
      end
      object grdContactsLevel1: TcxGridLevel
        GridView = grdContactsDBTableView1
      end
    end
  end
  object JvComputerInfoEx1: TJvComputerInfoEx
    Left = 294
    Top = 6
  end
  object cxEditStyleControllerNormal: TcxEditStyleController
    Style.Color = clWhite
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.Color = clBtnFace
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 544
    Top = 3
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 348
    Top = 4
    PixelsPerInch = 96
    object styContractor: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object styJob: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object cxEditStyleControllerRequired: TcxEditStyleController
    Style.Color = 8421631
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 436
    Top = 1
  end
end
