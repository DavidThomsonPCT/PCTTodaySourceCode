object frmProjectRevisionTrackingDEF: TfrmProjectRevisionTrackingDEF
  Left = 2104
  Top = 53
  Caption = 'Project Revision Category DEF'
  ClientHeight = 331
  ClientWidth = 512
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
    Width = 512
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 508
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
      Images = dmProjectRevisionCategories.ButtonImageList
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
  object pnlProjectRevisionTracking: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 512
    Height = 290
    Align = alClient
    Buttons = []
    Caption = 'Project Revision Category'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 508
    ExplicitHeight = 289
    object Label1: TLabel
      Left = 32
      Top = 54
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Category Name'
      FocusControl = edtName
    end
    object Label2: TLabel
      Left = 6
      Top = 81
      Width = 101
      Height = 13
      Alignment = taRightJustify
      Caption = 'Category Description'
      FocusControl = mDescription
    end
    object Label3: TLabel
      Left = 46
      Top = 249
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtLoggedDate
    end
    object Label4: TLabel
      Left = 247
      Top = 249
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
      FocusControl = edtLoggedBy
    end
    object Label5: TLabel
      Left = 48
      Top = 27
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
      FocusControl = edtName
    end
    object Label6: TLabel
      Left = 60
      Top = 206
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sequence'
      FocusControl = edtSequence
    end
    object edtName: TcxDBTextEdit
      Left = 113
      Top = 51
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsCategories
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 375
    end
    object mDescription: TcxDBMemo
      Left = 113
      Top = 78
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsCategories
      TabOrder = 2
      Height = 119
      Width = 375
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 113
      Top = 246
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsCategories
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 265
      Top = 246
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsCategories
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object cbProductLineID: TcxDBLookupComboBox
      Left = 113
      Top = 24
      DataBinding.DataField = 'ProductLineID'
      DataBinding.DataSource = dsCategories
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      TabOrder = 0
      Width = 180
    end
    object edtSequence: TcxDBCurrencyEdit
      Left = 113
      Top = 203
      DataBinding.DataField = 'Sequence'
      DataBinding.DataSource = dsCategories
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 5
      Width = 96
    end
  end
  object alDB: TActionList
    Images = dmProjectRevisionCategories.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 136
    Top = 144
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
  object dsCategories: TDataSource
    DataSet = datCategories
    Left = 304
    Top = 128
  end
  object datCategories: TFDQuery
    OnNewRecord = datCategoriesNewRecord
    Connection = dmProjectRevisionCategories.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectRevisionCategories'
      'WHERE ID = :ID'
      ''
      '')
    Left = 272
    Top = 129
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object qryProductLine: TFDQuery
    Connection = dmProjectRevisionCategories.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductLine')
    Left = 424
    Top = 113
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 424
    Top = 169
  end
end
