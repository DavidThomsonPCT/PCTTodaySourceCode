object frmOldJobLeadDEF: TfrmOldJobLeadDEF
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
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1014
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 106
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmNewJobLeadsReport.imgList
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
        Action = acSave
        ParentShowHint = False
        ShowHint = True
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
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 98
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object pnlJobData: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1014
    Height = 288
    Align = alTop
    Buttons = []
    Caption = 'Job Data'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblLead_Number: TLabel
      Left = 55
      Top = 25
      Width = 63
      Height = 13
      Caption = 'Lead Number'
    end
    object lblCustomer_Name: TLabel
      Left = 42
      Top = 47
      Width = 76
      Height = 13
      Caption = 'Customer Name'
    end
    object lblContractor: TLabel
      Left = 66
      Top = 70
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object lblProject_Type: TLabel
      Left = 57
      Top = 92
      Width = 61
      Height = 13
      Caption = 'Project Type'
    end
    object lblJobName: TLabel
      Left = 71
      Top = 115
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object lblAssigned_Sales_Person: TLabel
      Left = 11
      Top = 137
      Width = 107
      Height = 13
      Caption = 'Assigned Sales Person'
    end
    object lblLogin_Date: TLabel
      Left = 41
      Top = 160
      Width = 77
      Height = 13
      Caption = 'Lead Login Date'
    end
    object lblLogged_In_By: TLabel
      Left = 29
      Top = 183
      Width = 89
      Height = 13
      Caption = 'Lead Logged In By'
    end
    object lblStreet_Num: TLabel
      Left = 382
      Top = 25
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object lblStreet_Name: TLabel
      Left = 363
      Top = 47
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object lblCity: TLabel
      Left = 363
      Top = 69
      Width = 60
      Height = 13
      Caption = 'Job Location'
    end
    object lblLead_Provider: TLabel
      Left = 357
      Top = 92
      Width = 66
      Height = 13
      Caption = 'Lead Provider'
    end
    object lblLead_Type: TLabel
      Left = 373
      Top = 114
      Width = 50
      Height = 13
      Caption = 'Lead Type'
    end
    object lblLead_Category: TLabel
      Left = 352
      Top = 136
      Width = 71
      Height = 13
      Caption = 'Lead Category'
    end
    object lblLead_Source: TLabel
      Left = 364
      Top = 159
      Width = 59
      Height = 13
      Caption = 'Lead Source'
    end
    object Label1: TLabel
      Left = 706
      Top = 25
      Width = 73
      Height = 13
      Caption = 'Customer Type'
    end
    object Label2: TLabel
      Left = 709
      Top = 47
      Width = 70
      Height = 13
      Caption = 'Scope of Work'
    end
    object Label3: TLabel
      Left = 759
      Top = 70
      Width = 19
      Height = 13
      Caption = 'Size'
    end
    object lblJob_Number_Assigned_Date: TLabel
      Left = 679
      Top = 92
      Width = 100
      Height = 13
      Caption = 'Job # Assigned Date'
    end
    object lblJobNum: TLabel
      Left = 684
      Top = 115
      Width = 95
      Height = 13
      Caption = 'Converted to Job #'
    end
    object lblLead_Closed_Reason: TLabel
      Left = 682
      Top = 137
      Width = 97
      Height = 13
      Caption = 'Lead Closed Reason'
    end
    object lblLead_Closed_Date: TLabel
      Left = 695
      Top = 160
      Width = 84
      Height = 13
      Caption = 'Lead Closed Date'
    end
    object lblClosedBy: TLabel
      Left = 706
      Top = 183
      Width = 73
      Height = 13
      Caption = 'Lead Closed By'
    end
    object edLead_Number: TcxDBMaskEdit
      Left = 124
      Top = 22
      DataBinding.DataField = 'Lead_Number'
      DataBinding.DataSource = dsJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 175
    end
    object edCustomer_Name: TcxDBTextEdit
      Left = 124
      Top = 44
      DataBinding.DataField = 'Customer_Name'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerRequired
      TabOrder = 1
      Width = 175
    end
    object cbContractor: TcxDBLookupComboBox
      Left = 124
      Top = 67
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractors
      TabOrder = 2
      Width = 175
    end
    object cbProject_Type: TcxDBComboBox
      Left = 124
      Top = 89
      DataBinding.DataField = 'Project_Type'
      DataBinding.DataSource = dsJobLeads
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
      TabOrder = 3
      Width = 175
    end
    object edJobName: TcxDBTextEdit
      Left = 124
      Top = 112
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 4
      Width = 175
    end
    object cbAssignedSalesPerson: TcxDBComboBox
      Left = 124
      Top = 134
      DataBinding.DataField = 'Assigned_Sales_Person'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Style.StyleController = cxEditStyleControllerRequired
      TabOrder = 5
      Width = 175
    end
    object cbLogin_Date: TcxDBDateEdit
      Left = 124
      Top = 157
      TabStop = False
      DataBinding.DataField = 'Login_Date'
      DataBinding.DataSource = dsJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 6
      Width = 175
    end
    object edLogged_In_By: TcxDBTextEdit
      Left = 124
      Top = 180
      TabStop = False
      DataBinding.DataField = 'Logged_In_By'
      DataBinding.DataSource = dsJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 7
      Width = 175
    end
    object edStreet_Num: TcxDBTextEdit
      Left = 429
      Top = 22
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 8
      Width = 175
    end
    object edtStreetName: TcxDBTextEdit
      Left = 429
      Top = 44
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 9
      Width = 175
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 429
      Top = 89
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 10
      Width = 175
    end
    object cbLead_Type: TcxDBComboBox
      Left = 429
      Top = 112
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dsJobLeads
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
      TabOrder = 11
      OnClick = cbLead_CategoryClick
      Width = 175
    end
    object cbLead_Category: TcxDBComboBox
      Left = 429
      Top = 134
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dsJobLeads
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
      TabOrder = 12
      OnClick = cbLead_CategoryClick
      Width = 175
    end
    object cbLead_Source: TcxDBComboBox
      Left = 429
      Top = 157
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.Sorted = True
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      Style.Color = 8421631
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 13
      Width = 175
    end
    object cbCustomerType: TcxDBComboBox
      Left = 785
      Top = 22
      DataBinding.DataField = 'CustomerType'
      DataBinding.DataSource = dsJobLeads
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
      TabOrder = 14
      Width = 175
    end
    object cbScopeOfWork: TcxDBComboBox
      Left = 785
      Top = 44
      DataBinding.DataField = 'ScopeOfWork'
      DataBinding.DataSource = dsJobLeads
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
      TabOrder = 15
      Width = 175
    end
    object cbSize: TcxDBComboBox
      Left = 785
      Top = 67
      DataBinding.DataField = 'Size'
      DataBinding.DataSource = dsJobLeads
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
      TabOrder = 16
      Width = 175
    end
    object cbJob_Number_Assigned_Date: TcxDBDateEdit
      Left = 785
      Top = 89
      DataBinding.DataField = 'Job_Number_Assigned_Date'
      DataBinding.DataSource = dsJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 17
      Width = 175
    end
    object cbLead_Closed_Reason: TcxDBLookupComboBox
      Left = 785
      Top = 134
      DataBinding.DataField = 'Lead_Closed_Reason'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Close_Reason_ID'
      Properties.ListColumns = <
        item
          FieldName = 'Close_Reason'
        end>
      Properties.ListOptions.GridLines = glHorizontal
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsClosedReason
      Properties.OnCloseUp = cbLead_Closed_ReasonPropertiesCloseUp
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      TabOrder = 18
      Width = 175
    end
    object cbLead_Closed_Date: TcxDBDateEdit
      Left = 785
      Top = 157
      DataBinding.DataField = 'Lead_Closed_Date'
      DataBinding.DataSource = dsJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = clBtnFace
      Style.StyleController = cxEditStyleControllerNormal
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      OnEditing = cbLead_Closed_DateEditing
      Width = 175
    end
    object gbGeneralComments: TGroupBox
      Left = 1
      Top = 201
      Width = 1006
      Height = 80
      Align = alBottom
      Caption = 'General Comments'
      TabOrder = 20
      object memoComments: TcxDBMemo
        Left = 2
        Top = 15
        Align = alClient
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsJobLeads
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
        Width = 1002
      end
    end
    object cbCity: TcxDBLookupComboBox
      Left = 429
      Top = 66
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      Properties.OnEditValueChanged = edCustomer_NamePropertiesEditValueChanged
      TabOrder = 21
      Width = 175
    end
    object edClosedBy: TcxDBTextEdit
      Left = 785
      Top = 180
      DataBinding.DataField = 'Lead_Closed_By'
      DataBinding.DataSource = dsJobLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 175
    end
    object edJobNum: TcxDBHyperLinkEdit
      Left = 785
      Top = 112
      Cursor = crHandPoint
      DataBinding.DataField = 'Job_Number_Assigned'
      DataBinding.DataSource = dsJobLeads
      Properties.Alignment.Horz = taCenter
      Properties.Prefix = ''
      Style.BorderColor = clBtnShadow
      Style.Color = clBtnFace
      TabOrder = 23
      OnClick = edJobNumClick
      Width = 175
    end
  end
  object pnlContactInfo: TJvCaptionPanel
    Left = 0
    Top = 329
    Width = 1014
    Height = 250
    Align = alTop
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 1006
      Height = 178
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvContacts: TcxGridDBTableView
        OnDblClick = tvContactsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvContactsCellClick
        DataController.DataSource = dsContacts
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
    object Panel1: TPanel
      Left = 1
      Top = 202
      Width = 1006
      Height = 41
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object Shape1: TShape
        Left = 192
        Top = 6
        Width = 65
        Height = 30
        Brush.Color = clSkyBlue
      end
      object lblContractorColor: TLabel
        Left = 264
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
      object Shape2: TShape
        Left = 520
        Top = 6
        Width = 65
        Height = 30
        Brush.Color = clMoneyGreen
      end
      object lblNewLeadColor: TLabel
        Left = 592
        Top = 11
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
  end
  object pnlFollowUpInfo: TJvCaptionPanel
    Left = 0
    Top = 579
    Width = 1014
    Height = 232
    Align = alClient
    Buttons = []
    Caption = 'FollowUp Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 1006
      Height = 201
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFollowUps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsFollowUps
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
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsLogin_Date: TcxGridDBColumn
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
        object tvFollowUpsUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'User_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
        object tvFollowUpsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvFollowUpsComments: TcxGridDBColumn
          Caption = 'Job Status'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 584
        end
        object tvFollowUpsFollowUp_Date: TcxGridDBColumn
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
        object tvFollowUpsPriority: TcxGridDBColumn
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
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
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
  object ActionList1: TActionList
    Images = dmNewJobLeadsReport.imgList
    OnUpdate = ActionList1Update
    Left = 352
    Top = 272
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dsJobLeads: TDataSource
    DataSet = datJobLeads
    Left = 209
    Top = 274
  end
  object dsContacts: TDataSource
    DataSet = qryContacts
    Left = 200
    Top = 441
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 192
    Top = 699
  end
  object datJobLeads: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    CursorType = ctStatic
    BeforePost = datJobLeadsBeforePost
    OnNewRecord = datJobLeadsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Leads_NewJobLeads '#13#10'WHERE Lead_Number = :LeadNum' +
      'ber'
    Parameters = <
      item
        Name = 'LeadNumber'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 145
    Top = 266
  end
  object qryContacts: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE (Contact_Type = '#39'New Lead' +
      #39' AND Lead_Number = :LeadNumber)'
    Parameters = <
      item
        Name = 'LeadNumber'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 144
    Top = 409
  end
  object datFollowUps: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    AfterPost = datFollowUpsAfterPost
    OnNewRecord = datFollowUpsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Leads_NewJobLeadsFollowup'#13#10'WHERE Lead_Number = :' +
      'LeadNumber'
    Parameters = <
      item
        Name = 'LeadNumber'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 136
    Top = 667
  end
  object qryContractors: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID, Name'#13#10'FROM Contractor'
    Parameters = <>
    Left = 296
    Top = 411
  end
  object qrySalesRep: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT SalesRep '#13#10'FROM SalesReps '#13#10'WHERE Active = 1 '#13#10'O' +
      'RDER BY SalesRep'
    Parameters = <>
    Left = 440
    Top = 411
  end
  object qryCities: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Cities'#13#10
    Parameters = <>
    Left = 720
    Top = 419
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 296
    Top = 451
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 720
    Top = 467
  end
  object qryLeadsContacts: TADODataSet
    Connection = dmcontacts.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Name '#13#10'FROM Leads_Contacts '#13#10'WHERE Contact_Type ' +
      '= '#39'Trade Partner'#39#13#10'ORDER BY Name'
    Parameters = <>
    Left = 592
    Top = 417
  end
  object qryJobs: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ' +
      'ELSE CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobnumPart'#13#10'FRO' +
      'M PCJobData '#13#10'WHERE Finalized_Sales IS NOT NULL'#13#10'ORDER BY JobNum' +
      ' , Part'
    Parameters = <>
    Left = 592
    Top = 465
  end
  object qryClosedReason: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Lead_Close_Reasons'#13#10
    Parameters = <>
    Left = 841
    Top = 266
  end
  object dsClosedReason: TDataSource
    DataSet = qryClosedReason
    Left = 905
    Top = 266
  end
end
