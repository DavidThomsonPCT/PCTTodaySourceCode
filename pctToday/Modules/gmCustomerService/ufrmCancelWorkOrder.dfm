object frmCancelWorkOrder: TfrmCancelWorkOrder
  Left = 0
  Top = 0
  Caption = 'Cancel Workorder'
  ClientHeight = 142
  ClientWidth = 459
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
    Width = 459
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 398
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
      Images = dmWorkorder.imgList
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 459
    Height = 101
    Align = alClient
    Buttons = []
    Caption = 'Cancel Workorder'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 47
    ExplicitWidth = 622
    ExplicitHeight = 194
    object cxLabel1: TcxLabel
      Left = 30
      Top = 26
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 58
    end
    object cxLabel2: TcxLabel
      Left = 320
      Top = 26
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 337
    end
    object cxLabel3: TcxLabel
      Left = 16
      Top = 55
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 58
    end
    object edtwoCancel: TcxDBDateEdit
      Left = 64
      Top = 25
      DataBinding.DataField = 'woCancel'
      DataBinding.DataSource = dsWO
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnEditValueChanged = edtwoCancelPropertiesEditValueChanged
      TabOrder = 3
      Width = 121
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 343
      Top = 25
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsWO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 90
    end
    object cbCancelledReasonID: TcxDBLookupComboBox
      Left = 64
      Top = 54
      DataBinding.DataField = 'CancelledReasonID'
      DataBinding.DataSource = dsWO
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsWOReasons
      TabOrder = 5
      Width = 193
    end
  end
  object alDB: TActionList
    Images = dmWorkorder.imgList
    OnUpdate = alDBUpdate
    Left = 176
    Top = 8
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
  end
  object datWO: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM WorkOrder'#13#10'WHERE ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 88
    Top = 73
  end
  object dsWO: TDataSource
    DataSet = datWO
    Left = 120
    Top = 73
  end
  object qryWOReasons: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM WorkOrderCancelReasons'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 248
    Top = 71
  end
  object dsWOReasons: TDataSource
    DataSet = qryWOReasons
    Left = 280
    Top = 72
  end
end
