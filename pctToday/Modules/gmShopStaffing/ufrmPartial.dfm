object frmPartial: TfrmPartial
  Left = 0
  Top = 0
  Caption = 'Partial'
  ClientHeight = 341
  ClientWidth = 390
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 390
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 337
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
      Images = dmShopStaffing.ButtonImageList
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 390
    Height = 300
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Employee Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 337
    ExplicitHeight = 284
    object cxLabel1: TcxLabel
      Left = 54
      Top = 24
      Caption = 'Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 90
    end
    object cxLabel2: TcxLabel
      Left = 38
      Top = 53
      Caption = 'PTO Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 90
    end
    object cxLabel3: TcxLabel
      Left = 27
      Top = 172
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 90
    end
    object cxLabel4: TcxLabel
      Left = 53
      Top = 114
      Caption = 'Partial'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 90
    end
    object cxLabel5: TcxLabel
      Left = 53
      Top = 143
      Caption = 'Call In'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 90
    end
    object cxTextEdit1: TcxTextEdit
      Left = 96
      Top = 113
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Text = 'True'
      Width = 130
    end
    object cxTextEdit2: TcxTextEdit
      Left = 96
      Top = 142
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Text = 'True'
      Width = 130
    end
    object cxLabel6: TcxLabel
      Left = 61
      Top = 87
      Caption = 'Dept'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 90
    end
    object edtName: TcxDBTextEdit
      Left = 96
      Top = 23
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 153
    end
    object edtDept: TcxDBTextEdit
      Left = 96
      Top = 84
      DataBinding.DataField = 'Dept'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 153
    end
    object cxMemo1: TcxMemo
      Left = 96
      Top = 171
      Lines.Strings = (
        'cxMemo1')
      TabOrder = 10
      OnEnter = cxMemo1Enter
      Height = 110
      Width = 241
    end
    object cxDateEdit1: TcxDateEdit
      Left = 96
      Top = 52
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 130
    end
  end
  object alDB: TActionList
    Images = dmShopStaffing.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 8
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryEmployee: TFDQuery
    Connection = dmShopStaffing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'EmployeeID'
      #9',FullName'
      #9',Dept'
      'FROM vTraining_Employees'
      'WHERE EmployeeID = :EmployeeID')
    Left = 288
    Top = 73
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 288
    Top = 121
  end
  object qryEmployeePTO: TFDQuery
    AfterOpen = qryEmployeePTOAfterOpen
    Connection = dmShopStaffing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID '
      'DECLARE @DATE DATETIME = :Date '
      ''
      'SELECT *'
      'FROM Employee_PTO'
      
        'WHERE EmployeeID = @EMPLOYEEID AND PTODate = CONVERT(VARCHAR(10)' +
        ',@DATE,120)'
      '')
    Left = 144
    Top = 249
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 232
      end
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45576d
      end>
  end
  object dsEmployeePTO: TDataSource
    DataSet = qryEmployeePTO
    Left = 208
    Top = 249
  end
  object updEmployeePTO: TFDCommand
    Connection = dmShopStaffing.conMPCS
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.UpdateMode = upWhereAll
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID '
      'DECLARE @DATE DATETIME = :Date'
      'DECLARE @COMMENTS VARCHAR(150) = :Comments'
      'DECLARE @FOUND INT = 0'
      ''
      'SELECT @FOUND = COUNT(*)'
      'FROM Employee_PTO'
      
        'WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),PTODate,1' +
        '20) = CONVERT(VARCHAR(10),@DATE,120)'
      ''
      'IF @FOUND = 1'
      'BEGIN'
      #9'UPDATE Employee_PTO '
      #9#9'SET CallIn = 1, Partial = 1, Comments = @COMMENTS '
      
        #9'WHERE EmployeeID = @EMPLOYEEID AND CONVERT(VARCHAR(10),PTODate,' +
        '120) = CONVERT(VARCHAR(10),@DATE,120)'
      'END'
      'ELSE'
      'BEGIN'
      
        #9'INSERT INTO Employee_PTO VALUES (@EMPLOYEEID, @DATE, 1, 1, @COM' +
        'MENTS, NULL, NULL, NULL)'
      'END')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 40
    Top = 153
  end
end
