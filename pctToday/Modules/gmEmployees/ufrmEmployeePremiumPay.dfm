object frmEmployeePremiumPay: TfrmEmployeePremiumPay
  Left = 0
  Top = 0
  Caption = 'Employee Premium Pay'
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
      Width = 300
    end
  end
  object grdPremiumPays: TcxGrid
    Left = 0
    Top = 41
    Width = 856
    Height = 242
    Align = alClient
    TabOrder = 1
    object tvPremiumPays: TcxGridDBTableView
      PopupMenu = pmDelete
      OnDblClick = tvPremiumPaysDblClick
      OnEditing = tvPremiumPaysEditing
      DataController.DataSource = dsEmpPremiumPays
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPremiumPaysReason
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployees.styOdd
      object tvPremiumPaysID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPremiumPaysEmployeeID: TcxGridDBColumn
        DataBinding.FieldName = 'EmployeeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPremiumPaysFullName: TcxGridDBColumn
        Caption = 'Employee'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPremiumPaysReason: TcxGridDBColumn
        DataBinding.FieldName = 'Reason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 267
      end
      object tvPremiumPaysNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 360
      end
      object tvPremiumPaysIssuedDate: TcxGridDBColumn
        Caption = 'Issued Date'
        DataBinding.FieldName = 'IssuedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPremiumPaysLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPremiumPaysLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 60
      end
    end
    object lvPremiumPays: TcxGridLevel
      GridView = tvPremiumPays
    end
  end
  object dsEmpPremiumPays: TDataSource
    DataSet = qryEmpPremiumPays
    Left = 56
    Top = 136
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 144
    Top = 136
  end
  object qryEmpPremiumPays: TFDQuery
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
      #9',R.Description AS Reason'
      #9',EW.Notes'
      #9',EW.IssuedDate'
      #9',EW.LoggedBy'
      #9',EW.LoggedDate'
      'FROM EmployeePremiumPay EW'
      #9'INNER JOIN PremiumPayReasons R ON R.ID = EW.ReasonID'
      #9'INNER JOIN Employees E ON E.ID = EW.EmployeeID'
      'WHERE EW.EmployeeID = :EmployeeID')
    Left = 56
    Top = 88
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 784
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
  object pmDelete: TPopupMenu
    Left = 416
    Top = 144
    object Delete1: TMenuItem
      Caption = 'Delete'
      OnClick = Delete1Click
    end
  end
  object cmdDeletePremium: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DELETE FROM EmployeePremiumPay WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 449
    Top = 143
  end
end
