object frmRequestForActionDEF: TfrmRequestForActionDEF
  Left = 2104
  Top = 53
  Caption = 'Request DEF'
  ClientHeight = 616
  ClientWidth = 731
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
    Width = 731
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 727
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmRequestForAction.ButtonImageList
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
    end
  end
  object pnlRequestForAction: TJvCaptionPanel
    Left = 0
    Top = 246
    Width = 731
    Height = 370
    Align = alClient
    Buttons = []
    Caption = 'Request'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 727
    ExplicitHeight = 369
    object Label2: TLabel
      Left = 81
      Top = 56
      Width = 24
      Height = 13
      Alignment = taRightJustify
      Caption = 'Type'
      FocusControl = edtType
    end
    object Label4: TLabel
      Left = 80
      Top = 29
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job#'
      FocusControl = edtRequestJobNum
    end
    object Label5: TLabel
      Left = 208
      Top = 29
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
      FocusControl = edtRequestPart
    end
    object Label6: TLabel
      Left = 37
      Top = 83
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contact Name'
      FocusControl = edtContactName
    end
    object Label7: TLabel
      Left = 40
      Top = 110
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contact Email'
      FocusControl = edtContactEmail
    end
    object Label8: TLabel
      Left = 34
      Top = 137
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contact Phone'
      FocusControl = edtContactPhone
    end
    object Label9: TLabel
      Left = 42
      Top = 288
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Submitted By'
      FocusControl = edtSubmittedBy
    end
    object Label10: TLabel
      Left = 40
      Top = 315
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Submitted On'
      FocusControl = edtSubmittedOn
    end
    object Label11: TLabel
      Left = 78
      Top = 182
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Room'
      FocusControl = edtRoomNumber
    end
    object Label12: TLabel
      Left = 68
      Top = 209
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cabinet'
      FocusControl = edtCabinetNumber
    end
    object Label13: TLabel
      Left = 329
      Top = 110
      Width = 88
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cause Of Request'
    end
    object Label14: TLabel
      Left = 10
      Top = 236
      Width = 95
      Height = 13
      Alignment = taRightJustify
      Caption = 'Requested Logistics'
      FocusControl = edtRequestedLogistics
    end
    object Label15: TLabel
      Left = 385
      Top = 83
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Billable'
    end
    object Label16: TLabel
      Left = 358
      Top = 226
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Observation'
    end
    object Label17: TLabel
      Left = 342
      Top = 29
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Processed Date'
      FocusControl = edtProcessedDate
    end
    object Label18: TLabel
      Left = 532
      Top = 29
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
      FocusControl = edtProcessedBy
    end
    object edtType: TcxDBTextEdit
      Left = 111
      Top = 53
      DataBinding.DataField = 'Type'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 64
    end
    object edtRequestJobNum: TcxDBTextEdit
      Left = 111
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 71
    end
    object edtRequestPart: TcxDBTextEdit
      Left = 234
      Top = 26
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 56
    end
    object edtContactName: TcxDBTextEdit
      Left = 111
      Top = 80
      DataBinding.DataField = 'ContactName'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtContactEmail: TcxDBTextEdit
      Left = 111
      Top = 107
      DataBinding.DataField = 'ContactEmail'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object edtContactPhone: TcxDBTextEdit
      Left = 111
      Top = 134
      DataBinding.DataField = 'ContactPhone'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object edtSubmittedBy: TcxDBTextEdit
      Left = 111
      Top = 285
      DataBinding.DataField = 'SubmittedBy'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object edtSubmittedOn: TcxDBTextEdit
      Left = 111
      Top = 312
      DataBinding.DataField = 'SubmittedOn'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object edtRoomNumber: TcxDBTextEdit
      Left = 111
      Top = 179
      DataBinding.DataField = 'RoomNumber'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 200
    end
    object edtCabinetNumber: TcxDBTextEdit
      Left = 111
      Top = 206
      DataBinding.DataField = 'CabinetNumber'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object edtRequestedLogistics: TcxDBTextEdit
      Left = 111
      Top = 233
      DataBinding.DataField = 'RequestedLogistics'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 200
    end
    object edtProcessedDate: TcxDBDateEdit
      Left = 423
      Top = 26
      DataBinding.DataField = 'ProcessedDate'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 75
    end
    object edtProcessedBy: TcxDBTextEdit
      Left = 548
      Top = 26
      DataBinding.DataField = 'ProcessedBy'
      DataBinding.DataSource = dsRequest
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 75
    end
    object mCauseOfRequest: TcxDBMemo
      Left = 423
      Top = 107
      DataBinding.DataField = 'CauseOfRequest'
      DataBinding.DataSource = dsRequest
      Properties.ScrollBars = ssVertical
      TabOrder = 13
      Height = 110
      Width = 200
    end
    object mObservation: TcxDBMemo
      Left = 423
      Top = 223
      DataBinding.DataField = 'Observation'
      DataBinding.DataSource = dsRequest
      Properties.ScrollBars = ssVertical
      TabOrder = 14
      Height = 110
      Width = 200
    end
    object edtBillable: TcxDBTextEdit
      Left = 423
      Top = 80
      DataBinding.DataField = 'Billable'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 87
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 731
    Height = 205
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 727
    object lblJobNum: TcxLabel
      Left = 73
      Top = 25
      Caption = 'Job #'
    end
    object edtJobNum: TcxCurrencyEdit
      Tag = 5
      Left = 111
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 207
      Top = 25
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 231
    end
    object cbParts: TcxComboBox
      Left = 237
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.ImmediateDropDownWhenActivated = True
      Properties.PopupAlignment = taCenter
      Properties.OnCloseUp = cbPartsPropertiesCloseUp
      TabOrder = 3
      Width = 64
    end
    object lblContractor: TcxLabel
      Left = 49
      Top = 51
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object lblSalesInitial: TcxLabel
      Left = 28
      Top = 77
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object lblJobName: TcxLabel
      Left = 54
      Top = 105
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtJobName: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 104
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 190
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
      TabOrder = 9
      Width = 90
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
      TabOrder = 10
      Width = 200
    end
    object cxLabel4: TcxLabel
      Left = 353
      Top = 51
      Caption = 'Street Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 417
    end
    object cxLabel5: TcxLabel
      Left = 344
      Top = 78
      Caption = 'Suite / PO Box'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 417
    end
    object edtSuitePOBox: TcxDBTextEdit
      Tag = 1
      Left = 423
      Top = 77
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 90
    end
    object cxLabel29: TcxLabel
      Left = 541
      Top = 78
      Caption = 'Zip'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 559
    end
    object edtZip: TcxDBTextEdit
      Tag = 1
      Left = 565
      Top = 77
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 58
    end
    object lblJobLocation: TcxLabel
      Left = 394
      Top = 105
      Caption = 'City'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 417
    end
    object edtJobLocation: TcxDBTextEdit
      Tag = 1
      Left = 423
      Top = 104
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 200
    end
    object edtSalesInitial: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 77
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 190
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
      TabOrder = 19
      Width = 190
    end
    object lblBuyer: TcxLabel
      Left = 73
      Top = 132
      Caption = 'Buyer'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtBuyer: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 130
      BeepOnEnter = False
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 190
    end
    object lblOwner: TcxLabel
      Left = 69
      Top = 161
      Caption = 'Owner'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 105
    end
    object edtOwner: TcxDBTextEdit
      Tag = 1
      Left = 111
      Top = 159
      BeepOnEnter = False
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 190
    end
  end
  object alDB: TActionList
    Images = dmRequestForAction.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 232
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
  end
  object dsRequest: TDataSource
    DataSet = datRequest
    Left = 320
    Top = 144
  end
  object datRequest: TFDQuery
    Connection = dmRequestForAction.conMPCS
    SQL.Strings = (
      'SELECT ID'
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
      'FROM RequestForAction'
      'WHERE ID = :ID')
    Left = 320
    Top = 89
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmRequestForAction.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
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
    Left = 248
    Top = 313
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
    Left = 248
    Top = 353
  end
  object qryGetJobID: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum')
    Left = 424
    Top = 185
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetParts: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Part '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      'ORDER BY Part')
    Left = 456
    Top = 185
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryJobsFound: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Matches '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      '')
    Left = 488
    Top = 185
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end>
  end
  object qryGetJobPartID: TFDQuery
    Connection = dmRequestForAction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum AND Part = :Part')
    Left = 520
    Top = 185
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48766
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = 'A'
      end>
  end
end
