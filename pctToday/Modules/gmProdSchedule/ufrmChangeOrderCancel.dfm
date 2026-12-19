object frmChangeOrderCancel: TfrmChangeOrderCancel
  Left = 0
  Top = 0
  Caption = 'Cancel Change Order'
  ClientHeight = 303
  ClientWidth = 557
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 557
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -2
    ExplicitWidth = 626
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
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
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 557
    Height = 262
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Cancel Change Log'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 16
    ExplicitTop = 64
    ExplicitWidth = 569
    ExplicitHeight = 337
    object cxLabel1: TcxLabel
      Left = 15
      Top = 24
      Caption = 'Cancelled Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 98
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 104
      Top = 23
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsChangeOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtCancelledDatePropertiesChange
      TabOrder = 1
      Width = 121
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 320
      Top = 23
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsChangeOrder
      TabOrder = 2
      Width = 121
    end
    object cxLabel2: TcxLabel
      Left = 297
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 314
    end
    object cxLabel3: TcxLabel
      Left = 15
      Top = 53
      Caption = 'Cancelled Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 98
    end
    object mCancelledComments: TcxDBMemo
      Left = 104
      Top = 52
      DataBinding.DataField = 'CancelledComments'
      DataBinding.DataSource = dsChangeOrder
      TabOrder = 5
      Height = 181
      Width = 337
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 292
    Top = 112
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datChangeOrder: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ID'#13#10#9',CancelledBy'#13#10#9',CancelledDate'#13#10#9',CancelledComments'#13#10 +
      'FROM ChangeOrders'#13#10'WHERE ID  = :ChangeOrderID'
    Parameters = <
      item
        Name = 'ChangeOrderID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 120
    Top = 169
  end
  object dsChangeOrder: TDataSource
    DataSet = datChangeOrder
    Left = 120
    Top = 224
  end
end
