object frmNJLDataEntry: TfrmNJLDataEntry
  Left = 1982
  Top = 204
  Caption = 'New Job Leads Data Entry'
  ClientHeight = 811
  ClientWidth = 1014
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1014
    Height = 42
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton1'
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
    object ToolButton3: TToolButton
      Left = 50
      Top = 0
      Width = 7
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnCancel: TToolButton
      Left = 57
      Top = 0
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 98
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnNewRecord: TToolButton
      Left = 106
      Top = 0
      Hint = 'Create a new job lead'
      Caption = 'New Record'
      Enabled = False
      ImageIndex = 9
      ParentShowHint = False
      ShowHint = True
      OnClick = btnNewRecordClick
    end
    object btnMigrateToBid: TToolButton
      Left = 147
      Top = 0
      Hint = 'Migrate Job Lead to a Bid'
      Caption = 'Migrate To Bid'
      ImageIndex = 21
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnMigrateToBidClick
    end
    object btnContractorFollowup: TToolButton
      Left = 188
      Top = 0
      Hint = 'Contractor followup history'
      Enabled = False
      ImageIndex = 25
      ParentShowHint = False
      ShowHint = True
      OnClick = btnContractorFollowupClick
    end
    object btnBidFollowup: TToolButton
      Left = 229
      Top = 0
      Hint = 'Bid followup history'
      Enabled = False
      ImageIndex = 26
      ParentShowHint = False
      ShowHint = True
      OnClick = btnBidFollowupClick
    end
  end
  object gbJobData: TGroupBox
    Left = 0
    Top = 42
    Width = 1014
    Height = 199
    Align = alTop
    Caption = 'Job Data'
    TabOrder = 1
    object lblLead_Number: TLabel
      Left = 69
      Top = 17
      Width = 63
      Height = 13
      Caption = 'Lead Number'
    end
    object lblLogin_Date: TLabel
      Left = 55
      Top = 152
      Width = 77
      Height = 13
      Caption = 'Lead Login Date'
    end
    object lblLogged_In_By: TLabel
      Left = 43
      Top = 175
      Width = 89
      Height = 13
      Caption = 'Lead Logged In By'
    end
    object lblCustomer_Name: TLabel
      Left = 56
      Top = 39
      Width = 76
      Height = 13
      Caption = 'Customer Name'
    end
    object lblContractor: TLabel
      Left = 80
      Top = 62
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object lblCity: TLabel
      Left = 387
      Top = 61
      Width = 60
      Height = 13
      Caption = 'Job Location'
    end
    object lblAssigned_Sales_Person: TLabel
      Left = 25
      Top = 129
      Width = 107
      Height = 13
      Caption = 'Assigned Sales Person'
    end
    object lblProject_Type: TLabel
      Left = 71
      Top = 84
      Width = 61
      Height = 13
      Caption = 'Project Type'
    end
    object lblLead_Category: TLabel
      Left = 376
      Top = 128
      Width = 71
      Height = 13
      Caption = 'Lead Category'
    end
    object lblLead_Source: TLabel
      Left = 388
      Top = 151
      Width = 59
      Height = 13
      Caption = 'Lead Source'
    end
    object lblJob_Number_Assigned_Date: TLabel
      Left = 703
      Top = 84
      Width = 100
      Height = 13
      Caption = 'Job # Assigned Date'
    end
    object lblLead_Closed_Date: TLabel
      Left = 719
      Top = 152
      Width = 84
      Height = 13
      Caption = 'Lead Closed Date'
    end
    object lblLead_Closed_Reason: TLabel
      Left = 706
      Top = 129
      Width = 97
      Height = 13
      Caption = 'Lead Closed Reason'
    end
    object lblLead_Provider: TLabel
      Left = 381
      Top = 84
      Width = 66
      Height = 13
      Caption = 'Lead Provider'
    end
    object lblLead_Type: TLabel
      Left = 397
      Top = 106
      Width = 50
      Height = 13
      Caption = 'Lead Type'
    end
    object lblJobNum: TLabel
      Left = 708
      Top = 107
      Width = 95
      Height = 13
      Caption = 'Converted to Job #'
    end
    object lblJobName: TLabel
      Left = 85
      Top = 107
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object lblStreet_Name: TLabel
      Left = 387
      Top = 39
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object lblClosedBy: TLabel
      Left = 730
      Top = 175
      Width = 73
      Height = 13
      Caption = 'Lead Closed By'
    end
    object lblStreet_Num: TLabel
      Left = 406
      Top = 17
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object Label1: TLabel
      Left = 730
      Top = 17
      Width = 73
      Height = 13
      Caption = 'Customer Type'
    end
    object Label2: TLabel
      Left = 733
      Top = 39
      Width = 70
      Height = 13
      Caption = 'Scope of Work'
    end
    object Label3: TLabel
      Left = 783
      Top = 62
      Width = 19
      Height = 13
      Caption = 'Size'
    end
    object cbJob_Number_Assigned_Date: TcxDBDateEdit
      Left = 809
      Top = 81
      DataBinding.DataField = 'Job_Number_Assigned_Date'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 12
      Width = 175
    end
    object cbLead_Closed_Date: TcxDBDateEdit
      Left = 809
      Top = 149
      DataBinding.DataField = 'Lead_Closed_Date'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = clBtnFace
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 15
      OnEditing = cbLead_Closed_DateEditing
      Width = 175
    end
    object cbLogin_Date: TcxDBDateEdit
      Left = 138
      Top = 149
      TabStop = False
      DataBinding.DataField = 'Login_Date'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 17
      Width = 175
    end
    object cbAssignedSalesPerson: TcxDBComboBox
      Left = 138
      Top = 126
      DataBinding.DataField = 'Assigned_Sales_Person'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerRequired
      TabOrder = 7
      Width = 175
    end
    object cbLead_Category: TcxDBComboBox
      Left = 453
      Top = 126
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Existing Contractor'
        'New Contractor'
        'Owner'
        'Trade Partner'
        'Magazine'
        'Signage'
        'Other Marketing'
        'Other Lead Sources'
        'Unknown')
      Properties.OnCloseUp = cbLead_CategoryPropertiesCloseUp
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 10
      OnClick = cbLead_CategoryClick
      Width = 175
    end
    object cbLead_Source: TcxDBComboBox
      Left = 453
      Top = 149
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 11
      Width = 175
    end
    object cbProject_Type: TcxDBComboBox
      Left = 138
      Top = 81
      DataBinding.DataField = 'Project_Type'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Additional'
        'Commercial'
        'Custom'
        'Infill'
        'Multi-Family'
        'Production'
        'Rebuild'
        'Remodel'
        'Samples')
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 2
      Width = 175
    end
    object edLead_Number: TcxDBMaskEdit
      Left = 138
      Top = 14
      DataBinding.DataField = 'Lead_Number'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 0
      Width = 175
    end
    object edLogged_In_By: TcxDBTextEdit
      Left = 138
      Top = 172
      TabStop = False
      DataBinding.DataField = 'Logged_In_By'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 18
      Width = 175
    end
    object edCustomer_Name: TcxDBTextEdit
      Left = 138
      Top = 36
      DataBinding.DataField = 'Customer_Name'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerRequired
      TabOrder = 1
      Width = 175
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 453
      Top = 81
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 8
      Width = 175
    end
    object cbLead_Type: TcxDBComboBox
      Left = 453
      Top = 104
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Referral'
        'Marketing'
        'Prospecting'
        'Other')
      Properties.OnCloseUp = cbLead_TypePropertiesCloseUp
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 9
      OnClick = cbLead_CategoryClick
      Width = 175
    end
    object edJobnum: TcxDBTextEdit
      Left = 809
      Top = 104
      TabStop = False
      DataBinding.DataField = 'Job_Number_Assigned'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 13
      Width = 175
    end
    object edJobName: TcxDBTextEdit
      Left = 138
      Top = 104
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 3
      Width = 175
    end
    object edClosedBy: TcxDBTextEdit
      Left = 809
      Top = 172
      TabStop = False
      DataBinding.DataField = 'Lead_Closed_By'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 16
      OnEditing = cbLead_Closed_DateEditing
      Width = 175
    end
    object cbLead_Closed_Reason: TcxDBLookupComboBox
      Left = 809
      Top = 126
      DataBinding.DataField = 'Lead_Closed_Reason'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Close_Reason_ID'
      Properties.ListColumns = <
        item
          FieldName = 'Close_Reason'
        end>
      Properties.ListSource = dmLeads.dsLeadCloseReasons
      Properties.OnCloseUp = cbLead_Closed_ReasonPropertiesCloseUp
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      TabOrder = 14
      Width = 175
    end
    object cbCity: TcxDBComboBox
      Left = 453
      Top = 59
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 6
      Width = 175
    end
    object edtStreetName: TcxDBTextEdit
      Left = 453
      Top = 36
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 5
      Width = 175
    end
    object edStreet_Num: TcxDBTextEdit
      Left = 453
      Top = 14
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 4
      Width = 175
    end
    object cbCustomerType: TcxDBComboBox
      Left = 809
      Top = 14
      DataBinding.DataField = 'CustomerType'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Existing Contractor'
        'Existing Owner'
        'Prospect Contractor'
        'Prospect Owner')
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 19
      Width = 175
    end
    object cbScopeOfWork: TcxDBComboBox
      Left = 809
      Top = 36
      DataBinding.DataField = 'ScopeOfWork'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Bathroom'
        'Bookshelf'
        'Closet'
        'Kitchen'
        'Media Center'
        'Office'
        'Vanity'
        'Wet Bar'
        'Whole House')
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 20
      Width = 175
    end
    object cbSize: TcxDBComboBox
      Left = 809
      Top = 59
      DataBinding.DataField = 'Size'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Large'
        'Medium'
        'Small'
        'Very Large'
        'Very Small')
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 21
      Width = 175
    end
    object cbContractor: TcxDBLookupComboBox
      Left = 138
      Top = 59
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dmLeads.dsContractorLookup
      Properties.OnEditValueChanged = cbContractorPropertiesEditValueChanged
      TabOrder = 22
      OnClick = cbContractorClick
      Width = 175
    end
  end
  object gbGeneralComments: TGroupBox
    Left = 0
    Top = 241
    Width = 1014
    Height = 80
    Align = alTop
    Caption = 'General Comments'
    TabOrder = 2
    object memoComments: TcxDBMemo
      Left = 2
      Top = 15
      Align = alClient
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmLeads.dsNewJobLeads
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 63
      Width = 1010
    end
  end
  object gbContacts: TGroupBox
    Left = 0
    Top = 321
    Width = 1014
    Height = 217
    Align = alTop
    Caption = 'Contact Information'
    TabOrder = 3
    object pnlColorDescriptions: TPanel
      Left = 2
      Top = 168
      Width = 1010
      Height = 47
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 0
      object Shape1: TShape
        Left = 74
        Top = 10
        Width = 65
        Height = 30
        Brush.Color = clSkyBlue
      end
      object Shape2: TShape
        Left = 402
        Top = 10
        Width = 65
        Height = 30
        Brush.Color = clMoneyGreen
      end
      object lblContractorColor: TLabel
        Left = 146
        Top = 15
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
        Left = 474
        Top = 15
        Width = 155
        Height = 19
        Caption = '= Job Lead'#39's Contacts'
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
      Width = 1010
      Height = 153
      Align = alTop
      TabOrder = 1
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvContacts: TcxGridDBTableView
        OnDblClick = tvContactsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvContactsCellClick
        DataController.DataSource = dmLeads.dsContacts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Contact'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.OnGetContentStyle = grdContactsDBTableView1NameStylesGetContentStyle
        object tvContactsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 30
        end
        object tvContactsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvContactsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvContactsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactsFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          HeaderAlignmentHorz = taCenter
          Width = 237
        end
        object tvContactsLinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 30
        end
        object tvContactsCloseDate: TcxGridDBColumn
          DataBinding.FieldName = 'CloseDate'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvContactsContact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
      end
      object grdContactsDBTableView2: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
      end
      object lvContacts: TcxGridLevel
        GridView = tvContacts
      end
    end
  end
  object gbFollowup: TGroupBox
    Left = 0
    Top = 538
    Width = 1014
    Height = 273
    Align = alClient
    Caption = 'Followup Information'
    TabOrder = 4
    object grdFollowUp: TcxGrid
      Left = 2
      Top = 15
      Width = 1010
      Height = 256
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = grdFollowUpDBTableView1Editing
        DataController.DataSource = dmLeads.dsJobLeadsFollowUp
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        object grdFollowUpDBTableView1Login_Date: TcxGridDBColumn
          Caption = 'Log In Date'
          DataBinding.FieldName = 'Login_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
        object grdFollowUpDBTableView1User_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'User_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
        object grdFollowUpDBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object grdFollowUpDBTableView1Comments: TcxGridDBColumn
          Caption = 'Job Status'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 584
        end
        object grdFollowUpDBTableView1FollowUp_Date: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'FollowUp_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object grdFollowUpDBTableView1Priority: TcxGridDBColumn
          Caption = 'Follow-Up Priority'
          DataBinding.FieldName = 'Priority'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Low'
            'Medium'
            'High')
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = grdFollowUpDBTableView1
      end
    end
  end
  object cxEditStyleControllerNormal: TcxEditStyleController
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 696
    Top = 1
    PixelsPerInch = 96
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 440
    Top = 2
    PixelsPerInch = 96
    object styContractor: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object styNewLead: TcxStyle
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
    StyleFocused.Color = 8421631
    StyleHot.Color = clSkyBlue
    Left = 548
    Top = 1
    PixelsPerInch = 96
  end
  object qryGetContractorID: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID '#13#10'FROM Contractor '#13#10'WHERE Name = :Contractor'
    Parameters = <
      item
        Name = 'Contractor'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 648
    Top = 409
  end
end
