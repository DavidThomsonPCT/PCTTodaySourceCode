object frmClosePermit: TfrmClosePermit
  Left = 0
  Top = 0
  Caption = 'Close Permit'
  ClientHeight = 194
  ClientWidth = 411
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
    Width = 411
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 415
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
      Images = dmJobLeads.imgLstButtonGlyphs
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
    Width = 411
    Height = 153
    Align = alClient
    Buttons = []
    Caption = 'Closed Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 415
    ExplicitHeight = 154
    object By: TLabel
      Left = 252
      Top = 113
      Width = 12
      Height = 13
      Caption = 'By'
    end
    object cxLabel3: TcxLabel
      Left = 24
      Top = 28
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 64
    end
    object edtClosedReason: TcxDBLookupComboBox
      Left = 70
      Top = 27
      DataBinding.DataField = 'ClosedReasonID'
      DataBinding.DataSource = dsPermit
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.KeyFieldNames = 'PermitClosedReasonID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsReasons
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 289
    end
    object cxLabel2: TcxLabel
      Left = 10
      Top = 53
      Caption = 'Closed Comments'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 54
      AnchorX = 64
    end
    object mClosedComments: TcxDBMemo
      Left = 70
      Top = 53
      DataBinding.DataField = 'ClosedComments'
      DataBinding.DataSource = dsPermit
      ParentShowHint = False
      Properties.ClearKey = 46
      Properties.ScrollBars = ssVertical
      ShowHint = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 52
      Width = 289
    end
    object lblDateClosed: TcxLabel
      Left = 38
      Top = 111
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 65
    end
    object edDateClosed: TcxDBDateEdit
      Left = 70
      Top = 110
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsPermit
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 97
    end
    object edClosedBy: TcxDBTextEdit
      Left = 270
      Top = 110
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsPermit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 89
    end
  end
  object dsPermit: TDataSource
    DataSet = datPermit
    Left = 152
    Top = 112
  end
  object datPermit: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ClosedReasonID'#13#10#9',ClosedComments'#13#10#9',ClosedBy'#13#10#9',' +
      'ClosedDate'#13#10'FROM Permits'#13#10'WHERE ID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 120
    Top = 112
  end
  object qryReasons: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PermitClosedReasonID'#13#10#9',Description'#13#10#9',Requirement'#13#10#9',' +
      'CommentRequirement'#13#10#9',ClosedBy'#13#10#9',ClosedDate'#13#10#9',ClosedReason'#13#10'FR' +
      'OM PermitClosedReason'
    Parameters = <>
    Left = 248
    Top = 112
  end
  object dsReasons: TDataSource
    DataSet = qryReasons
    Left = 280
    Top = 112
  end
  object ActionList1: TActionList
    Images = dmJobLeads.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 184
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 13
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
end
