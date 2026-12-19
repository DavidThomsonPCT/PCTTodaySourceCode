object frmEmployeePointsDEF: TfrmEmployeePointsDEF
  Left = 0
  Top = 0
  Caption = 'Employee Points'
  ClientHeight = 223
  ClientWidth = 757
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
    Width = 757
    Height = 40
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 753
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
      Width = 306
    end
  end
  object pnlEmpPoints: TJvCaptionPanel
    Left = 0
    Top = 40
    Width = 757
    Height = 183
    Align = alClient
    Buttons = []
    Caption = 'Employee Points'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 753
    ExplicitHeight = 182
    object Label2: TLabel
      Left = 32
      Top = 32
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason'
    end
    object Label3: TLabel
      Left = 21
      Top = 123
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issued By'
    end
    object Label4: TLabel
      Left = 250
      Top = 123
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Issued Date'
    end
    object Label7: TLabel
      Left = 252
      Top = 150
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Expire Date'
    end
    object Label8: TLabel
      Left = 40
      Top = 59
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label9: TLabel
      Left = 478
      Top = 32
      Width = 29
      Height = 13
      Alignment = taRightJustify
      Caption = 'Points'
    end
    object Label10: TLabel
      Left = 421
      Top = 150
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Exp. Mnths'
    end
    object Label6: TLabel
      Left = 585
      Top = 33
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label5: TLabel
      Left = 574
      Top = 59
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object edtReason: TcxDBLookupComboBox
      Left = 74
      Top = 29
      DataBinding.DataField = 'PointID'
      DataBinding.DataSource = dsEmpPoints
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Reason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPoints
      TabOrder = 0
      Width = 385
    end
    object edtIssuedDate: TcxDBDateEdit
      Left = 314
      Top = 120
      DataBinding.DataField = 'IssuedDate'
      DataBinding.DataSource = dsEmpPoints
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 4
      OnExit = edtIssuedDateExit
      Width = 95
    end
    object edtIssuedBy: TcxDBLookupComboBox
      Left = 74
      Top = 120
      DataBinding.DataField = 'IssuedBy'
      DataBinding.DataSource = dsEmpPoints
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployees
      TabOrder = 3
      Width = 145
    end
    object edtPointValue: TcxDBTextEdit
      Left = 513
      Top = 29
      DataBinding.DataField = 'PointValue'
      DataBinding.DataSource = dsPoints
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 30
    end
    object edtExpireDate: TcxDBDateEdit
      Left = 314
      Top = 147
      DataBinding.DataField = 'ExpireDate'
      DataBinding.DataSource = dsEmpPoints
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      TabOrder = 5
      Width = 95
    end
    object mNotes: TcxDBMemo
      Left = 74
      Top = 56
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsEmpPoints
      TabOrder = 2
      Height = 58
      Width = 469
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 481
      Top = 147
      DataBinding.DataField = 'ExpireMonths'
      DataBinding.DataSource = dsPoints
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 30
    end
    object edtLoggedby: TcxDBTextEdit
      Left = 641
      Top = 29
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsEmpPoints
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 93
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 641
      Top = 56
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsEmpPoints
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 93
    end
  end
  object dsEmpPoints: TDataSource
    DataSet = datEmpPoints
    Left = 176
    Top = 128
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 208
    Top = 128
  end
  object dsPoints: TDataSource
    DataSet = qryPoints
    Left = 240
    Top = 128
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
    Left = 272
    Top = 128
  end
  object datEmpPoints: TFDQuery
    BeforePost = datEmpPointsBeforePost
    OnNewRecord = datEmpPointsNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeePoints'
      'WHERE ID = :ID')
    Left = 176
    Top = 96
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 13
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
    Left = 208
    Top = 96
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
    Left = 240
    Top = 96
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
    Left = 272
    Top = 96
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryUserEmployeeID: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID '
      'FROM vEmployeeList '
      'WHERE PCTUserID = :UserID')
    Left = 576
    Top = 152
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
end
