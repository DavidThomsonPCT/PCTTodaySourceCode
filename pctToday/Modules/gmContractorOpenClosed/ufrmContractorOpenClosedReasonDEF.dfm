object frmContractorOpenClosedReasonDEF: TfrmContractorOpenClosedReasonDEF
  Left = 2104
  Top = 53
  Caption = 'Contractor Open/Closed Data Entry'
  ClientHeight = 561
  ClientWidth = 615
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 615
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmContractorOpenClosedReason.ButtonImageList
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
  object pnlReason: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 615
    Height = 385
    Align = alClient
    Buttons = []
    Caption = 'Contractor Open / Closed'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 36
      Top = 59
      Width = 104
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contr. Status Reason'
    end
    object Requirement: TLabel
      Left = 30
      Top = 86
      Width = 110
      Height = 26
      Alignment = taRightJustify
      Caption = 'Contr. Status Reason"Requirements"'
      WordWrap = True
    end
    object Label4: TLabel
      Left = 33
      Top = 210
      Width = 107
      Height = 26
      Alignment = taRightJustify
      Caption = 'Contr. Status Reason Comments "Eamples"'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 72
      Top = 32
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Open / Closed'
    end
    object edtDescription: TcxDBTextEdit
      Left = 146
      Top = 56
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsContractorOpenClosedReason
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 332
    end
    object mRequirement: TcxDBMemo
      Left = 146
      Top = 83
      DataBinding.DataField = 'Requirement'
      DataBinding.DataSource = dsContractorOpenClosedReason
      TabOrder = 2
      Height = 118
      Width = 332
    end
    object mExamples: TcxDBMemo
      Left = 146
      Top = 207
      DataBinding.DataField = 'Examples'
      DataBinding.DataSource = dsContractorOpenClosedReason
      TabOrder = 3
      Height = 118
      Width = 332
    end
    object cbStatus: TcxDBComboBox
      Left = 146
      Top = 29
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsContractorOpenClosedReason
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Open'
        'Closed'
        '')
      TabOrder = 0
      Width = 332
    end
  end
  object pnlReasonClosed: TJvCaptionPanel
    Left = 0
    Top = 426
    Width = 615
    Height = 135
    Align = alBottom
    Buttons = []
    Caption = 'Removed Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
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
      Left = 90
      Top = 62
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 146
      Top = 32
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsContractorOpenClosedReason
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
      DataBinding.DataSource = dsContractorOpenClosedReason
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
      DataBinding.DataSource = dsContractorOpenClosedReason
      TabOrder = 2
      Height = 54
      Width = 332
    end
  end
  object alDB: TActionList
    Images = dmContractorOpenClosedReason.ButtonImageList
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
  object datContractorOpenClosedReason: TADODataSet
    Connection = dmContractorOpenClosedReason.conMPCS
    CursorType = ctStatic
    BeforePost = datContractorOpenClosedReasonBeforePost
    CommandText = 'SELECT * '#13#10'FROM ContractorOpenClosedReason'#13#10'WHERE ID = :ID'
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
  object dsContractorOpenClosedReason: TDataSource
    DataSet = datContractorOpenClosedReason
    Left = 384
    Top = 160
  end
end
