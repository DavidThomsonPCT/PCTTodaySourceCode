inherited frmShopErrors: TfrmShopErrors
  Left = 2104
  Top = 53
  Caption = 'Shop Errors'
  ClientHeight = 759
  ClientWidth = 1827
  Menu = MainMenu1
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 740
    Width = 1827
  end
  object grdShopErrors: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1827
    Height = 699
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdShopErrorsActiveTabChanged
    object tvShopErrors: TcxGridDBTableView
      OnDblClick = tvShopErrorsDblClick
      OnMouseDown = tvShopErrorsMouseDown
      OnEditing = tvShopErrorsEditing
      DataController.DataSource = dsShopErrors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvShopErrorsID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvShopErrorsID
        end>
      DataController.OnCompare = tvShopErrorsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmShopErrors.styOddRow
      OnCustomDrawColumnHeader = tvShopErrorsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvShopErrorsCustomDrawGroupCell
      object tvShopErrorsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShopErrorsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShopErrorsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvShopErrorsSalesInitial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShopErrorsID: TcxGridDBColumn
        Caption = 'Error ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShopErrorsDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShopErrorsSubmittedBy: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'SubmittedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsSubmittedDate: TcxGridDBColumn
        Caption = 'Submitted Date'
        DataBinding.FieldName = 'SubmittedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvShopErrorsSubmittedDateStylesGetContentStyle
        Width = 85
      end
      object tvShopErrorsEmployeeName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvShopErrorsJobNumStylesGetContentStyle
        VisibleForCustomization = False
        Width = 65
      end
      object tvShopErrorsRoomCabinetNumber: TcxGridDBColumn
        Caption = 'Room / Cab. #'
        DataBinding.FieldName = 'RoomCabinetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShopErrorsDepartmentError: TcxGridDBColumn
        Caption = 'Department Error'
        DataBinding.FieldName = 'DepartmentError'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShopErrorsSeverityLevel: TcxGridDBColumn
        Caption = 'Severity Level'
        DataBinding.FieldName = 'SeverityLevel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvShopErrorsReassignCount: TcxGridDBColumn
        Caption = '# of Reassign'
        DataBinding.FieldName = 'ReassignCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShopErrorsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 208
      end
      object tvShopErrorsAttachment1: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment1'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsAttachment2: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment2'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsAttachment3: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment3'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsSubmittedByName: TcxGridDBColumn
        Caption = 'Submitted By Name'
        DataBinding.FieldName = 'SubmittedByName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsSubmittedByBadgeNumber: TcxGridDBColumn
        Caption = 'Submitted By Badge #'
        DataBinding.FieldName = 'SubmittedByBadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '00000'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsSubmittedOn: TcxGridDBColumn
        Caption = 'Submitted On'
        DataBinding.FieldName = 'SubmittedOn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvShopErrorsDaysLate: TcxGridDBColumn
        Caption = 'Days Late'
        DataBinding.FieldName = 'DaysLate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvShopErrorsOtherEmployeeName: TcxGridDBColumn
        Caption = 'Other Employee Name'
        DataBinding.FieldName = 'OtherEmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvShopErrorsEmployeeBadgeNumber: TcxGridDBColumn
        Caption = 'Employee Badge#'
        DataBinding.FieldName = 'EmployeeBadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '00000'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsJobFound: TcxGridDBColumn
        Caption = 'Job Found'
        DataBinding.FieldName = 'JobFound'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 35
      end
      object tvShopErrorsAssignmentCompleteDate: TcxGridDBColumn
        Caption = 'Assignment Complete Date'
        DataBinding.FieldName = 'AssignmentCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsAssignmentCompleteBy: TcxGridDBColumn
        DataBinding.FieldName = 'AssignmentCompleteBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsProcessIssueIdentified: TcxGridDBColumn
        Caption = 'Process Issue Identified'
        DataBinding.FieldName = 'ProcessIssueIdentified'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvShopErrorsProcessIssueLoggedDate: TcxGridDBColumn
        Caption = 'Process Issue Logged Date'
        DataBinding.FieldName = 'ProcessIssueLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvShopErrorsProcessIssueLoggedBy: TcxGridDBColumn
        Caption = 'Process Issue Logged By'
        DataBinding.FieldName = 'ProcessIssueLoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsProcessImprovementImplemented: TcxGridDBColumn
        Caption = 'Process Improvement Implemented'
        DataBinding.FieldName = 'ProcessImprovementImplemented'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvShopErrorsProcessImprovementLoggedBy: TcxGridDBColumn
        Caption = 'Process Improvement Logged By'
        DataBinding.FieldName = 'ProcessImprovementLoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsProcessImprovementLoggedDate: TcxGridDBColumn
        Caption = 'Process Imp Logged Date'
        DataBinding.FieldName = 'ProcessImprovementLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShopErrorsCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShopErrorsCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvSalesandVendorErrors: TcxGridDBTableView
      OnDblClick = tvSalesandVendorErrorsDblClick
      OnMouseDown = tvShopErrorsMouseDown
      OnEditing = tvSalesandVendorErrorsEditing
      DataController.DataSource = dsShopErrorSalesVendors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSalesandVendorErrorsID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSalesandVendorErrorsID
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      DataController.OnCompare = tvShopErrorsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmShopErrors.styOddRow
      OnCustomDrawColumnHeader = tvShopErrorsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvShopErrorsCustomDrawGroupCell
      object tvSalesandVendorErrorsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesandVendorErrorsID: TcxGridDBColumn
        Caption = 'Error ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesandVendorErrorsSubmittedBy: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'SubmittedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsSubmittedDate: TcxGridDBColumn
        Caption = 'Submitted Date'
        DataBinding.FieldName = 'SubmittedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvSalesandVendorErrorsDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesandVendorErrorsEmployeeName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvShopErrorsJobNumStylesGetContentStyle
        Width = 65
      end
      object tvSalesandVendorErrorsRoomCabinetNumber: TcxGridDBColumn
        Caption = 'Room / Cab. #'
        DataBinding.FieldName = 'RoomCabinetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesandVendorErrorsDepartmentError: TcxGridDBColumn
        Caption = 'Department Error'
        DataBinding.FieldName = 'DepartmentError'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSalesandVendorErrorsSeverityLevel: TcxGridDBColumn
        Caption = 'Severity Level'
        DataBinding.FieldName = 'SeverityLevel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesandVendorErrorsReassignCount: TcxGridDBColumn
        Caption = '# of Reassign'
        DataBinding.FieldName = 'ReassignCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesandVendorErrorsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 208
      end
      object tvSalesandVendorErrorsAttachment1: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment1'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsAttachment2: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment2'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsAttachment3: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment3'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsSubmittedByName: TcxGridDBColumn
        Caption = 'Submitted By Name'
        DataBinding.FieldName = 'SubmittedByName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsSubmittedByBadgeNumber: TcxGridDBColumn
        Caption = 'Submitted By Badge #'
        DataBinding.FieldName = 'SubmittedByBadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '00000'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsSubmittedOn: TcxGridDBColumn
        Caption = 'Submitted On'
        DataBinding.FieldName = 'SubmittedOn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvSalesandVendorErrorsOtherEmployeeName: TcxGridDBColumn
        Caption = 'Other Employee Name'
        DataBinding.FieldName = 'OtherEmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesandVendorErrorsEmployeeBadgeNumber: TcxGridDBColumn
        Caption = 'Employee Badge#'
        DataBinding.FieldName = 'EmployeeBadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '00000'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsJobFound: TcxGridDBColumn
        Caption = 'Job Found'
        DataBinding.FieldName = 'JobFound'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 35
      end
      object tvSalesandVendorErrorsAssignmentCompleteDate: TcxGridDBColumn
        Caption = 'Assignment Complete Date'
        DataBinding.FieldName = 'AssignmentCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsAssignmentCompleteBy: TcxGridDBColumn
        DataBinding.FieldName = 'AssignmentCompleteBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsProcessIssueIdentified: TcxGridDBColumn
        Caption = 'Process Issue Identified'
        DataBinding.FieldName = 'ProcessIssueIdentified'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSalesandVendorErrorsProcessIssueLoggedDate: TcxGridDBColumn
        Caption = 'Process Issue Logged Date'
        DataBinding.FieldName = 'ProcessIssueLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSalesandVendorErrorsProcessIssueLoggedBy: TcxGridDBColumn
        Caption = 'Process Issue Logged By'
        DataBinding.FieldName = 'ProcessIssueLoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsProcessImprovementImplemented: TcxGridDBColumn
        Caption = 'Process Improvement Implemented'
        DataBinding.FieldName = 'ProcessImprovementImplemented'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSalesandVendorErrorsProcessImprovementLoggedBy: TcxGridDBColumn
        Caption = 'Process Improvement Logged By'
        DataBinding.FieldName = 'ProcessImprovementLoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsProcessImprovementLoggedDate: TcxGridDBColumn
        Caption = 'Process Imp Logged Date'
        DataBinding.FieldName = 'ProcessImprovementLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesandVendorErrorsCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesandVendorErrorsCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvOutsideServices: TcxGridDBTableView
      OnDblClick = tvOutsideServicesDblClick
      OnMouseDown = tvShopErrorsMouseDown
      OnEditing = tvOutsideServicesEditing
      DataController.DataSource = dsOutsideServices
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOutsideServicesID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOutsideServicesID
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      DataController.OnCompare = tvShopErrorsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmShopErrors.styOddRow
      OnCustomDrawColumnHeader = tvShopErrorsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvShopErrorsCustomDrawGroupCell
      object tvOutsideServicesStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOutsideServicesID: TcxGridDBColumn
        Caption = 'Error ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOutsideServicesSubmittedBy: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'SubmittedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesSubmittedDate: TcxGridDBColumn
        Caption = 'Submitted Date'
        DataBinding.FieldName = 'SubmittedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvOutsideServicesDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOutsideServicesEmployeeName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvShopErrorsJobNumStylesGetContentStyle
        Width = 65
      end
      object tvOutsideServicesRoomCabinetNumber: TcxGridDBColumn
        Caption = 'Room / Cab. #'
        DataBinding.FieldName = 'RoomCabinetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOutsideServicesDepartmentError: TcxGridDBColumn
        Caption = 'Department Error'
        DataBinding.FieldName = 'DepartmentError'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOutsideServicesSeverityLevel: TcxGridDBColumn
        Caption = 'Severity Level'
        DataBinding.FieldName = 'SeverityLevel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOutsideServicesReassignCount: TcxGridDBColumn
        Caption = '# of Reassign'
        DataBinding.FieldName = 'ReassignCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOutsideServicesComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 208
      end
      object tvOutsideServicesAttachment1: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment1'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesAttachment2: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment2'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesAttachment3: TcxGridDBColumn
        DataBinding.FieldName = 'Attachment3'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = tvShopErrorsAttachment1GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesSubmittedByName: TcxGridDBColumn
        Caption = 'Submitted By Name'
        DataBinding.FieldName = 'SubmittedByName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesSubmittedByBadgeNumber: TcxGridDBColumn
        Caption = 'Submitted By Badge #'
        DataBinding.FieldName = 'SubmittedByBadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '00000'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesSubmittedOn: TcxGridDBColumn
        Caption = 'Submitted On'
        DataBinding.FieldName = 'SubmittedOn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvOutsideServicesOtherEmployeeName: TcxGridDBColumn
        Caption = 'Other Employee Name'
        DataBinding.FieldName = 'OtherEmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvOutsideServicesEmployeeBadgeNumber: TcxGridDBColumn
        Caption = 'Employee Badge#'
        DataBinding.FieldName = 'EmployeeBadgeNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '00000'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesJobFound: TcxGridDBColumn
        Caption = 'Job Found'
        DataBinding.FieldName = 'JobFound'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 35
      end
      object tvOutsideServicesAssignmentCompleteDate: TcxGridDBColumn
        Caption = 'Assignment Complete Date'
        DataBinding.FieldName = 'AssignmentCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesAssignmentCompleteBy: TcxGridDBColumn
        DataBinding.FieldName = 'AssignmentCompleteBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesProcessIssueIdentified: TcxGridDBColumn
        Caption = 'Process Issue Identified'
        DataBinding.FieldName = 'ProcessIssueIdentified'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvOutsideServicesProcessIssueLoggedDate: TcxGridDBColumn
        Caption = 'Process Issue Logged Date'
        DataBinding.FieldName = 'ProcessIssueLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvOutsideServicesProcessIssueLoggedBy: TcxGridDBColumn
        Caption = 'Process Issue Logged By'
        DataBinding.FieldName = 'ProcessIssueLoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesProcessImprovementImplemented: TcxGridDBColumn
        Caption = 'Process Improvement Implemented'
        DataBinding.FieldName = 'ProcessImprovementImplemented'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvOutsideServicesProcessImprovementLoggedBy: TcxGridDBColumn
        Caption = 'Process Improvement Logged By'
        DataBinding.FieldName = 'ProcessImprovementLoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesProcessImprovementLoggedDate: TcxGridDBColumn
        Caption = 'Process Imp Logged Date'
        DataBinding.FieldName = 'ProcessImprovementLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOutsideServicesCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOutsideServicesCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object lvShopErrors: TcxGridLevel
      Caption = 'Shop'
      GridView = tvShopErrors
    end
    object lvSalesandVendorErrors: TcxGridLevel
      Caption = 'Sales && Vendor'
      GridView = tvSalesandVendorErrors
    end
    object lvOutsideServices: TcxGridLevel
      Caption = 'Outside Services'
      GridView = tvOutsideServices
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1827
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmShopErrors.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdShopErrors
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdShopErrors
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
        GridLink = grdShopErrors
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdShopErrors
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
        OnClick = btnExcelClick
      end
    end
    object btnGetShopErrors: TcxButton
      Left = 944
      Top = 8
      Width = 125
      Height = 25
      Caption = 'Import Shop Errors'
      TabOrder = 1
      OnClick = btnGetShopErrorsClick
    end
    object btnEmailAll: TcxButton
      Left = 768
      Top = 8
      Width = 125
      Height = 25
      Caption = 'Email All Errors'
      TabOrder = 2
      OnClick = btnEmailAllClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 448
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 480
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 416
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 512
    Top = 8
  end
  object dsShopErrors: TDataSource
    DataSet = qryShopErrors
    Left = 144
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 384
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 544
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdShopErrors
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
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 576
    Top = 8
  end
  object qryShopErrors: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.ID'
      #9',E.SubmittedBy'
      #9',E.SubmittedByName'
      #9',E.SubmittedByBadgeNumber'
      #9',E.SubmittedDate'
      #9',E.SubmittedOn'
      #9',E.Department'
      #9',E.EmployeeName'
      #9',E.OtherEmployeeName'
      #9',E.EmployeeBadgeNumber'
      #9',E.JobNum AS JobNumPart'
      
        #9',CASE WHEN CHARINDEX('#39'-'#39', E.JobNum) > 0  THEN LEFT(E.JobNum, CH' +
        'ARINDEX('#39'-'#39', E.JobNum) - 1) ELSE E.JobNum END AS JobNum'
      
        #9',CASE WHEN CHARINDEX('#39'-'#39', E.JobNum) > 0  THEN LEFT(REVERSE(E.Jo' +
        'bNum), CHARINDEX('#39'-'#39', REVERSE(E.JobNum)) - 1) ELSE NULL END AS P' +
        'art'
      #9',E.RoomCabinetNumber'
      #9',E.DepartmentError'
      #9',E.SeverityLevel'
      #9',E.Comments'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment1 AS Attachment1'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment2 AS Attachment2'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment3 AS Attachment3'
      #9',E.AssignmentCompleteDate'
      #9',E.AssignmentCompleteBy'
      #9',E.ProcessIssueIdentified'
      #9',E.ProcessIssueLoggedBy'
      #9',E.ProcessIssueLoggedDate'
      #9',E.ProcessImprovementImplemented'
      #9',E.ProcessImprovementLoggedBy'
      #9',E.ProcessImprovementLoggedDate'
      #9',CASE'
      
        #9#9'WHEN E.ProcessImprovementLoggedDate IS NOT NULL THEN '#39'4-Comple' +
        'te'#39
      
        #9#9'WHEN E.ProcessIssueLoggedDate IS NOT NULL THEN '#39'3-Process Iden' +
        'tified'#39
      #9#9'WHEN E.AssignmentCompleteDate IS NOT NULL THEN '#39'2-Assigned'#39
      #9#9'ELSE '#39'1-Reported'#39' END AS Stage'
      
        #9',(SELECT COUNT(*) FROM ChangeLog_ShopErrorsReassign WHERE Error' +
        'ID = E.ID) AS ReassignCount'
      #9',E.CancelledDate'
      #9',E.CancelledBy'
      #9',E.CancelledReason'
      #9',CASE WHEN E.AssignmentCompleteDate IS NOT NULL THEN 0 ELSE'
      #9#9'(SELECT COUNT(CalendarDays) - 1 '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CalendarDays BETWEEN CAST(E.SubmittedDate AS DATE) AND ' +
        'CAST(GETDATE() AS DATE) AND OfficeWorkdays = '#39'Workday'#39') END AS D' +
        'aysLate'
      #9',JD.Sales_Initial'
      'FROM ShopErrors E'
      
        #9'LEFT OUTER JOIN PCJobData JD ON CASE WHEN LEN(JD.Part) = 0 THEN' +
        ' CAST(JD.JobNum AS VARCHAR(20)) ELSE CAST(JD.JobNum AS VARCHAR(2' +
        '0))+'#39'-'#39'+JD.Part END = E.JobNum '
      
        'WHERE E.Department <> '#39'Sales'#39' AND E.Department <> '#39'Vendor'#39' AND E' +
        '.Department <> '#39'Outside Services'#39
      '')
    Left = 112
    Top = 296
  end
  object pmPeriod: TPopupMenu
    Left = 448
    Top = 242
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 15860196
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdShopErrors
    PopupMenus = <>
    Left = 520
    Top = 242
  end
  object MainMenu1: TMainMenu
    Left = 497
    Top = 186
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Modules2: TMenuItem
        Caption = 'Department Emails'
        OnClick = Modules2Click
      end
    end
    object Reports1: TMenuItem
      Caption = 'Reports'
      object ShopErrorsReport1: TMenuItem
        Caption = 'Shop Errors Report'
        OnClick = ShopErrorsReport1Click
      end
    end
  end
  object qryShopErrorSalesVendors: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.ID'
      #9',E.SubmittedBy'
      #9',E.SubmittedByName'
      #9',E.SubmittedByBadgeNumber'
      #9',E.SubmittedDate'
      #9',E.SubmittedOn'
      #9',E.Department'
      #9',E.EmployeeName'
      #9',E.OtherEmployeeName'
      #9',E.EmployeeBadgeNumber'
      #9',E.JobNum'
      #9',E.RoomCabinetNumber'
      #9',E.DepartmentError'
      #9',E.SeverityLevel'
      #9',E.Comments'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment1 AS Attachment1'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment2 AS Attachment2'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment3 AS Attachment3'
      #9',E.AssignmentCompleteDate'
      #9',E.AssignmentCompleteBy'
      #9',E.ProcessIssueIdentified'
      #9',E.ProcessIssueLoggedBy'
      #9',E.ProcessIssueLoggedDate'
      #9',E.ProcessImprovementImplemented'
      #9',E.ProcessImprovementLoggedBy'
      #9',E.ProcessImprovementLoggedDate'
      #9',CASE'
      
        #9#9'WHEN E.ProcessImprovementLoggedDate IS NOT NULL THEN '#39'4-Comple' +
        'te'#39
      
        #9#9'WHEN E.ProcessIssueLoggedDate IS NOT NULL THEN '#39'3-Process Iden' +
        'tified'#39
      #9#9'WHEN E.AssignmentCompleteDate IS NOT NULL THEN '#39'2-Assigned'#39
      #9#9'ELSE '#39'1-Reported'#39' END AS Stage'
      
        #9',(SELECT COUNT(*) FROM ChangeLog_ShopErrorsReassign WHERE Error' +
        'ID = E.ID) AS ReassignCount'
      #9',E.CancelledDate'
      #9',E.CancelledBy'
      #9',E.CancelledReason'
      'FROM ShopErrors E'
      
        #9'LEFT OUTER JOIN PCJobData JD ON CASE WHEN LEN(JD.Part) = 0 THEN' +
        ' CAST(JD.JobNum AS VARCHAR(20)) ELSE CAST(JD.JobNum AS VARCHAR(2' +
        '0))+'#39'-'#39'+JD.Part END = E.JobNum '
      'WHERE E.Department = '#39'Sales'#39' OR E.Department = '#39'Vendor'#39
      '')
    Left = 112
    Top = 352
  end
  object dsShopErrorSalesVendors: TDataSource
    DataSet = qryShopErrorSalesVendors
    Left = 144
    Top = 352
  end
  object qryShopDepartments: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Department '
      'FROM ShopErrorsDepartmentEmails')
    Left = 416
    Top = 320
  end
  object spSendEmails: TFDStoredProc
    Connection = dmShopErrors.conMPCS
    StoredProcName = 'mpcs.dbo.spEmailShopErrors'
    Left = 416
    Top = 384
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Size = 150
      end>
  end
  object qryEmailCount: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(E.ID) AS EmailCount'
      'FROM ShopErrors E'
      
        #9'INNER JOIN ShopErrorsDepartmentEmails SD ON SD.Department = E.D' +
        'epartment'
      'WHERE E.ProcessIssueLoggedDate IS NULL')
    Left = 576
    Top = 352
  end
  object qryOutsideServices: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.ID'
      #9',E.SubmittedBy'
      #9',E.SubmittedByName'
      #9',E.SubmittedByBadgeNumber'
      #9',E.SubmittedDate'
      #9',E.SubmittedOn'
      #9',E.Department'
      #9',E.EmployeeName'
      #9',E.OtherEmployeeName'
      #9',E.EmployeeBadgeNumber'
      #9',E.JobNum'
      #9',E.RoomCabinetNumber'
      #9',E.DepartmentError'
      #9',E.SeverityLevel'
      #9',E.Comments'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment1 AS Attachment1'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment2 AS Attachment2'
      
        #9','#39'\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Trackin' +
        'g Grid & X-Training Forms\Employee Error Tracking Photos\'#39' + E.A' +
        'ttachment3 AS Attachment3'
      #9',E.AssignmentCompleteDate'
      #9',E.AssignmentCompleteBy'
      #9',E.ProcessIssueIdentified'
      #9',E.ProcessIssueLoggedBy'
      #9',E.ProcessIssueLoggedDate'
      #9',E.ProcessImprovementImplemented'
      #9',E.ProcessImprovementLoggedBy'
      #9',E.ProcessImprovementLoggedDate'
      #9',CASE'
      
        #9#9'WHEN E.ProcessImprovementLoggedDate IS NOT NULL THEN '#39'4-Comple' +
        'te'#39
      
        #9#9'WHEN E.ProcessIssueLoggedDate IS NOT NULL THEN '#39'3-Process Iden' +
        'tified'#39
      #9#9'WHEN E.AssignmentCompleteDate IS NOT NULL THEN '#39'2-Assigned'#39
      #9#9'ELSE '#39'1-Reported'#39' END AS Stage'
      
        #9',(SELECT COUNT(*) FROM ChangeLog_ShopErrorsReassign WHERE Error' +
        'ID = E.ID) AS ReassignCount'
      #9',E.CancelledDate'
      #9',E.CancelledBy'
      #9',E.CancelledReason'
      'FROM ShopErrors E'
      
        #9'LEFT OUTER JOIN PCJobData JD ON CASE WHEN LEN(JD.Part) = 0 THEN' +
        ' CAST(JD.JobNum AS VARCHAR(20)) ELSE CAST(JD.JobNum AS VARCHAR(2' +
        '0))+'#39'-'#39'+JD.Part END = E.JobNum '
      'WHERE E.Department = '#39'Outside Services'#39
      '')
    Left = 112
    Top = 416
  end
  object dsOutsideServices: TDataSource
    DataSet = qryOutsideServices
    Left = 144
    Top = 416
  end
end
