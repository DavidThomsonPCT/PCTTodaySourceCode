object frmCancelEMarketing: TfrmCancelEMarketing
  Left = 2268
  Top = 464
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cancel Campaign'
  ClientHeight = 172
  ClientWidth = 349
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 349
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMarketing.imgList
    TabOrder = 0
    ExplicitWidth = 321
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
  object pnlCancel: TPanel
    Left = 0
    Top = 39
    Width = 349
    Height = 133
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 368
    ExplicitTop = 45
    ExplicitWidth = 353
    object Label1: TLabel
      Left = 44
      Top = 11
      Width = 58
      Height = 13
      Caption = 'Cancel Date'
      Color = clBtnFace
      ParentColor = False
    end
    object Label3: TLabel
      Left = 31
      Top = 38
      Width = 71
      Height = 13
      Caption = 'Cancel Reason'
      Color = clBtnFace
      ParentColor = False
    end
    object Label2: TLabel
      Left = 41
      Top = 104
      Width = 61
      Height = 13
      Caption = 'Cancelled By'
      Color = clBtnFace
      ParentColor = False
    end
    object edCancelDate: TcxDBDateEdit
      Left = 108
      Top = 8
      DataBinding.DataField = 'Cancel_Date'
      DataBinding.DataSource = dsEMarketing
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object memCancelReason: TcxDBMemo
      Left = 108
      Top = 35
      DataBinding.DataField = 'Cancel_Reason'
      DataBinding.DataSource = dsEMarketing
      TabOrder = 1
      Height = 60
      Width = 121
    end
    object edCancelledBy: TcxDBTextEdit
      Left = 108
      Top = 101
      DataBinding.DataField = 'Cancelled_By'
      DataBinding.DataSource = dsEMarketing
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
  end
  object datEMarketing: TADODataSet
    Connection = dmMarketing.dbMPCS
    AfterOpen = datEMarketingAfterOpen
    BeforePost = datEMarketingBeforePost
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
    Left = 256
    Top = 56
  end
  object dsEMarketing: TDataSource
    DataSet = datEMarketing
    Left = 256
    Top = 112
  end
  object ActionList1: TActionList
    Images = dmMarketing.imgList
    OnUpdate = ActionList1Update
    Left = 24
    Top = 112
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
end
