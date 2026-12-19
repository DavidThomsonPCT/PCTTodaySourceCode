object frmCancelJournal: TfrmCancelJournal
  Left = 948
  Top = 345
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cancel Journal'
  ClientHeight = 179
  ClientWidth = 308
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 308
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMarketing.imgList
    TabOrder = 0
    ExplicitWidth = 291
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
  object pnlJournal: TPanel
    Left = 0
    Top = 39
    Width = 308
    Height = 140
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 45
    ExplicitWidth = 329
    ExplicitHeight = 201
    object Label1: TLabel
      Left = 28
      Top = 11
      Width = 58
      Height = 13
      Caption = 'Cancel Date'
      Color = clBtnFace
      ParentColor = False
    end
    object Label3: TLabel
      Left = 15
      Top = 38
      Width = 71
      Height = 13
      Caption = 'Cancel Reason'
      Color = clBtnFace
      ParentColor = False
    end
    object Label2: TLabel
      Left = 25
      Top = 104
      Width = 61
      Height = 13
      Caption = 'Cancelled By'
      Color = clBtnFace
      ParentColor = False
    end
    object edCancelDate: TcxDBDateEdit
      Left = 92
      Top = 8
      DataBinding.DataField = 'Cancel_Date'
      DataBinding.DataSource = dsJournal
      TabOrder = 0
      Width = 121
    end
    object memCancelReason: TcxDBMemo
      Left = 92
      Top = 35
      DataBinding.DataField = 'Cancel_Reason'
      DataBinding.DataSource = dsJournal
      TabOrder = 1
      Height = 60
      Width = 121
    end
    object edCancelledBy: TcxDBTextEdit
      Left = 92
      Top = 101
      DataBinding.DataField = 'Cancelled_By'
      DataBinding.DataSource = dsJournal
      Enabled = False
      TabOrder = 2
      Width = 121
    end
  end
  object datJournal: TADODataSet
    Connection = dmMarketing.dbMPCS
    AfterOpen = datJournalAfterOpen
    BeforePost = datJournalBeforePost
    CommandText = 'SELECT * '#13#10'FROM Marketing_Journal '#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 136
    Top = 112
  end
  object dsJournal: TDataSource
    DataSet = datJournal
    Left = 184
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
