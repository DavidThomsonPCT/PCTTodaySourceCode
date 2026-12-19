inherited frmLeadTypeCategorySource: TfrmLeadTypeCategorySource
  Left = 2104
  Top = 53
  Caption = 'Lead Type / Category / Source'
  ClientHeight = 660
  ClientWidth = 807
  Position = poOwnerFormCenter
  OnDestroy = FormDestroy
  ExplicitWidth = 825
  ExplicitHeight = 701
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 641
    Width = 807
    ExplicitTop = 641
    ExplicitWidth = 807
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 807
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeadTypeCategorySource.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLeadTypeCategorySource
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLeadTypeCategorySource
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLeadTypeCategorySource
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLeadTypeCategorySource
      end
    end
  end
  object grdLeadTypeCategorySource: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 807
    Height = 600
    Align = alClient
    TabOrder = 2
    object tvLeadTypeCategorySource: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = tvLeadTypeCategorySourceCellDblClick
      OnEditing = tvLeadTypeCategorySourceEditing
      DataController.DataSource = dsLeads
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'UniqueKey'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLeadTypeCategorySourceLeadType
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLeadTypeCategorySourceLeadCategory
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLeadTypeCategorySourceLeadSource
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvLeadTypeCategorySourceUsedCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          OnGetText = tvLeadTypeCategorySourceTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText
          Column = tvLeadTypeCategorySourceLeadType
        end
        item
          Format = ',0'
          Kind = skCount
          OnGetText = tvLeadTypeCategorySourceTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvLeadTypeCategorySourceLeadCategory
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvLeadTypeCategorySourceLeadSource
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvLeadTypeCategorySourceUsedCount
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvLeadTypeCategorySourceDataControllerSummaryAfterSummary
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmLeadTypeCategorySource.styOddRow
      OnCustomDrawColumnHeader = tvLeadTypeCategorySourceCustomDrawColumnHeader
      object tvLeadTypeCategorySourceLeadTypeID: TcxGridDBColumn
        Caption = 'Lead Type ID'
        DataBinding.FieldName = 'LeadTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvLeadTypeCategorySourceLeadType: TcxGridDBColumn
        DataBinding.FieldName = 'LeadType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 108
      end
      object tvLeadTypeCategorySourceLeadCategoryID: TcxGridDBColumn
        Caption = 'Lead Category ID'
        DataBinding.FieldName = 'LeadCategoryID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvLeadTypeCategorySourceLeadCategory: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'LeadCategory'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 1
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 162
      end
      object tvLeadTypeCategorySourceLeadSource: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'LeadSource'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 377
      end
      object tvLeadTypeCategorySourceUsedCount: TcxGridDBColumn
        Caption = 'Used Count'
        DataBinding.FieldName = 'UsedCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object lvLeadTypeCategorySource: TcxGridLevel
      GridView = tvLeadTypeCategorySource
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 602
    Top = 20
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 639
    Top = 20
  end
  inherited tmrCheckUpdate: TTimer
    Left = 566
    Top = 20
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 675
    Top = 20
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 72
    Top = 392
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 712
    Top = 20
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdLeadTypeCategorySource
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44742.472682025470000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryLeads: TFDQuery
    Connection = dmLeadTypeCategorySource.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ROW_NUMBER() OVER(ORDER BY LS.leadSource) AS UniqueKey'
      #9',LT.TypeID AS LeadTypeID'
      #9',LT.Name AS LeadType'
      #9',LC.TypeID AS LCTypeID'
      #9',LC.CatID AS LeadCategoryID'
      #9',LC.Name AS LeadCategory'
      #9',LS.LeadSource'
      
        #9',(SELECT COUNT(ID) FROM customteamlog WHERE Lead_Type = LT.Type' +
        'ID AND Lead_Category = LC.CatID AND Lead_Source = LS.LeadSource)' +
        ' AS UsedCount'
      'FROM Lead_Types LT'
      #9'LEFT OUTER JOIN Lead_Categories LC ON LC.TypeID = LT.TypeID'
      #9'LEFT OUTER JOIN vLeadSources LS ON LS.Category = LC.Name'
      'ORDER BY '
      #9'LT.Name'
      #9',LC.Name'
      #9',LS.LeadSource ')
    Left = 224
    Top = 360
  end
  object dsLeads: TDataSource
    DataSet = qryLeads
    Left = 224
    Top = 408
  end
end
