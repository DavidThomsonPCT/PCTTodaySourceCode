object frmMiscChargesDEF: TfrmMiscChargesDEF
  Left = 2104
  Top = 53
  Caption = 'Misc Charge DEF'
  ClientHeight = 752
  ClientWidth = 1102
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1102
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1098
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMiscCharges.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlMiscCharges: TJvCaptionPanel
    Left = 0
    Top = 337
    Width = 1102
    Height = 168
    Align = alTop
    Buttons = []
    Caption = 'Misc Charge Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1098
    object Label6: TLabel
      Left = 89
      Top = 53
      Width = 37
      Height = 13
      Caption = 'Amount'
    end
    object Label7: TLabel
      Left = 75
      Top = 80
      Width = 51
      Height = 13
      Caption = 'Revision #'
    end
    object Label8: TLabel
      Left = 39
      Top = 107
      Width = 87
      Height = 13
      Caption = 'Misc. Charge Sent'
    end
    object Label9: TLabel
      Left = 49
      Top = 134
      Width = 77
      Height = 13
      Caption = 'Misc. Charge By'
    end
    object Label10: TLabel
      Left = 425
      Top = 53
      Width = 93
      Height = 13
      Caption = 'Misc. Charge Notes'
    end
    object Label11: TLabel
      Left = 397
      Top = 26
      Width = 121
      Height = 13
      Caption = 'Misc. Charge Attachment'
    end
    object cxLabel8: TcxLabel
      Left = 64
      Top = 24
      Caption = 'Billing Terms'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object edtBillingTerms: TcxDBTextEdit
      Tag = 1
      Left = 132
      Top = 23
      DataBinding.DataField = 'Billing_Terms'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 132
      Top = 50
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edtRevisionNumber: TcxDBCurrencyEdit
      Left = 132
      Top = 77
      DataBinding.DataField = 'RevisionNumber'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 3
      Width = 121
    end
    object edtMiscChargeSendDate: TcxDBDateEdit
      Left = 132
      Top = 104
      DataBinding.DataField = 'MiscChargeSendDate'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 4
      Width = 121
    end
    object edtMiscChargeSendBy: TcxDBTextEdit
      Left = 132
      Top = 131
      DataBinding.DataField = 'MiscChargeSendBy'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 121
    end
    object mNotes: TcxDBMemo
      Left = 524
      Top = 50
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsMiscCharge
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 102
      Width = 382
    end
    object edtMiscChargeAttachment: TcxDBHyperLinkEdit
      Left = 524
      Top = 23
      DataBinding.DataField = 'MiscChargeAttachment'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 382
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1102
    Height = 144
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1098
    object lblContractor: TcxLabel
      Left = 49
      Top = 51
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtContractor: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 50
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 190
    end
    object lblSalesInitial: TcxLabel
      Left = 28
      Top = 104
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtSalesInitial: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 104
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 58
    end
    object lblStreetAddress: TcxLabel
      Left = 372
      Top = 26
      Caption = 'Street #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 417
    end
    object edtStreetNum: TcxDBTextEdit
      Tag = 1
      Left = 423
      Top = 25
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 90
    end
    object cxLabel4: TcxLabel
      Left = 353
      Top = 51
      Caption = 'Street Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 417
    end
    object edtStreetName: TcxDBTextEdit
      Tag = 1
      Left = 423
      Top = 50
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object edtCity: TcxLabel
      Left = 394
      Top = 77
      Caption = 'City'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 417
    end
    object edtJobLocation: TcxDBTextEdit
      Tag = 1
      Left = 423
      Top = 77
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object lblJobName: TcxLabel
      Left = 54
      Top = 77
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtJobName: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 77
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 190
    end
    object edtJobNum: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 74
    end
    object edtPart: TcxDBTextEdit
      Tag = 1
      Left = 248
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 53
    end
    object cxLabel1: TcxLabel
      Left = 73
      Top = 26
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object cxLabel2: TcxLabel
      Left = 218
      Top = 24
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 242
    end
    object cxLabel3: TcxLabel
      Left = 777
      Top = 24
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 849
    end
    object edtContactName: TcxDBTextEdit
      Tag = 1
      Left = 855
      Top = 23
      DataBinding.DataField = 'ContactName'
      DataBinding.DataSource = dsRequestInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 200
    end
    object cxLabel5: TcxLabel
      Left = 815
      Top = 50
      Caption = 'Phone'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 849
    end
    object edtContactPhone: TcxDBTextEdit
      Tag = 1
      Left = 855
      Top = 50
      DataBinding.DataField = 'ContactPhone'
      DataBinding.DataSource = dsRequestInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 200
    end
    object cxLabel6: TcxLabel
      Left = 821
      Top = 77
      Caption = 'Email'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 849
    end
    object edtContactEmail: TcxDBTextEdit
      Tag = 1
      Left = 855
      Top = 77
      DataBinding.DataField = 'ContactEmail'
      DataBinding.DataSource = dsRequestInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 200
    end
  end
  object pnlRequestInfo: TJvCaptionPanel
    Left = 0
    Top = 185
    Width = 1102
    Height = 152
    Align = alTop
    Buttons = []
    Caption = 'Request Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 1098
    object Label1: TLabel
      Left = 480
      Top = 26
      Width = 38
      Height = 13
      Caption = 'Room #'
      FocusControl = edtRoomNumber
    end
    object Label2: TLabel
      Left = 664
      Top = 27
      Width = 30
      Height = 13
      Caption = 'Cab #'
      FocusControl = edtCabinetNumber
    end
    object Label3: TLabel
      Left = 874
      Top = 26
      Width = 32
      Height = 13
      Caption = 'Billable'
    end
    object Label4: TLabel
      Left = 10
      Top = 53
      Width = 95
      Height = 13
      Caption = 'Requested Logistics'
    end
    object Label5: TLabel
      Left = 454
      Top = 53
      Width = 59
      Height = 13
      Caption = 'Observation'
    end
    object cxLabel7: TcxLabel
      Left = 7
      Top = 25
      Caption = 'Request Login Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtSubmittedOn: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 23
      DataBinding.DataField = 'SubmittedOn'
      DataBinding.DataSource = dsRequestInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 190
    end
    object edtRoomNumber: TcxDBTextEdit
      Left = 524
      Top = 23
      DataBinding.DataField = 'RoomNumber'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edtCabinetNumber: TcxDBTextEdit
      Left = 700
      Top = 23
      DataBinding.DataField = 'CabinetNumber'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object cbBillable: TcxDBComboBox
      Left = 912
      Top = 23
      DataBinding.DataField = 'Billable'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      TabOrder = 4
      Width = 89
    end
    object edtRequestedLogistics: TcxDBTextEdit
      Left = 111
      Top = 50
      DataBinding.DataField = 'RequestedLogistics'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 190
    end
    object mObservation: TcxDBMemo
      Left = 524
      Top = 50
      DataBinding.DataField = 'Observation'
      Properties.ScrollBars = ssVertical
      TabOrder = 6
      Height = 89
      Width = 297
    end
  end
  object pnlPriceApprovalInfo: TJvCaptionPanel
    Left = 0
    Top = 505
    Width = 1102
    Height = 112
    Align = alTop
    Buttons = []
    Caption = 'Price Approval Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitWidth = 1098
    object edtPriceApprovedDate: TcxDBDateEdit
      Left = 132
      Top = 23
      DataBinding.DataField = 'PriceApprovedDate'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 0
      Width = 121
    end
    object cxLabel9: TcxLabel
      Left = 23
      Top = 25
      Caption = 'Price Approved Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object cxLabel10: TcxLabel
      Left = 408
      Top = 51
      Caption = 'Payment Reference #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 518
    end
    object cxLabel11: TcxLabel
      Left = 453
      Top = 25
      Caption = 'Confirmation'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 518
    end
    object cxLabel12: TcxLabel
      Left = 34
      Top = 51
      Caption = 'Price Approved By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object cxLabel13: TcxLabel
      Left = 10
      Top = 78
      Caption = 'Price Approved Method'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object edtPriceApprovedBy: TcxDBTextEdit
      Left = 132
      Top = 50
      DataBinding.DataField = 'PriceApprovedBy'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 121
    end
    object cbPriceApprovedMethod: TcxDBComboBox
      Left = 132
      Top = 77
      DataBinding.DataField = 'PriceApprovedMethod'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'ACH'
        'Credit Card'
        'Cash'
        'Wire Transfer'
        'Purchase Order'
        'Term Appoval')
      TabOrder = 7
      Width = 121
    end
    object edtPriceApprovedAttachment: TcxDBHyperLinkEdit
      Left = 524
      Top = 23
      DataBinding.DataField = 'PriceApprovedAttachment'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 382
    end
    object edtPaymentReferenceNumber: TcxDBTextEdit
      Left = 524
      Top = 50
      DataBinding.DataField = 'PaymentReferenceNumber'
      DataBinding.DataSource = dsMiscCharge
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 213
    end
  end
  object pnlWOInfo: TJvCaptionPanel
    Left = 0
    Top = 617
    Width = 1102
    Height = 135
    Align = alClient
    Buttons = []
    Caption = 'Work Order Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    ExplicitWidth = 1098
    ExplicitHeight = 134
    object edtWoLoginDate: TcxDBDateEdit
      Left = 132
      Top = 50
      DataBinding.DataField = 'LoginDate'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object cxLabel14: TcxLabel
      Left = 55
      Top = 24
      Caption = 'Work Order #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object cxLabel15: TcxLabel
      Left = 12
      Top = 51
      Caption = 'Work Order Login Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object cxLabel16: TcxLabel
      Left = 23
      Top = 78
      Caption = 'Work Order Login By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object cxLabel17: TcxLabel
      Left = 35
      Top = 105
      Caption = 'Work Order Stage'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 126
    end
    object cxLabel18: TcxLabel
      Left = 794
      Top = 105
      Caption = 'Work Order Complete Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 928
    end
    object edtID: TcxDBTextEdit
      Tag = 1
      Left = 132
      Top = 23
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object edtWOLoginBy: TcxDBTextEdit
      Left = 132
      Top = 77
      DataBinding.DataField = 'LoginBy'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtWOStage: TcxDBTextEdit
      Left = 132
      Top = 104
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object edtWOCompleteDate: TcxDBDateEdit
      Left = 934
      Top = 104
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmMiscCharges.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 712
    Top = 104
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsMiscCharge: TDataSource
    DataSet = datMiscCharge
    Left = 280
    Top = 416
  end
  object datMiscCharge: TFDQuery
    Connection = dmMiscCharges.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',RequestID'
      #9',JobID'
      #9',WOID'
      #9',RoomNumber'
      #9',CabinetNumber'
      #9',CauseOfRequest'
      #9',RequestedLogistics'
      #9',Observation'
      #9',Billable'
      #9',Amount'
      #9',Notes'
      #9',RevisionNumber'
      #9',MiscChargeSendDate'
      #9',MiscChargeSendBy'
      #9',MiscChargeAttachment'
      #9',PriceApprovedDate'
      #9',PriceApprovedBy'
      #9',PriceApprovedMethod'
      #9',PriceApprovedAttachment'
      #9',PaymentReferenceNumber'
      #9',LoggedDate'
      #9',LoggedBy'
      #9',ClosedDate'
      #9',ClosedBy'
      #9',ClosedReason'
      'FROM MiscCharges'
      'WHERE ID = :ID')
    Left = 280
    Top = 381
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmMiscCharges.conMPCS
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
    Left = 344
    Top = 97
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRequestInfo: TFDQuery
    Connection = dmMiscCharges.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'ID'
      #9',Type'
      #9',JobID'
      #9',JobNum'
      #9',Part'
      #9',ContactName'
      #9',ContactEmail'
      #9',ContactPhone'
      #9',SubmittedBy'
      #9',SubmittedOn'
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
    Left = 760
    Top = 129
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryWOInfo: TFDQuery
    Connection = dmMiscCharges.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductWorkOrders'
      'WHERE ID = :WOID')
    Left = 488
    Top = 609
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 376
    Top = 97
  end
  object dsRequestInfo: TDataSource
    DataSet = qryRequestInfo
    Left = 792
    Top = 129
  end
  object dsWOInfo: TDataSource
    DataSet = qryWOInfo
    Left = 568
    Top = 609
  end
end
