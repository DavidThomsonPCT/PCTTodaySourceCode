object frmRequestWorkOrderDEF: TfrmRequestWorkOrderDEF
  Left = 2325
  Top = 8
  Caption = 'Request for Action Form'
  ClientHeight = 800
  ClientWidth = 701
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 701
    Height = 84
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lblJobnum: TcxLabel
      Left = 47
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 192
      Top = 25
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 306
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
      Left = 304
      Top = 52
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtJobNum: TcxDBTextEdit
      Tag = 1
      Left = 85
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 77
    end
    object edtPart: TcxDBTextEdit
      Tag = 1
      Left = 222
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 53
    end
    object edtJobName: TcxDBTextEdit
      Tag = 1
      Left = 361
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 190
    end
    object edtSalesInitial: TcxDBTextEdit
      Tag = 1
      Left = 361
      Top = 25
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 58
    end
    object edtContractor: TcxDBTextEdit
      Tag = 1
      Left = 85
      Top = 51
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 190
    end
  end
  object pnlRequestforAction: TJvCaptionPanel
    Left = 0
    Top = 125
    Width = 701
    Height = 340
    Align = alTop
    Buttons = []
    Caption = 'Request Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblJobDelay: TLabel
      Left = 293
      Top = 26
      Width = 113
      Height = 15
      Caption = 'Will Cause Job Delay?'
    end
    object Label4: TLabel
      Left = 79
      Top = 26
      Width = 38
      Height = 15
      Caption = 'Billable'
    end
    object lblRequestCause: TLabel
      Left = 40
      Top = 134
      Width = 77
      Height = 15
      Caption = 'Request Cause'
    end
    object lblDiscussed: TLabel
      Left = 307
      Top = 53
      Width = 99
      Height = 15
      Caption = 'Solution Discussed'
    end
    object lblCustApproved: TLabel
      Left = 299
      Top = 80
      Width = 107
      Height = 15
      Caption = 'Customer Approved'
    end
    object Label6: TLabel
      Left = 302
      Top = 107
      Width = 104
      Height = 15
      Caption = 'Requested Logistics'
    end
    object Label1: TLabel
      Left = 11
      Top = 280
      Width = 108
      Height = 15
      Caption = 'Documents/Pictures'
      WordWrap = True
    end
    object lblWhoRequested: TcxLabel
      Left = 36
      Top = 51
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 81
      AnchorX = 117
    end
    object lblProblemArises: TcxLabel
      Left = 12
      Top = 105
      Caption = 'Initial Request Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 117
    end
    object edProblemArises: TcxDBDateEdit
      Left = 123
      Top = 104
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = 11777023
      TabOrder = 3
      Width = 100
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 412
      Top = 23
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      TabOrder = 6
      Width = 82
    end
    object cbBillable: TcxDBComboBox
      Left = 123
      Top = 23
      DataBinding.DataField = 'Cust_Request_Billable'
      DataBinding.DataSource = dsWorkOrder
      Properties.Items.Strings = (
        'Yes'
        'No')
      Style.Color = 11777023
      TabOrder = 0
      Width = 50
    end
    object cbRequestCause: TcxDBComboBox
      Left = 123
      Top = 131
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Sales Giveaway'
        'Add-on')
      Style.Color = 11777023
      TabOrder = 4
      OnExit = cbRequestCauseExit
      Width = 145
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 412
      Top = 50
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 145
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 412
      Top = 77
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 8
      Width = 145
    end
    object cbLogistics: TcxDBComboBox
      Left = 412
      Top = 104
      DataBinding.DataField = 'Cust_Request_Logistics'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Delivery Only'
        'Install Only'
        'Delivery/Install'
        'To Salesperson'
        'To Supervisor'
        'Customer Service'
        'Ship via Mail'
        'Will Call')
      Style.Color = 11777023
      TabOrder = 9
      Width = 145
    end
    object cxLabel1: TcxLabel
      Left = 34
      Top = 78
      Caption = 'Contact Phone'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 117
    end
    object edtWhoRequestedPhone: TcxDBTextEdit
      Left = 123
      Top = 77
      DataBinding.DataField = 'Who_Requested_Phone'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      TabOrder = 2
      Width = 145
    end
    object btnRFAadd: TBitBtn
      Left = 349
      Top = 274
      Width = 50
      Height = 21
      Hint = 'Add files to the above list.'
      Caption = 'Add'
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
      TabOrder = 13
    end
    object btnRFAremove: TBitBtn
      Left = 349
      Top = 301
      Width = 50
      Height = 21
      Hint = 'Remove files from the above list'
      Caption = 'Del'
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
      TabOrder = 14
    end
    object lbFileList: TListBox
      Left = 237
      Top = 274
      Width = 106
      Height = 49
      ItemHeight = 15
      TabOrder = 15
    end
    object hlRFAlink: TcxDBHyperLinkEdit
      Left = 125
      Top = 274
      TabStop = False
      DataBinding.DataField = 'woLinktoRFA'
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Properties.Prefix = ''
      Style.BorderStyle = ebsOffice11
      Style.Color = clBtnFace
      TabOrder = 16
      Width = 106
    end
    object lblComments: TcxLabel
      Left = 54
      Top = 160
      Caption = 'Comments'
    end
    object mComments: TcxDBMemo
      Left = 123
      Top = 159
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dsWorkOrder
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 5
      Height = 109
      Width = 434
    end
    object cbWhoRequested: TcxDBLookupComboBox
      Left = 123
      Top = 50
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContacts
      Style.Color = 11777023
      TabOrder = 1
      OnExit = cbWhoRequestedExit
      Width = 145
    end
  end
  object pnlRequest: TJvCaptionPanel
    Left = 0
    Top = 465
    Width = 701
    Height = 112
    Align = alTop
    Buttons = []
    Caption = 'Process Improvement'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label5: TLabel
      Left = 244
      Top = 26
      Width = 87
      Height = 15
      Caption = 'Error Comments'
    end
    object Label3: TLabel
      Left = 24
      Top = 26
      Width = 93
      Height = 15
      Caption = 'Main Department'
    end
    object cxLabel2: TcxLabel
      Left = 34
      Top = 51
      Caption = 'Discovered By'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 65
      AnchorX = 99
    end
    object edDiscoveredBy: TcxDBTextEdit
      Left = 112
      Top = 50
      DataBinding.DataField = 'Error_DiscoveredBy'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      TabOrder = 1
      Width = 100
    end
    object cxLabel3: TcxLabel
      Left = 38
      Top = 78
      Caption = 'Reported By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 106
    end
    object edReportedBy: TcxDBTextEdit
      Left = 112
      Top = 77
      DataBinding.DataField = 'Error_ReportedBy'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      TabOrder = 3
      Width = 100
    end
    object cbMainDept: TcxDBComboBox
      Left = 112
      Top = 23
      DataBinding.DataField = 'Error_MainDept'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Sales'
        'Manufacturing'
        'Outside Services'
        'Office'
        'Unknown')
      TabOrder = 4
      Width = 100
    end
    object memErrorComments: TcxDBMemo
      Left = 330
      Top = 23
      DataBinding.DataField = 'Error_Comments'
      DataBinding.DataSource = dsWorkOrder
      TabOrder = 5
      Height = 75
      Width = 293
    end
  end
  object JvCaptionPanel9: TJvCaptionPanel
    Left = 0
    Top = 577
    Width = 701
    Height = 223
    Align = alClient
    Buttons = []
    Caption = 'Follow-up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 4
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 685
      Height = 184
      Align = alClient
      TabOrder = 0
      object tvFollowUps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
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
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsLogin_Date: TcxGridDBColumn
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
        object tvFollowUpsUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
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
          Caption = 'Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvFollowUpsFollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'NewWorkOrderDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 701
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmRequestForAction.ButtonImageList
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
        Left = 49
        Top = 0
        Action = acCancel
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
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 300
    Top = 7
  end
  object ActionList1: TActionList
    Images = dmRequestForAction.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 512
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datWorkOrder: TFDQuery
    BeforePost = datWorkOrderBeforePost
    AfterPost = datWorkOrderAfterPost
    Connection = dmRequestForAction.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM WorkOrder'
      'WHERE ID = :WOID')
    Left = 296
    Top = 291
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 352
    Top = 291
  end
  object qryJobInfo: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      ' '#9',C.Billing_Terms'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Sales_Initial'
      #9',JD.ProjectID'
      #9',JD.Job_Location'
      #9',JD.Job_Name'
      #9',JD.JobFolderLink'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',CTL.Zip'
      #9',CTL.State'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = :JobID')
    Left = 488
    Top = 65
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 520
    Top = 65
  end
  object datWOFollowUps: TFDQuery
    OnNewRecord = datWOFollowUpsNewRecord
    Connection = dmRequestForAction.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_Workorder '
      'WHERE woID = :WOID')
    Left = 216
    Top = 673
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWOFollowUps: TDataSource
    DataSet = datWorkOrder
    Left = 256
    Top = 673
  end
  object qryRequest: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',Type'
      #9',JobID'
      #9',JobNum'
      #9',Part'
      #9',ContactName'
      #9',ContactEmail'
      #9',ContactPhone'
      #9',SubmittedBy'
      #9',CAST(SubmittedOn AS DATETIME) AS SubmittedOn'
      #9',RoomNumber'
      #9',CabinetNumber'
      #9',CauseOfRequest'
      #9',RequestedLogistics'
      #9',Billable'
      #9',Observation'
      #9',ProcessedDate'
      #9',ProcessedBy'
      #9',CancelReason'
      'FROM RequestForAction'
      'WHERE ID = :RequestID')
    Left = 424
    Top = 435
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRequest: TDataSource
    DataSet = qryRequest
    Left = 456
    Top = 435
  end
  object qryContacts: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Name'
      'FROM Leads_Contacts'
      'WHERE ContractorID = :ContractorID'
      #9'OR JobNumber = :JobNumber')
    Left = 224
    Top = 427
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsContacts: TDataSource
    DataSet = qryContacts
    Left = 280
    Top = 427
  end
  object qryPhone: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Phone, dbo.NumericOnly(Phone) AS PhoneNumeric'
      'FROM Leads_Contacts'
      'WHERE Name = :Name AND'
      #9'(ContractorID = :ContractorID OR JobNumber = :JobNumber)')
    Left = 424
    Top = 307
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRegion: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvLockWait]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @USERID VARCHAR(10) = :UserID'
      'DECLARE @SALESREP VARCHAR(10) = :SalesRep'
      ''
      'DECLARE @REGION VARCHAR(50)'
      ''
      
        'SET @REGION = (SELECT woRegion FROM gasBinder.dbo.Users WHERE Us' +
        'erID = @USERID)'
      ''
      'IF LEN(@REGION) = 0'
      'BEGIN'
      
        #9'SET @REGION = (SELECT woRegion FROM gasBinder.dbo.Users WHERE U' +
        'serInitials2 = @SALESREP)'
      'END'
      ''
      'SELECT @REGION AS Region')
    Left = 544
    Top = 419
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRecipients: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SALESREP VARCHAR(10) = :SalesRep'
      'DECLARE @REGION VARCHAR(50) = :Region'
      'SELECT * '
      'FROM gasBinder.dbo.Users '
      'WHERE Status = '#39'ENABLED'#39' '
      
        #9'AND ((UserInitials = @SALESREP) OR ((NotifyNewRFA = 1) AND (woR' +
        'egion = @REGION)))')
    Left = 576
    Top = 277
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REGION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object spGetNextWONumber: TFDStoredProc
    Connection = dmRequestForAction.conMPCS
    StoredProcName = 'spGetNextWONumber'
    Left = 576
    Top = 221
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end>
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmRequestForAction.conMPCS
    StoredProcName = 'spSendSQLEmail;1'
    Left = 582
    Top = 72
    ParamData = <
      item
        Name = '@USER'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = '@RECIPIENTS'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = '@SUBJECT'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = '@HTMLBODY'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = '@ATTACHMENT'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object updProcessed: TFDCommand
    Connection = dmRequestForAction.conMPCS
    CommandText.Strings = (
      'DECLARE @REQUESTID INT = :RequestID'
      'DECLARE @USERID VARCHAR(10) = :UserID'
      ''
      'UPDATE RequestForAction '
      #9'SET ProcessedDate = GETDATE(),'
      #9#9'ProcessedBy = @USERID'
      'WHERE ID = @REQUESTID')
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 152
    Top = 325
  end
end
