inherited frmPurchaseOrders: TfrmPurchaseOrders
  Left = 663
  Top = 236
  Caption = 'Purchase Order Form'
  ClientHeight = 338
  Menu = MainMenu1
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 770
  end
  object grdPO: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 278
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdPOActiveTabChanged
    ExplicitWidth = 1505
    ExplicitHeight = 729
    object tvAllPO: TcxGridDBTableView
      OnDblClick = tvAllPODblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvAllPOEditing
      DataController.DataSource = dsAllPO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvAllPOPONumMain
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvAllPOAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvAllPOPONumMain
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvAllPOAmount
        end>
      DataController.OnCompare = tvAllPODataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvAllPOCustomDrawGroupCell
      object tvAllPOPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 55
      end
      object tvAllPOPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAllPOSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAllPOJobNumPart: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAllPODate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAllPOIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAllPOPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvAllPOPOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvAllPOJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAllPOContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPOJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAllPOJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPOPCTJobRep: TcxGridDBColumn
        Caption = 'PCT Job Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAllPOPDSJobRep: TcxGridDBColumn
        Caption = 'PDS Job Rep'
        DataBinding.FieldName = 'PDSJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAllPOTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAllPOProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAllPODepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAllPODescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvAllPOPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAllPOShippedDate: TcxGridDBColumn
        Caption = 'Product Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOInstallCompleted: TcxGridDBColumn
        Caption = 'Product Install Date'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllPOApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAllPOJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        Width = 250
      end
      object tvAllPOActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvAllPOExceptionResolved: TcxGridDBColumn
        Caption = 'Exception Resolved'
        DataBinding.FieldName = 'ExceptionResolved'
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
      end
      object tvAllPOExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAllPOExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 150
      end
      object tvAllPOInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOCostDate: TcxGridDBColumn
        Caption = 'Accured Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAllPOCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAllPOCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvAllPOWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllPOProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object tvPCTPO: TcxGridDBTableView
      OnDblClick = tvPCTPODblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvPCTPOEditing
      DataController.DataSource = dsPCTPO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvPCTPOPO_Num
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvPCTPOAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvPCTPOPO_Num
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvPCTPOAmount
        end>
      DataController.OnCompare = tvPCTPODataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPCTPOCustomDrawGroupCell
      object tvPCTPODate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPCTPOIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCTPOPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 55
      end
      object tvPCTPOPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Width = 55
      end
      object tvPCTPOSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPCTPOSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPCTPOPOType: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvPCTPOJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOJobNumPart: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPCTPOJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPCTPOContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPCTPOJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCTPOJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPCTPOPCTJobRep: TcxGridDBColumn
        Caption = 'PCT Job Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPCTPOPDSJobRep: TcxGridDBColumn
        Caption = 'PDS Job Rep'
        DataBinding.FieldName = 'PDSJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPCTPOVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPCTPOVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPCTPODepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPCTPODescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPCTPOShippedDate: TcxGridDBColumn
        Caption = 'Product Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPCTPOAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCTPOApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPCTPOApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvPCTPOJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 250
      end
      object tvPCTPOWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTPOCostDate: TcxGridDBColumn
        Caption = 'Accured Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPCTPOPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
    end
    object tvSS: TcxGridDBTableView
      OnDblClick = tvSSDblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvSSEditing
      DataController.DataSource = dsSolidSurfacePO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvSSPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvSSPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSAmount
        end>
      DataController.OnCompare = tvPDSPODataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSSCustomDrawGroupCell
      object tvSSPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSSSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSSIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSSActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSSPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvSSPOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvSSJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvSSContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvSSJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSSJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSSPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSPDSJobRep: TcxGridDBColumn
        Caption = 'SS. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSSProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSSCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Solid Surface Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvSSShippedDate: TcxGridDBColumn
        Caption = 'Solid Surface Delivery Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSSInstallCompleted: TcxGridDBColumn
        Caption = 'Solid Surface Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSSExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 140
      end
      object tvSSInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSInstallAccrueMatch: TcxGridDBColumn
        Caption = 'Installed / Accrued Match'
        DataBinding.FieldName = 'InstallAccrueMatch'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSCostDate: TcxGridDBColumn
        Caption = 'PO Accrued  Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSAccruedDate: TcxGridDBColumn
        Caption = 'Calc. Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvSSPOComplete: TcxGridDBColumn
        Caption = 'PO Order Complete'
        DataBinding.FieldName = 'POComplete'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSSJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 236
      end
      object tvSSExceptionResolved: TcxGridDBColumn
        DataBinding.FieldName = 'ExceptionResolved'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvSSExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvSSAdjustmentReason: TcxGridDBColumn
        Caption = 'Adjustment Reason'
        DataBinding.FieldName = 'AdjustmentReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSSCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSSCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSSWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvApp: TcxGridDBTableView
      OnDblClick = tvAppDblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvAppEditing
      DataController.DataSource = dsAppliancePO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAppPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvAppAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAppPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvAppAmount
        end>
      DataController.OnCompare = tvAppDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvAppCustomDrawGroupCell
      object tvAppPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppSplitNumber: TcxGridDBColumn
        Caption = 'PO'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAppSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAppDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAppIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAppActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvAppPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvAppPOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvAppJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAppContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvAppJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAppJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvAppPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAppPDSJobRep: TcxGridDBColumn
        Caption = 'App. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvAppTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAppProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvAppCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Appliance Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvAppShippedDate: TcxGridDBColumn
        Caption = 'Appliance Delivery Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppInstallCompleted: TcxGridDBColumn
        Caption = 'Appliance Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvAppExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 140
      end
      object tvAppInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppInstallAccrueMatch: TcxGridDBColumn
        Caption = 'Installed / Accrued Match'
        DataBinding.FieldName = 'InstallAccrueMatch'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppCostDate: TcxGridDBColumn
        Caption = 'PO Accrued  Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppAccruedDate: TcxGridDBColumn
        Caption = 'Calc. Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppApprovedDate: TcxGridDBColumn
        Caption = 'Cost Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppApprovedBy: TcxGridDBColumn
        Caption = 'Cost Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvAppPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvAppPOComplete: TcxGridDBColumn
        Caption = 'PO Order Complete'
        DataBinding.FieldName = 'POComplete'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
      end
      object tvAppAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAppJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 250
      end
      object tvAppExceptionResolved: TcxGridDBColumn
        DataBinding.FieldName = 'ExceptionResolved'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvAppExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvAppAdjustmentReason: TcxGridDBColumn
        Caption = 'Adjustment Reason'
        DataBinding.FieldName = 'AdjustmentReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAppCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAppCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 75
      end
      object tvAppCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
      end
      object tvAppWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAppWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvFL: TcxGridDBTableView
      OnDblClick = tvFLDblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvFLEditing
      DataController.DataSource = dsFloorPO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvFLPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvFLPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLAmount
        end>
      DataController.OnCompare = tvTLDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvFLCustomDrawGroupCell
      object tvFLPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFLSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFLIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFLActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvFLPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvFLPOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvFLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvFLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFLJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLPDSJobRep: TcxGridDBColumn
        Caption = 'FL. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFLProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFLCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Tile Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvFLShippedDate: TcxGridDBColumn
        Caption = 'Delivered Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLInstallCompleted: TcxGridDBColumn
        Caption = 'Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvFLExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 140
      end
      object tvFLInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLInstallAccrueMatch: TcxGridDBColumn
        Caption = 'Installed / Accrued Match'
        DataBinding.FieldName = 'InstallAccrueMatch'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLCostDate: TcxGridDBColumn
        Caption = 'Cost Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLAccruedDate: TcxGridDBColumn
        Caption = 'Calc. Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvFLPOComplete: TcxGridDBColumn
        DataBinding.FieldName = 'POComplete'
      end
      object tvFLAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFLJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 250
      end
      object tvFLExceptionResolved: TcxGridDBColumn
        DataBinding.FieldName = 'ExceptionResolved'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFLExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvFLAdjustmentReason: TcxGridDBColumn
        Caption = 'Adjustment Reason'
        DataBinding.FieldName = 'AdjustmentReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFLPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvFLCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFLCancelledBy: TcxGridDBColumn
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFLWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvDS: TcxGridDBTableView
      OnDblClick = tvDSDblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvDSEditing
      DataController.DataSource = dsDesign
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvDSPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvDSPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSAmount
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      object tvDSPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDSSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDSDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvDSIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDSPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDSActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvDSPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvDSPOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvDSJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvDSContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvDSJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDSJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvDSPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDSPDSJobRep: TcxGridDBColumn
        Caption = 'SS. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDSTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDSProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDSCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Design Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
      end
      object tvDSShippedDate: TcxGridDBColumn
        Caption = 'Design Finalized Date'
        DataBinding.FieldName = 'FinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvDSInstallCompleted: TcxGridDBColumn
        Caption = 'Design Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDSExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 140
      end
      object tvDSInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSInstallAccrueMatch: TcxGridDBColumn
        Caption = 'Installed / Accrued Match'
        DataBinding.FieldName = 'InstallAccrueMatch'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDSCostDate: TcxGridDBColumn
        Caption = 'PO Accrued  Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvDSAccruedDate: TcxGridDBColumn
        Caption = 'Calc. Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDSApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvDSApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvDSPOComplete: TcxGridDBColumn
        Caption = 'PO Order Complete'
        DataBinding.FieldName = 'POComplete'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDSAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDSJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 236
      end
      object tvDSExceptionResolved: TcxGridDBColumn
        DataBinding.FieldName = 'ExceptionResolved'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDSExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvDSExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvDSAdjustmentReason: TcxGridDBColumn
        Caption = 'Adjustment Reason'
        DataBinding.FieldName = 'AdjustmentReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDSPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvDSCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDSCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvDSCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvDSWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvWC: TcxGridDBTableView
      OnDblClick = tvWCDblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvWCEditing
      DataController.DataSource = dsWindow
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvWCPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvWCPONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCAmount
        end>
      DataController.OnCompare = tvWCDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvWCCustomDrawGroupCell
      object tvWCPO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvWCSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWCDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvWCIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWCActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvWCPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvWCPOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvWCJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvWCContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvWCJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWCJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWCPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWCPDSJobRep: TcxGridDBColumn
        Caption = 'SS. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWCVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvWCProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvWCCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Window Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvWCShippedDate: TcxGridDBColumn
        Caption = 'Window Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCInstallCompleted: TcxGridDBColumn
        Caption = 'Window Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvWCExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 140
      end
      object tvWCInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCInstallAccrueMatch: TcxGridDBColumn
        Caption = 'Installed / Accrued Match'
        DataBinding.FieldName = 'InstallAccrueMatch'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCCostDate: TcxGridDBColumn
        Caption = 'PO Accrued  Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCAccruedDate: TcxGridDBColumn
        Caption = 'Calc. Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvWCPOComplete: TcxGridDBColumn
        Caption = 'PO Order Complete'
        DataBinding.FieldName = 'POComplete'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWCJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 236
      end
      object tvWCExceptionResolved: TcxGridDBColumn
        DataBinding.FieldName = 'ExceptionResolved'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWCExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvWCAdjustmentReason: TcxGridDBColumn
        Caption = 'Adjustment Reason'
        DataBinding.FieldName = 'AdjustmentReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWCPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvWCCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWCCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWCWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        Width = 75
      end
    end
    object tvPDSPO: TcxGridDBTableView
      OnDblClick = tvPDSPODblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvPDSPOEditing
      DataController.DataSource = dsPDSPO
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvPDSPOPONumMain
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPOAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvPDSPOPONumMain
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvPDSPOAmount
        end>
      DataController.OnCompare = tvPDSPODataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPDSPOCustomDrawGroupCell
      object tvPDSPODate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPDSPOIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSPOPONum: TcxGridDBColumn
        Caption = 'POID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPDSPOPONumMain: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 55
      end
      object tvPDSPOSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPDSPOSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPOPOType: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvPDSPOJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOJobNumPart: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPDSPOJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPDSPOContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPDSPOJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSPOJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPDSPOCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPOProductSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPOVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOTypeInVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPOVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPODepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPDSPODescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPDSPOProductStage: TcxGridDBColumn
        Caption = 'Product Stage'
        DataBinding.FieldName = 'ProductStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPDSPOProductStageDate: TcxGridDBColumn
        Caption = 'Product Stage Date'
        DataBinding.FieldName = 'ProductStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOShippedDate: TcxGridDBColumn
        Caption = 'Product Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOJobInstallComplete: TcxGridDBColumn
        Caption = 'Product Install Date'
        DataBinding.FieldName = 'JobInstallComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPDSPOApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvPDSPOAutoAccruedDate: TcxGridDBColumn
        Caption = 'Auto Accrued Date'
        DataBinding.FieldName = 'AutoAccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOCostDate: TcxGridDBColumn
        Caption = 'Accured Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOWOCompleteDate: TcxGridDBColumn
        Caption = 'WO Complete Date'
        DataBinding.FieldName = 'WOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSPOWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPDSPOProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object tvMiscCharge: TcxGridDBTableView
      OnDblClick = tvMiscChargeDblClick
      OnMouseDown = tvAllPOMouseDown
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
      OnEditing = tvMiscChargeEditing
      DataController.DataSource = dsMiscCharge
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvMiscChargePONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvMiscChargeAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvMiscChargePONumMain
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvMiscChargeAmount
        end>
      DataController.OnCompare = tvMiscChargeDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmPurchaseOrders.styOddRow
      OnCustomDrawColumnHeader = tvAllPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvMiscChargeCustomDrawGroupCell
      object tvMiscChargePO_Num: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargePONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeSplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMiscChargeSplitCount: TcxGridDBColumn
        Caption = 'PO Part'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMiscChargeDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMiscChargeIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargePOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMiscChargeActionNeeded: TcxGridDBColumn
        Caption = 'PO Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvMiscChargePOWOActionNeeded: TcxGridDBColumn
        Caption = 'Action Needed'
        DataBinding.FieldName = 'POWOActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvMiscChargePOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvMiscChargePOType: TcxGridDBColumn
        Caption = 'PCT / PDS'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvAllPOProductLineStylesGetContentStyle
        Width = 75
      end
      object tvMiscChargeJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMiscChargeContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvMiscChargeJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMiscChargeJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMiscChargePCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMiscChargePDSJobRep: TcxGridDBColumn
        Caption = 'SS. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMiscChargeVendor: TcxGridDBColumn
        Caption = 'Type In Vendor'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvMiscChargeCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeCompleteDate: TcxGridDBColumn
        Caption = 'Misc. Charge Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvMiscChargeProductLineVendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvMiscChargeCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Window Committed Delivery Date'
        DataBinding.FieldName = 'CommittedDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvMiscChargeShippedDate: TcxGridDBColumn
        Caption = 'Window Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeInstallCompleted: TcxGridDBColumn
        Caption = 'Window Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvMiscChargeExceptionReason: TcxGridDBColumn
        Caption = 'Exception Reason'
        DataBinding.FieldName = 'ExceptionReason'
        Visible = False
        Width = 140
      end
      object tvMiscChargeInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeInstallAccrueMatch: TcxGridDBColumn
        Caption = 'Installed / Accrued Match'
        DataBinding.FieldName = 'InstallAccrueMatch'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeCostDate: TcxGridDBColumn
        Caption = 'PO Accrued  Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeAccruedDate: TcxGridDBColumn
        Caption = 'Calc. Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ApprovedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ApprovedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvMiscChargePOComplete: TcxGridDBColumn
        Caption = 'PO Order Complete'
        DataBinding.FieldName = 'POComplete'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMiscChargeJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 236
      end
      object tvMiscChargeExceptionResolved: TcxGridDBColumn
        DataBinding.FieldName = 'ExceptionResolved'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMiscChargeExceptionResolvedDate: TcxGridDBColumn
        Caption = 'Exception Resolved Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeExceptionResolvedBy: TcxGridDBColumn
        Caption = 'Exception Resolved By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvMiscChargeAdjustmentReason: TcxGridDBColumn
        Caption = 'Adjustment Reason'
        DataBinding.FieldName = 'AdjustmentReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMiscChargePaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvMiscChargeCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMiscChargeCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMiscChargeWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMiscChargeWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvAllPO: TcxGridLevel
      Caption = 'All PO'#39's'
      GridView = tvAllPO
    end
    object lvPDSPO: TcxGridLevel
      Caption = 'PDS PO'#39's'
      GridView = tvPDSPO
    end
    object lvPCTPO: TcxGridLevel
      Caption = 'PCT PO'#39's'
      GridView = tvPCTPO
    end
    object lvApp: TcxGridLevel
      Caption = 'Appliance'
      GridView = tvApp
    end
    object lvSS: TcxGridLevel
      Caption = 'Solid Surface'
      GridView = tvSS
      Visible = False
    end
    object lvFL: TcxGridLevel
      Caption = 'Counter/Floor'
      GridView = tvFL
    end
    object lvDS: TcxGridLevel
      Caption = 'Design Service'
      GridView = tvDS
    end
    object lvWC: TcxGridLevel
      Caption = 'Window Covering'
      GridView = tvWC
    end
    object lvMiscCharge: TcxGridLevel
      Caption = 'Misc. Charge'
      GridView = tvMiscCharge
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1505
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 438
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmPurchaseOrders.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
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
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Page Setup'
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
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnLoadAllPO: TToolButton
        Left = 305
        Top = 0
        Hint = 'Load All PO'#39's'
        Caption = 'Load All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnLoadAllPOClick
      end
      object ToolButton7: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnNewPO: TToolButton
        Left = 352
        Top = 0
        Hint = 'Create a New PO #'
        Caption = 'New PO'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewPOClick
      end
      object ToolButton4: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 399
        Top = 0
        Caption = 'btnExcel'
        ImageIndex = 21
        OnClick = btnExcelClick
      end
    end
    object gbJobSearch: TGroupBox
      Left = 506
      Top = 1
      Width = 200
      Height = 39
      Caption = 'PO Search'
      TabOrder = 1
      object edtPOSearch: TEdit
        Left = 6
        Top = 13
        Width = 187
        Height = 21
        Hint = 'Enter Job #, PO # or Order Ref #'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        TextHint = 'Enter Job # or Job Name'
        OnKeyDown = edtPOSearchKeyDown
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 819
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 779
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 700
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 248
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 146
    Top = 310
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdPO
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
        'Materials To Order')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryAllPO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT TOP 5000 PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS PCTJobRep'
      #9',JD.PDSSalesRep AS PDSJobRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _VMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      'ORDER BY PO.PO_Num DESC')
    Left = 92
    Top = 172
  end
  object dsAllPO: TDataSource
    DataSet = qryAllPO
    Left = 92
    Top = 226
  end
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 146
    Top = 366
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupByDayAppPOClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupByWeekAppPOClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupByMonthAppPOClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarterAppPOClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupYearAppPOClick
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 30933480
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
  object qryPCTPO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.PO_Num'
      #9',PO.Date_Issued'
      #9',PO.Issued_By'
      #9',PO.JobID'
      #9',PO.Department'
      #9',PO.VendorID'
      #9',PO.Vendor'
      #9',PO.Description'
      #9',PO.JobNum'
      #9',PO.Part'
      #9',PO.ProductLine'
      #9',PO.Amount'
      #9',PO.OrderReference'
      #9',PO.CostDate'
      #9',PO.CostBy'
      #9',PO.InstallPO'
      #9',PO.ClosedBy'
      #9',PO.ClosedDate'
      #9',PO.POType'
      #9',PO.ApprovedDate'
      #9',PO.ApprovedBy'
      #9',PO.Stage'
      #9',PO.StageDate'
      #9',PO.ExceptionResolved'
      #9',PO.ExceptionResolvedDate'
      #9',PO.ExceptionResolvedBy'
      #9',PO.ExceptionReason'
      #9',PO.POProduct'
      #9',PO.OriginalPO_Num'
      #9',PO.AdjustmentReason'
      #9',PO.CompleteDate'
      #9',PO.CompleteBy'
      #9',PO.ProductLineID'
      #9',PO.SentToVendorDate'
      #9',PO.SentToVendorBy'
      #9',PO.AckByVendorDate'
      #9',PO.AckByVendorBy'
      #9',PO.MaterialReceivedDate'
      #9',PO.MaterialReceivedBy'
      #9',PO.MaterialDeliveredDate'
      #9',PO.MaterialDeliveredBy'
      #9',PO.InstallStartDate'
      #9',PO.InstallStartBy'
      #9',PO.InstallCompleteDate'
      #9',PO.InstallCompleteBy'
      #9',PO.InvoiceReceivedDate'
      #9',PO.InvoiceReceivedBy'
      #9',PO.PaidDate'
      #9',PO.PaidBy'
      #9',PO.CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.CancelledReason'
      #9',PO.WOID'
      #9',PO.ReworkDate'
      #9',PO.ReworkBy'
      #9',PO.ReworkComments'
      #9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'
      #9',PO.SplitNumber'
      #9',PO.SplitReasonID'
      #9',PO.SplitBy'
      #9',PO.SplitDate'
      #9',PO.OriginalAmount'
      #9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'
      #9',ISNULL(V.CompanyName,Vendor) AS Vendor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS PCTJobRep'
      #9',JD.PDSSalesRep AS PDSJobRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = PO.VendorID'
      'WHERE ISNULL(POType,'#39#39') <> '#39'PDS'#39
      'ORDER BY PO_Num DESC')
    Left = 249
    Top = 188
  end
  object dsPCTPO: TDataSource
    DataSet = qryPCTPO
    Left = 249
    Top = 234
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPO
    PopupMenus = <>
    Left = 624
    Top = 472
  end
  object MainMenu1: TMainMenu
    Left = 739
    Top = 6
    object Reports1: TMenuItem
      Caption = 'Reports'
      object PDSCostReport1: TMenuItem
        Caption = 'PDS Cost Report'
        OnClick = PDSCostReport1Click
      end
      object ApplianceShipReport1: TMenuItem
        Caption = 'Appliance Ship Report'
        OnClick = ApplianceShipReport1Click
      end
      object AppliancePLReport1: TMenuItem
        Caption = 'Appliance P&&L Report'
        OnClick = AppliancePLReport1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object SolidSurfacePLReport1: TMenuItem
        Caption = 'Solid Surface P&&L Report'
        OnClick = SolidSurfacePLReport1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object FlooringPLReport1: TMenuItem
        Caption = 'Flooring P&&L Report'
        OnClick = FlooringPLReport1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object DesignServicePLReport1: TMenuItem
        Caption = 'Design Service P&&L Report'
        OnClick = DesignServicePLReport1Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object WindowCoveringPLReport1: TMenuItem
        Caption = 'Window Covering P&&L Report'
        OnClick = WindowCoveringPLReport1Click
      end
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 272
    Top = 392
  end
  object qryAppliancePO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN CONVERT(VARCHAR(10), PO.InstallCompleted, 120) = CON' +
        'VERT(VARCHAR(10), PO.CostDate, 120) THEN 1 ELSE 0 END AS Install' +
        'AccrueMatch'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _VMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      'WHERE PO.ProductLineID = 2 AND  ISNULL(WO.TypeID,-1) <> 3')
    Left = 299
    Top = 188
  end
  object dsAppliancePO: TDataSource
    DataSet = qryAppliancePO
    Left = 299
    Top = 234
  end
  object qrySolidSurfacePO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN CONVERT(VARCHAR(10), PO.InstallCompleted, 120) = CON' +
        'VERT(VARCHAR(10), PO.CostDate, 120) THEN 1 ELSE 0 END AS Install' +
        'AccrueMatch'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _VMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      'WHERE PO.ProductLineID = 3 AND ISNULL(WO.TypeID,-1) <> 3'
      '')
    Left = 350
    Top = 180
  end
  object dsSolidSurfacePO: TDataSource
    DataSet = qrySolidSurfacePO
    Left = 350
    Top = 234
  end
  object qryFloorPO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN CONVERT(VARCHAR(10), PO.InstallCompleted, 120) = CON' +
        'VERT(VARCHAR(10), PO.CostDate, 120) THEN 1 ELSE 0 END AS Install' +
        'AccrueMatch'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _VMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID IN (3,4,5,6,7) AND ISNULL(WO.TypeID,-1) <' +
        '> 3'
      '')
    Left = 400
    Top = 188
  end
  object dsFloorPO: TDataSource
    DataSet = qryFloorPO
    Left = 400
    Top = 234
  end
  object qryDesignPO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN CONVERT(VARCHAR(10), PO.InstallCompleted, 120) = CON' +
        'VERT(VARCHAR(10), PO.CostDate, 120) THEN 1 ELSE 0 END AS Install' +
        'AccrueMatch'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _VMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      'WHERE PO.ProductLineID = 9 AND ISNULL(WO.TypeID,-1) <> 3')
    Left = 451
    Top = 188
  end
  object dsDesign: TDataSource
    DataSet = qryDesignPO
    Left = 451
    Top = 234
  end
  object qryWindowPO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN CONVERT(VARCHAR(10), PO.InstallCompleted, 120) = CON' +
        'VERT(VARCHAR(10), PO.CostDate, 120) THEN 1 ELSE 0 END AS Install' +
        'AccrueMatch'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _VMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      'WHERE PO.ProductLineID = 8 AND ISNULL(WO.TypeID,-1) <> 3')
    Left = 501
    Top = 188
  end
  object dsWindow: TDataSource
    DataSet = qryWindowPO
    Left = 501
    Top = 234
  end
  object srProductLines: TcxStyleRepository
    Left = 368
    Top = 456
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 200
    Top = 472
  end
  object qryPDSPO: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9' PO.PO_Num'
      #9',PO.Date_Issued'
      #9',PO.Issued_By'
      #9',PO.JobID'
      #9',PO.Department'
      #9',PO.VendorID'
      #9',PO.Vendor'
      #9',PO.Description'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',PL.ProductLine'
      #9',PO.Amount'
      #9',PO.OrderReference'
      #9',PO.InstallPO'
      #9',PO.ClosedBy'
      #9',PO.ClosedDate'
      #9',PO.POType'
      #9',PO.ApprovedDate'
      #9',PO.ApprovedBy'
      #9',PO.Stage'
      #9',PO.StageDate'
      #9',PO.ExceptionResolved'
      #9',PO.ExceptionResolvedDate'
      #9',PO.ExceptionResolvedBy'
      #9',PO.ExceptionReason'
      #9',PO.POProduct'
      #9',PO.OriginalPO_Num'
      #9',PO.AdjustmentReason'
      #9',PO.CompleteDate'
      #9',PO.CompleteBy'
      #9',PO.ProductLineID'
      #9',PO.SentToVendorDate'
      #9',PO.SentToVendorBy'
      #9',PO.AckByVendorDate'
      #9',PO.AckByVendorBy'
      #9',PO.MaterialReceivedDate'
      #9',PO.MaterialReceivedBy'
      #9',PO.MaterialDeliveredDate'
      #9',PO.MaterialDeliveredBy'
      #9',PO.InstallStartDate'
      #9',PO.InstallStartBy'
      #9',PO.InstallCompleteDate'
      #9',PO.InstallCompleteBy'
      #9',PO.InvoiceReceivedDate'
      #9',PO.InvoiceReceivedBy'
      
        #9',CAST(RIGHT('#39'00'#39' + CAST(MONTH(CASE WHEN CostDate IS NOT NULL TH' +
        'EN CostDate WHEN CostDate IS NULL'
      
        #9#9' AND ISNULL(Date_Issued, 0) <= ISNULL(InstallCompleted, 0) THE' +
        'N InstallCompleted END) AS VARCHAR(2)), 2) + '#39'/01/'#39' + RIGHT('#39'000' +
        '0'#39' + CAST(YEAR(CASE WHEN CostDate IS NOT NULL THEN CostDate '
      
        #9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued, 0) <= ISNULL(Ins' +
        'tallCompleted, 0) THEN InstallCompleted END) AS VARCHAR(4)), 4) ' +
        'AS DATETIME) AS AutoAccruedDate'
      #9',PO.CostDate'
      #9',PO.CostBy'
      #9',PO.PaidDate'
      #9',PO.PaidBy'
      #9',PO.CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.CancelledReason'
      #9',PO.WOID'
      #9',W.WorkOrderType'
      #9',PO.ReworkDate'
      #9',PO.ReworkBy'
      #9',PO.ReworkComments'
      #9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'
      #9',PO.SplitNumber'
      #9',PO.SplitReasonID'
      #9',PO.SplitBy'
      #9',PO.SplitDate'
      #9',PO.OriginalAmount'
      #9',ISNULL(V.CompanyName,Vendor) AS Vendor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      #9',CASE '
      #9#9'WHEN PO.CancelledDate IS NOT NULL THEN '#39'5 - Cancelled'#39' '
      ''
      
        #9#9'WHEN PO.ProductLineID IN (2,3,4,5,6,7,8,9) AND PO.CostDate IS ' +
        'NULL AND UN.InstallCompleted IS NOT NULL THEN '#39'1 - Critical to A' +
        'ccrue'#39' '
      
        #9#9'WHEN PO.ProductLineID IN (2,3,4,5,6,7,8,9) AND PO.CostDate IS ' +
        'NULL THEN '#39'2 - Waiting to Accrue'#39' '
      
        #9#9'WHEN PO.ProductLineID IN (2,3,4,5,6,7,8,9) AND PO.PaidDate IS ' +
        'NULL THEN '#39'3 - Waiting to Pay'#39' '
      
        #9#9'WHEN PO.ProductLineID IN (2,3,4,5,6,7,8,9) AND PO.CostDate IS ' +
        'NOT NULL AND PO.PaidDate IS NOT NULL THEN '#39'4 - Complete'#39' '
      
        #9#9'WHEN PO.CostDate IS NOT NULL AND PO.PaidDate IS NOT NULL THEN ' +
        #39'4 - Complete'#39' '
      ' '#9' ELSE '#39'No Action Required'#39' '
      #9' END AS ActionNeeded'
      #9',UN.ProductSalesRep AS ProductSalesRep'
      #9',UN.InstallCompleted AS JobInstallComplete'
      #9',UN.ProductStage'
      #9',UN.ProductStageDate'
      #9',WO.CompleteDate AS WOCompleteDate'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = PO.VendorID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PO.ProductLineID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT PWO.ID'
      #9#9#9',PWO.TypeID'
      #9#9#9',WT.Description AS WorkOrderType'
      #9#9'FROM dbo.ProductWorkOrders AS PWO'
      #9#9'INNER JOIN dbo.ProductWOType AS WT ON PWO.TypeID = WT.ID'
      #9#9') AS W ON W.ID = PO.WOID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT PC.ID AS ProductID'
      #9#9#9',PC.ID AS JobID'
      #9#9#9',PC.Committed_Delivery_Date AS CommittedDeliveryDate'
      #9#9#9',PC.Shipped AS ShippedDate'
      #9#9#9',PC.InstallScorecardDate AS InstallCompleted'
      #9#9#9',PC.Sales_Initial AS ProductSalesRep'
      #9#9#9',1 AS ProductlineID'
      #9#9#9',NULL AS InHouseLabor'
      #9#9#9',S.CabinetJobStage AS ProductStage'
      #9#9#9',S.CabinetJobStageDate AS ProductStageDate'
      #9#9'FROM dbo.PCJobData AS PC'
      #9#9'INNER JOIN dbo.vCabinetStage AS S ON S.ID = PC.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT AJ.ID AS ProductID'
      #9#9#9',AJ.JobID'
      #9#9#9',AJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',AJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',AJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',AJ.SalesRep AS ProductSalesRep'
      #9#9#9',2 AS ProductLineID'
      #9#9#9',AJ.InHouseLabor'
      #9#9#9',S.ApplianceStage AS Stage'
      #9#9#9',S.ApplianceStageDate AS StageDate'
      #9#9'FROM dbo.Appliance_Jobs AS AJ'
      #9#9'INNER JOIN dbo.vApplianceStage AS S ON S.ID = AJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT CJ.ID'
      #9#9#9',CJ.JobID'
      #9#9#9',CJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',CJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',CJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',CJ.SalesRep AS ProductSalesRep'
      #9#9#9',3 AS ProductLineID'
      #9#9#9',CJ.InHouseLabor'
      #9#9#9',S.CounterTopStage AS Stage'
      #9#9#9',S.CounterTopStageDate AS StageDate'
      #9#9'FROM dbo.CounterTop_Jobs AS CJ'
      #9#9'INNER JOIN dbo.vCounterTopStage AS S ON S.ID = CJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT FJ.ID'
      #9#9#9',FJ.JobID'
      #9#9#9',FJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',FJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',FJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',FJ.SalesRep AS ProductSalesRep'
      #9#9#9',4 AS ProductLineID'
      #9#9#9',FJ.InHouseLabor'
      #9#9#9',S.FloorStage AS Stage'
      #9#9#9',S.FloorStageDate AS StageDate'
      #9#9'FROM dbo.Floor_Jobs AS FJ'
      #9#9'INNER JOIN dbo.vFloorStage AS S ON S.ID = FJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT TJ.ID'
      #9#9#9',TJ.JobID'
      #9#9#9',TJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',TJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',TJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',TJ.SalesRep AS ProductSalesRep'
      #9#9#9',5 AS ProductLineID'
      #9#9#9',TJ.InHouseLabor'
      #9#9#9',S.TileStage AS Stage'
      #9#9#9',S.TileStageDate AS StageDate'
      #9#9'FROM dbo.Tile_Jobs AS TJ'
      #9#9'INNER JOIN dbo.vTileStage AS S ON S.ID = TJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT TJ.ID'
      #9#9#9',TJ.JobID'
      #9#9#9',TJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',TJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',TJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',TJ.SalesRep AS ProductSalesRep'
      #9#9#9',6 AS ProductLineID'
      #9#9#9',TJ.InHouseLabor'
      #9#9#9',S.WoodStage AS Stage'
      #9#9#9',S.WoodStageDate AS StageDate'
      #9#9'FROM dbo.Wood_Jobs AS TJ'
      #9#9'INNER JOIN dbo.vWoodStage AS S ON S.ID = TJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT TJ.ID'
      #9#9#9',TJ.JobID'
      #9#9#9',TJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',TJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',TJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',TJ.SalesRep AS ProductSalesRep'
      #9#9#9',7 AS ProductLineID'
      #9#9#9',TJ.InHouseLabor'
      #9#9#9',S.CarpetStage AS Stage'
      #9#9#9',S.CarpetStageDate AS StageDate'
      #9#9'FROM dbo.Carpet_Jobs AS TJ'
      #9#9'INNER JOIN dbo.vCarpetStage AS S ON S.ID = TJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT DJ.ID'
      #9#9#9',DJ.JobID'
      #9#9#9',DJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',DJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',DJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',DJ.SalesRep AS ProductSalesRep'
      #9#9#9',9 AS ProductLineID'
      #9#9#9',DJ.InHouseLabor'
      #9#9#9',S.DesignStage AS Stage'
      #9#9#9',S.DesignStageDate AS StageDate'
      #9#9'FROM dbo.Design_Jobs AS DJ'
      #9#9'INNER JOIN dbo.vDesignStage AS S ON S.ID = DJ.ID'
      #9
      #9#9'UNION ALL'
      #9
      #9#9'SELECT DJ.ID'
      #9#9#9',DJ.JobID'
      #9#9#9',DJ.DeliveryInstall_Scheduled AS CommittedDeliveryDate'
      #9#9#9',DJ.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',DJ.InstallInspected_Complete AS InstallCompleted'
      #9#9#9',DJ.SalesRep AS ProductSalesRep'
      #9#9#9',8 AS ProductLineID'
      #9#9#9',DJ.InHouseLabor'
      #9#9#9',S.WindowStage AS Stage'
      #9#9#9',S.WindowStageDate AS StageDate'
      #9#9'FROM dbo.Window_Jobs AS DJ'
      #9#9'INNER JOIN dbo.vWindowStage AS S ON S.ID = DJ.ID'
      
        #9#9') AS UN ON PO.JobID = UN.JobID AND UN.ProductlineID = PO.Produ' +
        'ctLineID'
      'WHERE PO.ProductLineID IN (2,3,4,5,6,7,8,9) '
      'ORDER BY PO_Num DESC')
    Left = 198
    Top = 188
  end
  object dsPDSPO: TDataSource
    DataSet = qryPDSPO
    Left = 198
    Top = 234
  end
  object pmViews: TPopupMenu
    OnPopup = pmViewsPopup
    Left = 152
    Top = 432
    object ShowPO1: TMenuItem
      Caption = 'Show PO'
      OnClick = ShowPO1Click
    end
    object ShowWO1: TMenuItem
      Caption = 'Show WO'
      OnClick = ShowWO1Click
    end
  end
  object dsMiscCharge: TDataSource
    DataSet = qryMiscCharge
    Left = 552
    Top = 234
  end
  object qryMiscCharge: TADOQuery
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.*'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',AE.ActionNeeded'
      #9',POC.POCategory'
      
        #9',CASE WHEN CONVERT(VARCHAR(10), PO.InstallCompleted, 120) = CON' +
        'VERT(VARCHAR(10), PO.CostDate, 120) THEN 1 ELSE 0 END AS Install' +
        'AccrueMatch'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      #9',WT.Description AS WOType'
      #9',WO.CostsCompleteBy'
      #9',WO.CostsCompleteDate'
      
        #9',CASE WHEN PO.ApprovedDate IS NULL AND WO.CostsCompleteDate IS ' +
        'NOT NULL THEN '#39'1 - Critical to Approve'#39' ELSE AE.ActionNeeded END' +
        ' AS POWOActionNeeded'
      'FROM _vMTO_PurchaseOrders PO'
      #9'INNER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      #9'INNER JOIN ProductWOType WT ON WT.ID = WO.TypeID'
      #9'INNER JOIN _vMTO_PO_ActionNeeded AE ON AE.PO_num = PO.PO_Num'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN _vMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      'WHERE WO.TypeID = 3'
      ''
      ''
      '')
    Left = 552
    Top = 188
  end
  object SaveDialog1: TSaveDialog
    Left = 48
    Top = 384
  end
end
