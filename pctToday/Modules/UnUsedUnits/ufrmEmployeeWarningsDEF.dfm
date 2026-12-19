object frmEmployeeWarningsDEF: TfrmEmployeeWarningsDEF
  Left = 0
  Top = 0
  Caption = 'Employee Warning'
  ClientHeight = 221
  ClientWidth = 696
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 696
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
    Width = 696
    Height = 181
    Align = alClient
    Buttons = []
    Caption = 'Employee Warning'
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
      Left = 30
      Top = 120
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issued By'
    end
    object Label4: TLabel
      Left = 260
      Top = 120
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issued Date'
    end
    object Label5: TLabel
      Left = 495
      Top = 56
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label6: TLabel
      Left = 506
      Top = 29
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label7: TLabel
      Left = 262
      Top = 147
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Expire Date'
    end
    object Label8: TLabel
      Left = 50
      Top = 56
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label2: TLabel
      Left = 11
      Top = 29
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Warning Type'
    end
    object edtIssuedDate: TcxDBDateEdit
      Left = 324
      Top = 117
      DataBinding.DataField = 'IssuedDate'
      DataBinding.DataSource = dsEmpWarning
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 3
      OnExit = edtIssuedDateExit
      Width = 145
    end
    object edtIssuedBy: TcxDBLookupComboBox
      Left = 84
      Top = 117
      DataBinding.DataField = 'IssuedBy'
      DataBinding.DataSource = dsEmpWarning
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployees
      TabOrder = 2
      Width = 145
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 562
      Top = 53
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsEmpWarning
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 93
    end
    object edtLoggedby: TcxDBTextEdit
      Left = 562
      Top = 26
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsEmpWarning
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 93
    end
    object edtExpireDate: TcxDBDateEdit
      Left = 324
      Top = 144
      DataBinding.DataField = 'ExpireDate'
      DataBinding.DataSource = dsEmpWarning
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      TabOrder = 4
      Width = 145
    end
    object mNotes: TcxDBMemo
      Left = 84
      Top = 53
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsEmpWarning
      TabOrder = 1
      Height = 58
      Width = 385
    end
    object edtWarningTypeID: TcxDBLookupComboBox
      Left = 84
      Top = 26
      DataBinding.DataField = 'WarningTypeID'
      DataBinding.DataSource = dsEmpWarning
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'WarningType'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsWarningTypes
      TabOrder = 0
      Width = 199
    end
  end
  object dsEmpWarning: TDataSource
    DataSet = datEmpWarning
    Left = 496
    Top = 165
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 528
    Top = 165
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
    Top = 165
  end
  object datEmpWarning: TFDQuery
    BeforePost = datEmpWarningBeforePost
    OnNewRecord = datEmpWarningNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeeWarnings'
      'WHERE ID = :ID')
    Left = 496
    Top = 133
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
    Top = 133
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
    Top = 133
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryWarningTypes: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WarningTypes'
      'ORDER BY ID')
    Left = 624
    Top = 133
  end
  object dsWarningTypes: TDataSource
    DataSet = qryWarningTypes
    Left = 624
    Top = 165
  end
end
