inherited frmCustomerSurveys: TfrmCustomerSurveys
  Left = 2104
  Top = 53
  Caption = 'Customer Survey Tracking'
  ClientHeight = 827
  ClientWidth = 1761
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1779
  ExplicitHeight = 868
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 808
    Width = 1761
    ExplicitTop = 808
    ExplicitWidth = 1761
  end
  object grdSurveys: TcxGrid [1]
    Left = 0
    Top = 48
    Width = 1761
    Height = 760
    Align = alClient
    TabOrder = 1
    object tvSurveys: TcxGridDBTableView
      OnDblClick = tvSurveysDblClick
      OnMouseDown = tvSurveysMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSurveysEditing
      DataController.DataSource = dsSurveys
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSurveysJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSurveysJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.IncSearchItem = tvSurveysJobNum
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCustomerSurveys.styOddRow
      OnCustomDrawColumnHeader = tvSurveysCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSurveysCustomDrawGroupCell
      object tvSurveysID: TcxGridDBColumn
        Caption = 'Survey ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSurveysSalesClass: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'SalesClass'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSurveysContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSurveysJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'JobName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSurveysJobLocation: TcxGridDBColumn
        DataBinding.FieldName = 'JobLocation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSurveysCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSurveysFinalizedFootage: TcxGridDBColumn
        Caption = 'Finalized Footage'
        DataBinding.FieldName = 'FinalizedFootage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSurveysInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSurveysCommittedDate: TcxGridDBColumn
        Caption = 'Committed Date'
        DataBinding.FieldName = 'CommittedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysSiteReadyDate: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'SiteReadyDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysFinalizedDate: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'FinalizedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysShipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'Shipped'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysInstallComplete: TcxGridDBColumn
        Caption = 'Install Complete'
        DataBinding.FieldName = 'InstallComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysWOCount: TcxGridDBColumn
        Caption = '# of WOs'
        DataBinding.FieldName = 'WOCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysWOCompleted: TcxGridDBColumn
        Caption = '# of WO Completed'
        DataBinding.FieldName = 'WOCompleted'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysWOCompleteDate: TcxGridDBColumn
        Caption = 'WO Complete Date'
        DataBinding.FieldName = 'WOCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSurveysMailedDate: TcxGridDBColumn
        Caption = 'Mailed Date'
        DataBinding.FieldName = 'MailedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysEmailedBy: TcxGridDBColumn
        Caption = 'Emailed By'
        DataBinding.FieldName = 'EmailedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysEmailedDate: TcxGridDBColumn
        Caption = 'Emailed Date'
        DataBinding.FieldName = 'EmailedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysCalledBy: TcxGridDBColumn
        Caption = 'Called By'
        DataBinding.FieldName = 'CalledBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysCalledDate: TcxGridDBColumn
        Caption = 'Called Date'
        DataBinding.FieldName = 'CalledDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysTextBy: TcxGridDBColumn
        Caption = 'Text By'
        DataBinding.FieldName = 'TextBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysTextDate: TcxGridDBColumn
        Caption = 'Text Date'
        DataBinding.FieldName = 'TextDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysCloseBy: TcxGridDBColumn
        Caption = 'Close By'
        DataBinding.FieldName = 'CloseBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSurveysCloseDate: TcxGridDBColumn
        Caption = 'Close Date'
        DataBinding.FieldName = 'CloseDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSurveysNextFollowup: TcxGridDBColumn
        Caption = 'Next FollowUp'
        DataBinding.FieldName = 'NextFollowup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSurveysFormLink: TcxGridDBColumn
        Caption = 'Form Link'
        DataBinding.FieldName = 'FormLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDataText = tvSurveysFormLinkGetDataText
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvSurveysScore: TcxGridDBColumn
        DataBinding.FieldName = 'Score'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSurveysStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 95
      end
      object tvSurveysCloseDetail: TcxGridDBColumn
        Caption = 'Close Detail'
        DataBinding.FieldName = 'CloseDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSurveysFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysWood_Type: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysApplianceStage: TcxGridDBColumn
        Caption = 'Appliance Stage'
        DataBinding.FieldName = 'ApplianceStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysApplianceInstallCompleteDate: TcxGridDBColumn
        Caption = 'Appliance Install Complete Date'
        DataBinding.FieldName = 'ApplianceInstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSurveysCounterTopStage: TcxGridDBColumn
        Caption = 'Solid Surface Stage'
        DataBinding.FieldName = 'CounterTopStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysCounterTopInstallCompleteDate: TcxGridDBColumn
        Caption = 'Solid Surface Install Complete Date'
        DataBinding.FieldName = 'CounterTopInstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSurveysTileStage: TcxGridDBColumn
        Caption = 'Tile Stage'
        DataBinding.FieldName = 'TileStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysTileInstallCompleteDate: TcxGridDBColumn
        Caption = 'Tile Install Complete Date'
        DataBinding.FieldName = 'TileInstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSurveysWoodStage: TcxGridDBColumn
        Caption = 'Wood Stage'
        DataBinding.FieldName = 'WoodStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysWoodInstallCompleteDate: TcxGridDBColumn
        Caption = 'Wood Install Complete Date'
        DataBinding.FieldName = 'WoodInstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSurveysCarpetStage: TcxGridDBColumn
        Caption = 'Carpet Stage'
        DataBinding.FieldName = 'CarpetStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysCarpetInstallCompleteDate: TcxGridDBColumn
        Caption = 'Carpet Install Complete Date'
        DataBinding.FieldName = 'CarpetInstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSurveysWindowStage: TcxGridDBColumn
        Caption = 'Window Stage'
        DataBinding.FieldName = 'WindowStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSurveysWindowInstallCompleteDate: TcxGridDBColumn
        Caption = 'Window Install Complete Date'
        DataBinding.FieldName = 'WindowInstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvSurveys: TcxGridLevel
      GridView = tvSurveys
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1761
    Height = 48
    Align = alTop
    TabOrder = 2
    object tbToolBar: TToolBar
      Left = 1
      Top = 1
      Width = 428
      Height = 46
      Align = alLeft
      ButtonHeight = 44
      ButtonWidth = 44
      DrawingStyle = dsGradient
      Images = dmCustomerSurveys.imgLstButtonGlyphs
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSurveys
      end
      object btnReset: TPCTResetGrid
        Left = 44
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnReset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSurveys
      end
      object Separator1: TToolButton
        Left = 88
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 96
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 140
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 184
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 228
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSurveys
      end
      object Separator2: TToolButton
        Left = 272
        Top = 0
        Width = 8
        Caption = 'Separator2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExpandAll: TPCTExpandAll
        Left = 280
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSurveys
      end
      object Separator3: TToolButton
        Left = 324
        Top = 0
        Width = 8
        Caption = 'Separator3'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 332
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 22
        OnClick = btnExportToExcelClick
      end
      object ToolButton1: TToolButton
        Left = 376
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 23
        Style = tbsSeparator
      end
      object btnAllSurveys: TToolButton
        Left = 384
        Top = 0
        Hint = 'All Surveys'
        Caption = 'All Surveys'
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnAllSurveysClick
      end
    end
    object btnUpdateLink: TButton
      Left = 576
      Top = 12
      Width = 121
      Height = 25
      Caption = 'Update Form Link'
      TabOrder = 1
      OnClick = btnUpdateLinkClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 346
    Top = 108
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 383
    Top = 108
  end
  inherited tmrCheckUpdate: TTimer
    Left = 310
    Top = 108
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 419
    Top = 108
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSurveys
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
      ReportDocument.CreationDate = 45721.373597013890000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object pmPeriod: TPopupMenu
    Images = dmCustomerSurveys.imgLstSortGlyphs
    Left = 106
    Top = 292
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
    end
  end
  object dsSurveys: TDataSource
    DataSet = qrySurveys
    Left = 368
    Top = 408
  end
  object qrySurveys: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'CS.ID'
      #9',JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Class AS SalesClass'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name AS JobName'
      #9',JD.Job_Location AS JobLocation'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.LF_Size_Final AS FinalizedFootage'
      #9',JD.Install'
      #9',JD.Committed_Delivery_Date AS CommittedDate'
      #9',JD.Site_Ready_Date AS SiteReadyDate'
      #9',JD.Finalized_Sales As FinalizedDate'
      #9',JD.Shipped'
      #9',JD.Planned_Install_Date AS InstallComplete'
      #9',CS.MailedDate'
      #9',NF.NextFollowup'
      #9',CS.FormLink'
      #9',CS.Score'
      #9',S.Stage'
      #9',CD.Detail AS CloseDetail'
      ' '#9',CS.Email'
      #9',CS.EmailedBy'
      #9',CS.EmailedDate'
      #9',CS.CalledBy'
      #9',CS.CalledDate'
      #9',CS.TextBy'
      #9',CS.TextDate'
      #9',CS.CompleteBy'
      #9',CS.CompleteDate'
      #9',CS.CloseBy'
      #9',CS.CloseDate'
      #9',JD.Finish_Type'
      #9',JD.Wood_Type'
      #9',APP.ApplianceStage'
      #9',APP.InstallInspected_Complete AS ApplianceInstallCompleteDate'
      #9',SS.CounterTopStage'
      #9',SS.InstallInspected_Complete AS CounterTopInstallCompleteDate'
      #9',TL.TileStage'
      #9',TL.InstallInspected_Complete AS TileInstallCompleteDate'
      #9',WD.WoodStage'
      #9',WD.InstallInspected_Complete AS WoodInstallCompleteDate'
      #9',CP.CarpetStage'
      #9',CP.InstallInspected_Complete AS CarpetInstallCompleteDate'
      #9',WC.WindowStage'
      #9',WC.InstallInspected_Complete AS WindowInstallCompleteDate'
      #9',WO.WOCount'
      #9',WO.WOCompleted'
      #9',CASE '
      #9#9'WHEN ISNULL(WO.WOCount,0) = 0 THEN NULL'
      #9#9'WHEN WO.WOCount = WO.WOCompleted THEN WO.WOCompleteDate '
      #9' END AS WOCompleteDate'
      'FROM  PCJobData JD '
      #9'LEFT OUTER JOIN CustomerSurveys CS ON JD.ID = CS.JobID'
      #9'LEFT OUTER JOIN vCustomerSurveyStage S ON S.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN SurveyCloseDetail CD ON CD.ReasonID = CS.CloseD' +
        'etail'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ID, JobID, NextFollowup'
      #9#9'FROM SurveyFollowup AS CLG'
      #9#9'WHERE (ID IN (SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'  FROM SurveyFollowup AS CL2'
      #9#9#9#9#9'  WHERE (CLG.JobID = JobID)'
      #9#9#9#9#9'  GROUP BY JobID))) AS NF ON NF.JobID = CS.JobID'
      ''
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.ApplianceStage, P.InstallIns' +
        'pected_Complete FROM Appliance_Jobs P  INNER JOIN vApplianceStag' +
        'e S ON S.ID = P.ID) APP ON APP.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.CounterTopStage, P.InstallIn' +
        'spected_Complete FROM CounterTop_Jobs P  INNER JOIN vCounterTopS' +
        'tage S ON S.ID = P.ID) SS ON SS.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.TileStage, P.InstallInspecte' +
        'd_Complete FROM Tile_Jobs P  INNER JOIN vTileStage S ON S.ID = P' +
        '.ID) TL ON TL.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.WoodStage, P.InstallInspecte' +
        'd_Complete FROM Wood_Jobs P  INNER JOIN vWoodStage S ON S.ID = P' +
        '.ID) WD ON WD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.CarpetStage, P.InstallInspec' +
        'ted_Complete FROM Carpet_Jobs P  INNER JOIN vCarpetStage S ON S.' +
        'ID = P.ID) CP ON CP.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.WindowStage, P.InstallInspec' +
        'ted_Complete FROM Window_Jobs P  INNER JOIN vWindowStage S ON S.' +
        'ID = P.ID) WC ON WC.JobID = JD.ID'
      #9'LEFT OUTER JOIN ('
      
        #9#9#9'SELECT woJobID, COUNT(ID) AS WOCount, SUM(CASE WHEN woComplet' +
        'eDate IS NULL THEN 0 ELSE 1 END) AS WOCompleted, MAX(woCompleteD' +
        'ate) AS WOCompleteDate'
      #9#9#9'FROM WorkOrder'
      #9#9#9'GROUP BY woJobID) WO ON WO.woJobID = JD.ID '
      #9#9#9'WHERE JD.Planned_Install_Date IS NOT NULL '
      #9'AND JD.Planned_Install_Date <= GETDATE()'
      #9'AND (LEN(JD.Part) = 0 OR JD.Part = '#39'A'#39')'
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      #9'AND CS.CloseDate IS NULL '
      #9'AND CS.CompleteDate IS NULL')
    Left = 336
    Top = 344
  end
  object qryIsAdmin: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(AllowSurveys,0) AS AllowSurveys'
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID')
    Left = 336
    Top = 232
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object updFormLink: TFDCommand
    Connection = dmCustomerSurveys.conMPCS
    CommandText.Strings = (
      'DECLARE @ID INT = :ID'
      'DECLARE @FORMLINK VARCHAR(500) = :FormLink'
      'UPDATE CustomerSurveys SET FormLink = @FORMLINK WHERE ID = @ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FORMLINK'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 600
    Top = 264
  end
  object qrySurveysAll: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'CS.ID'
      #9',JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Class AS SalesClass'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name AS JobName'
      #9',JD.Job_Location AS JobLocation'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.LF_Size_Final AS FinalizedFootage'
      #9',JD.Install'
      #9',JD.Committed_Delivery_Date AS CommittedDate'
      #9',JD.Site_Ready_Date AS SiteReadyDate'
      #9',JD.Finalized_Sales As FinalizedDate'
      #9',JD.Shipped'
      #9',JD.Planned_Install_Date AS InstallComplete'
      #9',CS.MailedDate'
      #9',NF.NextFollowup'
      #9',CS.FormLink'
      #9',CS.Score'
      #9',S.Stage'
      #9',CD.Detail AS CloseDetail'
      ' '#9',CS.Email'
      #9',CS.EmailedBy'
      #9',CS.EmailedDate'
      #9',CS.CalledBy'
      #9',CS.CalledDate'
      #9',CS.TextBy'
      #9',CS.TextDate'
      #9',CS.CompleteBy'
      #9',CS.CompleteDate'
      #9',CS.CloseBy'
      #9',CS.CloseDate'
      #9',JD.Finish_Type'
      #9',JD.Wood_Type'
      #9',APP.ApplianceStage'
      #9',APP.InstallInspected_Complete AS ApplianceInstallCompleteDate'
      #9',SS.CounterTopStage'
      #9',SS.InstallInspected_Complete AS CounterTopInstallCompleteDate'
      #9',TL.TileStage'
      #9',TL.InstallInspected_Complete AS TileInstallCompleteDate'
      #9',WD.WoodStage'
      #9',WD.InstallInspected_Complete AS WoodInstallCompleteDate'
      #9',CP.CarpetStage'
      #9',CP.InstallInspected_Complete AS CarpetInstallCompleteDate'
      #9',WC.WindowStage'
      #9',WC.InstallInspected_Complete AS WindowInstallCompleteDate'
      #9',WO.WOCount'
      #9',WO.WOCompleted'
      #9',CASE '
      #9#9'WHEN ISNULL(WO.WOCount,0) = 0 THEN NULL'
      #9#9'WHEN WO.WOCount = WO.WOCompleted THEN WO.WOCompleteDate '
      #9' END AS WOCompleteDate'
      'FROM  PCJobData JD '
      #9'LEFT OUTER JOIN CustomerSurveys CS ON JD.ID = CS.JobID'
      #9'LEFT OUTER JOIN vCustomerSurveyStage S ON S.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN SurveyCloseDetail CD ON CD.ReasonID = CS.CloseD' +
        'etail'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ID, JobID, NextFollowup'
      #9#9'FROM SurveyFollowup AS CLG'
      #9#9'WHERE (ID IN (SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'  FROM SurveyFollowup AS CL2'
      #9#9#9#9#9'  WHERE (CLG.JobID = JobID)'
      #9#9#9#9#9'  GROUP BY JobID))) AS NF ON NF.JobID = CS.JobID'
      ''
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.ApplianceStage, P.InstallIns' +
        'pected_Complete FROM Appliance_Jobs P  INNER JOIN vApplianceStag' +
        'e S ON S.ID = P.ID) APP ON APP.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.CounterTopStage, P.InstallIn' +
        'spected_Complete FROM CounterTop_Jobs P  INNER JOIN vCounterTopS' +
        'tage S ON S.ID = P.ID) SS ON SS.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.TileStage, P.InstallInspecte' +
        'd_Complete FROM Tile_Jobs P  INNER JOIN vTileStage S ON S.ID = P' +
        '.ID) TL ON TL.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.WoodStage, P.InstallInspecte' +
        'd_Complete FROM Wood_Jobs P  INNER JOIN vWoodStage S ON S.ID = P' +
        '.ID) WD ON WD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.CarpetStage, P.InstallInspec' +
        'ted_Complete FROM Carpet_Jobs P  INNER JOIN vCarpetStage S ON S.' +
        'ID = P.ID) CP ON CP.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.JobID, S.WindowStage, P.InstallInspec' +
        'ted_Complete FROM Window_Jobs P  INNER JOIN vWindowStage S ON S.' +
        'ID = P.ID) WC ON WC.JobID = JD.ID'
      #9'LEFT OUTER JOIN ('
      
        #9#9#9'SELECT woJobID, COUNT(ID) AS WOCount, SUM(CASE WHEN woComplet' +
        'eDate IS NULL THEN 0 ELSE 1 END) AS WOCompleted, MAX(woCompleteD' +
        'ate) AS WOCompleteDate'
      #9#9#9'FROM WorkOrder'
      #9#9#9'GROUP BY woJobID) WO ON WO.woJobID = JD.ID '
      #9#9#9'WHERE JD.Planned_Install_Date IS NOT NULL '
      #9'AND JD.Planned_Install_Date <= GETDATE()'
      #9'AND (LEN(JD.Part) = 0 OR JD.Part = '#39'A'#39')'
      #9'AND JD.Sales_Initial <> '#39'PD'#39
      '')
    Left = 408
    Top = 344
  end
end
