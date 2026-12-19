object frmPCOCategoriesDEF: TfrmPCOCategoriesDEF
  Left = 2104
  Top = 53
  Caption = 'Project Scope Categories DEF'
  ClientHeight = 252
  ClientWidth = 470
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
    Width = 470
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
      Images = dmPCOCategories.ButtonImageList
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
  object pnlPCOCategories: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 470
    Height = 211
    Align = alClient
    Buttons = []
    Caption = 'Project Scope Categories'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 113
    object cxLabel1: TcxLabel
      Left = 26
      Top = 24
      Caption = 'Category Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 105
    end
    object edtName: TcxDBTextEdit
      Left = 111
      Top = 23
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsPCOCategory
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 300
    end
    object edtSequence: TcxDBCurrencyEdit
      Left = 111
      Top = 145
      DataBinding.DataField = 'Sequence'
      DataBinding.DataSource = dsPCOCategory
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 7
      Width = 79
    end
    object cxLabel2: TcxLabel
      Left = 54
      Top = 146
      Caption = 'Sequence'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 105
    end
    object cxLabel3: TcxLabel
      Left = 40
      Top = 173
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 105
    end
    object cxLabel4: TcxLabel
      Left = 247
      Top = 173
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 301
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 111
      Top = 172
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsPCOCategory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 307
      Top = 172
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsPCOCategory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 104
    end
    object cxLabel5: TcxLabel
      Left = 4
      Top = 51
      Caption = 'Category Desciption'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 105
    end
    object mDescription: TcxDBMemo
      Left = 111
      Top = 50
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPCOCategory
      TabOrder = 6
      Height = 89
      Width = 300
    end
  end
  object alDB: TActionList
    Images = dmPCOCategories.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 8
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
  object dsPCOCategory: TDataSource
    DataSet = datPCOCategory
    Left = 416
    Top = 88
  end
  object datPCOCategory: TFDQuery
    BeforePost = datPCOCategoryBeforePost
    OnNewRecord = datPCOCategoryNewRecord
    Connection = dmPCOCategories.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM PCOCategories'
      'WHERE ID = :CategoryID')
    Left = 384
    Top = 89
    ParamData = <
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmPCOCategories.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Found '
      'FROM PCOCategories'
      'WHERE Name = :Name')
    Left = 344
    Top = 89
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
