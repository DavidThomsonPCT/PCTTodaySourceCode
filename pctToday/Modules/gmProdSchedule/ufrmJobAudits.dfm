object frmJobAudits: TfrmJobAudits
  Left = 0
  Top = 0
  Caption = 'Action Needed'
  ClientHeight = 806
  ClientWidth = 1023
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1023
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 227
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudits
      end
      object Separator1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudits
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudits
      end
      object btnExpandAll: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudits
      end
      object ToolButton1: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExportExcel: TToolButton
        Left = 180
        Top = 0
        Caption = 'btnExportExcel'
        ImageIndex = 34
      end
      object ToolButton6: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 12
        Style = tbsSeparator
      end
    end
    object cxButton1: TcxButton
      Left = 256
      Top = 8
      Width = 97
      Height = 25
      Caption = 'Action Fields'
      TabOrder = 1
      OnClick = cxButton1Click
    end
  end
  object grdAudits: TcxGrid
    Left = 0
    Top = 41
    Width = 1023
    Height = 765
    Align = alClient
    TabOrder = 1
    object tvLotsStatus: TcxGridDBTableView
      OnEditing = tvLotsStatusEditing
      DataController.DataSource = dsLotsStatus
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLotsStatusJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvLotsStatusJobNum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvLotsStatusCustomDrawColumnHeader
      object tvLotsStatusJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsStatusJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsStatusPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLotsStatusBuilder: TcxGridDBColumn
        Caption = 'Company'
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLotsStatusProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLotsStatusOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotsStatusFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvLotsStatusMissing: TcxGridDBColumn
        DataBinding.FieldName = 'Missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvLotsStatusReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'ReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotsStatusBuyerNotificationDate: TcxGridDBColumn
        Caption = 'Buyer Notification Date'
        DataBinding.FieldName = 'BuyerNotificationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotsStatusSelectionCompleteDate: TcxGridDBColumn
        Caption = 'Selection Complete Date'
        DataBinding.FieldName = 'SelectionCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotsStatusGreenFolderCompleteDate: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'GreenFolderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLotsStatusCustomerCuttOffDate: TcxGridDBColumn
        Caption = 'Customer Cut-off Date'
        DataBinding.FieldName = 'CustomerCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object tvFinalized: TcxGridDBTableView
      OnEditing = tvLotsStatusEditing
      DataController.DataSource = dsFinalized
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Position = spFooter
          Column = tvFinalizedJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFinalizedJobNum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      object tvFinalizedJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizedJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinalizedPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFinalizedBuilder: TcxGridDBColumn
        Caption = 'Company'
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalizedOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvFinalizedMissing: TcxGridDBColumn
        DataBinding.FieldName = 'Missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvFinalizedReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'ReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvFinalizedBuyerNotificationDate: TcxGridDBColumn
        Caption = 'Buyer Notification Date'
        DataBinding.FieldName = 'BuyerNotificationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvFinalizedSelectionCompleteDate: TcxGridDBColumn
        Caption = 'Selection Complete Date'
        DataBinding.FieldName = 'SelectionCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvFinalizedGreenFolderCompleteDate: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'GreenFolderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvFinalizedCustomerCuttOffDate: TcxGridDBColumn
        Caption = 'Customer Cut-off Date'
        DataBinding.FieldName = 'CustomerCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object tvDelivery: TcxGridDBTableView
      OnEditing = tvLotsStatusEditing
      DataController.DataSource = dsDelivery
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Position = spFooter
          Column = tvDeliveryJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDeliveryJobNum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvLotsStatusCustomDrawColumnHeader
      object tvDeliveryJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDeliveryPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDeliveryBuilder: TcxGridDBColumn
        Caption = 'Company'
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDeliveryOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDeliveryFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDeliveryMissing: TcxGridDBColumn
        DataBinding.FieldName = 'Missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvDeliveryReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'ReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDeliveryBuyerNotificationDate: TcxGridDBColumn
        Caption = 'Buyer Notification Date'
        DataBinding.FieldName = 'BuyerNotificationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDeliverySelectionCompleteDate: TcxGridDBColumn
        Caption = 'Selection Complete Date'
        DataBinding.FieldName = 'SelectionCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDeliveryGreenFolderCompleteDate: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'GreenFolderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDeliveryCustomerCuttOffDate: TcxGridDBColumn
        Caption = 'Customer Cut-off Date'
        DataBinding.FieldName = 'CustomerCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object tvSelections: TcxGridDBTableView
      OnEditing = tvLotsStatusEditing
      DataController.DataSource = dsSelections
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Position = spFooter
          Column = tvSelectionsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSelectionsJobNum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvLotsStatusCustomDrawColumnHeader
      object tvSelectionsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSelectionsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSelectionsBuilder: TcxGridDBColumn
        Caption = 'Company'
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSelectionsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSelectionsOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSelectionsFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvSelectionsMissing: TcxGridDBColumn
        DataBinding.FieldName = 'Missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvSelectionsReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'ReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsBuyerNotificationDate: TcxGridDBColumn
        Caption = 'Buyer Notification Date'
        DataBinding.FieldName = 'BuyerNotificationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsSelectionCompleteDate: TcxGridDBColumn
        Caption = 'Selection Complete Date'
        DataBinding.FieldName = 'SelectionCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsGreenFolderCompleteDate: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'GreenFolderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsCustomerCuttOffDate: TcxGridDBColumn
        Caption = 'Customer Cut-off Date'
        DataBinding.FieldName = 'CustomerCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSelectionsConstructionCutOffDate: TcxGridDBColumn
        Caption = 'Construction Cut-off Date'
        DataBinding.FieldName = 'ConstructionCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object tvAll: TcxGridDBTableView
      OnEditing = tvLotsStatusEditing
      DataController.DataSource = dsAll
      DataController.KeyFieldNames = 'JobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAllAuditType
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAllAuditType
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvLotsStatusCustomDrawColumnHeader
      object tvAllJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllAuditType: TcxGridDBColumn
        Caption = 'Action Type'
        DataBinding.FieldName = 'AuditType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 141
      end
      object tvAllJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAllBuilder: TcxGridDBColumn
        Caption = 'Company'
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAllProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAllOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPCTDesigner: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'PCTDesigner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 137
      end
      object tvAllMissing: TcxGridDBColumn
        Caption = 'Action Field'
        DataBinding.FieldName = 'Missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 138
      end
      object tvAllReleaseDate: TcxGridDBColumn
        Caption = 'Release Date'
        DataBinding.FieldName = 'ReleaseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAllBuyerNotificationDate: TcxGridDBColumn
        Caption = 'Buyer Notification Date '
        DataBinding.FieldName = 'BuyerNotificationDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllSelectionCompleteDate: TcxGridDBColumn
        Caption = 'Selection Complete Date'
        DataBinding.FieldName = 'SelectionCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllGreenFolderCompleteDate: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'GreenFolderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllCustomerCutOffDate: TcxGridDBColumn
        Caption = 'Customer Cut-off Date'
        DataBinding.FieldName = 'CustomerCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllConstructionCutOffDate: TcxGridDBColumn
        Caption = 'Construction Cut-off Date'
        DataBinding.FieldName = 'ConstructionCutOffDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllSelectionsMeetingNeeded: TcxGridDBColumn
        Caption = 'Selections Meeting Needed'
        DataBinding.FieldName = 'SelectionsMeetingNeeded'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvLotsStatus: TcxGridLevel
      Caption = 'Lot Status'
      GridView = tvLotsStatus
      Visible = False
    end
    object lvFinalized: TcxGridLevel
      Caption = 'Finalize Priority'
      GridView = tvFinalized
      Visible = False
    end
    object lvDelivery: TcxGridLevel
      Caption = 'Delivery Status'
      GridView = tvDelivery
      Visible = False
    end
    object lvSelections: TcxGridLevel
      Caption = 'Selections Process'
      GridView = tvSelections
      Visible = False
    end
    object lvAll: TcxGridLevel
      Caption = 'All'
      GridView = tvAll
    end
  end
  object qryLotsStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      '-- Lot Status'#13#10'DECLARE @TABLE TABLE (JobID INT, Missing VARCHAR(' +
      '50), Extra VARCHAR(150))'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT JobID, Mi' +
      'ssing, Descrip'#13#10'FROM'#13#10'('#13#10'SELECT PD.JobID'#13#10#9',CAST(CASE '#13#10#9#9'WHEN (' +
      'PD.SelectionsComplete IS NOT NULL OR JD.Green_Folder_Completed I' +
      'S NOT NULL) AND JD.pd_POApproval IS NULL THEN '#39'PO Posted Complet' +
      'e'#39' END AS VARCHAR(50)) AS M8'#13#10'FROM PCProductionData PD '#13#10#9'INNER ' +
      'JOIN customteamlog CTL ON CTL.jobnum = PD.JobID'#13#10#9'INNER JOIN PCJ' +
      'obData JD ON JD.ID = PD.JobID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ' +
      'ON PP.ID = PD.PlanID'#13#10'WHERE JD.Approved_Sales IS NOT NULL AND JD' +
      '.Shipped IS NULL AND CTL.BidResultDate IS NULL AND JD.Sales_Init' +
      'ial = '#39'PD'#39' AND CTL.Lost_Sales_Date IS NULL) M'#13#10#13#10'UNPIVOT'#13#10'('#13#10'Mis' +
      'sing FOR Descrip IN (M8)'#13#10') AS UnpivotedTable;'#13#10#13#10'SELECT '#13#10#9'M.Jo' +
      'bID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Builder'#13#10#9',P.ProjectNam' +
      'e'#13#10#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',CASE '#13#10#9#9'WHEN PD.LateCh' +
      'angeRequestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NUL' +
      'L THEN '#39'0 - Changes Needed'#39#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN ' +
      #39'7 - Shipped'#39#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'6 - M' +
      'anufacturing'#39#13#10#9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN' +
      ' '#39'5 - Green Folder Complete'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS N' +
      'OT NULL AND JD.pd_POApproval IS NOT NULL THEN '#39'4 - Order Process' +
      'ing'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd_POApproval' +
      ' IS NOT NULL THEN '#39'3 - Selections Complete'#39#13#10#9#9'WHEN JD.pd_Constr' +
      'uctionReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN JD.pd_' +
      'ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No' +
      ' Stage'#39' END AS FinalizedStage'#13#10#9',M.Missing'#13#10#9',JD.pd_Construction' +
      'ReleaseDate AS ReleaseDate'#13#10#9',JD.pd_BuyerNotification AS BuyerNo' +
      'tificationDate'#13#10#9',PD.SelectionsComplete  AS SelectionCompleteDat' +
      'e'#13#10#9',JD.Green_Folder_Completed AS GreenFolderCompleteDate'#13#10#9',JD.' +
      'pd_SelectionsNeeded AS CustomerCutOffDate'#13#10'FROM @TABLE M'#13#10#9'INNER' +
      ' JOIN PCJobData JD ON JD.ID = M.JobID'#13#10#9'INNER JOIN PCProductionD' +
      'ata PD ON PD.JobID = M.JobID'#13#10#9'INNER JOIN ProductProjects P ON P' +
      '.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = P.Bu' +
      'ilderID'#13#10'WHERE M.Missing IS NOT NULL'
    Parameters = <>
    Left = 192
    Top = 176
  end
  object dsLotsStatus: TDataSource
    DataSet = qryLotsStatus
    Left = 240
    Top = 176
  end
  object qryGetUserFirstName: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'SELECT TOP 1 EL.Preferred' +
      'FirstName'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INNER JOIN HR.dbo.vEmplo' +
      'yeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHERE EL.ID IN (SELECT E' +
      'mployeeID FROM DesEngDeptEmployees WHERE DepartmentID = 11)'#13#10#9'AN' +
      'D U.UserID = @USERID'
    Parameters = <
      item
        Name = 'UserID'
        Size = -1
        Value = Null
      end>
    Left = 448
    Top = 256
  end
  object qryFinalized: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      '--Finalized'#13#10'DECLARE @TABLE TABLE (JobID INT, Missing VARCHAR(50' +
      '), Extra VARCHAR(150))'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT JobID, Miss' +
      'ing, Descrip'#13#10'FROM'#13#10'('#13#10'SELECT PD.JobID'#13#10#9',CAST(CASE '#13#10#9'    WHEN ' +
      '(JD.Approved_Sales IS NOT NULL OR JD.pd_ConstructionReleaseDate ' +
      'IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9 +
      #9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND PD.PCOID IS NULL ' +
      'THEN '#39'PCO #'#39' END AS VARCHAR(50)) AS M0'#13#10#9',CAST(CASE '#13#10#9'    WHEN ' +
      '(JD.Approved_Sales IS NOT NULL OR JD.pd_ConstructionReleaseDate ' +
      'IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9 +
      #9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND PD.PlanID IS NULL' +
      ' THEN '#39'Plan'#39' END AS VARCHAR(50)) AS M1'#13#10#9',CAST(CASE '#13#10#9'    WHEN ' +
      '(JD.Approved_Sales IS NOT NULL OR JD.pd_ConstructionReleaseDate ' +
      'IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9 +
      #9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(PD.Arc' +
      'hitecturalLayout,'#39#39')) = 0 THEN '#39'Arc. Layout'#39' END AS VARCHAR(50))' +
      ' AS M2'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.Approved_Sales IS NOT NULL O' +
      'R JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.Selec' +
      'tionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS' +
      ' NOT NULL) AND LEN(ISNULL(CASE WHEN PD.ArchitecturalLayout = '#39'St' +
      'andard'#39' THEN StandardGarageLocation  WHEN PD.ArchitecturalLayout' +
      ' = '#39'Reverse'#39' THEN ReverseGarageLocation END,'#39#39')) = 0 THEN '#39'Garag' +
      'e Loc.'#39' END AS VARCHAR(50)) AS M3'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.A' +
      'pproved_Sales IS NOT NULL OR JD.pd_ConstructionReleaseDate IS NO' +
      'T NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' J' +
      'D.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(CTL.Street_' +
      'Name,'#39#39')) = 0 THEN '#39'Street Name'#39' END AS VARCHAR(50)) AS M4'#13#10#9',CA' +
      'ST(CASE '#13#10#9'    WHEN (JD.Approved_Sales IS NOT NULL OR JD.pd_Cons' +
      'tructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplet' +
      'e IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) A' +
      'ND LEN(ISNULL(JD.Lot_Num,'#39#39')) = 0 THEN '#39'Lot #'#39' END AS VARCHAR(50' +
      ')) AS M5'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate' +
      ' IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10 +
      #9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(JD.pd' +
      '_pctPM,'#39#39')) = 0 THEN '#39'Order Processing PM'#39' END AS VARCHAR(50)) A' +
      'S M6'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS ' +
      'NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9 +
      ' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(JD.pd_Bui' +
      'ldSequence,'#39#39')) = 0 THEN '#39'Build Seq #'#39' END AS VARCHAR(50)) AS M7' +
      #13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS NOT ' +
      'NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.' +
      'Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(JD.pd_Release' +
      ','#39#39')) = 0 THEN '#39'Release'#39' END AS VARCHAR(50)) AS M8'#13#10#9',CAST(CASE ' +
      'WHEN (JD.Green_Folder_Completed IS NOT NULL) AND JD.Contract_Com' +
      'plete IS NULL THEN '#39'Contract Complete Date'#39' END AS VARCHAR(50)) ' +
      'AS M9'#13#10#9',CAST(CASE '#13#10#9'    WHEN DATEDIFF(dd,JD.Green_Folder_Compl' +
      'eted, GETDATE()) > 1 AND (PD.NoSiteIssuesDate IS NULL AND JD.Sit' +
      'e_Issues_Sent IS NULL) THEN '#39'Site Concerns'#39' END AS VARCHAR(50)) ' +
      'AS M10'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate I' +
      'S NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9 +
      #9#9' JD.Green_Folder_Completed IS NOT NULL) AND JD.Site_Ready_Date' +
      ' IS NULL THEN '#39'Site Ready Date'#39' END AS VARCHAR(50)) AS M11'#13#10'FROM' +
      ' PCProductionData PD '#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobn' +
      'um = PD.JobID'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = PD.JobID'#13#10#9'LE' +
      'FT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'#13#10'WHERE JD.App' +
      'roved_Sales IS NOT NULL AND JD.Shipped IS NULL AND CTL.BidResult' +
      'Date IS NULL AND JD.Sales_Initial = '#39'PD'#39' AND CTL.Lost_Sales_Date' +
      ' IS NULL) M'#13#10#13#10'UNPIVOT'#13#10'('#13#10'Missing FOR Descrip IN (M0, M1, M2, M' +
      '3, M4, M5, M6, M7, M8, M9, M10, M11)'#13#10') AS UnpivotedTable;'#13#10#13#10'SE' +
      'LECT '#13#10#9'M.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Builder'#13#10#9',' +
      'P.ProjectName'#13#10#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',CASE '#13#10#9#9'WH' +
      'EN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeComplet' +
      'eDate IS NULL THEN '#39'0 - Changes Needed'#39#13#10#9#9'WHEN JD.Shipped IS NO' +
      'T NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL' +
      ' THEN '#39'6 - Manufacturing'#39#13#10#9#9'WHEN JD.Green_Folder_Completed IS N' +
      'OT NULL THEN '#39'5 - Green Folder Complete'#39#13#10#9#9'WHEN JD.Final_Field_' +
      'Measure IS NOT NULL AND JD.pd_POApproval IS NOT NULL THEN '#39'4 - O' +
      'rder Processing'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.p' +
      'd_POApproval IS NOT NULL THEN '#39'3 - Selections Complete'#39#13#10#9#9'WHEN ' +
      'JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9 +
      #9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased' +
      #39#13#10#9'ELSE '#39'No Stage'#39' END AS FinalizedStage'#13#10#9',M.Missing'#13#10#9',JD.pd_' +
      'ConstructionReleaseDate AS ReleaseDate'#13#10#9',JD.pd_BuyerNotificatio' +
      'n AS BuyerNotificationDate'#13#10#9',PD.SelectionsComplete  AS Selectio' +
      'nCompleteDate'#13#10#9',JD.Green_Folder_Completed AS GreenFolderComplet' +
      'eDate'#13#10#9',JD.pd_SelectionsNeeded AS CustomerCutOffDate'#13#10'FROM @TAB' +
      'LE M'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'#13#10#9'INNER JOIN P' +
      'CProductionData PD ON PD.JobID = M.JobID'#13#10#9'INNER JOIN ProductPro' +
      'jects P ON P.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor C ON' +
      ' C.ID = P.BuilderID'#13#10'WHERE M.Missing IS NOT NULL'
    Parameters = <>
    Left = 192
    Top = 240
  end
  object dsFinalized: TDataSource
    DataSet = qryFinalized
    Left = 248
    Top = 240
  end
  object qryDelivery: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      '-- Delivery'#13#10'DECLARE @TABLE TABLE (JobID INT, Missing VARCHAR(50' +
      '), Extra VARCHAR(150))'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT JobID, Miss' +
      'ing, Descrip'#13#10'FROM'#13#10'('#13#10'SELECT PD.JobID'#13#10#9',CAST(CASE '#13#10#9'    WHEN ' +
      '(JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.Select' +
      'ionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS ' +
      'NOT NULL) AND JD.Site_Ready_Date IS NULL THEN '#39'Site Ready Date'#39' ' +
      'END AS VARCHAR(50)) AS M0'#13#10'FROM PCProductionData PD '#13#10#9'INNER JOI' +
      'N customteamlog CTL ON CTL.jobnum = PD.JobID'#13#10#9'INNER JOIN PCJobD' +
      'ata JD ON JD.ID = PD.JobID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON ' +
      'PP.ID = PD.PlanID'#13#10'WHERE JD.Approved_Sales IS NOT NULL AND JD.Sh' +
      'ipped IS NULL AND CTL.BidResultDate IS NULL AND JD.Sales_Initial' +
      ' = '#39'PD'#39' AND CTL.Lost_Sales_Date IS NULL) M'#13#10#13#10'UNPIVOT'#13#10'('#13#10'Missin' +
      'g FOR Descrip IN (M0)'#13#10') AS UnpivotedTable;'#13#10#13#10'SELECT '#13#10#9'M.JobID' +
      #13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Builder'#13#10#9',P.ProjectName'#13#10 +
      #9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',CASE '#13#10#9#9'WHEN PD.LateChang' +
      'eRequestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NULL T' +
      'HEN '#39'0 - Changes Needed'#39#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'7 ' +
      '- Shipped'#39#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'6 - Manu' +
      'facturing'#39#13#10#9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39'5' +
      ' - Green Folder Complete'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NOT ' +
      'NULL AND JD.pd_POApproval IS NOT NULL THEN '#39'4 - Order Processing' +
      #39#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd_POApproval IS' +
      ' NOT NULL THEN '#39'3 - Selections Complete'#39#13#10#9#9'WHEN JD.pd_Construct' +
      'ionReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN JD.pd_Con' +
      'structionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No St' +
      'age'#39' END AS FinalizedStage'#13#10#9',M.Missing'#13#10#9',JD.pd_ConstructionRel' +
      'easeDate AS ReleaseDate'#13#10#9',JD.pd_BuyerNotification AS BuyerNotif' +
      'icationDate'#13#10#9',PD.SelectionsComplete  AS SelectionCompleteDate'#13#10 +
      #9',JD.Green_Folder_Completed AS GreenFolderCompleteDate'#13#10#9',JD.pd_' +
      'SelectionsNeeded AS CustomerCutOffDate'#13#10'FROM @TABLE M'#13#10#9'INNER JO' +
      'IN PCJobData JD ON JD.ID = M.JobID'#13#10#9'INNER JOIN PCProductionData' +
      ' PD ON PD.JobID = M.JobID'#13#10#9'INNER JOIN ProductProjects P ON P.ID' +
      ' = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = P.Build' +
      'erID'#13#10'WHERE M.Missing IS NOT NULL'
    Parameters = <>
    Left = 192
    Top = 296
  end
  object dsDelivery: TDataSource
    DataSet = qryDelivery
    Left = 248
    Top = 296
  end
  object qrySelections: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      '-- Selections'#13#10'DECLARE @TABLE TABLE (JobID INT, Missing VARCHAR(' +
      '50), Extra VARCHAR(150))'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT JobID, Mi' +
      'ssing, Descrip'#13#10'FROM'#13#10'('#13#10'SELECT PD.JobID'#13#10#9',CAST(CASE '#13#10#9'    WHE' +
      'N (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'   JD.pd_Bu' +
      'yerNotification IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS' +
      ' NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND J' +
      'D.pd_pctDES IS NULL THEN '#39'PCT Designer'#39' END AS VARCHAR(50)) AS M' +
      '0'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_BuyerNotification IS NOT NULL ' +
      'OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green' +
      '_Folder_Completed IS NOT NULL) AND JD.pd_SelectionsNeeded IS NUL' +
      'L THEN '#39'Customer Cut_off Missing'#39' END AS VARCHAR(50)) AS M1'#13#10#13#10#9 +
      ',CAST(CASE '#13#10#9'    WHEN CAST(JD.pd_ConstructionCutOffDate AS DATE' +
      ') < CAST(GETDATE() AS DATE) AND PD.SelectionsReceived IS NULL TH' +
      'EN '#39'Builder Cut_off Date'#39' END AS VARCHAR(50)) AS M2'#13#10#13#10#9',CAST(CA' +
      'SE WHEN ((SELECT COUNT(CalendarDays) - 1 '#13#10#9#9#9#9'FROM Calendar'#13#10#9#9 +
      #9#9'WHERE OfficeWorkdays = '#39'WorkDay'#39' '#13#10#9#9#9#9#9'AND CalendarDays BETWE' +
      'EN CAST(pd_BuyerNotification AS DATE) AND CAST(GETDATE() AS DATE' +
      ')) >= 3) AND '#13#10#9'  (pd_CustomerMeeting IS NULL) THEN '#39'Scheduled M' +
      'eeting Date'#39' END AS VARCHAR(50)) AS M3'#13#10#13#10'FROM PCProductionData ' +
      'PD '#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = PD.JobID'#13#10#9'IN' +
      'NER JOIN PCJobData JD ON JD.ID = PD.JobID'#13#10#9'LEFT OUTER JOIN Proj' +
      'ectPlans PP ON PP.ID = PD.PlanID'#13#10'WHERE JD.Approved_Sales IS NOT' +
      ' NULL AND JD.Shipped IS NULL AND CTL.BidResultDate IS NULL AND J' +
      'D.Sales_Initial = '#39'PD'#39' AND CTL.Lost_Sales_Date IS NULL) M'#13#10#13#10'UNP' +
      'IVOT'#13#10'('#13#10'Missing FOR Descrip IN (M0,M1,M2,M3)'#13#10') AS UnpivotedTab' +
      'le;'#13#10#13#10'SELECT '#13#10#9'M.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Bu' +
      'ilder'#13#10#9',P.ProjectName'#13#10#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',CA' +
      'SE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChan' +
      'geCompleteDate IS NULL THEN '#39'0 - Changes Needed'#39#13#10#9#9'WHEN JD.Ship' +
      'ped IS NOT NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHEN JD.Finalized_Sales IS' +
      ' NOT NULL THEN '#39'6 - Manufacturing'#39#13#10#9#9'WHEN JD.Green_Folder_Compl' +
      'eted IS NOT NULL THEN '#39'5 - Green Folder Complete'#39#13#10#9#9'WHEN JD.Fin' +
      'al_Field_Measure IS NOT NULL AND JD.pd_POApproval IS NOT NULL TH' +
      'EN '#39'4 - Order Processing'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL' +
      ' AND JD.pd_POApproval IS NOT NULL THEN '#39'3 - Selections Complete'#39 +
      #13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Rel' +
      'eased'#39#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - U' +
      'nreleased'#39#13#10#9'ELSE '#39'No Stage'#39' END AS FinalizedStage'#13#10#9',M.Missing'#13 +
      #10#9',JD.pd_ConstructionReleaseDate AS ReleaseDate'#13#10#9',JD.pd_BuyerNo' +
      'tification AS BuyerNotificationDate'#13#10#9',PD.SelectionsComplete  AS' +
      ' SelectionCompleteDate'#13#10#9',JD.Green_Folder_Completed AS GreenFold' +
      'erCompleteDate'#13#10#9',JD.pd_SelectionsNeeded AS CustomerCutOffDate'#13#10 +
      #9',JD.pd_CustomerMeeting AS ScheduleMeetingDate'#13#10#9',JD.pd_Construc' +
      'tionCutOffDate AS ConstructionCutOffDate'#13#10'FROM @TABLE M'#13#10#9'INNER ' +
      'JOIN PCJobData JD ON JD.ID = M.JobID'#13#10#9'INNER JOIN PCProductionDa' +
      'ta PD ON PD.JobID = M.JobID'#13#10#9'INNER JOIN ProductProjects P ON P.' +
      'ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = P.Bui' +
      'lderID'#13#10'WHERE M.Missing IS NOT NULL'#13#10' '
    Parameters = <>
    Left = 192
    Top = 360
  end
  object dsSelections: TDataSource
    DataSet = qrySelections
    Left = 248
    Top = 360
  end
  object qryAll: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      #13#10'DECLARE @TABLE TABLE (JobID INT, Missing VARCHAR(50), Extra VA' +
      'RCHAR(150))'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT JobID, Missing, Descri' +
      'p'#13#10'FROM'#13#10'('#13#10'SELECT PD.JobID'#13#10#9',CAST(CASE '#13#10#9#9'WHEN (PD.Selections' +
      'Complete IS NOT NULL OR JD.Green_Folder_Completed IS NOT NULL) A' +
      'ND JD.pd_POApproval IS NULL THEN '#39'PO Posted Complete'#39' END AS VAR' +
      'CHAR(50)) AS M0'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionRele' +
      'aseDate IS NOT NULL OR '#13#10#9#9#9'   JD.pd_BuyerNotification IS NOT NU' +
      'LL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Gr' +
      'een_Folder_Completed IS NOT NULL) AND ISNULL(pd_MeetingRequiredB' +
      'ox,0) = 1 AND JD.pd_pctDES IS NULL THEN '#39'PCT Designer'#39' END AS VA' +
      'RCHAR(50)) AS M1'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_BuyerNotificati' +
      'on IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR ' +
      #13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND ISNULL(pd_Meet' +
      'ingRequiredBox,0) = 1 AND JD.pd_SelectionsNeeded IS NULL THEN '#39'C' +
      'ustomer Cut_off Missing'#39' END AS VARCHAR(50)) AS M2'#13#10#9',CAST(CASE ' +
      #13#10#9'    WHEN CAST(JD.pd_ConstructionCutOffDate AS DATE) < CAST(GE' +
      'TDATE() AS DATE) AND PD.SelectionsReceived IS NULL THEN '#39'Builder' +
      ' Cut_off Date'#39' END AS VARCHAR(50)) AS M3'#13#10#13#10#9',CAST(CASE WHEN ((S' +
      'ELECT COUNT(CalendarDays) - 1 '#13#10#9#9#9#9'FROM Calendar'#13#10#9#9#9#9'WHERE Off' +
      'iceWorkdays = '#39'WorkDay'#39' '#13#10#9#9#9#9#9'AND CalendarDays BETWEEN CAST(pd_' +
      'BuyerNotification AS DATE) AND CAST(GETDATE() AS DATE)) >= 3) AN' +
      'D '#13#10#9'  (pd_CustomerMeeting IS NULL) THEN '#39'Scheduled Meeting Date' +
      #39' END AS VARCHAR(50)) AS M4'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_Cons' +
      'tructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplet' +
      'e IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) A' +
      'ND JD.Site_Ready_Date IS NULL THEN '#39'Site Ready Date'#39' END AS VARC' +
      'HAR(50)) AS M5'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionRelea' +
      'seDate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL' +
      ' OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND PD.PCOID I' +
      'S NULL THEN '#39'PCO #'#39' END AS VARCHAR(50)) AS M6'#13#10#9',CAST(CASE '#13#10#9'  ' +
      '  WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD' +
      '.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Comple' +
      'ted IS NOT NULL) AND PD.PlanID IS NULL THEN '#39'Plan'#39' END AS VARCHA' +
      'R(50)) AS M7'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionRelease' +
      'Date IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL O' +
      'R '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(P' +
      'D.ArchitecturalLayout,'#39#39')) = 0 THEN '#39'Arc. Layout'#39' END AS VARCHAR' +
      '(50)) AS M8'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseD' +
      'ate IS NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR' +
      ' '#13#10#9#9#9#9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(CA' +
      'SE WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGarageL' +
      'ocation  WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGar' +
      'ageLocation END,'#39#39')) = 0 THEN '#39'Garage Loc.'#39' END AS VARCHAR(50)) ' +
      'AS M9'#13#10#9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS' +
      ' NOT NULL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9 +
      #9' JD.Green_Folder_Completed IS NOT NULL) AND LEN(ISNULL(CTL.Stre' +
      'et_Name,'#39#39')) = 0 THEN '#39'Street Name'#39' END AS VARCHAR(50)) AS M10'#13#10 +
      #9',CAST(CASE '#13#10#9'    WHEN (JD.pd_ConstructionReleaseDate IS NOT NU' +
      'LL OR '#13#10#9#9#9'    PD.SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Gr' +
      'een_Folder_Completed IS NOT NULL) AND LEN(ISNULL(JD.Lot_Num,'#39#39'))' +
      ' = 0 THEN '#39'Lot #'#39' END AS VARCHAR(50)) AS M11'#13#10#9',CAST(CASE '#13#10#9'   ' +
      ' WHEN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.' +
      'SelectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Complet' +
      'ed IS NOT NULL) AND LEN(ISNULL(JD.pd_pctPM,'#39#39')) = 0 THEN '#39'Order ' +
      'Processing PM'#39' END AS VARCHAR(50)) AS M12'#13#10#9',CAST(CASE '#13#10#9'    WH' +
      'EN (JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.Sel' +
      'ectionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed ' +
      'IS NOT NULL) AND LEN(ISNULL(JD.pd_BuildSequence,'#39#39')) = 0 THEN '#39'B' +
      'uild Seq #'#39' END AS VARCHAR(50)) AS M13'#13#10#9',CAST(CASE '#13#10#9'    WHEN ' +
      '(JD.pd_ConstructionReleaseDate IS NOT NULL OR '#13#10#9#9#9'    PD.Select' +
      'ionsComplete IS NOT NULL OR '#13#10#9#9#9#9' JD.Green_Folder_Completed IS ' +
      'NOT NULL) AND LEN(ISNULL(JD.pd_Release,'#39#39')) = 0 THEN '#39'Release'#39' E' +
      'ND AS VARCHAR(50)) AS M14'#13#10#9',CAST(CASE WHEN (JD.Green_Folder_Com' +
      'pleted IS NOT NULL) AND JD.Contract_Complete IS NULL THEN '#39'Contr' +
      'act Complete Date'#39' END AS VARCHAR(50)) AS M15'#13#10#13#10#9',CAST(CASE '#13#10#9 +
      '    WHEN DATEDIFF(dd,JD.Final_Field_Measure, GETDATE()) > 1 AND ' +
      '(PD.NoSiteIssuesDate IS NULL AND JD.Site_Issues_Sent IS NULL) TH' +
      'EN '#39'Site Concerns'#39' END AS VARCHAR(50)) AS M16'#13#10#13#10#9',CAST(CASE '#13#10#9 +
      '    WHEN ISNULL(JD.pd_POAmount,0) <> ISNULL(JD.Finalized_Sales_A' +
      'mount,0) '#13#10#9#9#9'AND (JD.Approved_Sales IS NOT NULL)'#13#10#9#9#9'AND (CTL.b' +
      'idresultdate IS NULL)'#13#10#9#9#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9#9#9 +
      'AND NOT(JD.Shipped IS NOT NULL AND P.CompleteDate IS NOT NULL) '#13 +
      #10#9'THEN '#39'Finalized Amount does not match PO Amount'#39' END AS VARCHA' +
      'R(50)) AS M17'#13#10#13#10'FROM PCProductionData PD '#13#10#9'INNER JOIN customte' +
      'amlog CTL ON CTL.jobnum = PD.JobID'#13#10#9'INNER JOIN PCJobData JD ON ' +
      'JD.ID = PD.JobID --AND JD.Part IN ('#39#39','#39'A'#39')'#13#10#9'LEFT OUTER JOIN Pro' +
      'jectPlans PP ON PP.ID = PD.PlanID'#13#10#9'LEFT OUTER JOIN ProductProje' +
      'cts P ON P.ID = JD.ProjectID'#13#10'WHERE --JD.pd_POApproval IS NOT NU' +
      'LL AND '#13#10#9'JD.Green_Folder_Completed IS NULL AND '#13#10#9'CTL.BidResult' +
      'Date IS NULL AND '#13#10#9'CTL.Lost_Sales_Date IS NULL'#13#10#9') M'#13#10'UNPIVOT'#13#10 +
      '('#13#10'Missing FOR Descrip IN (M0,M1,M2,M3,M4,M5,M6,M7,M8,M9,M10,M11' +
      ',M12,M13,M14,M15,M16, M17)'#13#10') AS UnpivotedTable;'#13#10#13#10'SELECT '#13#10#9'M.' +
      'JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Builder'#13#10#9',P.ProjectN' +
      'ame'#13#10#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',JD.pd_pctDES AS PCTDe' +
      'signer'#13#10#9',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND' +
      ' PD.LateChangeCompleteDate IS NULL THEN '#39'0 - Changes Needed'#39#13#10#9#9 +
      'WHEN JD.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHEN JD.Finali' +
      'zed_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39#13#10#9#9'WHEN JD.Green_' +
      'Folder_Completed IS NOT NULL THEN '#39'5 - Green Folder Complete'#39#13#10#9 +
      #9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_POApproval IS' +
      ' NOT NULL THEN '#39'4 - Order Processing'#39#13#10#9#9'WHEN JD.Final_Field_Mea' +
      'sure IS NULL AND JD.pd_POApproval IS NOT NULL THEN '#39'3 - Selectio' +
      'ns Complete'#39#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL T' +
      'HEN '#39'2 - Released'#39#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL' +
      ' THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Stage'#39' END AS FinalizedStage'#13#10 +
      #9',M.Missing'#13#10#9',JD.Approved_Sales'#13#10#9',JD.pd_ConstructionReleaseDat' +
      'e AS ReleaseDate'#13#10#9',JD.pd_BuyerNotification AS BuyerNotification' +
      'Date'#13#10#9',PD.SelectionsComplete  AS SelectionCompleteDate'#13#10#9',JD.Gr' +
      'een_Folder_Completed AS GreenFolderCompleteDate'#13#10#9',JD.pd_Selecti' +
      'onsNeeded AS CustomerCutOffDate'#13#10#9',JD.pd_MeetingRequiredBox AS S' +
      'electionsMeetingNeeded'#13#10#9',JD.pd_ConstructionCutOffDate AS Constr' +
      'uctionCutOffDate'#13#10#9',CASE '#13#10#9#9'WHEN M.Missing = '#39'PO Posted Complet' +
      'e'#39' THEN '#39'Lot Status'#39#13#10#9#9'WHEN M.Missing = '#39'Site Ready Date'#39' THEN ' +
      #39'Delivery Status'#39#13#10#9#9'WHEN M.Missing = '#39'PCT Designer'#39' THEN '#39'Selec' +
      'tions Process'#39#13#10#9#9'WHEN M.Missing = '#39'Customer Cut_off Missing'#39' TH' +
      'EN '#39'Selections Process'#39#13#10#9#9'WHEN M.Missing = '#39'Scheduled Meeting D' +
      'ate'#39' THEN '#39'Selections Process'#39#13#10#9#9'WHEN M.Missing = '#39'Builder Cut_' +
      'off Date'#39' THEN '#39'Selections Process'#39#13#10#9#9'WHEN M.Missing = '#39'PCO #'#39' ' +
      'THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Missing = '#39'Plan'#39' THEN '#39'Finali' +
      'ze Priority'#39#13#10#9#9'WHEN M.Missing = '#39'Arc. Layout'#39' THEN '#39'Finalize Pr' +
      'iority'#39#13#10#9#9'WHEN M.Missing = '#39'Garage Loc.'#39' THEN '#39'Finalize Priorit' +
      'y'#39#13#10#9#9'WHEN M.Missing = '#39'Street Name'#39' THEN '#39'Finalize Priority'#39#13#10#9 +
      #9'WHEN M.Missing = '#39'Lot #'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Mis' +
      'sing = '#39'Order Processing PM'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.' +
      'Missing = '#39'Build Seq #'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Missi' +
      'ng = '#39'Release'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Missing = '#39'Fin' +
      'al Field Measure'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Missing = '#39 +
      'Contract Complete Date'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Missi' +
      'ng = '#39'Site Concerns'#39' THEN '#39'Finalize Priority'#39#13#10#9#9'WHEN M.Missing ' +
      '= '#39'Finalized Amount does not match PO Amount'#39' THEN '#39'Lot Status'#39#13 +
      #10#9'END AS AuditType'#13#10'FROM @TABLE M'#13#10#9'INNER JOIN PCJobData JD ON J' +
      'D.ID = M.JobID'#13#10#9'INNER JOIN PCProductionData PD ON PD.JobID = M.' +
      'JobID'#13#10#9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'#13#10#9'LE' +
      'FT OUTER JOIN Contractor C ON C.ID = P.BuilderID'#13#10'WHERE M.Missin' +
      'g IS NOT NULL'#13#10#13#10#9' AND CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS' +
      ' NOT NULL AND PD.LateChangeCompleteDate IS NULL THEN '#39'0 - Change' +
      's Needed'#39#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39#13#10#9#9'W' +
      'HEN JD.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39#13#10#9#9'W' +
      'HEN JD.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Folder' +
      ' Complete'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_' +
      'POApproval IS NOT NULL THEN '#39'4 - Order Processing'#39#13#10#9#9'WHEN JD.Fi' +
      'nal_Field_Measure IS NULL AND JD.pd_POApproval IS NOT NULL THEN ' +
      #39'3 - Selections Complete'#39#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate ' +
      'IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9'WHEN JD.pd_ConstructionReleas' +
      'eDate IS NULL THEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Stage'#39' END NOT IN' +
      ' ('#39'1 - Unreleased'#39','#39'2 - Released'#39')'#13#10#9#13#10'UNION ALL'#13#10'SELECT '#13#10#9'M.Jo' +
      'bID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Builder'#13#10#9',P.ProjectNam' +
      'e'#13#10#9',JD.pd_pctPM AS OrderProcessingPM'#13#10#9',JD.pd_pctDES AS PCTDesi' +
      'gner'#13#10#9',CASE '#13#10#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND P' +
      'D.LateChangeCompleteDate IS NULL THEN '#39'0 - Changes Needed'#39#13#10#9#9'WH' +
      'EN JD.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHEN JD.Finalize' +
      'd_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39#13#10#9#9'WHEN JD.Green_Fo' +
      'lder_Completed IS NOT NULL THEN '#39'5 - Green Folder Complete'#39#13#10#9#9'W' +
      'HEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_POApproval IS N' +
      'OT NULL THEN '#39'4 - Order Processing'#39#13#10#9#9'WHEN JD.Final_Field_Measu' +
      're IS NULL AND JD.pd_POApproval IS NOT NULL THEN '#39'3 - Selections' +
      ' Complete'#39#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THE' +
      'N '#39'2 - Released'#39#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL T' +
      'HEN '#39'1 - Unreleased'#39#13#10#9'ELSE '#39'No Stage'#39' END AS FinalizedStage'#13#10#9',' +
      'M.Missing'#13#10#9',JD.Approved_Sales'#13#10#9',JD.pd_ConstructionReleaseDate ' +
      'AS ReleaseDate'#13#10#9',JD.pd_BuyerNotification AS BuyerNotificationDa' +
      'te'#13#10#9',PD.SelectionsComplete  AS SelectionCompleteDate'#13#10#9',JD.Gree' +
      'n_Folder_Completed AS GreenFolderCompleteDate'#13#10#9',JD.pd_Selection' +
      'sNeeded AS CustomerCutOffDate'#13#10#9',JD.pd_MeetingRequiredBox AS Sel' +
      'ectionsMeetingNeeded'#13#10#9',JD.pd_ConstructionCutOffDate AS Construc' +
      'tionCutOffDate'#13#10#9',CASE '#13#10#9#9'WHEN M.Missing = '#39'Site Ready Date'#39' TH' +
      'EN '#39'Finalize Priority'#39#13#10#9'END AS AuditType'#13#10'FROM @TABLE M'#13#10#9'INNER' +
      ' JOIN PCJobData JD ON JD.ID = M.JobID'#13#10#9'INNER JOIN PCProductionD' +
      'ata PD ON PD.JobID = M.JobID'#13#10#9'INNER JOIN ProductProjects P ON P' +
      '.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = P.Bu' +
      'ilderID'#13#10'WHERE M.Missing = '#39'Site Ready Date'#39#13#10#9' AND CASE '#13#10#9#9'WHE' +
      'N PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeComplete' +
      'Date IS NULL THEN '#39'0 - Changes Needed'#39#13#10#9#9'WHEN JD.Shipped IS NOT' +
      ' NULL THEN '#39'7 - Shipped'#39#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL ' +
      'THEN '#39'6 - Manufacturing'#39#13#10#9#9'WHEN JD.Green_Folder_Completed IS NO' +
      'T NULL THEN '#39'5 - Green Folder Complete'#39#13#10#9#9'WHEN JD.Final_Field_M' +
      'easure IS NOT NULL AND JD.pd_POApproval IS NOT NULL THEN '#39'4 - Or' +
      'der Processing'#39#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd' +
      '_POApproval IS NOT NULL THEN '#39'3 - Selections Complete'#39#13#10#9#9'WHEN J' +
      'D.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Released'#39#13#10#9#9 +
      'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39 +
      #13#10#9'ELSE '#39'No Stage'#39' END NOT IN ('#39'1 - Unreleased'#39','#39'2 - Released'#39')'#13 +
      #10
    Parameters = <>
    Left = 192
    Top = 424
  end
  object dsAll: TDataSource
    DataSet = qryAll
    Left = 248
    Top = 424
  end
end
