inherited frmMethodOfContactForBusinessDEF: TfrmMethodOfContactForBusinessDEF
  Left = 2104
  Top = 53
  Caption = 'Business Method Of Contact Data Entry'
  ClientHeight = 405
  ClientWidth = 615
  Position = poOwnerFormCenter
  ExplicitWidth = 633
  ExplicitHeight = 446
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 386
    Width = 615
    ExplicitTop = 357
    ExplicitWidth = 615
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 615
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
      Images = dmMethodOfContactForBusiness.ButtonImageList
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
    Width = 615
    Height = 210
    Align = alClient
    Buttons = []
    Caption = 'Business Method Of Contact'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 181
    object Label1: TLabel
      Left = 115
      Top = 27
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Method Of Contact'
    end
    object Requirement: TLabel
      Left = 38
      Top = 54
      Width = 169
      Height = 13
      Alignment = taRightJustify
      Caption = 'Method Of Contact "Requirements"'
    end
    object Label4: TLabel
      Left = 156
      Top = 178
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sort Order'
    end
    object edtDescription: TcxDBTextEdit
      Left = 213
      Top = 24
      DataBinding.DataField = 'MethodOfContact'
      DataBinding.DataSource = dsMethodOfContactForBusiness
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 332
    end
    object edtRequirement: TcxDBMemo
      Left = 213
      Top = 51
      DataBinding.DataField = 'Requirement'
      DataBinding.DataSource = dsMethodOfContactForBusiness
      TabOrder = 1
      Height = 118
      Width = 332
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 213
      Top = 175
      DataBinding.DataField = 'SortOrder'
      DataBinding.DataSource = dsMethodOfContactForBusiness
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 2
      Width = 60
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 251
    Width = 615
    Height = 135
    Align = alBottom
    Buttons = []
    Caption = 'Reason Closed'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitTop = 222
    object Label3: TLabel
      Left = 43
      Top = 35
      Width = 97
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason Closed Date'
    end
    object Label2: TLabel
      Left = 355
      Top = 35
      Width = 15
      Height = 13
      Alignment = taRightJustify
      Caption = ' By'
    end
    object Label5: TLabel
      Left = 48
      Top = 62
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Method Of Contact'
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 146
      Top = 32
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsMethodOfContactForBusiness
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtClosedDatePropertiesChange
      TabOrder = 0
      Width = 92
    end
    object edtClosedBy: TcxDBTextEdit
      Left = 376
      Top = 32
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsMethodOfContactForBusiness
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 102
    end
    object edtClosedReason: TcxDBMemo
      Left = 146
      Top = 59
      DataBinding.DataField = 'ClosedReason'
      DataBinding.DataSource = dsMethodOfContactForBusiness
      TabOrder = 2
      Height = 62
      Width = 332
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
    Images = dmMethodOfContactForBusiness.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 136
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
  object datMethodOfContactForBusiness: TADODataSet
    Connection = dmMethodOfContactForBusiness.conMPCS
    CursorType = ctStatic
    BeforePost = datMethodOfContactForBusinessBeforePost
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactBusiness'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 384
    Top = 112
  end
  object dsMethodOfContactForBusiness: TDataSource
    DataSet = datMethodOfContactForBusiness
    Left = 384
    Top = 160
  end
end
