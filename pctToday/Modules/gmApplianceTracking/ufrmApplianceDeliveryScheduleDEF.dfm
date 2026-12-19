object frmApplianceDeliveryScheduleDEF: TfrmApplianceDeliveryScheduleDEF
  Left = 0
  Top = 0
  Caption = 'Appliance Delivery Schedule Data Entry'
  ClientHeight = 263
  ClientWidth = 681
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
    Width = 681
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 112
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
  object pnlPRiceschedule: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 681
    Height = 222
    Align = alClient
    Buttons = []
    Caption = 'Price Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label5: TLabel
      Left = 350
      Top = 28
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comment'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 72
      Top = 28
      Width = 115
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Request Date'
    end
    object Label2: TLabel
      Left = 68
      Top = 55
      Width = 118
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Available Date'
    end
    object Label3: TLabel
      Left = 35
      Top = 82
      Width = 151
      Height = 13
      Alignment = taRightJustify
      Caption = 'Committed Site Inspection Date'
    end
    object Label6: TLabel
      Left = 41
      Top = 109
      Width = 145
      Height = 13
      Alignment = taRightJustify
      Caption = 'Site Inspection Complete Date'
    end
    object Label7: TLabel
      Left = 18
      Top = 136
      Width = 168
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Committed Delivery Date'
    end
    object Label8: TLabel
      Left = 91
      Top = 163
      Width = 95
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Ship Date'
    end
    object Label9: TLabel
      Left = 34
      Top = 190
      Width = 152
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Install Complete Date'
    end
    object edtComments: TcxDBMemo
      Left = 401
      Top = 25
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsApplianceDelivery
      TabOrder = 0
      Height = 75
      Width = 256
    end
    object edtRequestDate: TcxDBDateEdit
      Left = 193
      Top = 25
      DataBinding.DataField = 'RequestDate'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 121
    end
    object edtAvailableDate: TcxDBDateEdit
      Left = 192
      Top = 52
      DataBinding.DataField = 'AvailableDate'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 2
      Width = 121
    end
    object edtCommittedSiteInspection: TcxDBDateEdit
      Left = 192
      Top = 79
      DataBinding.DataField = 'CommittedSiteInspection'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 121
    end
    object edtSiteInspectionComplete: TcxDBDateEdit
      Left = 192
      Top = 106
      DataBinding.DataField = 'SiteInspectionComplete'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 4
      Width = 121
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 193
      Top = 133
      DataBinding.DataField = 'CommittedDeliveryDate'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 5
      Width = 121
    end
    object edtShipDate: TcxDBDateEdit
      Left = 193
      Top = 160
      DataBinding.DataField = 'ShipDate'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 6
      Width = 121
    end
    object edtInstallCompleteDate: TcxDBDateEdit
      Left = 192
      Top = 187
      DataBinding.DataField = 'InstallCompleteDate'
      DataBinding.DataSource = dsApplianceDelivery
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 7
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmApplianceTracking.imgList
    OnUpdate = alDBUpdate
    Left = 560
    Top = 176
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
  object dsApplianceDelivery: TDataSource
    DataSet = datApplianceDelivery
    Left = 472
    Top = 192
  end
  object qryAppliance: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Appliance_Jobs'
      'WHERE App_Job_ID = :ApplianceID')
    Left = 472
    Top = 81
    ParamData = <
      item
        Name = 'APPLIANCEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryApplianceDelivery: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Appliance_Delivery'
      'WHERE AppID = :ApplianceID')
    Left = 592
    Top = 81
    ParamData = <
      item
        Name = 'APPLIANCEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datApplianceDelivery: TFDQuery
    OnNewRecord = datApplianceDeliveryNewRecord
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Appliance_Delivery'
      'WHERE ID = :DeliveryScheduleID')
    Left = 384
    Top = 129
    ParamData = <
      item
        Name = 'DELIVERYSCHEDULEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
