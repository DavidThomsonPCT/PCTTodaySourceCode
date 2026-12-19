object frmLateChangeCategoriesDEF: TfrmLateChangeCategoriesDEF
  Left = 1032
  Top = 16
  Caption = 'Late Change Category'
  ClientHeight = 100
  ClientWidth = 645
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
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 645
    Height = 167
    Align = alTop
    Buttons = []
    Caption = 'Late Change Category'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 49
      Top = 24
      Caption = 'Late Change Category'
      TabOrder = 0
    end
    object edtDescription: TcxDBTextEdit
      Left = 168
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsLateChangeCategory
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 337
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 645
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 139
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmLateChangeCategories.ButtonImageList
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
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Action = acNew
      end
      object ToolButton2: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object alDB: TActionList
    Images = dmLateChangeCategories.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 176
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
      Hint = 'New Category'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsLateChangeCategory: TDataSource
    DataSet = datLateChangeCategory
    Left = 352
    Top = 43
  end
  object datLateChangeCategory: TFDQuery
    BeforePost = datLateChangeCategoryBeforePost
    Connection = dmLateChangeCategories.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM LateChangeCategories'
      'WHERE ID = :ID'
      '')
    Left = 320
    Top = 43
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmLateChangeCategories.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT COUNT(*) As RecordsFound FROM LateChangeCategories WHERE ' +
        'Description = :Description')
    Left = 488
    Top = 32
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
