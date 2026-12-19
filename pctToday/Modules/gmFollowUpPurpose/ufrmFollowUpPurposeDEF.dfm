inherited frmFollowUpPurposeDEF: TfrmFollowUpPurposeDEF
  Left = 2104
  Top = 53
  Caption = 'FollowUp Purpose Data Entry'
  ClientHeight = 384
  ClientWidth = 615
  Position = poOwnerFormCenter
  ExplicitWidth = 633
  ExplicitHeight = 425
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 365
    Width = 615
    ExplicitTop = 431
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
      Images = dmFollowUpPurpose.ButtonImageList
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
    Height = 188
    Align = alClient
    Buttons = []
    Caption = 'FollowUp Purpose'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 224
    object Label1: TLabel
      Left = 122
      Top = 27
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'FollowUp Purpose'
    end
    object Requirement: TLabel
      Left = 45
      Top = 54
      Width = 162
      Height = 13
      Alignment = taRightJustify
      Caption = 'FollowUp Purpose "Requirements"'
    end
    object edtDescription: TcxDBTextEdit
      Left = 213
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsFollowUpPurpose
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 332
    end
    object edtRequirement: TcxDBMemo
      Left = 213
      Top = 51
      DataBinding.DataField = 'Requirement'
      DataBinding.DataSource = dsFollowUpPurpose
      TabOrder = 1
      Height = 118
      Width = 332
    end
  end
  object pnlReasonClosed: TJvCaptionPanel [3]
    Left = 0
    Top = 229
    Width = 615
    Height = 136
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
    ExplicitTop = 225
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
      Left = 17
      Top = 62
      Width = 123
      Height = 26
      Alignment = taRightJustify
      Caption = 'FollowUp Purpose Closed Reason'
      WordWrap = True
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 146
      Top = 32
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsFollowUpPurpose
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
      DataBinding.DataSource = dsFollowUpPurpose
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
      DataBinding.DataSource = dsFollowUpPurpose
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
    Images = dmFollowUpPurpose.ButtonImageList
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
  object datFollowUpPurpose: TADODataSet
    Connection = dmFollowUpPurpose.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpPurposeBeforePost
    CommandText = 'SELECT '#13#10#9'* '#13#10'FROM FollowUpPurpose'#13#10'WHERE ID = :ID'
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
  object dsFollowUpPurpose: TDataSource
    DataSet = datFollowUpPurpose
    Left = 384
    Top = 160
  end
end
