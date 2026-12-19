object frmEmployeesDiscDEF: TfrmEmployeesDiscDEF
  Left = 2104
  Top = 53
  Caption = 'DISC DEF'
  ClientHeight = 377
  ClientWidth = 480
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
    Width = 480
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 615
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
      Images = dmEmployeesDisc.ButtonImageList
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
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 480
    Height = 336
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 24
    ExplicitTop = 56
    ExplicitWidth = 545
    ExplicitHeight = 297
    object cxLabel1: TcxLabel
      Left = 131
      Top = 17
      Caption = 'Full Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 181
    end
    object edtFullName: TcxDBTextEdit
      Left = 187
      Top = 16
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 190
    end
    object cxLabel2: TcxLabel
      Left = 120
      Top = 44
      Caption = 'Department'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 181
    end
    object edtDepartment: TcxDBTextEdit
      Left = 187
      Top = 43
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 190
    end
    object cxLabel5: TcxLabel
      Left = 76
      Top = 133
      AutoSize = False
      Caption = 'DOMINANCE'
      ParentColor = False
      ParentFont = False
      Style.Color = clRed
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindow
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 4
      Height = 40
      Width = 105
      AnchorX = 129
      AnchorY = 153
    end
    object cxLabel6: TcxLabel
      Left = 76
      Top = 170
      AutoSize = False
      Caption = 'INFLUENCE'
      ParentColor = False
      ParentFont = False
      Style.Color = clYellow
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clDefault
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 5
      Height = 40
      Width = 105
      AnchorX = 129
      AnchorY = 190
    end
    object cxLabel7: TcxLabel
      Left = 76
      Top = 208
      AutoSize = False
      Caption = 'STEADINESS'
      ParentColor = False
      ParentFont = False
      Style.Color = clGreen
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindow
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 6
      Height = 40
      Width = 105
      AnchorX = 129
      AnchorY = 228
    end
    object cxLabel8: TcxLabel
      Left = 76
      Top = 244
      AutoSize = False
      Caption = 'CONSCIENTIOUS'
      ParentColor = False
      ParentFont = False
      Style.Color = clBlue
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindow
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 7
      Height = 40
      Width = 105
      AnchorX = 129
      AnchorY = 264
    end
    object edtDominance: TcxDBCurrencyEdit
      Left = 187
      Top = 142
      DataBinding.DataField = 'Dominance'
      DataBinding.DataSource = dsEmployeeDiscs
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0%'
      TabOrder = 13
      Width = 97
    end
    object edtInfluence: TcxDBCurrencyEdit
      Left = 187
      Top = 180
      DataBinding.DataField = 'Influence'
      DataBinding.DataSource = dsEmployeeDiscs
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0%'
      TabOrder = 14
      Width = 97
    end
    object edtSteadiness: TcxDBCurrencyEdit
      Left = 187
      Top = 218
      DataBinding.DataField = 'Steadiness'
      DataBinding.DataSource = dsEmployeeDiscs
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0%'
      TabOrder = 15
      Width = 97
    end
    object edtConscientious: TcxDBCurrencyEdit
      Left = 187
      Top = 255
      DataBinding.DataField = 'Conscientious'
      DataBinding.DataSource = dsEmployeeDiscs
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0%'
      TabOrder = 16
      Width = 97
    end
    object cxLabel9: TcxLabel
      Left = 92
      Top = 299
      Caption = 'Dos && DONTs Link'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 181
    end
    object hlDoDontLink: TcxDBHyperLinkEdit
      Left = 187
      Top = 298
      DataBinding.DataField = 'DoDontLink'
      DataBinding.DataSource = dsEmployeeDiscs
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 17
      Width = 190
    end
    object cxLabel3: TcxLabel
      Left = 135
      Top = 72
      Caption = 'Manager'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 181
    end
    object edtManager: TcxDBTextEdit
      Left = 187
      Top = 71
      DataBinding.DataField = 'Manager'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 190
    end
    object edtHireDate: TcxDBDateEdit
      Left = 187
      Top = 98
      DataBinding.DataField = 'HireDate'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm-yy-yyyy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 190
    end
    object cxLabel4: TcxLabel
      Left = 126
      Top = 99
      Caption = 'Hired Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 181
    end
  end
  object alDB: TActionList
    Images = dmEmployeesDisc.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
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
  end
  object dsEmployeeDiscs: TDataSource
    DataSet = datEmployeeDiscs
    Left = 48
    Top = 176
  end
  object datEmployeeDiscs: TFDQuery
    OnNewRecord = datEmployeeDiscsNewRecord
    Connection = dmEmployeesDisc.conMPCS
    SQL.Strings = (
      'SELECT EmployeeID'
      #9',Dominance'
      #9',Influence'
      #9',Steadiness'
      #9',Conscientious'
      #9',DoDontLink'
      'FROM EmployeeDiscs'
      'WHERE EmployeeID = :EmployeeID')
    Left = 48
    Top = 145
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 95
      end>
  end
  object qryEmployee: TFDQuery
    Connection = dmEmployeesDisc.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'E.ID'
      #9',E.FullName'
      #9',E.MainDepartment'
      #9',E.Department'
      #9',E.Manager'
      #9',E.HireDate'
      'FROM vEmployeeList E'
      'WHERE E.ID = :EmployeeID')
    Left = 48
    Top = 57
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 105
      end>
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 48
    Top = 89
  end
end
