object frmCompareRankingChanges: TfrmCompareRankingChanges
  Left = 0
  Top = 0
  Caption = 'Compare Ranking Changes'
  ClientHeight = 338
  ClientWidth = 675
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 675
    Height = 41
    Align = alTop
    TabOrder = 0
    object lblDateRange: TLabel
      Left = 117
      Top = 8
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmJobLeads.imgLstButtonGlyphs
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
      object btnExtractToExcel: TToolButton
        Left = 8
        Top = 0
        Hint = 'Extract to Excel'
        Caption = 'Extract to Excel'
        ImageIndex = 23
        OnClick = btnExtractToExcelClick
      end
      object ToolButton1: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 55
        Top = 0
        Caption = 'Date Range'
        ImageIndex = 21
        OnClick = btnDateRangeClick
      end
    end
  end
  object grdCompare: TcxGrid
    Left = 0
    Top = 41
    Width = 675
    Height = 297
    Align = alClient
    TabOrder = 1
    object tvCompare: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsCompare
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobLeads.styOddRow
      object tvCompareRank: TcxGridDBColumn
        DataBinding.FieldName = 'Rank'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvCompareNewRemodel: TcxGridDBColumn
        Caption = 'New or Remodel'
        DataBinding.FieldName = 'NewRemodel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvCompareLowValue: TcxGridDBColumn
        Caption = 'Permit Low Value'
        DataBinding.FieldName = 'LowValue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCompareHighValue: TcxGridDBColumn
        Caption = 'Permit High Value'
        DataBinding.FieldName = 'HighValue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvComparePermitsCount: TcxGridDBColumn
        Caption = '# of Permits'
        DataBinding.FieldName = 'PermitsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvCompareNewLowValue: TcxGridDBColumn
        Caption = 'New Low Value'
        DataBinding.FieldName = 'NewLowValue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCompareNewHighValue: TcxGridDBColumn
        Caption = 'New High Value'
        DataBinding.FieldName = 'NewHighValue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCompareNewPermitsCount: TcxGridDBColumn
        Caption = 'New # of Permits'
        DataBinding.FieldName = 'NewPermitsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvCompareDifference: TcxGridDBColumn
        DataBinding.FieldName = 'Difference'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvCompare: TcxGridLevel
      GridView = tvCompare
    end
  end
  object qryCompare: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'DECLARE @NEWUPPER1 MONEY = :NewUpper1'#13#10'DECLARE' +
      ' @NEWLOWER2 MONEY = :NewLower2'#13#10'DECLARE @NEWUPPER2 MONEY = :NewU' +
      'pper2'#13#10'DECLARE @NEWLOWER3 MONEY = :NewLower3'#13#10'DECLARE @NEWUPPER3' +
      ' MONEY = :NewUpper3'#13#10'DECLARE @NEWLOWER4 MONEY = :NewLower4'#13#10#13#10'DE' +
      'CLARE @REMODELUPPER1 MONEY = :RemodelUpper1'#13#10'DECLARE @REMODELLOW' +
      'ER2 MONEY = :RemodelLower2'#13#10'DECLARE @REMODELUPPER2 MONEY = :Remo' +
      'delUpper2'#13#10'DECLARE @REMODELLOWER3 MONEY = :RemodelLower3'#13#10'DECLAR' +
      'E @REMODELUPPER3 MONEY = :RemodelUpper3'#13#10'DECLARE @REMODELLOWER4 ' +
      'MONEY = :RemodelLower4'#13#10#13#10'DECLARE @TABLE TABLE '#13#10#9'(Rank INT'#13#10#9',N' +
      'ewRemodel VARCHAR(20)'#13#10#9',LowValue MONEY'#13#10#9',HighValue MONEY'#13#10#9',Pe' +
      'rmitsCount INT'#13#10#9',NewLowValue MONEY'#13#10#9',NewHighValue MONEY'#13#10#9',New' +
      'PermitsCount INT)'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT '#13#10#9'ISNULL(Rank_T' +
      'est,0) AS Rank'#13#10#9',NewRemodel'#13#10#9',MIN(WorkValuation) AS LowValue'#13#10 +
      #9',MAX(WorkValuation) AS HigValue'#13#10#9',COUNT(*) AS PermitCount'#13#10#9',0' +
      #13#10#9',0'#13#10#9',0'#13#10#13#10'FROM Permits'#13#10'WHERE CONVERT(VARCHAR(10),ReportDate' +
      ',120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VA' +
      'RCHAR(10),@ENDDATE, 120)'#13#10'GROUP BY '#13#10#9'Rank_Test'#13#10#9',NewRemodel'#13#10#13 +
      #10'UPDATE @TABLE SET NewLowValue = N.LowValue, NewHighValue = N.Hi' +
      'gValue, NewPermitsCount = N.PermitCount'#13#10'FROM @TABLE T'#13#10#9'INNER J' +
      'OIN '#13#10#9'(SELECT '#13#10#9#9#9'ISNULL(CASE '#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'New'#39' ' +
      'AND isnull([WorkValuation], (0)) > (@NEWUPPER1) THEN '#39'1'#39#13#10#9#9#9#9'WH' +
      'EN [NewRemodel] = '#39'New'#39' AND (isnull([WorkValuation], (0)) >= (@N' +
      'EWLOWER2) AND isnull([WorkValuation], (0)) <= (@NEWUPPER2)) THEN' +
      ' '#39'2'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'New'#39' AND (isnull([WorkValuation],' +
      ' (0)) >= (@NEWLOWER3) AND isnull([WorkValuation], (0)) <= (@NEWU' +
      'PPER3)) THEN '#39'3'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'New'#39' AND isnull([Work' +
      'Valuation], (0)) < (@NEWLOWER4) THEN '#39'4'#39#13#10#9#9#9#9'WHEN [NewRemodel] ' +
      '= '#39'Remodel'#39' AND isnull([WorkValuation], (0)) > (@REMODELUPPER1) ' +
      'THEN '#39'1'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39' AND (isnull([WorkVal' +
      'uation], (0)) >= (@REMODELLOWER2) AND isnull([WorkValuation], (0' +
      ')) <= (@REMODELUPPER2)) THEN '#39'2'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'Remod' +
      'el'#39' AND (isnull([WorkValuation], (0)) >= (@REMODELLOWER3) AND is' +
      'null([WorkValuation], (0)) <= (@REMODELUPPER3)) THEN '#39'3'#39#13#10#9#9#9#9'WH' +
      'EN [NewRemodel] = '#39'Remodel'#39' AND isnull([WorkValuation], (0)) < (' +
      '@REMODELLOWER4) THEN '#39'4'#39' END ,0) AS Rank'#13#10#9#9',NewRemodel'#13#10#9#9',MIN(' +
      'WorkValuation) AS LowValue'#13#10#9#9',MAX(WorkValuation) AS HigValue'#13#10#9 +
      #9',COUNT(*) AS PermitCount'#13#10#9'FROM Permits'#13#10#9'WHERE CONVERT(VARCHAR' +
      '(10),ReportDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120)' +
      ' AND CONVERT(VARCHAR(10),@ENDDATE, 120)'#13#10#9'GROUP BY '#13#10#9#9#9'ISNULL(C' +
      'ASE '#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'New'#39' AND isnull([WorkValuation], ' +
      '(0)) > (@NEWUPPER1) THEN '#39'1'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'New'#39' AND ' +
      '(isnull([WorkValuation], (0)) >= (@NEWLOWER2) AND isnull([WorkVa' +
      'luation], (0)) <= (@NEWUPPER2)) THEN '#39'2'#39#13#10#9#9#9#9'WHEN [NewRemodel] ' +
      '= '#39'New'#39' AND (isnull([WorkValuation], (0)) >= (@NEWLOWER3) AND is' +
      'null([WorkValuation], (0)) <= (@NEWUPPER3)) THEN '#39'3'#39#13#10#9#9#9#9'WHEN [' +
      'NewRemodel] = '#39'New'#39' AND isnull([WorkValuation], (0)) < (@NEWLOWE' +
      'R4) THEN '#39'4'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39' AND isnull([Work' +
      'Valuation], (0)) > (@REMODELUPPER1) THEN '#39'1'#39#13#10#9#9#9#9'WHEN [NewRemod' +
      'el] = '#39'Remodel'#39' AND (isnull([WorkValuation], (0)) >= (@REMODELLO' +
      'WER2) AND isnull([WorkValuation], (0)) <= (@REMODELUPPER2)) THEN' +
      ' '#39'2'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39' AND (isnull([WorkValuati' +
      'on], (0)) >= (@REMODELLOWER3) AND isnull([WorkValuation], (0)) <' +
      '= (@REMODELUPPER3)) THEN '#39'3'#39#13#10#9#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39' ' +
      'AND isnull([WorkValuation], (0)) < (@REMODELLOWER4) THEN '#39'4'#39' END' +
      ' ,0)'#13#10#9#9',NewRemodel) N ON N.Rank = T.Rank AND N.NewRemodel = T.N' +
      'ewremodel'#13#10#13#10'SELECT * '#13#10',NewPermitsCount - PermitsCount AS Diffe' +
      'rence'#13#10'FROM @TABLE ORDER BY NewRemodel, Rank'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44562d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44926d
      end
      item
        Name = 'NewUpper1'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'NewLower2'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'NewUpper2'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'NewLower3'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'NewUpper3'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'NewLower4'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'RemodelUpper1'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'RemodelLower2'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'RemodelUpper2'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'RemodelLower3'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'RemodelUpper3'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end
      item
        Name = 'RemodelLower4'
        DataType = ftFloat
        Size = 1
        Value = 0.000000000000000000
      end>
    Prepared = True
    Left = 136
    Top = 128
  end
  object dsCompare: TDataSource
    DataSet = qryCompare
    Left = 136
    Top = 192
  end
  object SaveDialog1: TSaveDialog
    Left = 217
    Top = 6
  end
end
