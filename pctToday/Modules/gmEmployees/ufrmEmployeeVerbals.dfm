object frmEmployeeVerbals: TfrmEmployeeVerbals
  Left = 0
  Top = 0
  Caption = 'Employee Progressive Discipline'
  ClientHeight = 283
  ClientWidth = 856
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 856
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 152
      Top = 14
      Width = 46
      Height = 13
      Caption = 'Employee'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 47
      Height = 39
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
      object btnNew: TToolButton
        Left = 8
        Top = 0
        Caption = 'New'
        ImageIndex = 4
        OnClick = btnNewClick
      end
    end
    object edtFullName: TcxDBTextEdit
      Left = 204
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
  object grdVerbals: TcxGrid
    Left = 0
    Top = 41
    Width = 856
    Height = 242
    Align = alClient
    TabOrder = 1
    object tvVerbals: TcxGridDBTableView
      OnDblClick = tvVerbalsDblClick
      OnEditing = tvVerbalsEditing
      DataController.DataSource = dsEmpVerbals
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvVerbalsReason
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployees.styOdd
      object tvVerbalsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVerbalsEmployeeID: TcxGridDBColumn
        DataBinding.FieldName = 'EmployeeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvVerbalsIssuedBy: TcxGridDBColumn
        DataBinding.FieldName = 'IssuedBy'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvVerbalsFullName: TcxGridDBColumn
        Caption = 'Employee'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvVerbalsReason: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        Width = 439
      end
      object tvVerbalsIssuedByFullName: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'IssuedByFullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvVerbalsIssuedDate: TcxGridDBColumn
        Caption = 'Issued Date'
        DataBinding.FieldName = 'IssuedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvVerbalsExpireDate: TcxGridDBColumn
        Caption = 'Expire Date'
        DataBinding.FieldName = 'ExpireDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupSummaryAlignment = taCenter
        Width = 65
      end
      object tvVerbalsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvVerbalsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
    end
    object lvVerbals: TcxGridLevel
      GridView = tvVerbals
    end
  end
  object dsEmpVerbals: TDataSource
    DataSet = qryEmpVerbals
    Left = 56
    Top = 136
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 144
    Top = 136
  end
  object qryEmpVerbals: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'EW.ID'
      #9',EW.EmployeeID'
      #9',E.FullName'
      #9',EW.Notes'
      #9',EW.IssuedBy'
      #9',I.FullName AS IssuedByFullName'
      #9',EW.IssuedDate'
      #9',EW.ExpireDate'
      #9',EW.LoggedBy'
      #9',EW.LoggedDate'
      'FROM EmployeeVerbals EW'
      #9'INNER JOIN Employees E ON E.ID = EW.EmployeeID'
      #9'INNER JOIN Employees I ON I.ID = EW.IssuedBy'
      'WHERE EW.EmployeeID = :EmployeeID')
    Left = 56
    Top = 88
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 163
      end>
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
    Left = 144
    Top = 88
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
