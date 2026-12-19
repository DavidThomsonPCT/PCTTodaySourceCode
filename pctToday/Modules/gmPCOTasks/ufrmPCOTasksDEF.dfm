object frmPCOTasksDEF: TfrmPCOTasksDEF
  Left = 2104
  Top = 53
  Caption = 'PCO Task Item'
  ClientHeight = 171
  ClientWidth = 448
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
    Width = 448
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
      Images = dmPCOTasks.ButtonImageList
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
  object pnlPCOTasks: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 448
    Height = 130
    Align = alClient
    Buttons = []
    Caption = 'PCO Task Item'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cbPCOCategoryID: TcxDBLookupComboBox
      Left = 98
      Top = 23
      DataBinding.DataField = 'PCOCategoryID'
      DataBinding.DataSource = dsPCOTasks
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPCOCategories
      TabOrder = 0
      Width = 300
    end
    object cxLabel1: TcxLabel
      Left = 13
      Top = 24
      Caption = 'Category Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 92
    end
    object edtDescription: TcxDBTextEdit
      Left = 98
      Top = 50
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPCOTasks
      TabOrder = 2
      Width = 300
    end
    object cxLabel2: TcxLabel
      Left = 18
      Top = 51
      Caption = 'Category Item'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 92
    end
    object cxLabel3: TcxLabel
      Left = 246
      Top = 89
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 300
    end
    object cxLabel4: TcxLabel
      Left = 27
      Top = 89
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 92
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 98
      Top = 88
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsPCOTasks
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 100
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 306
      Top = 88
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsPCOTasks
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 92
    end
  end
  object alDB: TActionList
    Images = dmPCOTasks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 80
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
  object dsPCOTasks: TDataSource
    DataSet = datPCOTasks
    Left = 144
    Top = 88
  end
  object datPCOTasks: TFDQuery
    OnNewRecord = datPCOTasksNewRecord
    Connection = dmPCOTasks.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM PCOTasks'
      'WHERE ID = :TaskID')
    Left = 144
    Top = 57
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPCOCategories: TFDQuery
    Connection = dmPCOTasks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOCategories'
      'ORDER By Sequence')
    Left = 272
    Top = 57
  end
  object dsPCOCategories: TDataSource
    DataSet = qryPCOCategories
    Left = 272
    Top = 81
  end
end
