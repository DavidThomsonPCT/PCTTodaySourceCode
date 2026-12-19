object frmNewSampleDoor: TfrmNewSampleDoor
  Left = 2104
  Top = 53
  Caption = 'New Sample Door'
  ClientHeight = 234
  ClientWidth = 878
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
    Width = 878
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmSampleDoors.ButtonImageList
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
  object pnlSampleDoorsGridFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 878
    Height = 193
    Align = alClient
    Buttons = []
    Caption = 'Sample Door '
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 196
    object cxLabel1: TcxLabel
      Left = 83
      Top = 27
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object cxLabel2: TcxLabel
      Left = 91
      Top = 54
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 115
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 81
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object cxLabel4: TcxLabel
      Left = 45
      Top = 108
      Caption = 'Lead Provider'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 115
    end
    object cxLabel5: TcxLabel
      Left = 34
      Top = 135
      Caption = 'Custom Finish #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object cxLabel6: TcxLabel
      Left = 11
      Top = 162
      Caption = 'Target Delivery Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 115
    end
    object cxLabel7: TcxLabel
      Left = 265
      Top = 27
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 342
    end
    object cxLabel8: TcxLabel
      Left = 290
      Top = 55
      Caption = '# of Units'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 342
    end
    object cxLabel9: TcxLabel
      Left = 278
      Top = 81
      Caption = 'Job Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 342
    end
    object cxLabel10: TcxLabel
      Left = 277
      Top = 108
      Caption = 'Project Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 342
    end
    object cxLabel11: TcxLabel
      Left = 286
      Top = 135
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 342
    end
    object edtJobNum: TcxDBTextEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 110
    end
    object edtJobName: TcxDBTextEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 110
    end
    object edtAddOnPart: TcxDBTextEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'AddOnPart'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 110
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 348
      Top = 26
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 110
    end
    object edtNumberOfUnits: TcxDBTextEdit
      Left = 348
      Top = 53
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 110
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 348
      Top = 80
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 110
    end
    object edtBidType: TcxDBTextEdit
      Left = 348
      Top = 107
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 110
    end
    object edtContractor: TcxDBTextEdit
      Left = 348
      Top = 134
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 110
    end
    object edtLeadProvider: TcxDBTextEdit
      Left = 121
      Top = 107
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 110
    end
    object edtFinishType: TcxDBTextEdit
      Left = 121
      Top = 134
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 110
    end
    object edtCustomerExpectedDelivery: TcxDBDateEdit
      Left = 121
      Top = 161
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 16
      Width = 110
    end
    object mComments: TcxDBMemo
      Left = 544
      Top = 26
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsPCJobData
      TabOrder = 22
      Height = 129
      Width = 305
    end
    object cxLabel12: TcxLabel
      Left = 484
      Top = 27
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 538
    end
  end
  object alDB: TActionList
    Images = dmSampleDoors.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 112
    Top = 6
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
  object dsPCJobData: TDataSource
    DataSet = datPCJobData
    Left = 240
    Top = 104
  end
  object datPCJobData: TFDQuery
    AfterPost = datPCJobDataAfterPost
    OnNewRecord = datPCJobDataNewRecord
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      ' SELECT '
      #9'ID'
      #9',JobNum'
      #9',Part'
      #9',AddOnPart'
      #9',Job_Name'
      #9',Finish_Type'
      #9',Customer_Expected_Delivery'
      #9',Sales_Initial -- '#39'PT'#39
      #9',ContractorID  -- 6'
      #9',Contractor'
      #9',Job_Location -- '#39'Will Call'#39
      ' '#9',Department'
      ' '#9',Comments'
      'FROM PCJobData JD'
      'WHERE JD.ID = -1')
    Left = 240
    Top = 73
  end
  object qryGetNextPart: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 AddOnPart '
      'FROM PCJobData '
      'WHERE JobNum = 999 '
      #9'AND ISNUMERIC(AddOnPart) = 1 '
      'ORDER BY CAST(AddOnPart AS INT) DESC')
    Left = 248
    Top = 6
  end
  object datCustomTeamLog: TFDQuery
    BeforePost = datCustomTeamLogBeforePost
    OnNewRecord = datCustomTeamLogNewRecord
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      ' SELECT '
      #9'jobnum'
      #9',Lead_Provider'
      #9',bidtype -- '#39'Samples'#39
      #9',Number_Of_Units -- 1'
      #9',loggedin'
      #9',LoggedInBy'
      'FROM customteamlog '
      'WHERE ID = -1')
    Left = 304
    Top = 73
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 304
    Top = 104
  end
end
