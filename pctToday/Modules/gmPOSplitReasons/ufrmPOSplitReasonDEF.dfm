inherited frmPOSplitReasonDEF: TfrmPOSplitReasonDEF
  Left = 2104
  Top = 53
  Caption = 'PO Split Reason Data Entry'
  ClientHeight = 118
  ClientWidth = 531
  Position = poOwnerFormCenter
  ExplicitWidth = 549
  ExplicitHeight = 159
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 99
    Width = 531
    ExplicitTop = 358
    ExplicitWidth = 615
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 531
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 615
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
      Images = dmPOSplitReasons.ButtonImageList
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
  end
  object pnlReason: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 531
    Height = 58
    Align = alClient
    Buttons = []
    Caption = 'PO Split Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 615
    ExplicitHeight = 182
    object Label1: TLabel
      Left = 20
      Top = 27
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO Type'
    end
    object Requirement: TLabel
      Left = 205
      Top = 27
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Split Reason'
    end
    object edtMaterialLabor: TcxDBComboBox
      Left = 67
      Top = 24
      DataBinding.DataField = 'MaterialLabor'
      DataBinding.DataSource = dsPOSplitReason
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Material'
        'Labor')
      TabOrder = 0
      Width = 121
    end
    object edtSplitReason: TcxDBTextEdit
      Left = 272
      Top = 24
      DataBinding.DataField = 'SplitReason'
      DataBinding.DataSource = dsPOSplitReason
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 241
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 269
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 326
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 212
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 156
    Top = 8
  end
  object alDB: TActionList
    Images = dmPOSplitReasons.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 48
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
  object datPOSplitReason: TADODataSet
    Connection = dmPOSplitReasons.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM _MTO_Split_Reasons'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 40
    Top = 40
  end
  object dsPOSplitReason: TDataSource
    DataSet = datPOSplitReason
    Left = 112
    Top = 56
  end
end
