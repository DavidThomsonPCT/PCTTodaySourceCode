object frmEmployeeAliasNames: TfrmEmployeeAliasNames
  Left = 0
  Top = 0
  Caption = 'Employee Alias Names'
  ClientHeight = 672
  ClientWidth = 616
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 616
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 263
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTimeCards.ButtonImageList
      TabOrder = 0
      object btnNewStatus: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object btnSearch: TToolButton
        Left = 94
        Top = 0
        Caption = 'Search Employees'
        ImageIndex = 15
        OnClick = btnSearchClick
      end
    end
  end
  object grdAlias: TcxGrid
    Left = 0
    Top = 41
    Width = 616
    Height = 631
    Align = alClient
    TabOrder = 1
    object tvAlias: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvAliasEditing
      DataController.DataSource = dsAlias
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'tcName'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAliastcName
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmTimeCards.styOddRow
      object tvAliastcName: TcxGridDBColumn
        Caption = 'Time Card Name'
        DataBinding.FieldName = 'tcName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 168
      end
      object tvAliasBadgeNumber: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'BadgeNumber'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'BadgeNumber'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsEmployees
        HeaderAlignmentHorz = taCenter
        Width = 181
      end
      object tvAliasSubDept: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 148
      end
      object tvAliasTermDate: TcxGridDBColumn
        Caption = 'Term. Date'
        DataBinding.FieldName = 'TermDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAliasTerminationDate: TcxGridDBColumn
        Caption = 'Term. Date'
        DataBinding.FieldName = 'TerminationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvAlias: TcxGridLevel
      GridView = tvAlias
    end
  end
  object alDB: TActionList
    Images = dmTimeCards.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 312
    Top = 112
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
  end
  object datAlias: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM _dmAliasNames'#13#10'ORDER By tcName'#13#10
    Parameters = <>
    Left = 72
    Top = 80
  end
  object qryEmployees: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'BadgeNumber'#13#10#9',FullName'#13#10#9',Department'#13#10#9',TerminationDa' +
      'te'#13#10'FROM HR.dbo.vEmployeeList'#13#10'ORDER BY FullName'
    Parameters = <>
    Left = 400
    Top = 216
  end
  object dsAlias: TDataSource
    DataSet = cdsAlias
    Left = 72
    Top = 232
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 432
    Top = 216
  end
  object InsMissing: TADOCommand
    CommandText = 
      'INSERT INTO  _dmAliasNames (tcName)'#13#10'SELECT DISTINCT'#13#10'      H.In' +
      'stallerName'#13#10'FROM _dmJobHoursHeader H'#13#10#9'LEFT OUTER JOIN _dmalias' +
      'Names N ON N.tcName = H.InstallerName'#13#10'WHERE H.BadgeNumber IS NU' +
      'LL AND LEN(H.InstallerName) > 0'#13#10#9'AND N.tcName IS NULL AND H.Ins' +
      'tallerName NOT IN ('#39'Name'#39','#39'Other'#39','#39'Test'#39')'
    Connection = dmTimeCards.conMPCS
    Parameters = <>
    Left = 208
    Top = 168
  end
  object dspAlias: TDataSetProvider
    DataSet = datAlias
    Left = 72
    Top = 128
  end
  object cdsAlias: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAlias'
    Left = 72
    Top = 176
    object cdsAliastcName: TStringField
      FieldName = 'tcName'
      Size = 150
    end
    object cdsAliasBadgeNumber: TIntegerField
      FieldName = 'BadgeNumber'
    end
    object cdsAliasSubDept: TStringField
      FieldKind = fkLookup
      FieldName = 'Department'
      LookupDataSet = qryEmployees
      LookupKeyFields = 'BadgeNumber'
      LookupResultField = 'Department'
      KeyFields = 'BadgeNumber'
      ProviderFlags = []
      Lookup = True
    end
    object cdsAliasTerminationDate: TStringField
      FieldKind = fkLookup
      FieldName = 'TerminationDate'
      LookupDataSet = qryEmployees
      LookupKeyFields = 'BadgeNumber'
      LookupResultField = 'TerminationDate'
      KeyFields = 'BadgeNumber'
      Lookup = True
    end
  end
  object cmdFixBadgeNumber: TADOCommand
    CommandText = 
      'UPDATE TimeCards SET EmployeeBadgeNumber = A.BadgeNumber'#13#10'FROM T' +
      'imeCards TC'#13#10#9'INNER JOIN _dmAliasNames A ON A.tcName = TC.Employ' +
      'ee'#13#10'WHERE ISNULL(TC.EmployeeBadgeNumber,0) <> ISNULL(A.BadgeNumb' +
      'er,0)'
    Connection = dmTimeCards.conMPCS
    Parameters = <>
    Left = 192
    Top = 240
  end
end
