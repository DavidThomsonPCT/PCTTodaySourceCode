object frmDataDump: TfrmDataDump
  Left = 0
  Top = 0
  Caption = 'Data Dump'
  ClientHeight = 701
  ClientWidth = 1393
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 553
    Top = 0
    Height = 701
    ExplicitLeft = 680
    ExplicitTop = 200
    ExplicitHeight = 100
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 553
    Height = 701
    Align = alLeft
    TabOrder = 0
    ExplicitHeight = 700
    object grdTableInfo: TcxGrid
      Left = 1
      Top = 42
      Width = 551
      Height = 658
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 657
      object tvTableInfo: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTableInfoEditing
        DataController.DataSource = dsTableInfo
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTableInfoTableName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        OnCustomDrawColumnHeader = tvTableInfoCustomDrawColumnHeader
        object tvTableInfoTableName: TcxGridDBColumn
          Caption = 'Table Name'
          DataBinding.FieldName = 'TableName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 211
        end
        object tvTableInfoRowCount: TcxGridDBColumn
          Caption = 'Row Count'
          DataBinding.FieldName = 'RowCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTableInfoColumnCount: TcxGridDBColumn
          Caption = 'Column Count'
          DataBinding.FieldName = 'ColumnCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvTableInfoTableView: TcxGridDBColumn
          Caption = 'Table / View'
          DataBinding.FieldName = 'TableView'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTableInfoThisOne: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Show Data'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvTableInfoThisOnePropertiesButtonClick
          Width = 81
        end
      end
      object lvTableInfo: TcxGridLevel
        GridView = tvTableInfo
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 551
      Height = 41
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 16
        Top = 12
        Width = 53
        Height = 13
        Caption = 'Find Table:'
      end
      object edtTablename: TEdit
        Left = 75
        Top = 9
        Width = 166
        Height = 21
        TabOrder = 0
        OnKeyDown = edtTablenameKeyDown
      end
      object cbDataBases: TcxComboBox
        Left = 384
        Top = 9
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.OnChange = cbDataBasesPropertiesChange
        TabOrder = 1
        Width = 158
      end
    end
  end
  object Panel3: TPanel
    Left = 556
    Top = 0
    Width = 837
    Height = 701
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 833
    ExplicitHeight = 700
    object grdData: TcxGrid
      Left = 1
      Top = 42
      Width = 835
      Height = 658
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      ExplicitWidth = 831
      ExplicitHeight = 657
      object tvData: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
      end
      object tvMeta: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMeta
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Column Name'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMetaColumnName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = styOdd
        Styles.Header = styHeader
        object tvMetaTableName: TcxGridDBColumn
          DataBinding.FieldName = 'Table Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvMetaColumnName: TcxGridDBColumn
          DataBinding.FieldName = 'Column Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 238
        end
        object tvMetaPositionInTable: TcxGridDBColumn
          DataBinding.FieldName = 'Position In Table'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMetaDataType: TcxGridDBColumn
          DataBinding.FieldName = 'Data Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvMetaDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 162
        end
        object tvMetaIsComputed: TcxGridDBColumn
          Caption = 'Is Computed'
          DataBinding.FieldName = 'IsComputed'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
      end
      object lvMeta: TcxGridLevel
        Caption = 'Columns'
        GridView = tvMeta
      end
      object lvData: TcxGridLevel
        Caption = 'Data'
        GridView = tvData
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 835
      Height = 41
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 831
      object btnExportData: TButton
        Left = 10
        Top = 7
        Width = 140
        Height = 25
        Caption = 'Export Data to Excel'
        ImageIndex = 0
        Images = cxImageList1
        TabOrder = 0
        OnClick = btnExportDataClick
      end
    end
  end
  object conMPCS: TFDConnection
    Params.Strings = (
      'Database=mpcs'
      'Server=PCT-SQLPROD'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    LoginPrompt = False
    Left = 384
    Top = 128
  end
  object qryTableInfo: TFDQuery
    Connection = conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpTableInfo'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpTableInfo'
      #160
      
        'CREATE TABLE #tmpTableInfo (TableName VARCHAR(100), ColumnCount ' +
        'INT, [RowCount] INT, TableView VARCHAR(10))'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpRowCount'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpRowCount'
      #160
      
        'CREATE TABLE #tmpRowCount (TableName VARCHAR(100), [RowCount] IN' +
        'T)'
      ''
      'IF (OBJECT_ID('#39'TEMPDB..#tmpViewInfo'#39') IS NOT NULL)'
      #9'DROP TABLE #tmpViewInfo'
      #160
      
        'CREATE TABLE #tmpViewInfo (ViewName VARCHAR(100), ColumnCount IN' +
        'T, [RowCount] INT, TableView VARCHAR(10))'
      ''
      'DECLARE @SQL VARCHAR(MAX)'
      ''
      'INSERT INTO #tmpTableInfo (TableName, ColumnCount, TableView)'
      'SELECT '
      #9'tbl.TABLE_NAME'
      #9',COUNT(col.COLUMN_NAME) AS ColumnCount'
      #9','#39'Table'#39
      'FROM INFORMATION_SCHEMA.TABLES tbl'
      
        #9'INNER JOIN INFORMATION_SCHEMA.COLUMNS col ON col.TABLE_NAME = t' +
        'bl.TABLE_NAME'
      'WHERE TABLE_TYPE <> '#39'VIEW'#39' AND NOT(tbl.TABLE_NAME LIKE '#39'%tmp%'#39')'
      'GROUP BY tbl.TABLE_NAME'
      'ORDER BY tbl.TABLE_NAME'
      ''
      'INSERT INTO #tmpViewInfo (ViewName, ColumnCount, TableView)'
      'SELECT '
      #9'tbl.TABLE_NAME'
      #9',COUNT(col.COLUMN_NAME) AS ColumnCount'
      #9','#39'View'#39
      'FROM INFORMATION_SCHEMA.TABLES tbl'
      
        #9'INNER JOIN INFORMATION_SCHEMA.COLUMNS col ON col.TABLE_NAME = t' +
        'bl.TABLE_NAME'
      'WHERE TABLE_TYPE = '#39'VIEW'#39' AND NOT(tbl.TABLE_NAME LIKE '#39'%tmp%'#39')'
      'GROUP BY tbl.TABLE_NAME'
      'ORDER BY tbl.TABLE_NAME'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      #160
      'DECLARE @TABLENAME VARCHAR(100)'
      #160
      'DECLARE cursorTable CURSOR FOR'
      'SELECT '
      #9'tbl.TABLE_NAME'
      'FROM INFORMATION_SCHEMA.TABLES tbl'
      'WHERE TABLE_TYPE <> '#39'VIEW'#39' AND NOT(tbl.TABLE_NAME LIKE '#39'%tmp%'#39')'
      'ORDER BY tbl.TABLE_NAME'
      #160
      'OPEN cursorTable'
      #160
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @TABLENAME'
      #160
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      #160#9'SET @SQL = '
      #9#9#39'INSERT INTO #tmpRowCount (TableName, [RowCount]) '#39' +'
      
        #9#9#39'SELECT '#39#39#39'+@TABLENAME +'#39#39#39' AS TableName, COUNT(*) AS RecordCo' +
        'unt FROM '#39'+ @TABLENAME'
      ''
      #9'EXEC (@SQL)'
      #9'FETCH NEXT FROM cursorTable INTO @TABLENAME'
      'END'
      #160
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ''
      'UPDATE #tmpTableInfo SET [RowCount] = RC.[RowCount]'
      'FROM #tmpTableInfo TI'
      #9'INNER JOIN #tmpRowCount RC ON RC.TableName = TI.TableName'
      ''
      'SELECT * FROM #tmpTableInfo'
      'UNION ALL '
      'SELECT * FROM #tmpViewInfo')
    Left = 280
    Top = 119
  end
  object dsTableInfo: TDataSource
    DataSet = qryTableInfo
    Left = 280
    Top = 175
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 80
    Top = 111
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object qryData: TFDQuery
    Connection = conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    Left = 208
    Top = 470
  end
  object dsData: TDataSource
    DataSet = qryData
    Left = 256
    Top = 470
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 16318616
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000000B744558745469746C6500536176653BF9E8F9090000020349444154
          785E7D52316B145110FEDEE6EE9A03EF2E57284A6C6DAC42C0262185829D0A36
          16820AFE010BADC47F60AB2022585A588875B01041822158D858081204956872
          DC5DD6DD3733CF99D93DD713CCC0F7BEF776E7FB66E6ED0654912982633EFCFC
          9F67A2603B2CAC9DBFB2810CEB4B274EE1E4D271B0303832A24450A94C113112
          2846ECED8F301A7DB59CD76F379E9F6D9901425A5F3DB38C4F9FC7B87BE70690
          60E1E49C80BC886049B87EF33656964F6373EBFD1A8096190466017352B0ABA6
          BF22C4D5C9C5972E5CD632010F1F3F0553C4CECE17088B8F9ED99292B898884C
          EFE2548B270711D942867E7F114717BB9E0308582A83962D2C6EE0EE2925EFA6
          245671899205ED561B9D4EA77EC7CA6D887063904CCCE29735C923BEEF4F91C4
          A771DC7FF008C7865DEF88896B23FA6310BC03226FEFEAB55B9A203E63823143
          5490445C3883D05F23F8FCC228F26F180C06B3CB730059BD57866F20229EDF18
          D42358BC78F60487C5EAB98B5A6408E63903B1F6BD358B9FE302F06D729610BC
          B2AE20B63CF9D780602072579FB9F98B6082E6DF8D044932FF156CA648EC89F7
          5E7E844802299851B3C26667F30BCAF31D043B3091DFC3917E0F5C895C1C4D3C
          03E095C79303A4CA20984111CBFCDDE6D6F6CA70D0C39B571F2A7164AF129589
          14C65E59B0FB631765596C03C8030033E929BA8A0C4D8443F6A2982AF67E037E
          F6AC9379188DF20000000049454E44AE426082}
      end>
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'xlsx'
    Filter = 'Excel|*.xlsx'
    Left = 725
    Top = 217
  end
  object qryMeta: TFDQuery
    MasterSource = dsTableInfo
    MasterFields = 'TableName'
    Connection = conMPCS
    SQL.Strings = (
      'SELECT '
      #9'[Table Name] = ColumnInfo.TABLE_NAME, '
      #9'[Column Name] = ColumnInfo.COLUMN_NAME, '
      #9'[Position In Table] = ColumnInfo.ORDINAL_POSITION, '
      #9'[Data Type] = ColumnInfo.[Data_Type], '
      #9'[Description] = Properties.value, '
      
        #9'CASE WHEN COLUMNPROPERTY(OBJECT_ID(TABLE_SCHEMA+'#39'.'#39'+TABLE_NAME)' +
        ',COLUMN_NAME,'#39'IsComputed'#39') = 1 Then '#39'Yes'#39' ELSE '#39'No'#39' END  AS IsCo' +
        'mputed'
      'FROM INFORMATION_SCHEMA.COLUMNS ColumnInfo '
      
        #9'LEFT OUTER JOIN sys.extended_properties Properties ON Propertie' +
        's.major_id = OBJECT_ID(ColumnInfo.TABLE_SCHEMA+'#39'.'#39'+ColumnInfo.TA' +
        'BLE_NAME) '
      #9#9'AND Properties.minor_id = ColumnInfo.ORDINAL_POSITION '
      #9#9'AND Properties.name = '#39'MS_Description'#39' '
      'WHERE '
      #9'-- exclude ones created when SQL Server was installed '
      
        #9'OBJECTPROPERTY(OBJECT_ID(ColumnInfo.TABLE_SCHEMA+'#39'.'#39'+ColumnInfo' +
        '.TABLE_NAME), '#39'IsMSShipped'#39')=0 '
      #9'-- only get tables (no views) '
      
        #9'--AND OBJECTPROPERTY(OBJECT_ID(ColumnInfo.TABLE_SCHEMA+'#39'.'#39'+Colu' +
        'mnInfo.TABLE_NAME), '#39'IsTable'#39')=1 '
      #9'-- exclude ones created when SQL Server was installed '
      
        #9'--AND OBJECTPROPERTY(OBJECT_ID(ColumnInfo.TABLE_SCHEMA+'#39'.'#39'+Colu' +
        'mnInfo.TABLE_NAME), '#39'IsUserTable'#39')=1 '
      #9'-- exclude tables used for system diagrams '
      
        #9'AND ColumnInfo.TABLE_SCHEMA+'#39'.'#39'+ColumnInfo.TABLE_NAME <> '#39'dbo.s' +
        'ysdiagrams'#39
      #9'AND ColumnInfo.TABLE_NAME = :TableName'
      'ORDER BY '
      'ColumnInfo.TABLE_NAME, ColumnInfo.ORDINAL_POSITION')
    Left = 644
    Top = 248
    ParamData = <
      item
        Name = 'TABLENAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'ProductMeasureIssues'
      end>
  end
  object dsMeta: TDataSource
    DataSet = qryMeta
    Left = 644
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    ScrollbarMode = sbmClassic
    Left = 424
    Top = 376
  end
  object qryDatabases: TFDQuery
    Connection = conMPCS
    SQL.Strings = (
      'SELECT Name as DatabaseName'
      'FROM sys.databases'
      'WHERE state_desc = '#39'ONLINE'#39
      
        #9'AND name NOt IN ('#39'master'#39','#39'model'#39','#39'msdb'#39','#39'tempdb'#39','#39'ReportServer' +
        '$PCTPRODSQL2014'#39','#39'ReportServer$PCTPRODSQL2014TempDB'#39','#39'DelphiTemp' +
        'late'#39')'
      'ORDER BY name')
    Left = 772
    Top = 432
  end
  object cmdSwitchDatabase: TFDCommand
    Connection = conMPCS
    Left = 368
    Top = 288
  end
end
