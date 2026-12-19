object frmErrorSubDepartmentDEF: TfrmErrorSubDepartmentDEF
  Left = 0
  Top = 0
  Caption = 'Process Improvement Sub Department'
  ClientHeight = 341
  ClientWidth = 531
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 531
    Height = 300
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Sub Department'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label2: TLabel
      Left = 31
      Top = 56
      Width = 86
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sub Department'
    end
    object Label1: TLabel
      Left = 24
      Top = 27
      Width = 93
      Height = 15
      Alignment = taRightJustify
      Caption = 'Main Department'
    end
    object Label6: TLabel
      Left = 93
      Top = 85
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Goal'
    end
    object edtDescription: TcxDBTextEdit
      Left = 123
      Top = 53
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsSubDept
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 350
    end
    object GroupBox1: TGroupBox
      Left = 24
      Top = 128
      Width = 473
      Height = 153
      Caption = 'Inactive'
      TabOrder = 1
      object Label3: TLabel
        Left = 50
        Top = 26
        Width = 24
        Height = 15
        Alignment = taRightJustify
        Caption = 'Date'
      end
      object Label4: TLabel
        Left = 309
        Top = 26
        Width = 13
        Height = 15
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label5: TLabel
        Left = 15
        Top = 52
        Width = 59
        Height = 15
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object edtInactiveDate: TcxDBDateEdit
        Left = 80
        Top = 23
        DataBinding.DataField = 'InactiveDate'
        DataBinding.DataSource = dsSubDept
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtInactiveDatePropertiesCloseUp
        TabOrder = 0
        OnExit = edtInactiveDatePropertiesCloseUp
        Width = 121
      end
      object edtInactiveBy: TcxDBTextEdit
        Left = 328
        Top = 23
        DataBinding.DataField = 'InactiveBy'
        DataBinding.DataSource = dsSubDept
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object mInactiveComments: TcxDBMemo
        Left = 80
        Top = 56
        DataBinding.DataField = 'InactiveComments'
        DataBinding.DataSource = dsSubDept
        TabOrder = 2
        Height = 81
        Width = 369
      end
    end
    object cbDeptID: TcxDBLookupComboBox
      Left = 123
      Top = 24
      DataBinding.DataField = 'DeptID'
      DataBinding.DataSource = dsSubDept
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'DeptID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDepts
      TabOrder = 2
      Width = 350
    end
    object edtGoal: TcxDBCurrencyEdit
      Left = 123
      Top = 82
      DataBinding.DataField = 'Goal'
      DataBinding.DataSource = dsSubDept
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 3
      Width = 121
    end
  end
  object pnlToolBar: TPanel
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
      Images = dmErrors.ButtonImageList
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
  object datSubDept: TFDQuery
    BeforePost = datSubDeptBeforePost
    Connection = dmErrors.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorSubDepartments '
      'WHERE SubDeptID = :SubDepartmentID'
      'ORDER BY Description')
    Left = 280
    Top = 137
    ParamData = <
      item
        Name = 'SUBDEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsSubDept: TDataSource
    DataSet = datSubDept
    Left = 320
    Top = 137
  end
  object alDB: TActionList
    Images = dmErrors.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 216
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
  object qryDepts: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorDepartments'
      'ORDER BY Description')
    Left = 312
    Top = 225
  end
  object dsDepts: TDataSource
    DataSet = qryDepts
    Left = 352
    Top = 225
  end
end
