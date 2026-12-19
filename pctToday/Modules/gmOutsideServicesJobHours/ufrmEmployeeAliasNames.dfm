object frmEmployeeAliasNames: TfrmEmployeeAliasNames
  Left = 0
  Top = 0
  Caption = 'Employee Alias Names'
  ClientHeight = 672
  ClientWidth = 541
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 541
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
      Images = dmJobHours.ButtonImageList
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
    Width = 541
    Height = 631
    Align = alClient
    TabOrder = 1
    object tvAlias: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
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
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobHours.styOddRow
      object tvAliastcName: TcxGridDBColumn
        Caption = 'Time Card Name'
        DataBinding.FieldName = 'tcName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 168
      end
      object tvAliasEmployeeID: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListSource = dsEmployees
        HeaderAlignmentHorz = taCenter
        Width = 181
      end
      object tvAliasSubDept: TcxGridDBColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 148
      end
      object tvAliasTermDate: TcxGridDBColumn
        Caption = 'Term. Date'
        DataBinding.FieldName = 'TermDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvAlias: TcxGridLevel
      GridView = tvAlias
    end
  end
  object alDB: TActionList
    Images = dmJobHours.ButtonImageList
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
    Connection = dmJobHours.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM _dmAliasNames'#13#10'ORDER By tcName'#13#10
    Parameters = <>
    Left = 72
    Top = 80
  end
  object qryEmployees: TADODataSet
    Connection = dmJobHours.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',LegalFirstName+'#39' '#39'+ LegalLastName AS FullName'#13#10#9 +
      ',TermDate'#13#10#9',SubDept'#13#10'FROM Training_Employees'#13#10'WHERE LegalFirstN' +
      'ame IS NOT NULL'#13#10'ORDER BY LegalFirstName+'#39' '#39'+ LegalLastName'#13#10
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
      'Names N ON N.tcName = H.InstallerName'#13#10'WHERE H.EmployeeID IS NUL' +
      'L AND LEN(H.InstallerName) > 0'#13#10#9'AND N.tcName IS NULL'
    Connection = dmJobHours.conMPCS
    Parameters = <>
    Left = 208
    Top = 168
  end
  object cmdFixEmployeeID: TADOCommand
    CommandText = 
      'UPDATE _dmJobHoursHeader SET EmployeeID =  N.EmployeeID'#13#10'FROM _d' +
      'mJobHoursHeader H'#13#10#9'INNER JOIN _dmAliasNames N ON N.tcName = H.I' +
      'nstallerName'#13#10'WHERE N.EmployeeID IS NOT NULL AND H.EmployeeID IS' +
      ' NULL'
    Connection = dmJobHours.conMPCS
    Parameters = <>
    Left = 72
    Top = 288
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
    object cdsAliasEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
    end
    object cdsAliasSubDept: TStringField
      FieldKind = fkLookup
      FieldName = 'SubDept'
      LookupDataSet = qryEmployees
      LookupKeyFields = 'ID'
      LookupResultField = 'SubDept'
      KeyFields = 'EmployeeID'
      ProviderFlags = []
      Lookup = True
    end
    object cdsAliasTermDate: TDateTimeField
      FieldKind = fkLookup
      FieldName = 'TermDate'
      LookupDataSet = qryEmployees
      LookupKeyFields = 'ID'
      LookupResultField = 'TermDate'
      KeyFields = 'EmployeeID'
      ProviderFlags = []
      Lookup = True
    end
  end
end
