object frmScheduleRequest: TfrmScheduleRequest
  Left = 2207
  Top = 194
  Caption = 'Customer Service Representative Request for Schedule Form'
  ClientHeight = 682
  ClientWidth = 536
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 536
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWorkorder.imgList
    TabOrder = 1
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
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlRequestInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 536
    Height = 643
    Align = alClient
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
    TabOrder = 0
    object Label2: TLabel
      Left = 57
      Top = 34
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label4: TLabel
      Left = 41
      Top = 315
      Width = 78
      Height = 13
      Caption = 'Requested Date'
    end
    object Label5: TLabel
      Left = 80
      Top = 288
      Width = 39
      Height = 13
      Caption = 'Address'
    end
    object Label6: TLabel
      Left = 313
      Top = 115
      Width = 59
      Height = 13
      Caption = 'Balance Due'
    end
    object Label7: TLabel
      Left = 59
      Top = 230
      Width = 60
      Height = 13
      Caption = 'Delivery via:'
    end
    object Label8: TLabel
      Left = 304
      Top = 34
      Width = 68
      Height = 13
      Caption = 'Contact Name'
    end
    object Label9: TLabel
      Left = 20
      Top = 162
      Width = 99
      Height = 13
      Caption = 'Services Requested:'
    end
    object Label12: TLabel
      Left = 15
      Top = 342
      Width = 104
      Height = 13
      Caption = 'Requested Start Time'
    end
    object Label13: TLabel
      Left = 63
      Top = 369
      Width = 56
      Height = 13
      Caption = 'Work Order'
    end
    object Label14: TLabel
      Left = 25
      Top = 403
      Width = 94
      Height = 13
      Caption = 'To Be Delivered By:'
    end
    object Label15: TLabel
      Left = 29
      Top = 456
      Width = 90
      Height = 13
      Caption = 'To Be Installed By:'
    end
    object Label16: TLabel
      Left = 22
      Top = 484
      Width = 96
      Height = 13
      Caption = 'Delivery Comments:'
    end
    object lblREOfficePhone: TLabel
      Left = 310
      Top = 63
      Width = 62
      Height = 13
      Caption = 'Office Phone'
    end
    object lblRECellPhone: TLabel
      Left = 322
      Top = 88
      Width = 50
      Height = 13
      Caption = 'Cell Phone'
    end
    object Label10: TLabel
      Left = 268
      Top = 369
      Width = 104
      Height = 13
      Caption = 'Other Work Order(s):'
    end
    object Label1: TLabel
      Left = 23
      Top = 554
      Width = 86
      Height = 13
      Caption = 'Install Comments:'
    end
    object Label3: TLabel
      Left = 339
      Top = 142
      Width = 33
      Height = 13
      Caption = 'Region'
    end
    object lblSalesRep: TcxLabel
      Left = 204
      Top = 32
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 140
      Top = 32
      Caption = 'Part'
      TabOrder = 1
    end
    object lblContractor: TcxLabel
      Left = 29
      Top = 59
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 34
      Top = 86
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object lblJobLocation: TcxLabel
      Left = 18
      Top = 113
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 4
      Transparent = True
    end
    object edWorkOrder: TcxTextEdit
      Left = 125
      Top = 366
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Text = 'edWorkOrder'
      Width = 121
    end
    object edJobNum: TcxDBTextEdit
      Left = 91
      Top = 31
      DataBinding.DataField = 'Jobnum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 48
    end
    object edPart: TcxDBTextEdit
      Left = 165
      Top = 31
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 40
    end
    object edSalesRep: TcxDBTextEdit
      Left = 255
      Top = 31
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 30
    end
    object edContractor: TcxDBTextEdit
      Left = 91
      Top = 58
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 194
    end
    object edJobName: TcxDBTextEdit
      Left = 91
      Top = 85
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 194
    end
    object edJobLocation: TcxDBTextEdit
      Left = 91
      Top = 112
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 194
    end
    object edStreetNum: TcxDBTextEdit
      Left = 125
      Top = 284
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 50
    end
    object edStreetName: TcxDBTextEdit
      Left = 174
      Top = 284
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 205
    end
    object edCity: TcxDBTextEdit
      Left = 378
      Top = 284
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 121
    end
    object edtProjectSuper: TcxDBTextEdit
      Left = 378
      Top = 31
      DataBinding.DataField = 'ProjectSuper'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 121
    end
    object edtOfficePhone: TcxDBTextEdit
      Left = 378
      Top = 58
      DataBinding.DataField = 'OfficePhone'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 16
      Width = 121
    end
    object edtCellPhone: TcxDBTextEdit
      Left = 378
      Top = 85
      DataBinding.DataField = 'CellPhone'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 17
      Width = 121
    end
    object edtBalanceDue: TcxDBTextEdit
      Left = 378
      Top = 112
      DataBinding.DataField = 'Balance_Due'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 18
      Width = 121
    end
    object edtRegion: TcxDBLookupComboBox
      Left = 378
      Top = 139
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'RegionID'
      Properties.ListColumns = <
        item
          FieldName = 'Desc'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRegions
      TabOrder = 19
      Width = 121
    end
    object edtServiceDelivery: TcxDBCheckBox
      Left = 125
      Top = 161
      Caption = 'Delivery'
      DataBinding.DataField = 'Service_Delivery'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 20
    end
    object edtServiceInstallation: TcxDBCheckBox
      Left = 125
      Top = 184
      Caption = 'Installation'
      DataBinding.DataField = 'Service_Installation'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 21
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 125
      Top = 229
      Caption = 'With Main Job'
      DataBinding.DataField = 'DeliverWithMainJob'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 22
    end
    object edtDeliverEnRoute: TcxDBCheckBox
      Left = 125
      Top = 255
      Caption = 'En Route to/from another job'
      DataBinding.DataField = 'DeliverEnRoute'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 23
    end
    object cxDBCheckBox2: TcxDBCheckBox
      Left = 378
      Top = 229
      Caption = 'With Add On'
      DataBinding.DataField = 'DeliverWithAddOn'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 24
    end
    object edtDeliverReinstate: TcxDBCheckBox
      Left = 378
      Top = 255
      Caption = 'Re-instate'
      DataBinding.DataField = 'DeliverReinstate'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 25
    end
    object edtRequestedDate: TcxDBDateEdit
      Left = 125
      Top = 311
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 26
      Width = 121
    end
    object edtRequestedTime: TcxDBTextEdit
      Left = 125
      Top = 339
      DataBinding.DataField = 'Requested_Time'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 27
      Width = 121
    end
    object memOtherWorkOrders: TcxDBMemo
      Left = 378
      Top = 366
      DataBinding.DataField = 'ApplicableWorkOrders'
      DataBinding.DataSource = dsReinstate
      TabOrder = 28
      Height = 71
      Width = 119
    end
    object edtDeliveredByDelivery: TcxDBCheckBox
      Left = 125
      Top = 402
      Caption = 'Delivery'
      DataBinding.DataField = 'DeliveredByDelivery'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 29
    end
    object edtDeliveredBySupervisor: TcxDBCheckBox
      Left = 125
      Top = 427
      Caption = 'Supervisor'
      DataBinding.DataField = 'DeliveredBySupervisor'
      DataBinding.DataSource = dsReinstate
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 30
    end
    object edtInstallCrew: TcxDBTextEdit
      Left = 125
      Top = 453
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = dsReinstate
      TabOrder = 31
      Width = 121
    end
    object memDeliveryComments: TcxDBMemo
      Left = 125
      Top = 480
      DataBinding.DataField = 'Delivery_Comments'
      DataBinding.DataSource = dsReinstate
      TabOrder = 32
      Height = 61
      Width = 372
    end
    object memInstallComments: TcxDBMemo
      Left = 125
      Top = 554
      DataBinding.DataField = 'InstallComments'
      DataBinding.DataSource = dsReinstate
      TabOrder = 33
      Height = 61
      Width = 371
    end
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmWorkorder.dbMPCS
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
    Left = 408
    Top = 535
  end
  object alDB: TActionList
    Images = dmWorkorder.imgList
    OnUpdate = alDBUpdate
    Left = 356
    Top = 528
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 15
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 14
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Enabled = False
      ImageIndex = 9
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part)' +
      ' = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS ' +
      'VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Sales_Initial'#13#10 +
      #9',JD.Contractor'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job' +
      '_Location'#13#10#9',JD.Lot_Num'#13#10#9',JD.Closed_by_Delivery'#13#10#9',JD.Closed_by' +
      '_CabInstall'#13#10#9',JD.Punch_Mfg_CompleteDate'#13#10#9',JD.Role_CustomerServ' +
      'ice'#13#10#9',JD.Shipped'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Su' +
      'itePOBox'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON CT' +
      'L.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4017090000c
      end>
    Left = 208
    Top = 527
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 288
    Top = 527
  end
  object datReinstate: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    AfterPost = datReinstateAfterPost
    OnNewRecord = datReinstateNewRecord
    CommandText = 'SELECT * '#13#10'FROM  Reinstates'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 208
    Top = 599
  end
  object dsReinstate: TDataSource
    DataSet = datReinstate
    Left = 288
    Top = 599
  end
  object qryRegions: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Regions'#13#10'ORDER BY [Desc]'
    Parameters = <>
    Left = 400
    Top = 607
  end
  object dsRegions: TDataSource
    DataSet = qryRegions
    Left = 344
    Top = 607
  end
end
