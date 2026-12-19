inherited frmRequests: TfrmRequests
  Left = 2325
  Top = 8
  Caption = 'Request for Action Form'
  ClientHeight = 981
  ClientWidth = 650
  OnDestroy = FormDestroy
  ExplicitWidth = 664
  ExplicitHeight = 1021
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 964
    Width = 650
    Height = 17
    ExplicitTop = 963
    ExplicitWidth = 646
    ExplicitHeight = 17
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 650
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmPctToday.imgLstButtonGlyphs
    TabOrder = 1
    ExplicitWidth = 646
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
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 10
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 11
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 650
    Height = 84
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 646
    object lblJobnum: TcxLabel
      Left = 47
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 158
      Top = 25
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 272
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 23
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 270
      Top = 52
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbPart: TcxComboBox
      Left = 185
      Top = 24
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      OnEnter = cbPartEnter
      OnExit = cbPartExit
      OnKeyDown = cbPartKeyDown
      Width = 52
    end
    object edJobNum: TcxTextEdit
      Left = 85
      Top = 24
      TabOrder = 0
      OnExit = edJobNumExit
      Width = 67
    end
    object edContractor: TcxTextEdit
      Left = 85
      Top = 50
      Enabled = False
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      TabOrder = 7
      Width = 152
    end
    object edJobName: TcxTextEdit
      Left = 327
      Top = 51
      Enabled = False
      StyleDisabled.Color = clBtnFace
      TabOrder = 8
      Width = 152
    end
    object edSalesRep: TcxTextEdit
      Left = 327
      Top = 24
      Enabled = False
      StyleDisabled.Color = clBtnFace
      TabOrder = 9
      Width = 43
    end
  end
  object pnlRequestforAction: TJvCaptionPanel [3]
    Left = 0
    Top = 123
    Width = 650
    Height = 451
    Align = alTop
    Buttons = []
    Caption = 'Request Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 646
    object lblJobDelay: TLabel
      Left = 266
      Top = 31
      Width = 104
      Height = 13
      Caption = 'Will Cause Job Delay?'
    end
    object Label4: TLabel
      Left = 75
      Top = 31
      Width = 32
      Height = 13
      Caption = 'Billable'
    end
    object lblRequestCause: TLabel
      Left = 33
      Top = 139
      Width = 73
      Height = 13
      Caption = 'Request Cause'
    end
    object lblDiscussed: TLabel
      Left = 282
      Top = 58
      Width = 88
      Height = 13
      Caption = 'Solution Discussed'
    end
    object lblCustApproved: TLabel
      Left = 274
      Top = 85
      Width = 96
      Height = 13
      Caption = 'Customer Approved'
    end
    object Label6: TLabel
      Left = 275
      Top = 113
      Width = 95
      Height = 13
      Caption = 'Requested Logistics'
    end
    object Label1: TLabel
      Left = 518
      Top = 40
      Width = 95
      Height = 13
      Caption = 'Documents/Pictures'
      WordWrap = True
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 223
      Width = 642
      Height = 221
      Enabled = False
      TabOrder = 10
      object gvRequests: TcxGridDBTableView
        OnKeyDown = gvRequestsKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvRequestsCanFocusRecord
        OnEditing = gvRequestsEditing
        OnEditKeyDown = gvRequestsEditKeyDown
        DataController.DataSource = dmPctToday.dsRequests
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvRequestsType
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvRequestsColumnHeaderClick
        object gvRequestsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestswoID: TcxGridDBColumn
          DataBinding.FieldName = 'woID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'Detail Package'
            'Extra Material'
            'Measure'
            'P/U Material'
            'Remake'
            'Repair'
            'Sales Request'
            'Pricing')
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object gvRequestsComments: TcxGridDBColumn
          Caption = 'Detailed Description'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 400
        end
        object gvRequestsRoom_Num: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'Room_Num'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvRequestsCab_Num: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Cab_Num'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvRequests
      end
    end
    object lblWhoRequested: TcxLabel
      Left = 34
      Top = 56
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 72
      AnchorX = 106
    end
    object lblProblemArises: TcxLabel
      Left = 7
      Top = 111
      Caption = 'Initial Request Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 99
      AnchorX = 106
    end
    object edProblemArises: TcxDBDateEdit
      Left = 112
      Top = 109
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 3
      Width = 100
    end
    object lblRequestTurnedIn: TcxLabel
      Left = 245
      Top = 137
      Caption = 'Request Turned Into WO'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 125
      AnchorX = 370
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 376
      Top = 28
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      TabOrder = 6
      Width = 50
    end
    object cbBillable: TcxDBComboBox
      Left = 112
      Top = 28
      DataBinding.DataField = 'Cust_Request_Billable'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 0
      Width = 50
    end
    object cbRequestCause: TcxDBComboBox
      Left = 112
      Top = 136
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Sales Giveaway'
        'Add-on')
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 4
      OnExit = cbRequestCauseExit
      Width = 100
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 376
      Top = 55
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      TabOrder = 7
      Width = 100
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 376
      Top = 82
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      TabOrder = 8
      Width = 100
    end
    object cbLogistics: TcxDBComboBox
      Left = 376
      Top = 109
      DataBinding.DataField = 'Cust_Request_Logistics'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.Items.Strings = (
        'Delivery Only'
        'Install Only'
        'Delivery/Install'
        'To Salesperson'
        'To Supervisor'
        'Customer Service'
        'Ship via Mail'
        'Will Call')
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 9
      Width = 100
    end
    object cxLabel1: TcxLabel
      Left = 31
      Top = 83
      Caption = 'Contact Phone'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 106
    end
    object edWhoRequestedPhone: TcxDBTextEdit
      Left = 112
      Top = 82
      DataBinding.DataField = 'Who_Requested_Phone'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 2
      Width = 100
    end
    object edRequestTurnedIn: TcxTextEdit
      Left = 376
      Top = 136
      Enabled = False
      TabOrder = 15
      OnExit = edJobNumExit
      Width = 100
    end
    object edWhoRequested: TcxDBComboBox
      Left = 112
      Top = 55
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Sales Giveaway'
        'Add-on')
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 1
      OnEnter = edWhoRequestedEnter
      OnExit = edWhoRequestedExit
      Width = 100
    end
    object btnRFAadd: TBitBtn
      Left = 517
      Top = 135
      Width = 50
      Height = 21
      Hint = 'Add files to the above list.'
      Caption = 'Add'
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 16
      OnClick = btnRFAaddClick
    end
    object btnRFAremove: TBitBtn
      Left = 573
      Top = 135
      Width = 50
      Height = 21
      Hint = 'Remove files from the above list'
      Caption = 'Del'
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        300033FFFFFF3333377739999993333333333777777F3333333F399999933333
        3300377777733333337733333333333333003333333333333377333333333333
        3333333333333333333F333333333333330033333F33333333773333C3333333
        330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
        333333377F33333333FF3333C333333330003333733333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 17
      OnClick = btnRFAremoveClick
    end
    object lbFileList: TListBox
      Left = 517
      Top = 82
      Width = 106
      Height = 49
      ItemHeight = 13
      TabOrder = 18
    end
    object hlRFAlink: TcxDBHyperLinkEdit
      Left = 517
      Top = 55
      TabStop = False
      DataBinding.DataField = 'woLinktoRFA'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Properties.Prefix = ''
      Style.BorderStyle = ebsOffice11
      Style.Color = clBtnFace
      TabOrder = 19
      Width = 106
    end
    object lblComments: TcxLabel
      Left = 52
      Top = 165
      Caption = 'Comments'
    end
    object memComments: TcxDBMemo
      Left = 112
      Top = 164
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 5
      Height = 49
      Width = 159
    end
  end
  object pnlRequest: TJvCaptionPanel [4]
    Left = 0
    Top = 574
    Width = 650
    Height = 112
    Align = alTop
    Buttons = []
    Caption = 'Process Improvement:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitWidth = 646
    object Label5: TLabel
      Left = 244
      Top = 26
      Width = 77
      Height = 13
      Caption = 'Error Comments'
    end
    object Label3: TLabel
      Left = 24
      Top = 26
      Width = 82
      Height = 13
      Caption = 'Main Department'
    end
    object cxLabel2: TcxLabel
      Left = 34
      Top = 51
      Caption = 'Discovered By'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 72
      AnchorX = 106
    end
    object edDiscoveredBy: TcxDBTextEdit
      Left = 112
      Top = 50
      DataBinding.DataField = 'Error_DiscoveredBy'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = clWhite
      TabOrder = 1
      Width = 100
    end
    object cxLabel3: TcxLabel
      Left = 42
      Top = 78
      Caption = 'Reported By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 106
    end
    object edReportedBy: TcxDBTextEdit
      Left = 112
      Top = 77
      DataBinding.DataField = 'Error_ReportedBy'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      Style.Color = clWhite
      TabOrder = 3
      Width = 100
    end
    object cbMainDept: TcxDBComboBox
      Left = 112
      Top = 23
      DataBinding.DataField = 'Error_MainDept'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      Properties.Items.Strings = (
        'Sales'
        'Manufacturing'
        'Outside Services'
        'Office'
        'Unknown')
      Properties.OnEditValueChanged = cbBillablePropertiesEditValueChanged
      TabOrder = 4
      Width = 100
    end
    object memErrorComments: TcxDBMemo
      Left = 330
      Top = 23
      DataBinding.DataField = 'Error_Comments'
      DataBinding.DataSource = dmPctToday.dsWorkorder2
      Enabled = False
      TabOrder = 5
      Height = 75
      Width = 293
    end
  end
  object JvCaptionPanel9: TJvCaptionPanel [5]
    Left = 0
    Top = 686
    Width = 650
    Height = 278
    Align = alBottom
    Buttons = []
    Caption = 'Follow-up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 5
    ExplicitTop = 685
    ExplicitWidth = 646
    object cxGrid2: TcxGrid
      Left = 1
      Top = 24
      Width = 634
      Height = 239
      Align = alClient
      Enabled = False
      TabOrder = 0
      ExplicitWidth = 630
      object gvRequestNotes: TcxGridDBTableView
        OnKeyDown = gvRequestNotesKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvRequestNotesCanFocusRecord
        OnEditing = gvRequestNotesEditing
        OnEditKeyDown = gvRequestNotesEditKeyDown
        DataController.DataSource = dmPctToday.dsRequestNotes
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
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
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvRequestNotesColumnHeaderClick
        object gvRequestNotesLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvRequestNotesUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object gvRequestNotesContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvRequestNotesComments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object gvRequestNotesFollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'NewWorkOrderDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGrid2Level1: TcxGridLevel
        GridView = gvRequestNotes
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 208
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 240
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 176
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 236
    Top = 168
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 564
    Top = 63
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmPctToday.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 382
    Top = 3
  end
end
