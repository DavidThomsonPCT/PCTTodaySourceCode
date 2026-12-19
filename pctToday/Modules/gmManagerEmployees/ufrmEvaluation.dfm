object frmEvaluation: TfrmEvaluation
  Left = 2104
  Top = 53
  Caption = 'Evaluation Notes'
  ClientHeight = 309
  ClientWidth = 656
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
    Width = 656
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmManagerEmployees.ButtonImageList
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
  object pnlEval: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 656
    Height = 268
    Align = alClient
    Buttons = []
    Caption = 'Evaluation'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Requirement: TLabel
      Left = 64
      Top = 111
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label1: TLabel
      Left = 27
      Top = 30
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Evaluation Of'
    end
    object Label2: TLabel
      Left = 373
      Top = 30
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Evaluation By'
    end
    object Label3: TLabel
      Left = 15
      Top = 57
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Evaluation Type'
    end
    object Label4: TLabel
      Left = 16
      Top = 84
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Evaluation Date'
    end
    object Label5: TLabel
      Left = 16
      Top = 235
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Next Evaluation'
    end
    object edtNotes: TcxDBMemo
      Left = 98
      Top = 108
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsEval
      TabOrder = 4
      Height = 118
      Width = 332
    end
    object edtEmployeeName: TcxDBTextEdit
      Left = 98
      Top = 27
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 150
    end
    object edtEvalTypeID: TcxDBLookupComboBox
      Left = 98
      Top = 54
      DataBinding.DataField = 'EvalTypeID'
      DataBinding.DataSource = dsEval
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmManagerEmployees.dsEvalTypes
      TabOrder = 1
      Width = 150
    end
    object edtEvalDate: TcxDBDateEdit
      Left = 98
      Top = 81
      DataBinding.DataField = 'EvalDate'
      DataBinding.DataSource = dsEval
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 2
      Width = 150
    end
    object edtNextEvalDate: TcxDBDateEdit
      Left = 98
      Top = 232
      DataBinding.DataField = 'NextEvalDate'
      DataBinding.DataSource = dsEval
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 5
      Width = 150
    end
    object cbEvalBy: TcxDBLookupComboBox
      Left = 444
      Top = 27
      DataBinding.DataField = 'EvalBy'
      DataBinding.DataSource = dsEval
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ManagerID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsManagers
      TabOrder = 3
      Width = 165
    end
  end
  object alDB: TActionList
    Images = dmManagerEmployees.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 384
    Top = 184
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
  object dsEval: TDataSource
    DataSet = datEval
    Left = 128
    Top = 208
  end
  object dsManagers: TDataSource
    DataSet = qryManagers
    Left = 312
    Top = 209
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 224
    Top = 208
  end
  object datEval: TFDQuery
    BeforePost = FDQuery1BeforePost
    OnNewRecord = datEvalNewRecord
    Connection = dmManagerEmployees.conHR
    SQL.Strings = (
      'SELECT * '
      'FROM Evaluations'
      'WHERE ID = :ID')
    Left = 128
    Top = 161
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryManagers: TFDQuery
    MasterSource = dsEmployee
    MasterFields = 'MainDepartmentID'
    Connection = dmManagerEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vManagers'
      'WHERE MainDepartmentID = :MainDepartmentID'
      'ORDER BY FullName')
    Left = 312
    Top = 161
    ParamData = <
      item
        Name = 'MAINDEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object qryEmployee: TFDQuery
    Connection = dmManagerEmployees.conHR
    SQL.Strings = (
      'SELECT FullName, MainDepartmentID'
      'FROM Employees'
      'WHERE ID = :EmployeeID')
    Left = 224
    Top = 161
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 73
      end>
  end
end
