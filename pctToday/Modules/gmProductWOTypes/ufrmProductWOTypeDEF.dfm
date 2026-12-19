inherited frmProductWOTypeDEF: TfrmProductWOTypeDEF
  Left = 2104
  Top = 53
  Caption = 'Product WO Type Data Entry'
  ClientHeight = 117
  ClientWidth = 531
  Position = poOwnerFormCenter
  ExplicitWidth = 549
  ExplicitHeight = 158
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 98
    Width = 531
    ExplicitTop = 99
    ExplicitWidth = 531
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 531
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmProductWOTypes.ButtonImageList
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
    Height = 57
    Align = alClient
    Buttons = []
    Caption = 'Product WO Type'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 58
    object Requirement: TLabel
      Left = 19
      Top = 27
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product WO Type'
    end
    object edtDescription: TcxDBTextEdit
      Left = 112
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProductWOType
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 385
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
    Images = dmProductWOTypes.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 472
    Top = 16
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
  object datProductWOType: TADODataSet
    Connection = dmProductWOTypes.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM ProductWOType'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 408
    Top = 16
  end
  object dsProductWOType: TDataSource
    DataSet = datProductWOType
    Left = 440
    Top = 16
  end
end
