object frmEmployeeVerbalsDEF: TfrmEmployeeVerbalsDEF
  Left = 0
  Top = 0
  Caption = 'Employee Verbal Warning'
  ClientHeight = 196
  ClientWidth = 661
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
    Width = 661
    Height = 40
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 665
    object Label1: TLabel
      Left = 188
      Top = 14
      Width = 46
      Height = 13
      Caption = 'Employee'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 38
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmEmployees.pctImages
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
    object edtFullName: TcxDBTextEdit
      Left = 240
      Top = 11
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 201
    end
  end
  object pnlEmpPoints: TJvCaptionPanel
    Left = 0
    Top = 40
    Width = 661
    Height = 156
    Align = alClient
    Buttons = []
    Caption = 'Employee Verbal Warning'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 665
    ExplicitHeight = 157
    object Label3: TLabel
      Left = 21
      Top = 93
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issued By'
    end
    object Label4: TLabel
      Left = 250
      Top = 93
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issued Date'
    end
    object Label5: TLabel
      Left = 489
      Top = 56
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label6: TLabel
      Left = 500
      Top = 29
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label7: TLabel
      Left = 252
      Top = 120
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Expire Date'
    end
    object Label8: TLabel
      Left = 40
      Top = 29
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object edtIssuedDate: TcxDBDateEdit
      Left = 314
      Top = 90
      DataBinding.DataField = 'IssuedDate'
      DataBinding.DataSource = dsEmpVerbals
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 2
      OnExit = edtIssuedDateExit
      Width = 145
    end
    object edtIssuedBy: TcxDBLookupComboBox
      Left = 74
      Top = 90
      DataBinding.DataField = 'IssuedBy'
      DataBinding.DataSource = dsEmpVerbals
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployees
      TabOrder = 1
      Width = 145
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 556
      Top = 53
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsEmpVerbals
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 93
    end
    object edtLoggedby: TcxDBTextEdit
      Left = 556
      Top = 26
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsEmpVerbals
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 93
    end
    object edtExpireDate: TcxDBDateEdit
      Left = 314
      Top = 117
      DataBinding.DataField = 'ExpireDate'
      DataBinding.DataSource = dsEmpVerbals
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      TabOrder = 3
      Width = 145
    end
    object mNotes: TcxDBMemo
      Left = 74
      Top = 26
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsEmpVerbals
      TabOrder = 0
      Height = 58
      Width = 385
    end
  end
  object dsEmpVerbals: TDataSource
    DataSet = datEmpVerbals
    Left = 496
    Top = 149
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 528
    Top = 149
  end
  object dsPoints: TDataSource
    DataSet = qryPoints
    Left = 560
    Top = 149
  end
  object alDB: TActionList
    Images = dmEmployees.pctImages
    OnUpdate = alDBUpdate
    Left = 144
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 5
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 6
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 4
      OnExecute = acNewExecute
    end
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 592
    Top = 149
  end
  object datEmpVerbals: TFDQuery
    OnNewRecord = datEmpVerbalsNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeeVerbals'
      'WHERE ID = :ID')
    Left = 496
    Top = 117
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryEmployees: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, FullName'#9
      'FROM Employees'
      'ORDER BY FullName')
    Left = 528
    Top = 117
  end
  object qryPoints: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Points'
      'ORDER BY PointValue')
    Left = 560
    Top = 117
  end
  object qryEmployee: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, FullName'#9
      'FROM Employees'
      'WHERE ID = :EmployeeID')
    Left = 592
    Top = 117
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
