inherited frmMasterWorkOrderGrid: TfrmMasterWorkOrderGrid
  Left = 2104
  Top = 53
  Caption = 'Master WO Grid'
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  object grdMasterWorkOrderGrid: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 298
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdMasterWorkOrderGridActiveTabChanged
    ExplicitWidth = 1423
    ExplicitHeight = 764
    object tvProcessView: TcxGridDBTableView
      OnDblClick = tvProcessViewDblClick
      OnEditing = tvProcessViewEditing
      DataController.DataSource = dsProcessView
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'KeyField'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProcessViewJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProcessViewNumberOfPOs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProcessViewJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProcessViewNumberOfPOs
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMasterWorkOrderGrid.styOddRow
      OnCustomDrawColumnHeader = tvProcessViewCustomDrawColumnHeader
      object tvProcessViewStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProcessViewJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProcessViewJobNum: TcxGridDBColumn
        Caption = 'Job#'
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
      object tvProcessViewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvProcessViewWOID: TcxGridDBColumn
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProcessViewWONum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProcessViewProductlineID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProcessViewProductline: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'Productline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOsProductlineStylesGetContentStyle
        Width = 98
      end
      object tvProcessViewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProcessViewJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'JobName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProcessViewJobLocation: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'JobLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProcessViewCabinetSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabinetSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProcessViewDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvProcessViewWOTypeClass: TcxGridDBColumn
        Caption = 'WO Type/Class'
        DataBinding.FieldName = 'WOTypeClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProcessViewRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProcessViewLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProcessViewLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProcessViewTargetShopDate: TcxGridDBColumn
        Caption = 'Target Shop Date'
        DataBinding.FieldName = 'TargetShopDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProcessViewReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProcessViewBinNum: TcxGridDBColumn
        Caption = 'Bin#'
        DataBinding.FieldName = 'BinNum'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProcessViewAppointmentDate: TcxGridDBColumn
        Caption = 'Appointment Date'
        DataBinding.FieldName = 'AppointmentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvProcessViewAppointmentTime: TcxGridDBColumn
        Caption = 'Appointment Time'
        DataBinding.FieldName = 'AppointmentTime'
        PropertiesClassName = 'TcxTimeEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvProcessViewStopNum: TcxGridDBColumn
        Caption = 'Stop#'
        DataBinding.FieldName = 'StopNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProcessViewTechnician: TcxGridDBColumn
        DataBinding.FieldName = 'Technician'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProcessViewQuantityParts: TcxGridDBColumn
        Caption = 'Quantity/Parts'
        DataBinding.FieldName = 'QuantityParts'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvProcessViewNumberOfPOs: TcxGridDBColumn
        Caption = '# of PO'#39's'
        DataBinding.FieldName = 'NumberOfPOs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProcessViewJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvProcessViewGreenFolderPDF: TcxGridDBColumn
        Caption = 'Green Folder PDF'
        DataBinding.FieldName = 'GreenFolderPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvProcessViewCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProcessViewCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProcessViewKeyField: TcxGridDBColumn
        DataBinding.FieldName = 'KeyField'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvProcessViewProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object tvJobView: TcxGridDBTableView
      OnDblClick = tvJobViewDblClick
      OnEditing = tvJobViewEditing
      DataController.DataSource = dsJobView
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobViewJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobViewJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMasterWorkOrderGrid.styOddRow
      OnCustomDrawColumnHeader = tvProcessViewCustomDrawColumnHeader
      object tvJobViewJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvJobViewJobNum: TcxGridDBColumn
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
      object tvJobViewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvJobViewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvJobViewJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'JobName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvJobViewJobLocation: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'JobLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvJobViewCabinetSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabinetSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvJobViewCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Cabinet Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 68
      end
      object tvJobViewOpenWOCount: TcxGridDBColumn
        Caption = '# of Open WOs'
        DataBinding.FieldName = 'OpenWOCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvJobViewJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object tvSchedule: TcxGridDBTableView
      OnDblClick = tvScheduleDblClick
      OnEditing = tvScheduleEditing
      DataController.DataSource = dsSchedule
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'KeyField'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvScheduleJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvScheduleNumberOfPOs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvScheduleJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvScheduleNumberOfPOs
        end>
      DataController.OnCompare = tvScheduleDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMasterWorkOrderGrid.styOddRow
      OnCustomDrawColumnHeader = tvProcessViewCustomDrawColumnHeader
      object tvScheduleStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvScheduleJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleJobNum: TcxGridDBColumn
        Caption = 'Job#'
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
      object tvSchedulePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvScheduleWOID: TcxGridDBColumn
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleWONum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleProductlineID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleProductline: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'Productline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOsProductlineStylesGetContentStyle
        Width = 98
      end
      object tvScheduleContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvScheduleJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'JobName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvScheduleJobLocation: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'JobLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvScheduleCabinetSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabinetSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvScheduleWOTypeClass: TcxGridDBColumn
        Caption = 'WO Type/Class'
        DataBinding.FieldName = 'WOTypeClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvScheduleRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvScheduleLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvScheduleLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvScheduleTargetShopDate: TcxGridDBColumn
        Caption = 'Target Shop Date'
        DataBinding.FieldName = 'TargetShopDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvScheduleReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvScheduleBinNum: TcxGridDBColumn
        Caption = 'Bin#'
        DataBinding.FieldName = 'BinNum'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvScheduleAppointmentDate: TcxGridDBColumn
        Caption = 'Appointment Date'
        DataBinding.FieldName = 'AppointmentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 85
      end
      object tvScheduleAppointmentTime: TcxGridDBColumn
        Caption = 'Appointment Time'
        DataBinding.FieldName = 'AppointmentTime'
        PropertiesClassName = 'TcxTimeEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvScheduleStopNum: TcxGridDBColumn
        Caption = 'Stop#'
        DataBinding.FieldName = 'StopNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvScheduleTechnician: TcxGridDBColumn
        DataBinding.FieldName = 'Technician'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvScheduleQuantityParts: TcxGridDBColumn
        Caption = 'Quantity/Parts'
        DataBinding.FieldName = 'QuantityParts'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvScheduleNumberOfPOs: TcxGridDBColumn
        Caption = '# of PO'#39's'
        DataBinding.FieldName = 'NumberOfPOs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvScheduleJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvScheduleGreenFolderPDF: TcxGridDBColumn
        Caption = 'Green Folder PDF'
        DataBinding.FieldName = 'GreenFolderPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvScheduleCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvScheduleCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvScheduleKeyField: TcxGridDBColumn
        DataBinding.FieldName = 'KeyField'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvScheduleProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object lvProcessView: TcxGridLevel
      Caption = 'Process View'
      GridView = tvProcessView
    end
    object lvJobView: TcxGridLevel
      Caption = 'Job View'
      GridView = tvJobView
    end
    object lvSchedule: TcxGridLevel
      Caption = 'Schedule'
      GridView = tvSchedule
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1423
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMasterWorkOrderGrid.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMasterWorkOrderGrid
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMasterWorkOrderGrid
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
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMasterWorkOrderGrid
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMasterWorkOrderGrid
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExportClick
      end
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
    Left = 72
    Top = 208
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdMasterWorkOrderGrid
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
        'Work Orders')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45364.633045625000000000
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
  object qryProcessView: TFDQuery
    Connection = dmMasterWorkOrderGrid.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'WO.JobID'
      #9',WO.JobNum'
      #9',WO.Part'
      #9',WO.WOID'
      #9',WO.WONum'
      #9',WO.KeyField'
      #9',WO.ProductlineID'
      #9',Wo.Productline'
      #9',WO.Contractor'
      #9',WO.JobName'
      #9',WO.JobLocation'
      #9',WO.CabinetSalesRep'
      #9',WO.Description'
      #9',WO.WOTypeClass'
      #9',WO.Region'
      #9',WO.TargetShopDate'
      #9',WO.ReceivedDate'
      #9',WO.BinNum'
      #9',WO.AppointmentDate'
      #9',WO.AppointmentTime'
      #9',WO.StopNum'
      #9',WO.Technician'
      #9',WO.QuantityParts'
      #9',WO.NumberOfPOs'
      #9',WO.JobFolderLink'
      #9',WO.GreenFolderPDF'
      #9',WO.CompleteDate'
      #9',WO.CancelledDate'
      #9',WO.ProductID'
      #9',CASE '
      
        #9#9'WHEN WO.Stage IN ('#39'1 - Customer Requests'#39','#39'1 - Requested'#39') THE' +
        'N '#39'1 - Requested'#39
      
        #9#9'WHEN WO.Stage IN ('#39'2 - Processed'#39','#39'2 - Processing'#39') THEN '#39'2 - ' +
        'Processed'#39
      
        #9#9'WHEN WO.Stage IN ('#39'3 - Manufacturing'#39','#39'3 - Ready To Schedule'#39')' +
        ' THEN '#39'3 - Material Complete'#39
      
        #9#9'WHEN WO.Stage IN ('#39'4 - Scheduling'#39','#39'4 - Started'#39') THEN '#39'4 - In' +
        'stall Start'#39
      
        #9#9'WHEN WO.Stage IN ('#39'5 - Complete'#39','#39'5 - Scoring'#39') THEN '#39'5 - Comp' +
        'lete'#39
      #9#9'ELSE WO.Stage '
      #9' END AS Stage'
      #9',WO.LoginBy'
      #9',WO.LoginDate'
      'FROM '
      #9'(SELECT '
      #9#9'JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.WONum'
      #9#9','#39'CWO'#39'+CAST(WO.WONum AS VARCHAR(10)) AS KeyField'
      #9#9',1 AS ProductlineID'
      #9#9','#39'Cabinets'#39' AS Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.woCOmments AS Description'
      #9#9',WO.woclass AS WOTypeClass'
      #9#9',WO.woRegion AS Region'
      #9#9',WO.woTargetedShopComplete AS TargetShopDate'
      #9#9',WO.woReceived AS ReceivedDate'
      #9#9',WO.wobinnum AS BinNum'
      #9#9',WO.woapptdate AS AppointmentDate'
      
        #9#9',CASE WHEN WO.woApptTime = '#39'0'#39' THEN NULL ELSE woApptTime END A' +
        'S AppointmentTime'
      #9#9',WO. Stop_Num AS StopNum'
      #9#9',WO.woby AS Technician'
      #9#9',WO.woDescription AS QuantityParts'
      #9#9',0 AS NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',CTL.GreenFolderLink AS GreenFolderPDF'
      #9#9',WO.woappt_completedate AS CompleteDate'
      #9#9',WO.woCancel AS CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',JD.ID AS ProductID'
      #9#9',WO.wologgedin AS LoginDate'
      #9#9',WO.woCreatedBy AS LoginBy'
      #9'FROM dbo.workorder WO'
      #9#9'LEFT OUTER JOIN dbo.PCJobData JD ON JD.ID = WO.woJobID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9#9'LEFT OUTER JOIN dbo.customteamlog CTL ON CTL.jobnum = WO.woJob' +
        'ID'
      
        #9'WHERE WO.Stage NOT IN ('#39'6 - Completed'#39', '#39'7 - Cancelled'#39','#39'8 - Jo' +
        'b Service Waiting to Ship'#39') '
      '            AND NOT(WO.woclass = '#39'DP'#39' '
      #9#9#9'AND (JD.Sales_Initial = '#39'PD'#39' AND WO.woclass IS NOT NULL)) '
      #9'UNION ALL'
      ''
      #9'SELECT '
      #9#9'JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.ID AS WONum'
      #9#9','#39'PWO'#39'+CAST(WO.ID AS VARCHAR(10)) AS KeyField'
      #9#9',WO.ProductLineID'
      #9#9',PL.Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.Description'
      #9#9',PAT.Description AS WOTypeClass'
      #9#9',NULL AS Region'
      #9#9',NULL AS TargetShopDate'
      #9#9',JSD.MaterialReceivedDate AS ReceivedDate'
      #9#9',NULL AS BinNum'
      #9#9',WO.AppointmentDate AS AppointmentDate'
      
        #9#9',CASE WHEN CAST(WO.AppointmentDate as TIME) = '#39'00:00:00.000000' +
        '0'#39' THEN NULL ELSE WO.AppointmentDate END AS AppointmentTime'
      #9#9',WO.StopNUmber AS StopNum'
      #9#9',WO.Technician'
      #9#9',NULL AS QuantityParts'
      #9#9',WPO.WOPOCount AS  NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',NULL AS GreenFolderPDF'
      #9#9',WO.CompleteDate'
      #9#9',WO.CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',P.ProductID'
      #9#9',WO.LoginDate'
      #9#9',WO.LoginBy'
      #9'FROM ProductWorkOrders WO'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID, J' +
        'ob_Location, Sales_Initial, JobFolderLInk FROM PCJobData) JD ON ' +
        'JD.ID = WO.JobID'
      #9#9'LEFT OUTER JOIN ProductWOType PAT ON PAT.ID = WO.TypeID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = WO.ProductLineID'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.ApplianceStage AS Stage'
      #9#9#9#9',S.ApplianceStageDate AS StageDate'
      #9#9#9#9',2 AS ProductLineID'
      #9#9#9'FROM Appliance_Jobs J'
      #9#9#9#9'INNER JOIN vApplianceStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CounterTopStage AS Stage'
      #9#9#9#9',S.CounterTopStageDate AS StageDate'
      #9#9#9#9',3 AS ProductLineID'
      #9#9#9'FROM CounterTop_Jobs J'
      #9#9#9#9'INNER JOIN vCounterTopStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.TileStage AS Stage'
      #9#9#9#9',S.TileStageDate AS StageDate'
      #9#9#9#9',5 AS ProductLineID'
      #9#9#9'FROM Tile_Jobs J'
      #9#9#9#9'INNER JOIN vTileStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WoodStage AS Stage'
      #9#9#9#9',S.WoodStageDate AS StageDate'
      #9#9#9#9',6 AS ProductLineID'
      #9#9#9'FROM Wood_Jobs J'
      #9#9#9#9'INNER JOIN vWoodStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CarpetStage AS Stage'
      #9#9#9#9',S.CarpetStageDate AS StageDate'
      #9#9#9#9',7 AS ProductLineID'
      #9#9#9'FROM Carpet_Jobs J'
      #9#9#9#9'INNER JOIN vCarpetStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WindowStage AS Stage'
      #9#9#9#9',S.WindowStageDate AS StageDate'
      #9#9#9#9',8 AS ProductLineID'
      #9#9#9'FROM Window_Jobs J'
      
        #9#9#9#9'INNER JOIN vWindowStage S ON S.ID = J.ID) P ON P.JobID = WO.' +
        'JobID AND P.ProductID = WO.ProductID AND P.ProductLineID =  WO.P' +
        'roductLineID'
      
        #9#9'LEFT OUTER JOIN dbo.vJobScheduleDates AS JSD ON JSD.JobID = P.' +
        'JobID AND JSD.ProductLineID = P.ProductLineID'
      
        #9#9'LEFT OUTER JOIN (SELECT WOID, COUNT(*) WOPOCount FROM _MTO_Pur' +
        'chaseOrders GROUP BY WOID) WPO ON WPO.WOID = WO.ID'
      ') WO')
    Left = 216
    Top = 320
  end
  object dsProcessView: TDataSource
    DataSet = qryProcessView
    Left = 216
    Top = 376
  end
  object qryJobView: TFDQuery
    Connection = dmMasterWorkOrderGrid.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT '
      #9'WO.JobID'
      #9',WO.JobNum'
      #9',WO.Part'
      #9',WO.Contractor'
      #9',WO.JobName'
      #9',WO.JobLocation'
      #9',WO.CabinetSalesRep'
      #9',WO.JobFolderLink'
      #9',WO.Committed_Delivery_Date'
      
        #9',ISNULL((SELECT COUNT(ID) FROM WorkOrder WHERE woJobID = WO.Job' +
        'ID AND woappt_completedate IS NULL AND woCancel IS NULL),0) +'
      
        #9'  ISNULL((SELECT COUNT(ID) FROM ProductWorkOrders WHERE JobID =' +
        ' WO.JobID AND CompleteDate IS NULL AND CancelledDate IS NULL),0)' +
        ' AS OpenWOCount'
      'FROM '
      #9'(SELECT '
      #9#9'JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.WONum'
      #9#9','#39'CWO'#39'+CAST(WO.WONum AS VARCHAR(10)) AS KeyField'
      #9#9',1 AS ProductlineID'
      #9#9','#39'Cabinets'#39' AS Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.woCOmments AS Description'
      #9#9',WO.woclass AS WOTypeClass'
      #9#9',WO.woRegion AS Region'
      #9#9',WO.woTargetedShopComplete AS TargetShopDate'
      #9#9',WO.woReceived AS ReceivedDate'
      #9#9',WO.wobinnum AS BinNum'
      #9#9',WO.woapptdate AS AppointmentDate'
      
        #9#9',CASE WHEN WO.woApptTime = '#39'0'#39' THEN NULL ELSE woApptTime END A' +
        'S AppointmentTime'
      #9#9',WO. Stop_Num AS StopNum'
      #9#9',WO.woby AS Technician'
      #9#9',WO.woDescription AS QuantityParts'
      #9#9',0 AS NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',CTL.GreenFolderLink AS GreenFolderPDF'
      #9#9',WO.woappt_completedate AS CompleteDate'
      #9#9',WO.woCancel AS CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',JD.ID AS ProductID'
      #9#9',JD.Committed_Delivery_Date '
      #9'FROM dbo.workorder WO'
      #9#9'LEFT OUTER JOIN dbo.PCJobData JD ON JD.ID = WO.woJobID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9#9'LEFT OUTER JOIN dbo.customteamlog CTL ON CTL.jobnum = WO.woJob' +
        'ID'
      
        #9'WHERE WO.Stage NOT IN ('#39'6 - Completed'#39', '#39'7 - Cancelled'#39','#39'8 - Jo' +
        'b Service Waiting to Ship'#39') '
      '            AND NOT(WO.woclass = '#39'DP'#39
      
        '            AND (JD.Sales_Initial = '#39'PD'#39' AND WO.woclass IS NOT N' +
        'ULL)) '
      #9'UNION ALL'
      ''
      #9'SELECT '
      #9#9'JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.ID AS WONum'
      #9#9','#39'PWO'#39'+CAST(WO.ID AS VARCHAR(10)) AS KeyField'
      #9#9',WO.ProductLineID'
      #9#9',PL.Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.Description'
      #9#9',PAT.Description AS WOTypeClass'
      #9#9',NULL AS Region'
      #9#9',NULL AS TargetShopDate'
      #9#9',JSD.MaterialReceivedDate AS ReceivedDate'
      #9#9',NULL AS BinNum'
      #9#9',WO.AppointmentDate AS AppointmentDate'
      
        #9#9',CASE WHEN CAST(WO.AppointmentDate as TIME) = '#39'00:00:00.000000' +
        '0'#39' THEN NULL ELSE WO.AppointmentDate END AS AppointmentTime'
      #9#9',WO.StopNUmber AS StopNum'
      #9#9',WO.Technician'
      #9#9',NULL AS QuantityParts'
      #9#9',WPO.WOPOCount AS  NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',NULL AS GreenFolderPDF'
      #9#9',WO.CompleteDate'
      #9#9',WO.CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',P.ProductID'
      #9#9',JD.Committed_Delivery_Date '
      #9'FROM ProductWorkOrders WO'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID, J' +
        'ob_Location, Sales_Initial, JobFolderLInk, Committed_Delivery_Da' +
        'te FROM PCJobData) JD ON JD.ID = WO.JobID'
      #9#9'LEFT OUTER JOIN ProductWOType PAT ON PAT.ID = WO.TypeID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = WO.ProductLineID'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.ApplianceStage AS Stage'
      #9#9#9#9',S.ApplianceStageDate AS StageDate'
      #9#9#9#9',2 AS ProductLineID'
      #9#9#9'FROM Appliance_Jobs J'
      #9#9#9#9'INNER JOIN vApplianceStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CounterTopStage AS Stage'
      #9#9#9#9',S.CounterTopStageDate AS StageDate'
      #9#9#9#9',3 AS ProductLineID'
      #9#9#9'FROM CounterTop_Jobs J'
      #9#9#9#9'INNER JOIN vCounterTopStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.TileStage AS Stage'
      #9#9#9#9',S.TileStageDate AS StageDate'
      #9#9#9#9',5 AS ProductLineID'
      #9#9#9'FROM Tile_Jobs J'
      #9#9#9#9'INNER JOIN vTileStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WoodStage AS Stage'
      #9#9#9#9',S.WoodStageDate AS StageDate'
      #9#9#9#9',6 AS ProductLineID'
      #9#9#9'FROM Wood_Jobs J'
      #9#9#9#9'INNER JOIN vWoodStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CarpetStage AS Stage'
      #9#9#9#9',S.CarpetStageDate AS StageDate'
      #9#9#9#9',7 AS ProductLineID'
      #9#9#9'FROM Carpet_Jobs J'
      #9#9#9#9'INNER JOIN vCarpetStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WindowStage AS Stage'
      #9#9#9#9',S.WindowStageDate AS StageDate'
      #9#9#9#9',8 AS ProductLineID'
      #9#9#9'FROM Window_Jobs J'
      
        #9#9#9#9'INNER JOIN vWindowStage S ON S.ID = J.ID) P ON P.JobID = WO.' +
        'JobID AND P.ProductID = WO.ProductID AND P.ProductLineID =  WO.P' +
        'roductLineID'
      
        #9#9'LEFT OUTER JOIN dbo.vJobScheduleDates AS JSD ON JSD.JobID = P.' +
        'JobID AND JSD.ProductLineID = P.ProductLineID'
      
        #9#9'LEFT OUTER JOIN (SELECT WOID, COUNT(*) WOPOCount FROM _MTO_Pur' +
        'chaseOrders GROUP BY WOID) WPO ON WPO.WOID = WO.ID'
      ') WO'
      'WHERE '
      #9'CASE '
      
        #9#9'WHEN WO.Stage IN ('#39'1 - Customer Requests'#39','#39'1 - Requested'#39') THE' +
        'N '#39'1 - Requested'#39
      
        #9#9'WHEN WO.Stage IN ('#39'2 - Processed'#39','#39'2 - Processing'#39') THEN '#39'2 - ' +
        'Processed'#39
      
        #9#9'WHEN WO.Stage IN ('#39'3 - Manufacturing'#39','#39'3 - Ready To Schedule'#39')' +
        ' THEN '#39'3 - Material Complete'#39
      
        #9#9'WHEN WO.Stage IN ('#39'4 - Scheduling'#39','#39'4 - Started'#39') THEN '#39'4 - In' +
        'stall Start'#39
      
        #9#9'WHEN WO.Stage IN ('#39'5 - Complete'#39','#39'5 - Scoring'#39') THEN '#39'5 - Comp' +
        'lete'#39
      #9#9'ELSE WO.Stage '
      #9' END NOT IN('#39'6 - Cancelled'#39','#39'5 - Complete'#39')'
      '')
    Left = 320
    Top = 320
  end
  object dsJobView: TDataSource
    DataSet = qryJobView
    Left = 320
    Top = 376
  end
  object qrySchedule: TFDQuery
    Connection = dmMasterWorkOrderGrid.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'WO.JobID'
      #9',WO.JobNum'
      #9',WO.Part'
      #9',WO.WOID'
      #9',WO.WONum'
      #9',WO.KeyField'
      #9',WO.ProductlineID'
      #9',Wo.Productline'
      #9',WO.Contractor'
      #9',WO.JobName'
      #9',WO.JobLocation'
      #9',WO.CabinetSalesRep'
      #9',WO.Description'
      #9',WO.WOTypeClass'
      #9',WO.Region'
      #9',WO.TargetShopDate'
      #9',WO.ReceivedDate'
      #9',WO.BinNum'
      #9',WO.AppointmentDate'
      #9',WO.AppointmentTime'
      #9',WO.StopNum'
      #9',WO.Technician'
      #9',WO.QuantityParts'
      #9',WO.NumberOfPOs'
      #9',WO.JobFolderLink'
      #9',WO.GreenFolderPDF'
      #9',WO.CompleteDate'
      #9',WO.CancelledDate'
      #9',WO.ProductID'
      #9',CASE '
      
        #9#9'WHEN WO.Stage IN ('#39'1 - Customer Requests'#39','#39'1 - Requested'#39') THE' +
        'N '#39'1 - Requested'#39
      
        #9#9'WHEN WO.Stage IN ('#39'2 - Processed'#39','#39'2 - Processing'#39') THEN '#39'2 - ' +
        'Processed'#39
      
        #9#9'WHEN WO.Stage IN ('#39'3 - Manufacturing'#39','#39'3 - Ready To Schedule'#39')' +
        ' THEN '#39'3 - Material Complete'#39
      
        #9#9'WHEN WO.Stage IN ('#39'4 - Scheduling'#39','#39'4 - Started'#39') THEN '#39'4 - In' +
        'stall Start'#39
      
        #9#9'WHEN WO.Stage IN ('#39'5 - Complete'#39','#39'5 - Scoring'#39') THEN '#39'5 - Comp' +
        'lete'#39
      #9#9'ELSE WO.Stage '
      #9' END AS Stage'
      #9',WO.LoginBy'
      #9',WO.LoginDate'
      'FROM '
      #9'(SELECT '
      #9#9'JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.WONum'
      #9#9','#39'CWO'#39'+CAST(WO.WONum AS VARCHAR(10)) AS KeyField'
      #9#9',1 AS ProductlineID'
      #9#9','#39'Cabinets'#39' AS Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.woCOmments AS Description'
      #9#9',WO.woclass AS WOTypeClass'
      #9#9',WO.woRegion AS Region'
      #9#9',WO.woTargetedShopComplete AS TargetShopDate'
      #9#9',WO.woReceived AS ReceivedDate'
      #9#9',WO.wobinnum AS BinNum'
      #9#9',WO.woapptdate AS AppointmentDate'
      
        #9#9',CASE WHEN WO.woApptTime = '#39'0'#39' THEN NULL ELSE woApptTime END A' +
        'S AppointmentTime'
      #9#9',WO. Stop_Num AS StopNum'
      #9#9',WO.woby AS Technician'
      #9#9',WO.woDescription AS QuantityParts'
      #9#9',0 AS NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',CTL.GreenFolderLink AS GreenFolderPDF'
      #9#9',WO.woappt_completedate AS CompleteDate'
      #9#9',WO.woCancel AS CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',JD.ID AS ProductID'
      #9#9',WO.wologgedin AS LoginDate'
      #9#9',WO.woCreatedBy AS LoginBy'
      #9'FROM dbo.workorder WO'
      #9#9'LEFT OUTER JOIN dbo.PCJobData JD ON JD.ID = WO.woJobID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9#9'LEFT OUTER JOIN dbo.customteamlog CTL ON CTL.jobnum = WO.woJob' +
        'ID'
      
        #9'WHERE WO.Stage NOT IN ('#39'6 - Completed'#39', '#39'7 - Cancelled'#39','#39'8 - Jo' +
        'b Service Waiting to Ship'#39') '
      '            AND NOT(WO.woclass = '#39'DP'#39' '
      #9#9#9'AND (JD.Sales_Initial = '#39'PD'#39' AND WO.woclass IS NOT NULL)) '
      #9'UNION ALL'
      ''
      #9'SELECT '
      #9#9'JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.ID AS WONum'
      #9#9','#39'PWO'#39'+CAST(WO.ID AS VARCHAR(10)) AS KeyField'
      #9#9',WO.ProductLineID'
      #9#9',PL.Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.Description'
      #9#9',PAT.Description AS WOTypeClass'
      #9#9',NULL AS Region'
      #9#9',NULL AS TargetShopDate'
      #9#9',JSD.MaterialReceivedDate AS ReceivedDate'
      #9#9',NULL AS BinNum'
      #9#9',WO.AppointmentDate AS AppointmentDate'
      
        #9#9',CASE WHEN CAST(WO.AppointmentDate as TIME) = '#39'00:00:00.000000' +
        '0'#39' THEN NULL ELSE WO.AppointmentDate END AS AppointmentTime'
      #9#9',WO.StopNUmber AS StopNum'
      #9#9',WO.Technician'
      #9#9',NULL AS QuantityParts'
      #9#9',WPO.WOPOCount AS  NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',NULL AS GreenFolderPDF'
      #9#9',WO.CompleteDate'
      #9#9',WO.CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',P.ProductID'
      #9#9',WO.LoginDate'
      #9#9',WO.LoginBy'
      #9'FROM ProductWorkOrders WO'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID, J' +
        'ob_Location, Sales_Initial, JobFolderLInk FROM PCJobData) JD ON ' +
        'JD.ID = WO.JobID'
      #9#9'LEFT OUTER JOIN ProductWOType PAT ON PAT.ID = WO.TypeID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = WO.ProductLineID'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.ApplianceStage AS Stage'
      #9#9#9#9',S.ApplianceStageDate AS StageDate'
      #9#9#9#9',2 AS ProductLineID'
      #9#9#9'FROM Appliance_Jobs J'
      #9#9#9#9'INNER JOIN vApplianceStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CounterTopStage AS Stage'
      #9#9#9#9',S.CounterTopStageDate AS StageDate'
      #9#9#9#9',3 AS ProductLineID'
      #9#9#9'FROM CounterTop_Jobs J'
      #9#9#9#9'INNER JOIN vCounterTopStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.TileStage AS Stage'
      #9#9#9#9',S.TileStageDate AS StageDate'
      #9#9#9#9',5 AS ProductLineID'
      #9#9#9'FROM Tile_Jobs J'
      #9#9#9#9'INNER JOIN vTileStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WoodStage AS Stage'
      #9#9#9#9',S.WoodStageDate AS StageDate'
      #9#9#9#9',6 AS ProductLineID'
      #9#9#9'FROM Wood_Jobs J'
      #9#9#9#9'INNER JOIN vWoodStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CarpetStage AS Stage'
      #9#9#9#9',S.CarpetStageDate AS StageDate'
      #9#9#9#9',7 AS ProductLineID'
      #9#9#9'FROM Carpet_Jobs J'
      #9#9#9#9'INNER JOIN vCarpetStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WindowStage AS Stage'
      #9#9#9#9',S.WindowStageDate AS StageDate'
      #9#9#9#9',8 AS ProductLineID'
      #9#9#9'FROM Window_Jobs J'
      
        #9#9#9#9'INNER JOIN vWindowStage S ON S.ID = J.ID) P ON P.JobID = WO.' +
        'JobID AND P.ProductID = WO.ProductID AND P.ProductLineID =  WO.P' +
        'roductLineID'
      
        #9#9'LEFT OUTER JOIN dbo.vJobScheduleDates AS JSD ON JSD.JobID = P.' +
        'JobID AND JSD.ProductLineID = P.ProductLineID'
      
        #9#9'LEFT OUTER JOIN (SELECT WOID, COUNT(*) WOPOCount FROM _MTO_Pur' +
        'chaseOrders GROUP BY WOID) WPO ON WPO.WOID = WO.ID'
      ') WO')
    Left = 408
    Top = 320
  end
  object dsSchedule: TDataSource
    DataSet = qrySchedule
    Left = 408
    Top = 376
  end
end
