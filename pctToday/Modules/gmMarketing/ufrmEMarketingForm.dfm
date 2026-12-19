object frmEMarketingForm: TfrmEMarketingForm
  Left = 1071
  Top = 264
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'e-Marketing Data Entry Form'
  ClientHeight = 266
  ClientWidth = 489
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 489
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMarketing.imgList
    TabOrder = 1
    ExplicitWidth = 995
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
    object btnCancelCampaign: TToolButton
      Left = 94
      Top = 0
      Caption = 'btnCancelCampaign'
      ImageIndex = 14
      OnClick = btnCancelCampaignClick
    end
    object ToolButton3: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnAdminMode: TToolButton
      Left = 141
      Top = 0
      Caption = 'btnAdminMode'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAdminModeClick
    end
  end
  object pnleMarketing: TPanel
    Left = 0
    Top = 39
    Width = 489
    Height = 227
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 995
    ExplicitHeight = 437
    object lblIssueName: TLabel
      Left = 87
      Top = 17
      Width = 56
      Height = 13
      Caption = 'Issue Name'
      Color = clBtnFace
      ParentColor = False
    end
    object lblActual: TLabel
      Left = 188
      Top = 51
      Width = 30
      Height = 13
      Caption = 'Actual'
      Color = clBtnFace
      ParentColor = False
    end
    object lblPlanned: TLabel
      Left = 314
      Top = 51
      Width = 38
      Height = 13
      Caption = 'Planned'
      Color = clBtnFace
      ParentColor = False
    end
    object lblSchedule_Photoshoot: TLabel
      Left = 69
      Top = 75
      Width = 74
      Height = 13
      Caption = 'Receive Photos'
      Color = clBtnFace
      ParentColor = False
    end
    object lblCreate_Graphics: TLabel
      Left = 39
      Top = 102
      Width = 104
      Height = 13
      Caption = 'Create Email Graphics'
      Color = clBtnFace
      ParentColor = False
    end
    object lblUpdate_Website: TLabel
      Left = 66
      Top = 129
      Width = 77
      Height = 13
      Caption = 'Update Website'
      Color = clBtnFace
      ParentColor = False
    end
    object lblUpdate_CC: TLabel
      Left = 20
      Top = 156
      Width = 123
      Height = 13
      Caption = 'Update Constant Contact'
      Color = clBtnFace
      ParentColor = False
    end
    object lblSend_Campaign: TLabel
      Left = 69
      Top = 183
      Width = 74
      Height = 13
      Caption = 'Send Campaign'
      Color = clBtnFace
      ParentColor = False
    end
    object edIssueName: TcxDBTextEdit
      Left = 149
      Top = 14
      DataBinding.DataField = 'Issue_Name'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 251
    end
    object edActual_Schedule_Photoshoot: TcxDBDateEdit
      Left = 149
      Top = 72
      DataBinding.DataField = 'Complete_Photoshoot'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      OnExit = edActual_Schedule_PhotoshootExit
      Width = 121
    end
    object edPlanned_Schedule_Photoshoot: TcxDBDateEdit
      Left = 279
      Top = 72
      DataBinding.DataField = 'Due_Photoshoot'
      DataBinding.DataSource = dsEMarketing
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edActual_Email_Graphics: TcxDBDateEdit
      Left = 149
      Top = 99
      DataBinding.DataField = 'Complete_Create_Graphics'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      OnExit = edActual_Email_GraphicsExit
      Width = 121
    end
    object edPlanned_Email_Graphics: TcxDBDateEdit
      Left = 279
      Top = 99
      DataBinding.DataField = 'Due_Create_Graphics'
      DataBinding.DataSource = dsEMarketing
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 121
    end
    object edActual_Update_Website: TcxDBDateEdit
      Left = 149
      Top = 126
      DataBinding.DataField = 'Complete_Update_Website'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnExit = edActual_Update_WebsiteExit
      Width = 121
    end
    object edPlanned_Update_Website: TcxDBDateEdit
      Left = 279
      Top = 126
      DataBinding.DataField = 'Due_Update_Website'
      DataBinding.DataSource = dsEMarketing
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 121
    end
    object edActual_Update_CC: TcxDBDateEdit
      Left = 149
      Top = 153
      DataBinding.DataField = 'Complete_Update_CC'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnExit = edActual_Update_CCExit
      Width = 121
    end
    object edPlanned_Update_CC: TcxDBDateEdit
      Left = 279
      Top = 153
      DataBinding.DataField = 'Due_Update_CC'
      DataBinding.DataSource = dsEMarketing
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 121
    end
    object edActual_Send_Campaign: TcxDBDateEdit
      Left = 149
      Top = 180
      DataBinding.DataField = 'Complete_Send_Campaign'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      OnExit = edActual_Send_CampaignExit
      Width = 121
    end
    object edPlanned_Send_Campaign: TcxDBDateEdit
      Left = 279
      Top = 180
      DataBinding.DataField = 'Due_Send_Campaign'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      Properties.OnCloseUp = edPlanned_Send_CampaignPropertiesCloseUp
      TabOrder = 10
      OnExit = edPlanned_Send_CampaignPropertiesCloseUp
      Width = 121
    end
  end
  object ActionList1: TActionList
    Images = dmMarketing.imgList
    OnUpdate = ActionList1Update
    Left = 40
    Top = 80
    object acSave: TAction
      Caption = 'acSave'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datEMarketing: TADODataSet
    Connection = dmMarketing.dbMPCS
    BeforePost = datEMarketingBeforePost
    OnNewRecord = datEMarketingNewRecord
    CommandText = 'SELECT * '#13#10'FROM Marketing_EMarketing '#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 208
    Top = 8
  end
  object dsEMarketing: TDataSource
    DataSet = datEMarketing
    Left = 272
    Top = 8
  end
end
