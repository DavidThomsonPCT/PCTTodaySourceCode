inherited frmWorkOrder: TfrmWorkOrder
  Left = 2022
  Top = 0
  Caption = 'Customer Service Schedule'
  Color = clBtnFace
  Menu = JvMainMenu1
  Visible = True
  TextHeight = 13
  object grdWO: TcxGrid [1]
    Left = 0
    Top = 64
    Width = 658
    Height = 275
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvContractors: TcxGridDBTableView
      OnDblClick = grdWODBTableViewContractorDblClick
      OnEditing = tvContractorsEditing
      DataController.DataSource = dmWorkorder.dsContractorGrid
      DataController.KeyFieldNames = 'ID'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styEvenRow
      object tvContractorsName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 200
      end
      object tvContractorsOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 150
      end
      object tvContractorsPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object tvContractorsWeb_Site: TcxGridDBColumn
        Caption = 'Website'
        DataBinding.FieldName = 'Web_Site'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.UsePrefix = upOnlyOnExecute
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 280
      end
      object tvContractorsSales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 50
      end
      object tvContractorsBilling_Terms: TcxGridDBColumn
        Caption = 'Billing Terms'
        DataBinding.FieldName = 'Billing_Terms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object tvContractorsAcctStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 110
      end
      object tvContractorsStatusDetail: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'StatusDetailName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
    end
    object tvWOProcess: TcxGridDBTableView
      PopupMenu = pmScoreCards
      OnDblClick = tvWOProcessDblClick
      OnMouseDown = tvWOProcessMouseDown
      OnCellClick = tvWOProcessCellClick
      OnEditing = tvWOProcessEditing
      DataController.DataSource = dmWorkorder.dsWorkOrderGrid
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvWOProcesswonum
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvWOProcessAppointmentLength
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvWOProcesswonum
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvWOProcessAppointmentLength
        end>
      DataController.OnCompare = tvWOProcessDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styEvenRow
      OnCustomDrawColumnHeader = tvWOProcessCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvWOProcessCustomDrawGroupCell
      object tvWOProcessSort: TcxGridDBColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 30
      end
      object tvWOProcessStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Width = 100
      end
      object tvWOProcessID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcesswoJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'woJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcessjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcesspart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvWOProcessSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcesswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOProcesswonumStylesGetContentStyle
        Width = 50
      end
      object tvWOProcessContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvWOProcessJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 120
      end
      object tvWOProcessCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvWOProcessMarketingName: TcxGridDBColumn
        Caption = 'Project Marketing Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvWOProcessJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWOProcessSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvWOProcessStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcessStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvWOProcessSuitePOBox: TcxGridDBColumn
        Caption = 'PO Box / Suite #'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWOProcessLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcessServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWOProcesssvc_CompletedBy: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'svc_CompletedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWOProcessQuantityParts: TcxGridDBColumn
        Caption = 'Quantity & Parts Info'
        DataBinding.FieldName = 'wodescription'
        PropertiesClassName = 'TcxRichEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWOProcessWorkOrderCategory: TcxGridDBColumn
        Caption = 'Work Order Category'
        DataBinding.FieldName = 'WorkOrderCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvWOProcesswoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvWOProcesswoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvWOProcessjobSiteClosed: TcxGridDBColumn
        Caption = 'Job Shut-down'
        DataBinding.FieldName = 'JobSiteClosed'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOProcessjobSiteClosedStylesGetContentStyle
        Width = 73
      end
      object tvWOProcessClosureLoggedInDate: TcxGridDBColumn
        Caption = 'Closure Logged In Date'
        DataBinding.FieldName = 'ClosureLoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWOProcessClosureLoggedInBy: TcxGridDBColumn
        Caption = 'Closure Logged In By'
        DataBinding.FieldName = 'ClosureLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOProcessClosureComments: TcxGridDBColumn
        Caption = 'Closure Comments'
        DataBinding.FieldName = 'ClosureComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWOProcessClosurePriority: TcxGridDBColumn
        Caption = 'Closure Priority'
        DataBinding.FieldName = 'ClosurePriority'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          '1'
          '2'
          '3')
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWOProcesswologgedin: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoNextFollowupDate: TcxGridDBColumn
        Caption = 'Followup Date'
        DataBinding.FieldName = 'woNextFollowupDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        DateTimeGrouping = dtgByDate
        HeaderAlignmentHorz = taCenter
        Options.IgnoreTimeForFiltering = False
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvWOProcesswoNextFollowupDateStylesGetContentStyle
        Width = 70
      end
      object tvWOProcessJobCount: TcxGridDBColumn
        Caption = '# of Job Workorders'
        DataBinding.FieldName = 'JobCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWOProcessFUCount: TcxGridDBColumn
        Caption = '# of Followups'
        DataBinding.FieldName = 'FUCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOProcessworeinstateddate: TcxGridDBColumn
        Caption = 'Reinstate Date'
        DataBinding.FieldName = 'woreinstateddate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessMTO_Started_Date: TcxGridDBColumn
        Caption = 'MTO Started'
        DataBinding.FieldName = 'MTO_Started_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessMTO_Checked_Date: TcxGridDBColumn
        Caption = 'MTO Checked'
        DataBinding.FieldName = 'MTO_Checked_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvWOProcessMTO_Checked_DateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessMTO_Expected_Date: TcxGridDBColumn
        Caption = 'MTO Expected'
        DataBinding.FieldName = 'MTO_Expected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvWOProcessMTO_Checked_DateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvWOProcesswoReceived: TcxGridDBColumn
        Caption = 'WO Received'
        DataBinding.FieldName = 'woReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOProcesswoReceivedStylesGetContentStyle
        Width = 70
      end
      object tvWOProcesswoEngineered: TcxGridDBColumn
        Caption = 'Engineered'
        DataBinding.FieldName = 'woEngineered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvWOProcesswoManufactured: TcxGridDBColumn
        Caption = 'Manufactured'
        DataBinding.FieldName = 'woManufactured'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvWOProcesswoFinished: TcxGridDBColumn
        Caption = 'Finished'
        DataBinding.FieldName = 'woFinished'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvWOProcesswoappt_completedate: TcxGridDBColumn
        Caption = 'Completed'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvWOProcesswobinnum: TcxGridDBColumn
        Caption = 'Bin # / Status'
        DataBinding.FieldName = 'wobinnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOProcesswobinnumStylesGetContentStyle
        Width = 62
      end
      object tvWOProcessWorkOrder_Written_By: TcxGridDBColumn
        Caption = 'Written By'
        DataBinding.FieldName = 'WorkOrder_Written_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOProcesswoshippedby: TcxGridDBColumn
        Caption = 'Scheduled By'
        DataBinding.FieldName = 'woshippedby'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoappt_commitdate: TcxGridDBColumn
        Caption = 'Committed Date'
        DataBinding.FieldName = 'woappt_commitdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoapptdate: TcxGridDBColumn
        Caption = 'Appt Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOProcesswoArrival_Time: TcxGridDBColumn
        Caption = 'Time'
        DataBinding.FieldName = 'Arrival_Time'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWOProcesswoby: TcxGridDBColumn
        Caption = 'By'
        DataBinding.FieldName = 'woby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOProcessAppointmentLength: TcxGridDBColumn
        Caption = 'Length'
        DataBinding.FieldName = 'AppointmentLength'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOProcessStop_Num: TcxGridDBColumn
        Caption = 'Stop #'
        DataBinding.FieldName = 'Stop_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcessArrival_Time: TcxGridDBColumn
        Caption = 'Arrival Time'
        DataBinding.FieldName = 'Arrival_Time'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessLength_Appt: TcxGridDBColumn
        Caption = 'Appt Length'
        DataBinding.FieldName = 'Length_Appt'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoContactName2: TcxGridDBColumn
        Caption = 'Contact Name'
        DataBinding.FieldName = 'woContactName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoContactPhone2: TcxGridDBColumn
        Caption = 'Contact Phone'
        DataBinding.FieldName = 'woContactOfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWOProcesswoLinktoPDF: TcxGridDBColumn
        Caption = 'Work Order PDF'
        DataBinding.FieldName = 'woLinktoPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = tvWOProcesswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvWOProcessGreenFolderLink: TcxGridDBColumn
        Caption = 'Green Folder PDF'
        DataBinding.FieldName = 'GreenFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = tvWOProcesswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvWOProcesswoLinktoMiscCharges: TcxGridDBColumn
        Caption = 'Misc. Charges Doc'
        DataBinding.FieldName = 'woLinktoMiscCharges'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvWOProcesswoLinkToApproval: TcxGridDBColumn
        Caption = 'Approval Doc.'
        DataBinding.FieldName = 'woLinkToApproval'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvWOProcesspd_LinkToBuilderPO: TcxGridDBColumn
        Caption = 'Builder PO PDF'
        DataBinding.FieldName = 'pd_LinkToBuilderPO'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = tvWOProcesswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvWOProcesswoLinktoRFA: TcxGridDBColumn
        Caption = 'Original Request'
        DataBinding.FieldName = 'woLinktoRFA'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = tvWOProcesswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWOProcesswoErrorsComplete: TcxGridDBColumn
        Caption = 'Errors Complete'
        DataBinding.FieldName = 'woErrorsComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoErrorCount: TcxGridDBColumn
        Caption = 'Error Count'
        DataBinding.FieldName = 'woErrorCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcesswoErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'woErrorCost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWOProcesswoFinalizedDate: TcxGridDBColumn
        Caption = 'WO Finalized Date'
        DataBinding.FieldName = 'woFinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoFinalizedAmount: TcxGridDBColumn
        Caption = 'WO Finalized Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoPaymentReceived: TcxGridDBColumn
        Caption = 'WO Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesspd_FieldManager: TcxGridDBColumn
        Caption = 'Field Manager'
        DataBinding.FieldName = 'pd_FieldManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvWOProcessWho_Requested: TcxGridDBColumn
        Caption = 'Who Requested'
        DataBinding.FieldName = 'Who_Requested'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessProblem_Arrises: TcxGridDBColumn
        Caption = 'Problem Arises'
        DataBinding.FieldName = 'Problem_Arrises'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessRequest_Turned_In: TcxGridDBColumn
        Caption = 'Request Turned In'
        DataBinding.FieldName = 'Request_Turned_In'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessDocs_Complete: TcxGridDBColumn
        Caption = 'Docs Complete'
        DataBinding.FieldName = 'Docs_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessStage_1_Complete_DT: TcxGridDBColumn
        Caption = 'Stage 1 Complete'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWOProcessStage_2_Complete_DT: TcxGridDBColumn
        Caption = 'Stage 2 Complete'
        DataBinding.FieldName = 'Stage_2_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWOProcesswoCreatedBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'woCreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoCancel: TcxGridDBColumn
        Caption = 'WO Cancelled Date'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessCancelledBy: TcxGridDBColumn
        Caption = 'WO Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOProcessCancelledReason: TcxGridDBColumn
        Caption = 'WO Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvWOProcesswoappt_loggedindate: TcxGridDBColumn
        Caption = 'WO Scored Date'
        DataBinding.FieldName = 'woappt_loggedindate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcesswoCompleteDate: TcxGridDBColumn
        Caption = 'WO Complete Date'
        DataBinding.FieldName = 'woCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOProcessInstallScoredBy: TcxGridDBColumn
        Caption = 'Install Scored By'
        DataBinding.FieldName = 'InstallScoredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOProcessInstallScoredDate: TcxGridDBColumn
        Caption = 'Install Scored Date'
        DataBinding.FieldName = 'InstallScoredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvWOProcessPunchlistScoredBy: TcxGridDBColumn
        Caption = 'Punchlist Scored By'
        DataBinding.FieldName = 'PunchlistScoredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWOProcessPunchlistScoredDate: TcxGridDBColumn
        Caption = 'Punchlist Scored Date'
        DataBinding.FieldName = 'PunchlistScoredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object tvTechSchedule: TcxGridDBTableView
      OnDblClick = tvTechSchedule1DblClick
      OnEditing = tvTechScheduleEditing
      DataController.DataSource = dmWorkorder.dsWorkOrderGrid
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTechSchedulewonum
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvTechScheduleAppointmentLength
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTechSchedulewonum
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvTechScheduleAppointmentLength
        end>
      DataController.OnCompare = tvTechScheduleDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styEvenRow
      object tvTechScheduleID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechSchedulewoJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'woJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechSchedulewonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechScheduleWorkOrderCategory: TcxGridDBColumn
        Caption = 'Work Order Category'
        DataBinding.FieldName = 'WorkOrderCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvTechSchedulewoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechSchedulejobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechSchedulepart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvTechScheduleContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvTechScheduleJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvTechScheduleMarketingName: TcxGridDBColumn
        Caption = 'Project Marketing Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTechScheduleServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTechScheduleStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechScheduleStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTechScheduleJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTechSchedulewolotnum: TcxGridDBColumn
        Caption = 'Apt/Lot/Suite #'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechScheduleMiles_From_Shop: TcxGridDBColumn
        Caption = 'Miles From Shop'
        DataBinding.FieldName = 'Miles_From_Shop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTechSchedulewodescription: TcxGridDBColumn
        Caption = 'Quantity & Parts Info'
        DataBinding.FieldName = 'wodescription'
        PropertiesClassName = 'TcxRichEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTechSchedulewowoodtype: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'wowoodtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvTechSchedulewopercentfinish: TcxGridDBColumn
        Caption = '% Finished'
        DataBinding.FieldName = 'wopercentfinish'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvTechSchedulewoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvTechSchedulewoinstall: TcxGridDBColumn
        Caption = 'Installed?'
        DataBinding.FieldName = 'woinstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvTechSchedulewobinnum: TcxGridDBColumn
        Caption = 'Bin # / Status'
        DataBinding.FieldName = 'wobinnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOProcesswobinnumStylesGetContentStyle
        Width = 61
      end
      object tvTechSchedulewoshippedby: TcxGridDBColumn
        Caption = 'Scheduled By'
        DataBinding.FieldName = 'woshippedby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechSchedulewocomplete: TcxGridDBColumn
        Caption = 'Complete'
        DataBinding.FieldName = 'wocomplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechSchedulewoby: TcxGridDBColumn
        Caption = 'By'
        DataBinding.FieldName = 'woby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechSchedulewocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTechSchedulewoLinktoPDF: TcxGridDBColumn
        Caption = 'Work Order PDF'
        DataBinding.FieldName = 'woLinktoPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = tvWOProcesswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTechScheduleGreenFolderLink: TcxGridDBColumn
        Caption = 'Green Folder PDF'
        DataBinding.FieldName = 'GreenFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = tvWOProcesswoLinktoPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTechScheduleStop_Num: TcxGridDBColumn
        Caption = 'Stop #'
        DataBinding.FieldName = 'Stop_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvTechSchedulewoappt_complete: TcxGridDBColumn
        Caption = 'Appt Complete'
        DataBinding.FieldName = 'woappt_complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTechSchedulewoappt_commitdate: TcxGridDBColumn
        Caption = 'Committed Appt. Date'
        DataBinding.FieldName = 'woappt_commitdate'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechScheduleArrival_Time: TcxGridDBColumn
        Caption = 'Appt. Time'
        DataBinding.FieldName = 'Arrival_Time'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTechScheduleLength_Appt: TcxGridDBColumn
        Caption = 'Appt. Length'
        DataBinding.FieldName = 'Length_Appt'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvTechScheduleAppointmentLength: TcxGridDBColumn
        Caption = 'Appt. Length'
        DataBinding.FieldName = 'AppointmentLength'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTechSchedulewoappt_missing: TcxGridDBColumn
        Caption = 'Missing Items & Details'
        DataBinding.FieldName = 'woappt_missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTechSchedulewoappt_reason: TcxGridDBColumn
        Caption = 'Missed Reason'
        DataBinding.FieldName = 'woappt_reason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTechSchedulewoapptdate: TcxGridDBColumn
        Caption = 'Appt. Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvTechSchedulewoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechSchedulewoReceived: TcxGridDBColumn
        Caption = 'WO Received'
        DataBinding.FieldName = 'woReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTechSchedulewoReceivedStylesGetContentStyle
        Width = 70
      end
      object tvTechSchedulewoappt_completedate: TcxGridDBColumn
        Caption = 'Appt Complete Date'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechScheduleName: TcxGridDBColumn
        Caption = 'Contact Name'
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvTechSchedulePhone: TcxGridDBColumn
        Caption = 'Phone #'
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvTechScheduleCell: TcxGridDBColumn
        Caption = 'Cell #'
        DataBinding.FieldName = 'Cell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvTechScheduleHomePhone: TcxGridDBColumn
        Caption = 'Home #'
        DataBinding.FieldName = 'HomePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvTechScheduleEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTechSchedulewoCancel: TcxGridDBColumn
        Caption = 'WO Cancelled'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTechScheduleCancelledBy: TcxGridDBColumn
        Caption = 'WO Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTechScheduleCancelledReason: TcxGridDBColumn
        Caption = 'WO Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTechSchedulepd_FieldManager: TcxGridDBColumn
        Caption = 'Field Manager'
        DataBinding.FieldName = 'pd_FieldManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
    end
    object tvShopComplete: TcxGridDBTableView
      OnDblClick = tvShopComplete1DblClick
      DataController.DataSource = dmWorkorder.dsWorkOrderGrid
      DataController.KeyFieldNames = 'ID'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styEvenRow
      object tvShopCompleteID: TcxGridDBColumn
        Caption = 'WOID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvShopCompletewonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShopCompleteJobID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'woJobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShopCompletejobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShopCompletepart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvShopCompleteContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvShopCompleteJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvShopCompleteJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvShopCompletewoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShopCompleteworeinstateddate: TcxGridDBColumn
        Caption = 'Reinstate Date'
        DataBinding.FieldName = 'woreinstateddate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewologgedin: TcxGridDBColumn
        Caption = 'Logged In'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewoNextFollowupDate: TcxGridDBColumn
        Caption = 'Followup Date'
        DataBinding.FieldName = 'woNextFollowupDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompleteServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShopCompletewodescription: TcxGridDBColumn
        Caption = 'Quantity & Parts Info'
        DataBinding.FieldName = 'wodescription'
        PropertiesClassName = 'TcxRichEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvShopCompletewobinnum: TcxGridDBColumn
        Caption = 'Bin #'
        DataBinding.FieldName = 'wobinnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvShopCompletewoTargetedFinishComplete: TcxGridDBColumn
        Caption = 'Target Finish Complete'
        DataBinding.FieldName = 'woTargetedFinishComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewoapptdate: TcxGridDBColumn
        Caption = 'Appt. Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewoshippedby: TcxGridDBColumn
        Caption = 'Shipped By'
        DataBinding.FieldName = 'woshippedby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewoby: TcxGridDBColumn
        Caption = 'By'
        DataBinding.FieldName = 'woby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompleteStop_Num: TcxGridDBColumn
        Caption = 'Stop #'
        DataBinding.FieldName = 'Stop_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompleteArrival_Time: TcxGridDBColumn
        Caption = 'Arrival Time'
        DataBinding.FieldName = 'Arrival_Time'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShopCompleteLength_Appt: TcxGridDBColumn
        Caption = 'Appt. Length'
        DataBinding.FieldName = 'Length_Appt'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShopCompletewocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvShopCompletewopartsrecv: TcxGridDBColumn
        Caption = 'Parts Received'
        DataBinding.FieldName = 'wopartsrecv'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompleteTurned_into_Stain_Dept: TcxGridDBColumn
        Caption = 'Ready for Finishing'
        DataBinding.FieldName = 'Turned_into_Stain_Dept'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShopCompletewoCreatedBy: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'woCreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvFinishing: TcxGridDBTableView
      OnEditing = tvFinishingEditing
      DataController.DataSource = dmWorkorder.dsFinishingQueue
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFinishingwonum
        end>
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.HeaderHeight = 38
      Styles.OnGetGroupStyle = tvFinishingStylesGetGroupStyle
      object tvFinishingID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishingJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishingwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFinishingJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFinishingPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvFinishingWood_Type: TcxGridDBColumn
        Caption = 'Wood'
        DataBinding.FieldName = 'Wood_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 80
      end
      object tvFinishingFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 80
      end
      object tvFinishingFinish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Width = 150
      end
      object tvFinishingQuantity: TcxGridDBColumn
        Caption = 'Qty'
        DataBinding.FieldName = 'Quantity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvFinishingParts: TcxGridDBColumn
        DataBinding.FieldName = 'Parts'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvFinishingMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvFinishingIn_Process: TcxGridDBColumn
        Caption = 'In Process'
        DataBinding.FieldName = 'In_Process'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvFinishingFinish_Complete: TcxGridDBColumn
        Caption = 'Finish Complete'
        DataBinding.FieldName = 'Finish_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvFinishingTurned_into_Stain_Dept: TcxGridDBColumn
        Caption = 'Turned into Finishing Dept'
        DataBinding.FieldName = 'Turned_into_Stain_Dept'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishingwoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 75
      end
      object tvFinishingwoTargetedFinishComplete: TcxGridDBColumn
        Caption = 'Target Finish Complete'
        DataBinding.FieldName = 'woTargetedFinishComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvFinishingStage_3_Complete_DT: TcxGridDBColumn
        Caption = 'Stage 3 Complete'
        DataBinding.FieldName = 'Stage_3_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishingComments: TcxGridDBColumn
        Caption = 'Finishing Queue Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvFinishingRejected_Date: TcxGridDBColumn
        Caption = 'Rework Date'
        DataBinding.FieldName = 'Rejected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvFinishingRejected_Comments: TcxGridDBColumn
        Caption = 'Rework Comments'
        DataBinding.FieldName = 'Rejected_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 107
      end
    end
    object tvAllWorkOrders: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmWorkorder.dsViewAll
      DataController.KeyFieldNames = 'wonum'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvAllWorkOrderswonum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvAllWorkOrderswonum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = styEvenRow
      OnCustomDrawColumnHeader = tvWOProcessCustomDrawColumnHeader
      object tvAllWorkOrderswoJobID: TcxGridDBColumn
        DataBinding.FieldName = 'woJobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllWorkOrderswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllWorkOrdersJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvAllWorkOrdersPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 37
      end
      object tvAllWorkOrdersContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvAllWorkOrdersJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllWorkOrdersMarketingName: TcxGridDBColumn
        Caption = 'Project Marketing Name'
        DataBinding.FieldName = 'MarketingName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAllWorkOrdersSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAllWorkOrdersWorkOrderCategory: TcxGridDBColumn
        Caption = 'Work Order Category'
        DataBinding.FieldName = 'WorkOrderCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvAllWorkOrderswoclass: TcxGridDBColumn
        Caption = 'WO Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllWorkOrderswologgedin: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoCreatedBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'woCreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvAllWorkOrderswodescription: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'wodescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 446
      end
      object tvAllWorkOrderswoReceived: TcxGridDBColumn
        Caption = 'Received'
        DataBinding.FieldName = 'woReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoEngineered: TcxGridDBColumn
        Caption = 'Engineered'
        DataBinding.FieldName = 'woEngineered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoManufactured: TcxGridDBColumn
        Caption = 'Manufactured'
        DataBinding.FieldName = 'woManufactured'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoFinished: TcxGridDBColumn
        Caption = 'Finished'
        DataBinding.FieldName = 'woFinished'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvAllWorkOrderswoCompleteDate: TcxGridDBColumn
        Caption = 'Completed Date'
        DataBinding.FieldName = 'woCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoShipped: TcxGridDBColumn
        Caption = 'WO Shipped'
        DataBinding.FieldName = 'woShipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoCancel: TcxGridDBColumn
        Caption = 'WO Cancelled Date'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrdersCancelledBy: TcxGridDBColumn
        Caption = 'WO Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllWorkOrdersCancelledReason: TcxGridDBColumn
        Caption = 'WO Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAllWorkOrderswoFinalizedDate: TcxGridDBColumn
        Caption = 'WO Finalized Date'
        DataBinding.FieldName = 'woFinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllWorkOrderswoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
    end
    object lvWO: TcxGridLevel
      GridView = tvWOProcess
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 658
    Height = 23
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 1
    Properties.Tabs.Strings = (
      'Contractors'
      'Workorder Process View'
      'Shop Complete'
      'Technicians Schedules'
      'Appt Scoring'
      'View All Workorders')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 658
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 776
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBackground
      Images = dmWorkorder.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TToolButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshGridClick
      end
      object btnResetGrid: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Grid'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetGridClick
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnNewWorkOrder: TToolButton
        Left = 305
        Top = 0
        Hint = 'Add a New Record...'
        Caption = 'btnNewWorkOrder'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewWorkOrderClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 352
        Top = 0
        Caption = 'btnExportToExcel'
        ImageIndex = 39
        OnClick = btnExportToExcelClick
      end
      object ToolButton7: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnToggleDataSets: TToolButton
        Left = 399
        Top = 0
        Caption = 'btnToggleDataSets'
        ImageIndex = 2
        OnClick = btnToggleDataSetsClick
      end
      object ToolButton6: TToolButton
        Left = 438
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnSearchPO: TToolButton
        Left = 446
        Top = 0
        Hint = 'PO# Search...'
        Caption = 'PO# Search'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSearchPOClick
      end
      object ToolButton10: TToolButton
        Left = 485
        Top = 0
        Width = 8
        Caption = 'ToolButton10'
        ImageIndex = 30
        Style = tbsSeparator
      end
      object btnPrintWOForm: TToolButton
        Left = 493
        Top = 0
        Hint = 'Print Work Order Form'
        Caption = 'Print Work Order Form'
        ImageIndex = 29
        OnClick = btnPrintWOFormClick
      end
      object ToolButton9: TToolButton
        Left = 532
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object rgData: TRadioGroup
        Left = 540
        Top = 0
        Width = 229
        Height = 38
        Color = clBtnFace
        Columns = 3
        ItemIndex = 0
        Items.Strings = (
          'Current'
          'Past Year'
          'Open All')
        ParentBackground = False
        ParentColor = False
        TabOrder = 0
        OnClick = rgDataClick
      end
    end
    object gbSearch: TGroupBox
      Left = 772
      Top = -1
      Width = 276
      Height = 40
      Caption = 'Search By'
      TabOrder = 1
      object Label1: TLabel
        Left = 11
        Top = 17
        Width = 25
        Height = 13
        Caption = 'Job#'
      end
      object Label2: TLabel
        Left = 144
        Top = 17
        Width = 26
        Height = 13
        Caption = 'WO#'
      end
      object edtJobNum: TcxCurrencyEdit
        Left = 42
        Top = 14
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DecimalPlaces = 0
        TabOrder = 0
        TextHint = 'Enter Job #'
        OnKeyDown = edtJobNumKeyDown
        Width = 81
      end
      object edtWONum: TcxCurrencyEdit
        Left = 176
        Top = 14
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DecimalPlaces = 0
        TabOrder = 1
        TextHint = 'Enter WO #'
        OnKeyDown = edtJobNumKeyDown
        Width = 81
      end
    end
    object btnMultiPrint: TButton
      Left = 1064
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Multi Print'
      TabOrder = 2
      OnClick = btnMultiPrintClick
    end
    object btnOpenItems: TButton
      Left = 1157
      Top = 9
      Width = 113
      Height = 25
      Caption = 'Job Open Line Items'
      TabOrder = 3
      OnClick = btnOpenItemsClick
    end
    object btnViewSalesCharges: TButton
      Left = 1287
      Top = 9
      Width = 137
      Height = 25
      Caption = 'View Sales Misc. Charges'
      TabOrder = 4
      OnClick = btnViewSalesChargesClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 492
    Top = 166
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 605
    Top = 166
  end
  inherited tmrCheckUpdate: TTimer
    Left = 378
    Top = 166
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = prntrLinkWoGrid
    Version = 0
    Left = 265
    Top = 166
    PixelsPerInch = 96
    object prntrLinkWoGrid: TdxGridReportLink
      Active = True
      Component = grdWO
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 250
      PrinterPage.GrayShading = True
      PrinterPage.Header = 250
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page # of Pages #]')
      PrinterPage.PageFooter.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageFooter.Font.Color = clWindowText
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Tahoma'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Work Order Grid')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clWindowText
      PrinterPage.PageHeader.Font.Height = -11
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = []
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'New Report'
      ReportDocument.CreationDate = 45736.611681886580000000
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clWindowText
      ReportTitle.Font.Height = -19
      ReportTitle.Font.Name = 'Times New Roman'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = []
      OptionsCards.Shadow.Color = clBlack
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object prntrFinishingQueue: TdxGridReportLink
      Active = True
      Component = grdWO
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 480
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 400
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]'
        '[Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Finishing Queue')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'New Report'
      ReportDocument.CreationDate = 45736.611681886580000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 151
    Top = 166
    PixelsPerInch = 96
    object styBKG_YELLOW: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styBKG_RED: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
    object styBKG_WHITE: TcxStyle
      AssignedValues = [svColor]
      Color = clCaptionText
    end
    object styEvenRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object Finish_White: TcxStyle
      AssignedValues = [svColor]
      Color = clWhite
    end
    object Finish_Grey: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styClosed: TcxStyle
      AssignedValues = [svColor]
      Color = 11777023
    end
    object styOpen: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object cxGridBandedTableViewStyleSheet1: TcxGridBandedTableViewStyleSheet
      BuiltIn = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel Files|*.xlsx'
    FilterIndex = 0
    Left = 719
    Top = 166
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdWO
    PopupMenus = <>
    Left = 832
    Top = 166
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 34
    Top = 230
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object WorkorderFollowUpReport1: TMenuItem
        Caption = 'CS Follow-Ups'
        OnClick = WorkorderFollowUpReport1Click
      end
      object DoorOrders1: TMenuItem
        Caption = 'Door Orders'
        OnClick = DoorOrders1Click
      end
      object CSApptScorecard1: TMenuItem
        Caption = 'CS Scorecard'
        OnClick = CSApptScorecard1Click
      end
      object RequestsforAction1: TMenuItem
        Caption = 'Requests for Action'
        OnClick = RequestsforAction1Click
      end
    end
    object ScanUtils1: TMenuItem
      Caption = 'Scan Utils'
      object N1: TMenuItem
        Caption = '-'
      end
      object DefaultPrinters1: TMenuItem
        Caption = 'Default Printers'
        OnClick = DefaultPrinters1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object WorkOrderCategories1: TMenuItem
        Caption = 'Work Order Categories'
        OnClick = WorkOrderCategories1Click
      end
      object WorkOrderClasses1: TMenuItem
        Caption = 'Work Order Classes'
        OnClick = WorkOrderClasses1Click
      end
      object WorkOrderCancelReasons1: TMenuItem
        Caption = 'Work Order Cancel Reasons'
        OnClick = WorkOrderCancelReasons1Click
      end
    end
  end
  object pmScoreCards: TPopupMenu
    Left = 224
    Top = 256
    object Scorecard1: TMenuItem
      Caption = 'Scorecard'
      OnClick = Scorecard1Click
    end
  end
  object updWorkOrderSort: TADOCommand
    CommandText = 
      'UPDATE Workorder SET Sort = 3 WHERE ((STAGE = '#39'6 - Completed'#39') O' +
      'R (STAGE = '#39'7 - Cancelled'#39'))'#13#10#13#10'UPDATE Workorder SET Sort = 2 WH' +
      'ERE ((STAGE <> '#39'6 - Completed'#39') OR (STAGE <> '#39'7 - Cancelled'#39'))'#13#10 +
      #13#10'UPDATE Workorder SET Sort = 1 WHERE ((Request_Turned_In <> '#39#39')' +
      ' AND (Stage = '#39'1 - Customer Requests'#39'))'#13#10#13#10'UPDATE Workorder SET ' +
      'Sort = 0 WHERE ((Request_Turned_In <> '#39#39') AND (Stage = '#39'1 - Cust' +
      'omer Requests'#39'))'#13#10#13#10#13#10'UPDATE workorder SET sort = 0'#13#10'FROM workor' +
      'der WO'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = WO.woJobID'#13#10'WHERE WO' +
      '.woclass = '#39'shop'#39#13#10#9'AND JD.Shipped IS NOT NULL '#13#10#9'AND CONVERT(VA' +
      'RCHAR(20),JD.Shipped,120) < CONVERT(VARCHAR(20),GETDATE(),120)'
    Connection = dmWorkorder.dbMPCS
    Parameters = <>
    Left = 104
    Top = 256
  end
  object qryFindWONum: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ID INT = :ID'#13#10'DECLARE @LOOKFOR VARCHAR(10) = :LookFor'#13#10 +
      #13#10'SELECT DISTINCT '#13#10#9'CASE '#13#10#9#9'WHEN @LOOKFOR = '#39'Job'#39' THEN JobNum'#13 +
      #10#9#9'WHEN @LOOKFOR = '#39'WO'#39' THEN ID'#13#10#9' END AS ID'#13#10#9' ,CASE WHEN @LOOK' +
      'FOR = '#39'WO'#39' THEN woJobID ELSE NULL END AS JobID'#13#10'FROM workorder'#13#10 +
      'WHERE (JobNum = @ID AND @LOOKFOR = '#39'Job'#39') OR'#13#10#9'(WONum = @ID AND ' +
      '@LOOKFOR = '#39'WO'#39')'#13#10
    Parameters = <
      item
        Name = 'ID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LookFor'
        DataType = ftString
        Size = 10
        Value = Null
      end>
    Left = 104
    Top = 320
  end
  object qryWOFound: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10'      WO.woJobID'#13#10'      ,WO.WoNum'#13#10'      ,WO.ID'#13#10'      ' +
      ',WO.pd_LinkToBuilderPO'#13#10'FROM Workorder WO'#13#10'WHERE WO.WoNum = :WON' +
      'um'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 224
    Top = 320
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 104
    Top = 384
  end
  object frxWOOrders: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 44454.540459768500000000
    ReportOptions.LastChange = 44455.425632951400000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 496
    Top = 408
    Datasets = <
      item
        DataSet = frxDBMultiPrint
        DataSetName = 'frxDBMultiPrint'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 219.212740000000000000
        Top = 18.897650000000000000
        Width = 1018.205382000000000000
        object Shape16: TfrxShapeView
          AllowVectorExport = True
          Left = 636.740570000000000000
          Top = 201.315090000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape11: TfrxShapeView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Top = 201.315090000000000000
          Width = 264.567100000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 186.196970000000000000
          Width = 1016.693570000000000000
          Height = 30.236240000000000000
          Frame.Typ = []
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 15.118120000000000000
          Top = 5.000000000000000000
          Width = 971.339210000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Service Work Order')
          ParentFont = False
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 1016.693570000000000000
          Height = 173.858380000000000000
          Frame.Typ = []
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 151.181200000000000000
          Top = 86.267780000000000000
          Width = 718.110700000000000000
          Height = 30.236240000000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 8.677180000000000000
          Top = 15.015770000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'WO #')
          ParentFont = False
        end
        object frxDBMultiPrintwonum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 67.149660000000000000
          Top = 15.015770000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataField = 'wonum'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."wonum"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 8.677180000000000000
          Top = 36.311070000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 227.551330000000000000
          Top = 36.311070000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Contractor')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 638.740570000000000000
          Top = 36.311070000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job Name')
          ParentFont = False
        end
        object frxDBMultiPrintJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 67.149660000000000000
          Top = 36.311070000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataField = 'JobNumPart'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."JobNumPart"]')
          ParentFont = False
        end
        object frxDBMultiPrintContractor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 313.700990000000000000
          Top = 36.311070000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          DataField = 'Contractor'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."Contractor"]')
          ParentFont = False
        end
        object frxDBMultiPrintJob_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 704.110700000000000000
          Top = 36.311070000000000000
          Width = 309.921240310000000000
          Height = 18.897650000000000000
          DataField = 'Job_Name'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."Job_Name"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 4.897650000000000000
          Top = 57.606370000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Street #')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 227.551330000000000000
          Top = 57.606370000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Street Name')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 637.504330000000000000
          Top = 57.606370000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City')
          ParentFont = False
        end
        object frxDBMultiPrintStreet_Num: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 67.149660000000000000
          Top = 57.606370000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'Street_Num'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Street_Num"]')
          ParentFont = False
        end
        object frxDBMultiPrintStreet_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 313.700990000000000000
          Top = 57.606370000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          DataField = 'Street_Name'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."Street_Name"]')
          ParentFont = False
        end
        object frxDBMultiPrintJob_Location: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 704.110700000000000000
          Top = 57.606370000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          DataField = 'Job_Location'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."Job_Location"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 226.771800000000000000
          Top = 86.267780000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'First Name')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 351.496290000000000000
          Top = 86.267780000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Last Name')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 472.441250000000000000
          Top = 86.267780000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Office #')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 600.945270000000000000
          Top = 86.267780000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Cell #')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 752.126470000000000000
          Top = 86.267780000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Home #')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 160.858380000000000000
          Top = 99.385900000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Contact')
          ParentFont = False
        end
        object frxDBMultiPrintFirst_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 99.944960000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataField = 'First_Name'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."First_Name"]')
          ParentFont = False
        end
        object frxDBMultiPrintLast_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 338.141930000000000000
          Top = 99.944960000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'Last_Name'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Last_Name"]')
          ParentFont = False
        end
        object frxDBMultiPrintPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 464.882190000000000000
          Top = 99.944960000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataField = 'Phone'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Phone"]')
          ParentFont = False
        end
        object frxDBMultiPrintCell: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 589.606680000000000000
          Top = 99.944960000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DataField = 'Cell'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Cell"]')
          ParentFont = False
        end
        object frxDBMultiPrintHomePhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 725.669760000000000000
          Top = 99.944960000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataField = 'HomePhone'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."HomePhone"]')
          ParentFont = False
        end
        object frxDBMultiPrintwoPartsNeededHeader: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 14.338590000000000000
          Top = 121.283550000000000000
          Width = 986.457330000000000000
          Height = 18.897650000000000000
          DataField = 'woPartsNeededHeader'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."woPartsNeededHeader"]')
        end
        object frxDBMultiPrintWrittenBy: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 143.622140000000000000
          Top = 151.181200000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          DataField = 'WrittenBy'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."WrittenBy"]')
          ParentFont = False
        end
        object frxDBMultiPrintwoManagerAuth: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 589.606680000000000000
          Top = 151.181200000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DataField = 'woManagerAuth'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."woManagerAuth"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 60.472480000000000000
          Top = 151.181200000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Written By')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 487.779840000000000000
          Top = 151.181200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Manager Auth')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 150.960730000000000000
          Top = 99.944960000000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 121.944960000000000000
          Width = 994.016390000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 200.756030000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Type')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 200.756030000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 78.826840000000000000
          Top = 200.756030000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Category')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 139.417440000000000000
          Top = 200.756030000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Parts')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 400.764070000000000000
          Top = 200.756030000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Wood Type')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 473.134200000000000000
          Top = 200.756030000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Finish Type')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 545.283860000000000000
          Top = 200.756030000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Finish Color')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 639.787880000000000000
          Top = 201.315090000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 601.874460000000000000
          Top = 200.756030000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 692.685530000000000000
          Top = 200.756030000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'By')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 746.158010000000000000
          Top = 200.756030000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Code')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 801.260360000000000000
          Top = 200.756030000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 839.173780000000000000
          Top = 200.756030000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 892.071430000000000000
          Top = 200.756030000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'By')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 601.724800000000000000
          Top = 187.637910000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Completed')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 801.260360000000000000
          Top = 187.637910000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Shipped')
          ParentFont = False
        end
        object Shape8: TfrxShapeView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 201.315090000000000000
          Width = 44.598427640000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape9: TfrxShapeView
          AllowVectorExport = True
          Left = 45.574830000000000000
          Top = 201.315090000000000000
          Width = 29.480314960000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape10: TfrxShapeView
          AllowVectorExport = True
          Left = 75.590600000000000000
          Top = 201.315090000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape12: TfrxShapeView
          AllowVectorExport = True
          Left = 400.630180000000000000
          Top = 201.315090000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape13: TfrxShapeView
          AllowVectorExport = True
          Left = 471.661720000000000000
          Top = 201.315090000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape14: TfrxShapeView
          AllowVectorExport = True
          Left = 543.252320000000000000
          Top = 201.315090000000000000
          Width = 57.448818897637800000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape15: TfrxShapeView
          AllowVectorExport = True
          Left = 601.165740000000000000
          Top = 201.315090000000000000
          Width = 36.283464570000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape17: TfrxShapeView
          AllowVectorExport = True
          Left = 689.874460000000000000
          Top = 201.315090000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape18: TfrxShapeView
          AllowVectorExport = True
          Left = 743.008350000000000000
          Top = 201.315090000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape19: TfrxShapeView
          AllowVectorExport = True
          Left = 800.125984250000000000
          Top = 201.315090000000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape20: TfrxShapeView
          AllowVectorExport = True
          Left = 837.835190000000000000
          Top = 201.315090000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape21: TfrxShapeView
          AllowVectorExport = True
          Left = 890.969080000000000000
          Top = 201.315090000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape22: TfrxShapeView
          AllowVectorExport = True
          Left = 601.165740000000000000
          Top = 186.196970000000000000
          Width = 142.488188980000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Shape23: TfrxShapeView
          AllowVectorExport = True
          Left = 800.125984250000000000
          Top = 186.196970000000000000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Frame.Typ = []
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 744.669760000000000000
          Top = 187.976500000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Location')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 943.102970000000000000
          Top = 188.976500000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Scanned')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 943.102970000000000000
          Top = 201.094620000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Comments')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779530000000000000
        Top = 298.582870000000000000
        Width = 1018.205382000000000000
        Condition = 'frxDBMultiPrint."wonum"'
        StartNewPage = True
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236240000000000000
        Top = 325.039580000000000000
        Width = 1018.205382000000000000
        DataSet = frxDBMultiPrint
        DataSetName = 'frxDBMultiPrint'
        KeepTogether = True
        RowCount = 0
        object frxDBMultiPrintType: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 0.015770000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataField = 'Type'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Type"]')
          ParentFont = False
        end
        object frxDBMultiPrintQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 46.252010000000000000
          Top = 0.015770000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          DataField = 'Quantity'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Quantity"]')
          ParentFont = False
        end
        object frxDBMultiPrintCategory: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 77.826840000000000000
          Top = 0.015770000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataField = 'Category'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Category"]')
          ParentFont = False
        end
        object frxDBMultiPrintParts: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 141.196970000000000000
          Top = 0.015770000000000000
          Width = 257.008040000000000000
          Height = 22.677180000000000000
          DataField = 'Parts'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBMultiPrint."Parts"]')
          ParentFont = False
        end
        object frxDBMultiPrintWood_Type: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 400.764070000000000000
          Top = 0.015770000000000000
          Width = 68.031540000000000000
          Height = 22.677180000000000000
          DataField = 'Wood_Type'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Wood_Type"]')
          ParentFont = False
        end
        object frxDBMultiPrintFinish_Type: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 474.134200000000000000
          Top = 0.015770000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          DataField = 'Finish_Type'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Finish_Type"]')
          ParentFont = False
        end
        object frxDBMultiPrintFinish_Color: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 545.283860000000000000
          Top = 0.015770000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          DataField = 'Finish_Color'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."Finish_Color"]')
          ParentFont = False
        end
        object frxDBMultiPrintCompletedQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 601.874460000000000000
          Top = 0.015770000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataField = 'CompletedQty'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."CompletedQty"]')
          ParentFont = False
        end
        object frxDBMultiPrintCompletedDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 639.787880000000000000
          Top = 0.015770000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."CompletedDate"]')
          ParentFont = False
        end
        object frxDBMultiPrintCompletedBy: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 692.685530000000000000
          Top = 0.015770000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'CompletedBy'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."CompletedBy"]')
          ParentFont = False
        end
        object frxDBMultiPrintLocationCode: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 745.937540000000000000
          Top = 0.015770000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataField = 'LocationCode'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."LocationCode"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 801.039890000000000000
          Top = 0.015770000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataField = 'ShippedQty'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."ShippedQty"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 838.953310000000000000
          Top = 0.015770000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."ShippedDate"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 891.850960000000000000
          Top = 0.015770000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'ShippedBy'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."ShippedBy"]')
          ParentFont = False
        end
        object frxDBMultiPrintWOScannedComment: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 948.662030000000000000
          Width = 64.252010000000000000
          Height = 26.456710000000000000
          DataField = 'WOScannedComment'
          DataSet = frxDBMultiPrint
          DataSetName = 'frxDBMultiPrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBMultiPrint."WOScannedComment"]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 26.015770000000000000
          Width = 1016.692913385830000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = -6.047244090000000000
          Height = 30.992125980000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 1016.914040000000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 45.377957640000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 75.055144960000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 136.063080000000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 400.630180000000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 472.441250000000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 543.472790000000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 600.945270000000000000
          Top = -6.047244094488190000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 637.449204570000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line13: TfrxLineView
          AllowVectorExport = True
          Left = 689.874460000000000000
          Top = -6.047244094488190000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 743.008350000000000000
          Top = -6.047244094488190000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 800.125984250000000000
          Top = -6.047244094488190000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 837.835190000000000000
          Top = -6.047244094488190000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 890.969080000000000000
          Top = -6.047244094488190000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 943.882500000000000000
          Top = -6.047244090000000000
          Height = 30.614173230000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
    end
  end
  object frxDBMultiPrint: TfrxDBDataset
    UserName = 'frxDBMultiPrint'
    CloseDataSource = False
    DataSource = dsMultiPrint
    BCDToCurrency = False
    DataSetOptions = []
    Left = 496
    Top = 464
  end
  object qryMultiPrint: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @WOLIST VARCHAR(400) = :woList'#13#10'DECLARE @SQL VARCHAR(MAX' +
      ')'#13#10#13#10'SET @WOLIST = REPLACE(@WOLIST,'#39'"'#39','#39#39#39#39')'#13#10#13#10'SET @SQL ='#13#10#9#9#39'S' +
      'ELECT '#13#10#9#9#9'W.wonum'#13#10#9#9#9',W.JobNum'#13#10#9#9#9',W.Part'#13#10#9#9#9',CASE WHEN LEN(' +
      'W.PART) = 0 THEN CAST(W.JobNum AS VARCHAR(10)) ELSE CAST(W.JobNu' +
      'm AS VARCHAR(10))+'#39#39'-'#39#39'+W.Part END AS JobNumPart'#13#10#9#9#9',W.Street_N' +
      'um'#13#10#9#9#9',W.Street_Name'#13#10#9#9#9',W.Contractor'#13#10#9#9#9',W.Job_Name'#13#10#9#9#9',W.J' +
      'ob_Location'#13#10#9#9#9',W.woPartsNeededHeader'#13#10#9#9#9',LC.First_Name'#13#10#9#9#9',L' +
      'C.Last_Name'#13#10#9#9#9',LC.Phone'#13#10#9#9#9',LC.Cell'#13#10#9#9#9',LC.HomePhone'#13#10#9#9#9',W.' +
      'woshippedby AS WrittenBy'#13#10#9#9#9',W.woManagerAuth'#13#10#9#9#9',WI.Type'#13#10#9#9#9',' +
      'WI.Quantity'#13#10#9#9#9',WI.Category'#13#10#9#9#9',WI.Parts'#13#10#9#9#9',WI.Instructions'#13 +
      #10#9#9#9',WI.Wood_Type'#13#10#9#9#9',WI.Finish_Type'#13#10#9#9#9',WI.Finish_Color'#13#10#9#9#9',' +
      'WC.CompletedQty'#13#10#9#9#9',FORMAT(WC.CompletedDate,N'#39#39'MM/dd/yy hh:mm t' +
      't'#39#39')  AS CompletedDate'#13#10#9#9#9',WC.CompletedBy'#13#10#9#9#9',WC.LocationCode'#13 +
      #10#9#9#9',WS.ShippedQty'#13#10#9#9#9',FORMAT(WS.ShippedDate,N'#39#39'MM/dd/yy hh:mm ' +
      'tt'#39#39') AS ShippedDate'#13#10#9#9#9',WS.ShippedBy'#13#10#9#9#9',SC.WOScannedComment'#13 +
      #10#9#9'FROM WorkOrder_View W '#13#10#9#9#9'LEFT OUTER JOIN workorder_instruct' +
      'ions WI ON WI.wonum = W.wonum'#13#10#9#9#9'LEFT OUTER JOIN Leads_Contacts' +
      ' LC ON LC.ID = W.Role_CustomerService'#13#10#9#9#9'LEFT OUTER JOIN Workor' +
      'der_Completed WC ON WC.WOID = WI.ID'#13#10#9#9#9'LEFT OUTER JOIN Workorde' +
      'r_Ship WS ON WS.WOID = WI.ID'#13#10#9#9#9'LEFT OUTER JOIN Workorder_Scann' +
      'ed_Comment SC ON SC.WOID = WI.ID'#13#10#9#9'WHERE W.wonum IN ('#39'+@WOLIST+' +
      #39')'#13#10#9#9'ORDER BY W.wonum '#39#13#10'EXEC  (@SQL)'#13#10
    Parameters = <
      item
        Name = 'woList'
        DataType = ftString
        Size = 31
        Value = '"72660","75800","75434","76657"'
      end>
    Left = 496
    Top = 520
  end
  object dsMultiPrint: TDataSource
    DataSet = qryMultiPrint
    Left = 496
    Top = 576
  end
  object updBinStatus: TADOCommand
    CommandText = 
      'WITH WOStatus(WoNum, Status) AS '#13#10#9'('#13#10#9#9'SELECT '#13#10#9#9#9'w.wonum'#13#10#9#9#9 +
      ',CASE '#13#10#9#9#9#9'WHEN COUNT(WI.ID) = SUM(CASE WHEN WC.CompletedDate I' +
      'S NOT NULL THEN 1 ELSE 0 END) THEN '#39'Completed'#39' '#13#10#9#9#9#9'WHEN SUM(CA' +
      'SE WHEN WC.CompletedDate IS NOT NULL THEN 1 ELSE 0 END) > 0 THEN' +
      ' '#39'Partial'#39' '#13#10#9#9#9'END'#13#10#9#9'FROM workorder W'#13#10#9#9#9'LEFT OUTER JOIN work' +
      'order_instructions WI ON WI.wonum = W.wonum and ISNULL(wi.Quanti' +
      'ty,0) > 0'#13#10#9#9#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID ' +
      '= WI.ID'#13#10#9#9'WHERE (LEN(ISNULL(W.wobinnum,'#39#39')) = 0 OR W.wobinnum =' +
      ' '#39'Partial'#39')'#13#10#9#9'GROUP BY W.wonum, W.wobinnum'#13#10#9#9'HAVING COUNT(WI.I' +
      'D) > 0 '#13#10#9#9#9'AND '#13#10#9#9#9'LEN(CASE '#13#10#9#9#9#9'WHEN COUNT(WI.ID) = SUM(CASE' +
      ' WHEN WC.CompletedDate IS NOT NULL THEN 1 ELSE 0 END) THEN '#39'Comp' +
      'leted'#39' '#13#10#9#9#9#9'WHEN SUM(CASE WHEN WC.CompletedDate IS NOT NULL THE' +
      'N 1 ELSE 0 END) > 0 THEN '#39'Partial'#39' '#13#10#9#9#9'END) <>  0'#13#10#9')'#13#10#13#10#9'UPDAT' +
      'E WorkOrder SET wobinnum = WOS.Status'#13#10#9'FROM workorder W'#13#10#9#9'INNE' +
      'R JOIN WOStatus WOS ON WOS.WoNum = W.wonum '
    Connection = dmWorkorder.dbMPCS
    Parameters = <>
    Left = 736
    Top = 352
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 28835944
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
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 106
    Top = 492
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupThisColumnByYear1Click
    end
  end
end
