object frmCustomMaterialRequestDEF: TfrmCustomMaterialRequestDEF
  Left = 2104
  Top = 53
  BorderStyle = bsSingle
  Caption = 'Custom Material Request'
  ClientHeight = 547
  ClientWidth = 955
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
  object Label2: TLabel
    Left = 362
    Top = 125
    Width = 47
    Height = 13
    Alignment = taRightJustify
    Caption = 'Job Name'
  end
  object Label4: TLabel
    Left = 362
    Top = 152
    Width = 47
    Height = 13
    Alignment = taRightJustify
    Caption = 'Job Name'
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 955
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      955
      41)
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
      Images = dmCustomMaterialRequest.ButtonImageList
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
    object btnSendEmail: TButton
      Left = 906
      Top = 3
      Width = 38
      Height = 34
      Anchors = [akTop, akRight]
      ImageIndex = 11
      Images = dmCustomMaterialRequest.ButtonImageList
      TabOrder = 1
      OnClick = btnSendEmailClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 955
    Height = 136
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
    TabOrder = 1
    object Label8: TLabel
      Left = 50
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label17: TLabel
      Left = 184
      Top = 27
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label5: TLabel
      Left = 31
      Top = 54
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label6: TLabel
      Left = 19
      Top = 81
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label3: TLabel
      Left = 26
      Top = 108
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label1: TLabel
      Left = 365
      Top = 54
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label7: TLabel
      Left = 346
      Top = 81
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label9: TLabel
      Left = 392
      Top = 108
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtPart: TcxDBTextEdit
      Left = 210
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 47
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 51
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 250
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 84
      Top = 78
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object edtContractor: TcxDBTextEdit
      Left = 84
      Top = 105
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 250
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 412
      Top = 51
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 93
    end
    object btnJobFolderLink: TButton
      Left = 728
      Top = 22
      Width = 200
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 6
      OnClick = btnJobFolderLinkClick
    end
  end
  object pnlCustomMaterialRequest: TJvCaptionPanel
    Left = 0
    Top = 177
    Width = 955
    Height = 370
    Align = alClient
    Buttons = []
    Caption = 'Custom Material Request'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 1
      Top = 24
      Width = 465
      Height = 339
      Align = alLeft
      Caption = 'Sales'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label10: TLabel
        Left = 45
        Top = 19
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Request Type'
      end
      object Label11: TLabel
        Left = 53
        Top = 46
        Width = 59
        Height = 13
        Alignment = taRightJustify
        Caption = 'Product Line'
      end
      object Label12: TLabel
        Left = 78
        Top = 73
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Vendor'
      end
      object Label13: TLabel
        Left = 47
        Top = 100
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Material Type'
      end
      object Label14: TLabel
        Left = 18
        Top = 127
        Width = 94
        Height = 13
        Alignment = taRightJustify
        Caption = 'Material Description'
      end
      object Label15: TLabel
        Left = 19
        Top = 154
        Width = 94
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sqft needed for job'
      end
      object Label16: TLabel
        Left = 62
        Top = 181
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label18: TLabel
        Left = 16
        Top = 276
        Width = 96
        Height = 13
        Alignment = taRightJustify
        Caption = 'Date Needed - Price'
      end
      object Label19: TLabel
        Left = 5
        Top = 303
        Width = 107
        Height = 13
        Alignment = taRightJustify
        Caption = 'Date Needed - Sample'
      end
      object cbRequestTypeID: TcxDBLookupComboBox
        Left = 118
        Top = 16
        DataBinding.DataField = 'RequestTypeID'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'RequestType'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsRequestType
        Properties.OnCloseUp = cbRequestTypeIDPropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = cbRequestTypeIDPropertiesCloseUp
        Width = 197
      end
      object cbProductLineID: TcxDBLookupComboBox
        Left = 118
        Top = 43
        DataBinding.DataField = 'ProductLineID'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductLine'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductLine
        Properties.OnChange = cbProductLineIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 197
      end
      object cbVendorID: TcxDBLookupComboBox
        Left = 118
        Top = 70
        DataBinding.DataField = 'VendorID'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'CompanyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsVendor
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 197
      end
      object edtMaterialType: TcxDBTextEdit
        Left = 118
        Top = 97
        DataBinding.DataField = 'MaterialType'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 339
      end
      object edtMaterialDescription: TcxDBTextEdit
        Left = 118
        Top = 124
        DataBinding.DataField = 'MaterialDescription'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 339
      end
      object edtSquareFoot: TcxDBCurrencyEdit
        Left = 118
        Top = 151
        DataBinding.DataField = 'SquareFoot'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 115
      end
      object mComments: TcxDBMemo
        Left = 118
        Top = 178
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsRequest
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Height = 89
        Width = 339
      end
      object edtPriceNeededDate: TcxDBDateEdit
        Left = 118
        Top = 273
        DataBinding.DataField = 'PriceNeededDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
      object edtSampleNeededDate: TcxDBDateEdit
        Left = 118
        Top = 300
        DataBinding.DataField = 'SampleNeededDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 121
      end
    end
    object GroupBox2: TGroupBox
      Left = 472
      Top = 24
      Width = 465
      Height = 339
      Caption = 'Merch.'
      TabOrder = 1
      object Label20: TLabel
        Left = 45
        Top = 19
        Width = 155
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Request Issued'
      end
      object Label21: TLabel
        Left = 22
        Top = 46
        Width = 178
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Req. Sent to Vendor'
      end
      object Label22: TLabel
        Left = 21
        Top = 73
        Width = 179
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Req. Ack. by Vendor'
      end
      object Label23: TLabel
        Left = 49
        Top = 100
        Width = 151
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Req. Complete'
      end
      object Label24: TLabel
        Left = 76
        Top = 127
        Width = 124
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Received'
      end
      object Label25: TLabel
        Left = 39
        Top = 154
        Width = 161
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Del. to Customer'
      end
      object Label26: TLabel
        Left = 332
        Top = 19
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label27: TLabel
        Left = 332
        Top = 46
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label28: TLabel
        Left = 332
        Top = 73
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label29: TLabel
        Left = 332
        Top = 100
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label30: TLabel
        Left = 332
        Top = 127
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label31: TLabel
        Left = 332
        Top = 154
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label33: TLabel
        Left = 332
        Top = 202
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object edtLoggedIn: TcxDBDateEdit
        Left = 206
        Top = 16
        DataBinding.DataField = 'LoggedIn'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = cbRequestTypeIDPropertiesCloseUp
        Width = 90
      end
      object edtSentToVendorDate: TcxDBDateEdit
        Left = 206
        Top = 43
        DataBinding.DataField = 'SentToVendorDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtSentToVendorDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnExit = edtSentToVendorDatePropertiesCloseUp
        Width = 90
      end
      object edtAckByVendorDate: TcxDBDateEdit
        Left = 206
        Top = 70
        DataBinding.DataField = 'AckByVendorDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtAckByVendorDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnExit = edtAckByVendorDatePropertiesCloseUp
        Width = 90
      end
      object edtCompleteDate: TcxDBDateEdit
        Left = 206
        Top = 97
        DataBinding.DataField = 'CompleteDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtCompleteDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        OnExit = edtCompleteDatePropertiesCloseUp
        Width = 90
      end
      object edtReceivedDate: TcxDBDateEdit
        Left = 206
        Top = 124
        DataBinding.DataField = 'ReceivedDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtReceivedDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        OnExit = edtReceivedDatePropertiesCloseUp
        Width = 90
      end
      object edtDeliveryToCustomerDate: TcxDBDateEdit
        Left = 206
        Top = 151
        DataBinding.DataField = 'DeliveryToCustomerDate'
        DataBinding.DataSource = dsRequest
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtDeliveryToCustomerDatePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        OnExit = edtDeliveryToCustomerDatePropertiesCloseUp
        Width = 90
      end
      object edtLoggedBy: TcxDBTextEdit
        Left = 350
        Top = 16
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 97
      end
      object edtSentToVendorBy: TcxDBTextEdit
        Left = 350
        Top = 43
        DataBinding.DataField = 'SentToVendorBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 97
      end
      object edtAckByVendorBy: TcxDBTextEdit
        Left = 350
        Top = 70
        DataBinding.DataField = 'AckByVendorBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 97
      end
      object edtCompleteBy: TcxDBTextEdit
        Left = 350
        Top = 97
        DataBinding.DataField = 'CompleteBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 97
      end
      object edtReceivedBy: TcxDBTextEdit
        Left = 350
        Top = 124
        DataBinding.DataField = 'ReceivedBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 97
      end
      object edtDeliveryToCustomerBy: TcxDBTextEdit
        Left = 350
        Top = 151
        DataBinding.DataField = 'DeliveryToCustomerBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 97
      end
      object edtCancelledDate: TcxDBDateEdit
        Left = 206
        Top = 199
        DataBinding.DataField = 'CancelledDate'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 90
      end
      object edtCancelledBy: TcxDBTextEdit
        Left = 350
        Top = 199
        DataBinding.DataField = 'CancelledBy'
        DataBinding.DataSource = dsRequest
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 97
      end
      object btnCancelRequest: TButton
        Left = 96
        Top = 197
        Width = 104
        Height = 25
        Caption = 'Request Cancelled'
        TabOrder = 14
        OnClick = btnCancelRequestClick
      end
    end
  end
  object edtStreetName: TcxDBTextEdit
    Left = 415
    Top = 122
    DataBinding.DataField = 'Street_Name'
    DataBinding.DataSource = dsJobInfo
    Enabled = False
    Properties.Alignment.Horz = taCenter
    StyleDisabled.BorderColor = clBtnShadow
    StyleDisabled.TextColor = clWindowText
    TabOrder = 3
    Width = 250
  end
  object edtZip: TcxDBTextEdit
    Left = 415
    Top = 149
    DataBinding.DataField = 'Zip'
    DataBinding.DataSource = dsJobInfo
    Enabled = False
    Properties.Alignment.Horz = taCenter
    StyleDisabled.BorderColor = clBtnShadow
    StyleDisabled.TextColor = clWindowText
    TabOrder = 4
    Width = 93
  end
  object alDB: TActionList
    Images = dmCustomMaterialRequest.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 96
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
  object dsRequest: TDataSource
    DataSet = datRequestID
    Left = 400
    Top = 224
  end
  object datRequestID: TFDQuery
    AfterOpen = datRequestIDAfterOpen
    AfterPost = datRequestIDAfterPost
    OnNewRecord = datRequestIDNewRecord
    Connection = dmCustomMaterialRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CustomMaterialRequest'
      'WHERE ID = :RequestID'
      '')
    Left = 352
    Top = 201
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.JobFolderLink'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.Zip'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = :JobID')
    Left = 690
    Top = 65
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryVendor: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'V.VendorID'
      #9',V.CompanyName'
      #9',PL.ProductLine'
      #9',VPL.ProductLineID'
      'FROM Vendor V'
      #9'INNER JOIN VendorProductLines VPL ON VPL.VendorID = V.VendorID'
      #9'INNER JOIN ProductLine PL ON PL.ID = VPL.ProductLineID'
      'WHERE PL.ProductLine = :ProductLine'
      'ORDER BY V.CompanyName')
    Left = 301
    Top = 393
    ParamData = <
      item
        Name = 'PRODUCTLINE'
        DataType = ftString
        ParamType = ptInput
        Value = 'Tile'
      end>
  end
  object qryRequestType: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM CustomMaterialRequestType'
      'ORDER BY RequestType ')
    Left = 336
    Top = 393
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 690
    Top = 96
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 301
    Top = 424
  end
  object dsRequestType: TDataSource
    DataSet = qryRequestType
    Left = 336
    Top = 424
  end
  object qryProductLine: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProductLine'
      'WHERE ID IN (3, 5, 6, 7)'
      'ORDER BY SortOrder')
    Left = 232
    Top = 393
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 232
    Top = 424
  end
  object datRequestJobID: TFDQuery
    AfterOpen = datRequestJobIDAfterOpen
    AfterPost = datRequestIDAfterPost
    OnNewRecord = datRequestIDNewRecord
    Connection = dmCustomMaterialRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CustomMaterialRequest'
      'WHERE JobID = :JobID')
    Left = 352
    Top = 249
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmCustomMaterialRequest.conMPCS
    StoredProcName = 'spSendSQLEmail;1'
    Left = 816
    Top = 8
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
  object qryCMRSendMail: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'T.RequestType'
      #9',PL.ProductLine'
      #9',V.CompanyName AS Vendor'
      #9',R.MaterialType'
      #9',R.MaterialDescription'
      #9',R.SquareFoot'
      #9',R.Comments'
      #9',CONVERT(VARCHAR(10),R.PriceNeededDate,101) AS PriceNeededDate '
      
        #9',CONVERT(VARCHAR(10),R.SampleNeededDate,101) AS SampleNeededDat' +
        'e'
      'FROM CustomMaterialRequest R'
      
        #9'INNER JOIN CustomMaterialRequestType T ON T.ID = R.RequestTypeI' +
        'D'
      #9'INNER JOIN ProductLine PL On PL.ID = R.ProductLineID'
      #9'INNER JOIN Vendor V On V.VendorID = R.VendorID'
      'WHERE R.ID = :RequestID')
    Left = 536
    Top = 449
    ParamData = <
      item
        Name = 'REQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCMRRecipients: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT eMail '
      'FROM gasBinder.dbo.Users'
      'WHERE ISNULL(NotifyCustomMaterial,0) = 1')
    Left = 632
    Top = 457
  end
end
