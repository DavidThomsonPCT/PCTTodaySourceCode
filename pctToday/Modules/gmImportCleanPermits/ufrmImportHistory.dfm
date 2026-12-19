object frmImportHistory: TfrmImportHistory
  Left = 0
  Top = 0
  Caption = 'Import History'
  ClientHeight = 741
  ClientWidth = 660
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdHistory: TcxGrid
    Left = 0
    Top = 0
    Width = 660
    Height = 741
    Align = alClient
    TabOrder = 0
    RootLevelOptions.DetailTabsPosition = dtpTop
    ExplicitLeft = 8
    ExplicitTop = 24
    ExplicitWidth = 1105
    ExplicitHeight = 321
    object tvHistory: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvHistoryEditing
      DataController.DataSource = dsHistory
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvHistoryFileRecordCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvHistoryImportedRecordCount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvHistoryOriginalFileName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvHistoryFileRecordCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvHistoryImportedRecordCount
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvHistoryOriginalFileName
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmImportCleanPermits.styOddRow
      Styles.Header = dmImportCleanPermits.cxBold
      object tvHistoryLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHistoryLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvHistoryOriginalFileName: TcxGridDBColumn
        Caption = 'File Name'
        DataBinding.FieldName = 'OriginalFileName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvHistoryReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 75
      end
      object tvHistoryImportedRecordCount: TcxGridDBColumn
        Caption = 'Imported Record Count'
        DataBinding.FieldName = 'ImportedRecordCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvHistoryFileRecordCount: TcxGridDBColumn
        Caption = 'File Record Count'
        DataBinding.FieldName = 'FileRecordCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvChart: TcxGridDBChartView
      DataController.DataSource = dsHistory
      DiagramColumn.Active = True
      object tvChartDataGroup1: TcxGridDBChartDataGroup
        DataBinding.FieldName = 'ReportDate'
      end
      object tvChartSeries2: TcxGridDBChartSeries
        DataBinding.FieldName = 'ImportedRecordCount'
      end
    end
    object lvHistory: TcxGridLevel
      Caption = 'Data'
      GridView = tvHistory
    end
    object lvChart: TcxGridLevel
      Caption = 'Chart'
      GridView = tvChart
    end
  end
  object qryHistory: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' P.LoginDate'#13#10'    ,P.LoginBy'#13#10'    ,P.OriginalFileName'#13#10 +
      '    ,P.ReportDate'#13#10#9',COUNT(*) AS ImportedRecordCount'#13#10#9',C.FileRe' +
      'cordCount'#13#10'FROM Permits P'#13#10#9'INNER JOIN '#13#10#9#9'(SELECT'#13#10#9#9'     Origi' +
      'nalFileName'#13#10#9#9#9',COUNT(*) AS FileRecordCount'#13#10#9#9'FROM PermitsCSV'#13 +
      #10#9#9'GROUP BY'#13#10#9#9#9'OriginalFileName) C ON C.OriginalFileName = P.Or' +
      'iginalFileName'#13#10'GROUP BY'#13#10#9'P.LoginDate'#13#10'    ,P.LoginBy'#13#10'    ,P.O' +
      'riginalFileName'#13#10'    ,P.ReportDate'#13#10#9',C.FileRecordCount'#13#10'ORDER B' +
      'Y P.ReportDate DESC'#13#10#13#10#13#10
    Parameters = <>
    Left = 192
    Top = 112
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 192
    Top = 176
  end
end
