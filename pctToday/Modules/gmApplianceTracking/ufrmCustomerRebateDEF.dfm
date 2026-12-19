object frmCustomerRebateDEF: TfrmCustomerRebateDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Customer Rebate'
  ClientHeight = 572
  ClientWidth = 580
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 580
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 104
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmApplianceTracking.imgList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 580
    Height = 112
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 17
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 18
      Top = 51
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object Label3: TLabel
      Left = 5
      Top = 78
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object Label4: TLabel
      Left = 309
      Top = 24
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label5: TLabel
      Left = 210
      Top = 24
      Width = 25
      Height = 13
      Caption = 'Sales'
    end
    object Label6: TLabel
      Left = 143
      Top = 24
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label7: TLabel
      Left = 333
      Top = 51
      Width = 28
      Height = 13
      Caption = 'Buyer'
    end
    object Label8: TLabel
      Left = 329
      Top = 78
      Width = 32
      Height = 13
      Caption = 'Owner'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 51
      Top = 21
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtJobName: TcxDBTextEdit
      Left = 51
      Top = 48
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 225
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 51
      Top = 75
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 225
    end
    object edtContractor: TcxDBTextEdit
      Left = 367
      Top = 21
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 241
      Top = 21
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 35
    end
    object edtPart: TcxDBTextEdit
      Left = 169
      Top = 21
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 28
    end
    object edtBuyer: TcxDBTextEdit
      Left = 367
      Top = 48
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object edtOwner: TcxDBTextEdit
      Left = 367
      Top = 75
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
  end
  object pnlApplianceInfo: TJvCaptionPanel
    Left = 0
    Top = 153
    Width = 580
    Height = 419
    Align = alClient
    Buttons = []
    Caption = 'Appliance Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label9: TLabel
      Left = 63
      Top = 32
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object Label10: TLabel
      Left = 49
      Top = 59
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object Label11: TLabel
      Left = 270
      Top = 32
      Width = 119
      Height = 13
      Caption = 'Committed Delivery Date'
    end
    object Label12: TLabel
      Left = 294
      Top = 59
      Width = 95
      Height = 13
      Caption = 'Appliance Ship Date'
    end
    object Label19: TLabel
      Left = 45
      Top = 387
      Width = 85
      Height = 13
      Caption = 'Closed By Rebate'
    end
    object GroupBox1: TGroupBox
      Left = 1
      Top = 95
      Width = 566
      Height = 113
      Caption = 'Customer Rebate Information'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label13: TLabel
        Left = 69
        Top = 24
        Width = 60
        Height = 13
        Caption = 'Rebate Sent'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 46
        Top = 51
        Width = 83
        Height = 13
        Caption = 'Rebate Comment'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtRebateSent: TcxDBDateEdit
        Left = 135
        Top = 21
        DataBinding.DataField = 'Rebate_Sent'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 100
      end
      object mRebateComment: TcxDBMemo
        Left = 135
        Top = 48
        DataBinding.DataField = 'Rebate_Comment'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Height = 55
        Width = 359
      end
    end
    object GroupBox2: TGroupBox
      Left = 1
      Top = 214
      Width = 566
      Height = 164
      Caption = 'Sales Spiff information'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object Label15: TLabel
        Left = 81
        Top = 24
        Width = 47
        Height = 13
        Caption = 'Spiff Sent'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 66
        Top = 51
        Width = 62
        Height = 13
        Caption = 'Spiff Amount'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 59
        Top = 78
        Width = 69
        Height = 13
        Caption = 'Spiff Received'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 59
        Top = 105
        Width = 70
        Height = 13
        Caption = 'Spiff Comment'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtSpiffSent: TcxDBDateEdit
        Left = 135
        Top = 21
        DataBinding.DataField = 'Spiff_Sent'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 100
      end
      object edtSpiffReceived: TcxDBDateEdit
        Left = 135
        Top = 75
        DataBinding.DataField = 'Spiff_Received'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 100
      end
      object edtSpiffAmount: TcxDBCurrencyEdit
        Left = 135
        Top = 48
        DataBinding.DataField = 'Spiff_Amount'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 100
      end
      object mSpiffComment: TcxDBMemo
        Left = 135
        Top = 102
        DataBinding.DataField = 'Spiff_Comment'
        DataBinding.DataSource = dsApplianceJobs
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Height = 55
        Width = 359
      end
    end
    object edtFinalizedDate: TcxDBDateEdit
      Left = 136
      Top = 29
      DataBinding.DataField = 'Finalized_Date'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object edtFinalizedAmount: TcxDBCurrencyEdit
      Left = 136
      Top = 56
      DataBinding.DataField = 'Finalized_Amount'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edtDeliveryInstallScheduled: TcxDBDateEdit
      Left = 395
      Top = 29
      DataBinding.DataField = 'DeliveryInstall_Scheduled'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
    object edtDeliveryInstallComplete: TcxDBDateEdit
      Left = 395
      Top = 56
      DataBinding.DataField = 'DeliveryInstall_Complete'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 100
    end
    object edtClosedByRebate: TcxDBDateEdit
      Left = 136
      Top = 384
      DataBinding.DataField = 'Closed_By_Rebate'
      DataBinding.DataSource = dsApplianceJobs
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 6
      Width = 100
    end
  end
  object alDB: TActionList
    Images = dmApplianceTracking.imgList
    OnUpdate = alDBUpdate
    Left = 208
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 472
    Top = 73
  end
  object dsApplianceJobs: TDataSource
    DataSet = datApplianceJobs
    Left = 384
    Top = 280
  end
  object qryJobInfo: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID '
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',JD.Sales_Initial'
      #9',JD.Buyer'
      #9',JD.Owner'
      'FROM  PCJobData JD '
      'WHERE JD.ID = :JobID')
    Left = 440
    Top = 73
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datApplianceJobs: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Appliance_Jobs'
      'WHERE App_Job_ID = :ApplianceID')
    Left = 352
    Top = 281
    ParamData = <
      item
        Name = 'APPLIANCEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
