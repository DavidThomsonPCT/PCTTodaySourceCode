object frmBusinessTypeDEF: TfrmBusinessTypeDEF
  Left = 2104
  Top = 53
  Caption = 'Business Type Data Entry'
  ClientHeight = 387
  ClientWidth = 615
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
      Images = dmBusinessType.ButtonImageList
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
    Height = 211
    Align = alClient
    Buttons = []
    Caption = 'Business Type'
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
      Left = 63
      Top = 27
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Type'
    end
    object Requirement: TLabel
      Left = 57
      Top = 53
      Width = 74
      Height = 26
      Alignment = taRightJustify
      Caption = 'Business Type "Requirements"'
      WordWrap = True
    end
    object Label4: TLabel
      Left = 50
      Top = 169
      Width = 81
      Height = 26
      Alignment = taCenter
      Caption = 'Calculate Status && Stage'
      WordWrap = True
    end
    object edtDescription: TcxDBTextEdit
      Left = 137
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsBusinessType
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 332
    end
    object edtRequirement: TcxDBMemo
      Left = 137
      Top = 51
      DataBinding.DataField = 'Requirement'
      DataBinding.DataSource = dsBusinessType
      TabOrder = 1
      Height = 118
      Width = 332
    end
    object cbCalculateStatusStage: TcxDBImageComboBox
      Left = 137
      Top = 175
      DataBinding.DataField = 'CalculateStatusStage'
      DataBinding.DataSource = dsBusinessType
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 2
      Width = 121
    end
  end
  object pnlReasonClosed: TJvCaptionPanel
    Left = 0
    Top = 252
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
      Left = 117
      Top = 62
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'P F L'
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 146
      Top = 32
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsBusinessType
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
      DataBinding.DataSource = dsBusinessType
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
      DataBinding.DataSource = dsBusinessType
      TabOrder = 2
      Height = 54
      Width = 332
    end
  end
  object alDB: TActionList
    Images = dmBusinessType.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 120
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
  object datBusinessType: TADODataSet
    Connection = dmBusinessType.conMPCS
    CursorType = ctStatic
    BeforePost = datBusinessTypeBeforePost
    CommandText = 'SELECT * '#13#10'FROM BusinessType'#13#10'WHERE ID = :ID'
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
  object dsBusinessType: TDataSource
    DataSet = datBusinessType
    Left = 384
    Top = 160
  end
end
