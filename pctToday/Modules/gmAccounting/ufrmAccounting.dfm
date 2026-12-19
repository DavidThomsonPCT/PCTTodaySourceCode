inherited frmAccounting: TfrmAccounting
  Left = 2060
  Top = 22
  Caption = 'Accounting Grid'
  ClientHeight = 743
  ClientWidth = 1083
  Menu = MainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 724
    Width = 1083
  end
  object grdAccounting: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1083
    Height = 683
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdAccountingActiveTabChanged
    ExplicitWidth = 658
    ExplicitHeight = 298
    object tvInProcess: TcxGridDBTableView
      OnDblClick = tvInProcessDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsInProcess
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvInProcessJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvInProcessFinalized_Sales_Amount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvInProcessdeposit_Amount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvInProcessdesign_deposit_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvInProcessJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvInProcessFinalized_Sales_Amount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvInProcessdeposit_Amount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvInProcessdesign_deposit_Amount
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
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      object tvInProcessctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInProcessJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvInProcessProductLineID: TcxGridDBColumn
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
      object tvInProcessProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInProcessProductLineStylesGetContentStyle
      end
      object tvInProcessSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvInProcessBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInProcessJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInProcessJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInProcessDescription: TcxGridDBColumn
        Caption = 'Product Job Description'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object tvInProcessSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvInProcessBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInProcessLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvInProcessSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInProcessLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvInProcessDiscountAmount: TcxGridDBColumn
        Caption = 'Discount Amount'
        DataBinding.FieldName = 'DiscountAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvInProcessContractLessDiscount: TcxGridDBColumn
        Caption = 'Contract Less Discount'
        DataBinding.FieldName = 'ContractLessDiscount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvInProcessLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessInstall: TcxGridDBColumn
        Caption = 'Cabinet Install'
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvInProcessPercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInProcessCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessPlanned_Shipped_Date: TcxGridDBColumn
        Caption = 'Planned Shipped Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessDesign_Deposit_Received: TcxGridDBColumn
        Caption = 'Design Deposit Received'
        DataBinding.FieldName = 'Design_Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessdesign_deposit_Amount: TcxGridDBColumn
        Caption = 'Design Deposit Amount'
        DataBinding.FieldName = 'design_deposit_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvInProcessDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessPreLien_Sent: TcxGridDBColumn
        Caption = 'PreLien Sent'
        DataBinding.FieldName = 'PreLien_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessdeposit_Amount: TcxGridDBColumn
        Caption = 'Deposit Amount'
        DataBinding.FieldName = 'deposit_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvInProcessPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessClosed_By_Payment: TcxGridDBColumn
        Caption = 'Closed By Payment'
        DataBinding.FieldName = 'Closed_By_Payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessIn_Collections: TcxGridDBColumn
        Caption = 'In Collections'
        DataBinding.FieldName = 'In_Collections'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcessComments: TcxGridDBColumn
        Caption = 'General Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvInProcesstr_CKatDel: TcxGridDBColumn
        Caption = 'COD'
        DataBinding.FieldName = 'tr_CKatDel'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInProcessBillingTerms: TcxGridDBColumn
        Caption = 'Contractor Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInProcessDelivery_Comments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'Delivery_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInProcessInstallComments: TcxGridDBColumn
        Caption = 'Install Comments'
        DataBinding.FieldName = 'InstallComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInProcessAcctng_Next_Followup: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'Acctng_Next_Followup'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInProcesslost_sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'lost_sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvPreBill: TcxGridDBTableView
      OnDblClick = tvPreBillDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsPreBill
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvPreBillJobNum
        end
        item
          Format = '$0,'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvPreBillFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvPreBillJobNum
        end
        item
          Format = '$0,'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvPreBillFinalized_Sales_Amount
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
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      object tvPreBillctJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillProductLineID: TcxGridDBColumn
        Caption = 'Product LineID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPreBillProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInProcessProductLineStylesGetContentStyle
        Width = 75
      end
      object tvPreBillPreBillStage: TcxGridDBColumn
        Caption = 'PreBill Stage'
        DataBinding.FieldName = 'PreBillStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPreBillJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvPreBillSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPreBillBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreBillJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreBillJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreBillSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPreBillBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount '
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillDiscountAmount: TcxGridDBColumn
        Caption = 'Discount Amount'
        DataBinding.FieldName = 'DiscountAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillContractLessDiscount: TcxGridDBColumn
        Caption = 'Contract Less Discount'
        DataBinding.FieldName = 'ContractLessDiscount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPreBillPercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreBillCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvPreBillPlanned_Shipped_Date: TcxGridDBColumn
        Caption = 'Planned Shipped Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreBillDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvPreBillPreBill_SentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillClosed_By_Payment: TcxGridDBColumn
        Caption = 'Closed By Payment'
        DataBinding.FieldName = 'Closed_By_Payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillExpr3: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvPreBillProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreBillAcctng_Next_Followup: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'Acctng_Next_Followup'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreBillSchedMaterialDelv: TcxGridDBColumn
        Caption = 'Scheduled Material Delivery'
        DataBinding.FieldName = 'SchedMaterialDelv'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPreBillSchedInstallComplete: TcxGridDBColumn
        Caption = 'Schedule Install Complete'
        DataBinding.FieldName = 'SchedInstallComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPreBillBillingTerms: TcxGridDBColumn
        Caption = 'Contractor Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvPreLien: TcxGridDBTableView
      OnDblClick = tvPreLienDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsPreLien
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvPreLienJobNum
        end
        item
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvPreLienFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvPreLienJobNum
        end
        item
          Format = '$0,'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvPreLienFinalized_Sales_Amount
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
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      object tvPreLienctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvPreLienSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPreLienBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreLienJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreLienJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreLienSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPreLienBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreLienBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreLienSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPreLienPercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPreLienCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Commit. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvPreLienPlanned_Shipped_Date: TcxGridDBColumn
        Caption = 'Planned Shipped Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreLienDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienPreLien_Sent: TcxGridDBColumn
        Caption = 'PreLien Sent'
        DataBinding.FieldName = 'PreLien_Sent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvPreBillPreBill_SentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreLienFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreLienClosed_By_Payment: TcxGridDBColumn
        Caption = 'Closed By Payment'
        DataBinding.FieldName = 'Closed_By_Payment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPreLienExpr3: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvPreLienProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienAcctng_Next_Followup: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'Acctng_Next_Followup'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreLienBillingTerms: TcxGridDBColumn
        Caption = 'Contractor Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvInCollections: TcxGridDBTableView
      OnDblClick = tvInCollectionsDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsInCollections
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvInCollectionsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvInCollectionsJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmAccounting.styOddRow
      object tvInCollectionsctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvInCollectionsSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvInCollectionsBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInCollectionsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInCollectionsJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInCollectionsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvInCollectionsBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInCollectionsLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInCollectionsLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInCollectionsLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsPercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvInCollectionsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsPlanned_Shipped_Date: TcxGridDBColumn
        Caption = 'Planned Shipped Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsPreLien_Sent: TcxGridDBColumn
        Caption = 'PreLien Sent'
        DataBinding.FieldName = 'PreLien_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsIn_Collections: TcxGridDBColumn
        Caption = 'In Collections'
        DataBinding.FieldName = 'In_Collections'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsClosed_By_Payment: TcxGridDBColumn
        Caption = 'Closed By Payment'
        DataBinding.FieldName = 'Closed_By_Payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsExpr3: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvInCollectionsProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInCollectionsOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInCollectionsCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInCollectionsAcctng_Next_Followup: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'Acctng_Next_Followup'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInCollectionsBillingTerms: TcxGridDBColumn
        Caption = 'Contractor Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvPCTWO: TcxGridDBTableView
      OnDblClick = tvPCTWODblClick
      OnMouseDown = tvPCTWOMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvPCTWOEditing
      DataController.DataSource = dsPCTWO
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPCTWOjobnum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPCTWOwoFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPCTWOjobnum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPCTWOwoFinalizedAmount
        end>
      DataController.OnCompare = tvPCTWODataControllerCompare
      Filtering.ColumnFilteredItemsList = True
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
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPCTWOCustomDrawGroupCell
      object tvPCTWOjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCTWOpart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvPCTWOSalesInitial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPCTWOBidType: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'BidType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCTWOContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPCTWOJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCTWOProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPCTWOStage: TcxGridDBColumn
        Caption = 'Workorder Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPCTWOwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCTWOwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPCTWOwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPCTWOwocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPCTWOwoapptdate: TcxGridDBColumn
        Caption = 'Appt Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPCTWOwoFinalizedDate: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'woFinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPCTWOMiscChargeBillMethod: TcxGridDBColumn
        Caption = 'Misc Charge Bill Method'
        DataBinding.FieldName = 'MiscChargeBillMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCTWOwoFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPCTWOwoInvoiceDate: TcxGridDBColumn
        Caption = 'Invoice Date'
        DataBinding.FieldName = 'woInvoiceDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPCTWOPONumber: TcxGridDBColumn
        Caption = 'Builder PO #'
        DataBinding.FieldName = 'PONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCTWOBuilderCost: TcxGridDBColumn
        Caption = 'Builder Cost'
        DataBinding.FieldName = 'BuilderCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCTWOwoLinktoMiscCharges: TcxGridDBColumn
        Caption = 'Misc. Charges Doc.'
        DataBinding.FieldName = 'woLinktoMiscCharges'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvPCTWOpd_LinkToBuilderPOGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPCTWOwoLinkToApproval: TcxGridDBColumn
        Caption = 'Approval Doc.'
        DataBinding.FieldName = 'woLinkToApproval'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvPCTWOpd_LinkToBuilderPOGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPCTWOpd_LinkToBuilderPO: TcxGridDBColumn
        Caption = 'Builder PO Doc.'
        DataBinding.FieldName = 'pd_LinkToBuilderPO'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = tvPCTWOpd_LinkToBuilderPOGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPCTWOInvNumber: TcxGridDBColumn
        Caption = 'PCT Invoice #'
        DataBinding.FieldName = 'InvNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCTWOwoPaymentReceived: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPCTWOwoLinktoPDF: TcxGridDBColumn
        Caption = 'Scanned PDF'
        DataBinding.FieldName = 'woLinktoPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPCTWOStage_5_Complete_DT: TcxGridDBColumn
        Caption = 'Appt Complete'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPCTWOpdMISCComments: TcxGridDBColumn
        Caption = 'Misc Comments'
        DataBinding.FieldName = 'pd_MISC_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 256
      end
      object tvPCTWOBillingTerms: TcxGridDBColumn
        Caption = 'Contractor Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvPDSWO: TcxGridDBTableView
      OnDblClick = tvPDSWODblClick
      OnMouseDown = tvPCTWOMouseDown
      OnEditing = tvPDSWOEditing
      DataController.DataSource = dsPDSWO
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPDSWOID
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOWOPOCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOReworkCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOMaterialCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOAdminCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSWOMiscChargeAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPDSWOID
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSWOAmount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPDSWOWOPOCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPDSWOReworkCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSWOLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSWOMaterialCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSWOAdminCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSWOMiscChargeAmount
        end>
      DataController.OnCompare = tvPCTWODataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOperations.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPCTWOCustomDrawGroupCell
      object tvPDSWOJobID: TcxGridDBColumn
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
      object tvPDSWOProductID: TcxGridDBColumn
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
      object tvPDSWOProductLineID: TcxGridDBColumn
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
      object tvPDSWOJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvPDSWOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPDSWOProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInProcessProductLineStylesGetContentStyle
        Width = 90
      end
      object tvPDSWOContractor: TcxGridDBColumn
        Caption = 'Builder'
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSWOJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 158
      end
      object tvPDSWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSWOWOType: TcxGridDBColumn
        Caption = 'WO Type'
        DataBinding.FieldName = 'WOType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPDSWOStage: TcxGridDBColumn
        Caption = 'WO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPDSWOStageDate: TcxGridDBColumn
        Caption = 'WO Stage Date'
        DataBinding.FieldName = 'StageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSWODaysInStage: TcxGridDBColumn
        Caption = 'Days in Stage'
        DataBinding.FieldName = 'DaysInStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWODescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 228
      end
      object tvPDSWOBillable: TcxGridDBColumn
        DataBinding.FieldName = 'Billable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSWOAmount: TcxGridDBColumn
        Caption = 'WO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSWOMiscChargeAmount: TcxGridDBColumn
        Caption = 'Misc Charge Amount'
        DataBinding.FieldName = 'MiscChargeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSWOMiscChargeSentBy: TcxGridDBColumn
        Caption = 'Misc Charge Sent By'
        DataBinding.FieldName = 'MiscChargeSentBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSWOPaidBy: TcxGridDBColumn
        Caption = 'Paid By'
        DataBinding.FieldName = 'PaidBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvPDSWOBuilderPOLink: TcxGridDBColumn
        Caption = 'Builder PO Link'
        DataBinding.FieldName = 'BuilderPOLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPDSWOPaymentNotes: TcxGridDBColumn
        Caption = 'Payment Notes'
        DataBinding.FieldName = 'PaymentNotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSWOMiscChargeSent: TcxGridDBColumn
        Caption = 'Invoice Date'
        DataBinding.FieldName = 'MiscChargeSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPDSWOPaidDate: TcxGridDBColumn
        Caption = 'Payment Received'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPDSWOLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSWOLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSWOTypeID: TcxGridDBColumn
        Caption = 'Type ID'
        DataBinding.FieldName = 'TypeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOAssignedToID: TcxGridDBColumn
        Caption = 'Assigned To ID'
        DataBinding.FieldName = 'AssignedToID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPDSWOComments: TcxGridDBColumn
        Caption = 'WO Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 285
      end
      object tvPDSWOProductDescription: TcxGridDBColumn
        Caption = 'Product Job Description'
        DataBinding.FieldName = 'ProductDescription'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 338
      end
      object tvPDSWOProcessedDate: TcxGridDBColumn
        Caption = 'Processed Date'
        DataBinding.FieldName = 'ProcessedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSWOProcessedBy: TcxGridDBColumn
        Caption = 'Processed By'
        DataBinding.FieldName = 'ProcessedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOReadyToScheduleDate: TcxGridDBColumn
        Caption = 'Ready To Schedule Date'
        DataBinding.FieldName = 'ReadyToScheduleDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSWOReadyToScheduleBy: TcxGridDBColumn
        Caption = 'Ready To Schedule By'
        DataBinding.FieldName = 'ReadyToScheduleBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOStartDate: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'StartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSWOStartBy: TcxGridDBColumn
        Caption = 'Start By'
        DataBinding.FieldName = 'StartBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSWOCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSWOCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPDSWOWOPOCount: TcxGridDBColumn
        Caption = '# of PO'#39's'
        DataBinding.FieldName = 'WOPOCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWONextFollowUpDate: TcxGridDBColumn
        Caption = 'Next Follow Up Date'
        DataBinding.FieldName = 'FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSWOFollowUpNotes: TcxGridDBColumn
        Caption = 'Follow Up Notes'
        DataBinding.FieldName = 'FollowUpNotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSWOReworkCount: TcxGridDBColumn
        Caption = 'Process Improve. Count'
        DataBinding.FieldName = 'ReworkCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOLaborCost: TcxGridDBColumn
        Caption = 'Labor Cost'
        DataBinding.FieldName = 'LaborCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSWOMaterialCost: TcxGridDBColumn
        Caption = 'Material Cost'
        DataBinding.FieldName = 'MaterialCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSWOAdminCost: TcxGridDBColumn
        Caption = 'Admin Cost'
        DataBinding.FieldName = 'AdminCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSWOTotalCost: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0%'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSWOCSRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'CSRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSWOBillingTerms: TcxGridDBColumn
        Caption = 'Contractor Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvPayments: TcxGridDBTableView
      OnDblClick = tvPaymentsDblClick
      OnMouseDown = tvPaymentsMouseDown
      FindPanel.Behavior = fcbFilter
      OnEditing = tvPaymentsEditing
      DataController.DataSource = dsPayments
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PaymentID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPaymentsPaymentID
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPaymentsAllocatedAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPaymentsDifference
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPaymentsTotalPaymentAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPaymentsMerchantFees
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPaymentsAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPaymentsPaymentID
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPaymentsAllocatedAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPaymentsDifference
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPaymentsTotalPaymentAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPaymentsMerchantFees
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPaymentsAmount
        end>
      DataController.OnCompare = tvPCTWODataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPaymentsCustomDrawGroupCell
      object tvPaymentsPaymentID: TcxGridDBColumn
        Caption = 'Payment ID'
        DataBinding.FieldName = 'PaymentID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvPaymentsPaymentType: TcxGridDBColumn
        Caption = 'Payment Type'
        DataBinding.FieldName = 'PaymentType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPaymentsJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPaymentsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPaymentsPaymentReceived: TcxGridDBColumn
        Tag = 1
        Caption = 'Payment Received'
        DataBinding.FieldName = 'PaymentReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 90
      end
      object tvPaymentsMethod: TcxGridDBColumn
        Caption = 'Payment Method'
        DataBinding.FieldName = 'PaymentMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPaymentsReference: TcxGridDBColumn
        DataBinding.FieldName = 'Reference'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPaymentsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPaymentsTotalPaymentAmount: TcxGridDBColumn
        Caption = 'Total Payment Amount'
        DataBinding.FieldName = 'TotalPaymentAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPaymentsMerchantFees: TcxGridDBColumn
        Caption = 'Merchant Fees'
        DataBinding.FieldName = 'MerchantFees'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPaymentsAmount: TcxGridDBColumn
        Caption = 'Amount'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Total Payment Amount]-[Merchant Fees]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPaymentsAllocatedAmount: TcxGridDBColumn
        Caption = 'Allocated Amount'
        DataBinding.FieldName = 'AllocatedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPaymentsDifference: TcxGridDBColumn
        Caption = 'Difference'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Amount]-[Allocated Amount]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPaymentsSupportDocument: TcxGridDBColumn
        Caption = 'Support Document'
        DataBinding.FieldName = 'SupportDocument'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvPaymentsSupportDocumentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 365
      end
      object tvPaymentsAllocationChecked: TcxGridDBColumn
        Caption = 'Allocation Checked'
        DataBinding.FieldName = 'AllocationChecked'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPaymentsSageChecked: TcxGridDBColumn
        Caption = 'Sage Checked'
        DataBinding.FieldName = 'SageChecked'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPaymentsBankChecked: TcxGridDBColumn
        Caption = 'Bank Checked'
        DataBinding.FieldName = 'BankChecked'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPaymentsScore: TcxGridDBColumn
        DataBinding.FieldName = 'Score'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPaymentsCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPaymentsCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPaymentsCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPaymentsPaymentReceivedDateIdx: TcxGridDBColumn
        Caption = 'Payment Received Date'
        DataBinding.FieldName = 'PaymentReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        SortIndex = 1
        SortOrder = soAscending
        VisibleForCustomization = False
        Width = 90
      end
    end
    object tvShipped: TcxGridDBTableView
      Tag = 1
      DataController.DataSource = dsShipped
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = tvShippedJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvShippedLF_SIZE_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvShippedFinalized_Sales_Amount
        end
        item
          Format = '0.0'
          Kind = skAverage
          Position = spFooter
          Column = tvShippedDaysBetween_ShippedDelivery
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = tvShippedJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvShippedLF_SIZE_Final
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvShippedFinalized_Sales_Amount
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = tvShippedDaysBetween_ShippedDelivery
        end>
      DataController.Summary.Options = [soNullIgnore]
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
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
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvInProcessCustomDrawColumnHeader
      object tvShippedctJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ctJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvShippedJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShippedPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShippedSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShippedContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShippedBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShippedOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShippedJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShippedJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvShippedMiles_From_Shop: TcxGridDBColumn
        Caption = 'Miles From Shop'
        DataBinding.FieldName = 'Miles_From_Shop'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(0)'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvShippedSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShippedFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShippedFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvShippedLF_SIZE_Final: TcxGridDBColumn
        Caption = 'LF SIZE Final'
        DataBinding.FieldName = 'LF_SIZE_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvShippedsite_ready_date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'site_ready_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShippedcommitted_delivery_date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'committed_delivery_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShippedplanned_install_date: TcxGridDBColumn
        Caption = 'Planed Install Date'
        DataBinding.FieldName = 'planned_install_date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvShippedorders: TcxGridDBColumn
        Caption = 'Orders'
        DataBinding.FieldName = 'orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvShippedDaysBetween_ShippedDelivery: TcxGridDBColumn
        AlternateCaption = 'Between Comm. Delivery / Delivery Complete'
        Caption = 'Days Past'
        DataBinding.FieldName = 'DaysBetween_ShippedDelivery'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Width = 57
      end
      object tvShippedshipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.Kind = ckDateTime
        Properties.SaveTime = False
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvShippedClosed_by_payment: TcxGridDBColumn
        Caption = 'Closed by Payment'
        DataBinding.FieldName = 'Closed_by_payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvShippedFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvReceivable: TcxGridDBTableView
      OnDblClick = tvReceivableDblClick
      OnEditing = tvReceivableEditing
      DataController.DataSource = dsReceivable
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReceivableJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvReceivableDiscountAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvReceivableFinalizedAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvReceivableContractlessDiscount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvReceivableRemainingBalance
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReceivableOpenWorkOrders
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReceivableJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvReceivableDiscountAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvReceivableFinalizedAmount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvReceivableContractlessDiscount
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvReceivableRemainingBalance
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReceivableOpenWorkOrders
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvReceivableCustomDrawColumnHeader
      object tvReceivableJobID: TcxGridDBColumn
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
      object tvReceivableJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvReceivablePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReceivableContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReceivableContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReceivableProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInProcessProductLineStylesGetContentStyle
        Width = 110
      end
      object tvReceivableOWNER: TcxGridDBColumn
        Caption = 'Owner'
        DataBinding.FieldName = 'OWNER'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReceivableBillingTerms: TcxGridDBColumn
        Caption = 'Billing Terms'
        DataBinding.FieldName = 'BillingTerms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReceivableNetDays: TcxGridDBColumn
        Caption = 'Net Days'
        DataBinding.FieldName = 'NetDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReceivableRetention: TcxGridDBColumn
        DataBinding.FieldName = 'Retention'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReceivableJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvReceivableStreetName: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReceivableJobLocation: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReceivableSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReceivableFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReceivableDiscountAmount: TcxGridDBColumn
        Caption = 'Discount Amount'
        DataBinding.FieldName = 'DiscountAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReceivableContractlessDiscount: TcxGridDBColumn
        Caption = 'Contract less Discount'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Finalized Amount]-[Discount Amount]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReceivableScheduledMaterialDelivery: TcxGridDBColumn
        Caption = 'Scheduled Material Delivery'
        DataBinding.FieldName = 'ScheduledMaterialDelivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReceivableScheduleInstallCompleteDate: TcxGridDBColumn
        Caption = 'Schedule Install Complete Date'
        DataBinding.FieldName = 'ScheduleInstallCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReceivablePreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReceivableFinalPaymentDate: TcxGridDBColumn
        Caption = 'Final Payment Date'
        DataBinding.FieldName = 'FinalPaymentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReceivableRemainingBalance: TcxGridDBColumn
        Caption = 'Remaining Balance'
        DataBinding.FieldName = 'RemainingBalance'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReceivableCompleteInstall: TcxGridDBColumn
        Caption = 'Company Install Complete (Yes/No)'
        DataBinding.FieldName = 'CompleteInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReceivableCompletePunchlist: TcxGridDBColumn
        Caption = 'Company Punchlist Complete (Yes/No)'
        DataBinding.FieldName = 'CompletePunchlist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReceivableOpenWorkOrders: TcxGridDBColumn
        Caption = '# of Open Workorders'
        DataBinding.FieldName = 'OpenWorkOrders'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReceivableJobFolderLink: TcxGridDBColumn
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
      object tvReceivableStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReceivableProductLineID: TcxGridDBColumn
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
      object tvReceivableBillingNotes: TcxGridDBColumn
        Caption = 'Billing Notes'
        DataBinding.FieldName = 'BillingNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object tvPDSShipped: TcxGridDBTableView
      OnDblClick = tvPDSShippedDblClick
      OnMouseDown = tvPDSShippedMouseDown
      OnEditing = tvPDSShippedEditing
      DataController.DataSource = dsPDSShipped
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'KeyField'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPDSShippedJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSShippedFinalizedAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPDSShippedJobNum
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPDSShippedFinalizedAmount
        end>
      DataController.OnCompare = tvPCTWODataControllerCompare
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAccounting.styOddRow
      OnCustomDrawColumnHeader = tvPDSShippedCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPDSShippedCustomDrawGroupCell
      object tvPDSShippedKeyField: TcxGridDBColumn
        DataBinding.FieldName = 'KeyField'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPDSShippedJobID: TcxGridDBColumn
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
      object tvPDSShippedProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPDSShippedProductLineStylesGetContentStyle
        Width = 115
      end
      object tvPDSShippedJobNum: TcxGridDBColumn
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
      object tvPDSShippedPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPDSShippedProductID: TcxGridDBColumn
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
      object tvPDSShippedProductLineID: TcxGridDBColumn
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
      object tvPDSShippedContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSShippedJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSShippedJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSShippedPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSShippedPDSJobRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'PDSJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSShippedAccruedDate: TcxGridDBColumn
        Tag = 1
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSShippedInstalledDate: TcxGridDBColumn
        Caption = 'Install Complete Date'
        DataBinding.FieldName = 'InstalledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object tvPDSShippedFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSShippedFinalInvoiceDate: TcxGridDBColumn
        Caption = 'Final Invoice Date'
        DataBinding.FieldName = 'FinalInvoiceDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPDSShippedTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSShippedPOTotalCost: TcxGridDBColumn
        Caption = 'Total PO Cost'
        DataBinding.FieldName = 'POTotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSShippedPOProductCost: TcxGridDBColumn
        Caption = 'Material PO Cost'
        DataBinding.FieldName = 'POProductCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSShippedSalesTaxAmount: TcxGridDBColumn
        Caption = 'Sales Tax Amount'
        DataBinding.FieldName = 'SalesTaxAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPDSShippedPOInstallCost: TcxGridDBColumn
        Caption = 'Sub Labor PO Cost'
        DataBinding.FieldName = 'POInstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSShippedJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 361
      end
    end
    object lvInProcess: TcxGridLevel
      Caption = 'In Process'
      GridView = tvInProcess
    end
    object lvReceivable: TcxGridLevel
      Caption = 'Receivable'
      GridView = tvReceivable
    end
    object lvPreBill: TcxGridLevel
      Caption = 'Pre-Bill'
      GridView = tvPreBill
    end
    object lvPreLien: TcxGridLevel
      Caption = 'Pre-Lien'
      GridView = tvPreLien
    end
    object lvShipped: TcxGridLevel
      Caption = 'Shipped Jobs'
      GridView = tvShipped
    end
    object lvPDSShipped: TcxGridLevel
      Caption = 'PDS Shipped Jobs'
      GridView = tvPDSShipped
    end
    object lvInCollections: TcxGridLevel
      Caption = 'In Collection'
      GridView = tvInCollections
    end
    object lvPCTWO: TcxGridLevel
      Caption = 'PCT Work Orders'
      GridView = tvPCTWO
    end
    object lvPDSWO: TcxGridLevel
      Caption = 'PDS Work Orders'
      GridView = tvPDSWO
    end
    object lvPayments: TcxGridLevel
      Caption = 'Payments'
      GridView = tvPayments
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1083
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 548
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmAccounting.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAccounting
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAccounting
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAccounting
      end
      object btnExpandAll: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAccounting
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnSearch: TToolButton
        Left = 319
        Top = 0
        Caption = 'Job # Search'
        ImageIndex = 15
        OnClick = btnSearchClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnShowAllPLs: TToolButton
        Left = 368
        Top = 0
        Hint = 'Show All Product Lines'
        Caption = 'btnShowAllPLs'
        Enabled = False
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnShowAllPLsClick
      end
      object ToolButton6: TToolButton
        Left = 409
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 417
        Top = 0
        Hint = 'Export grid Data to Excel'
        Caption = 'btnExportToExcel'
        ImageIndex = 20
        OnClick = btnExportToExcelClick
      end
      object ToolButton8: TToolButton
        Left = 458
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 21
        Style = tbsSeparator
      end
      object ToolButton9: TToolButton
        Left = 466
        Top = 0
        Action = acSave
      end
      object ToolButton10: TToolButton
        Left = 507
        Top = 0
        Action = acCancel
      end
    end
    object btnPayments: TcxButton
      Left = 864
      Top = 9
      Width = 115
      Height = 25
      Caption = 'New Cash Payment'
      TabOrder = 1
      OnClick = btnPaymentsClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 834
    Top = 302
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 872
    Top = 302
  end
  inherited tmrCheckUpdate: TTimer
    Left = 796
    Top = 302
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 948
    Top = 302
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdAccounting
    PopupMenus = <>
    Left = 758
    Top = 302
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Work In Process'
    Version = 0
    Left = 910
    Top = 302
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdAccounting
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Accounting Grid')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process Report'
      ReportDocument.CreationDate = 40234.535560254630000000
      ReportDocument.Creator = 'PCT'
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryInProcess: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.ID AS ProductID'#13#10#9',JD.JobNum'#13#10#9',' +
      'JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.' +
      'Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Fin' +
      'alized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Planned_Shipped_Da' +
      'te'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9 +
      ',JD.Percent_Complete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.' +
      'Acctng_Next_Followup'#13#10#9',JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',CTL.' +
      'Bidsubmitted'#13#10#9',CTL.BidAmount'#13#10#9',CTL.LFBid'#13#10#9',JD.Approved_Sales'#13 +
      #10#9',JD.Sales_Amount'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent'#13 +
      #10#9',JD.PreBill_Sent'#13#10#9',JD.Final_Invoice'#13#10#9',JD.Closed_by_Payment'#13#10 +
      #9',JD.Delivery_Comments'#13#10#9',JD.Deposit_Invoiced'#13#10#9',JD.Deposit_Rece' +
      'ived'#13#10#9',JD.Deposit_Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',J' +
      'D.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',JD.Design_' +
      'Deposit_Received'#13#10#9',JD.Design_Deposit_Amount'#13#10#9',CTL.Lost_Sales_D' +
      'ate'#13#10#9','#39'Cabinets'#39' AS ProductLine'#13#10#9',1 AS ProductLineID'#13#10#9',JD.Des' +
      'cription'#13#10#9',CPL.BillingTerms'#13#10#9',NULL AS DiscountAmount'#13#10'  '#9',NULL' +
      ' AS ContractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customt' +
      'eamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'LEFT OUTER JOIN ContractorPro' +
      'ductLine CPL ON CPL.ContractorID = JD.ContractorID AND CPL.Produ' +
      'ctLine = '#39'Cabinets'#39#13#10'WHERE (JD.Approved_Sales IS NOT NULL OR JD.' +
      'Finalized_Sales IS NOT NULL) '#13#10#9'AND (JD.Closed_by_payment IS NUL' +
      'L) '#13#10#9'AND NOT(JD.JobNum IN (888,999)) AND (JD.JobNum <> '#39'1000'#39') ' +
      #13#10#13#10'UNION All'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',AJ.ID AS ProductID' +
      #13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',J' +
      'D.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',AJ.Finalize' +
      'd_Date'#13#10#9',AJ.Finalized_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',AJ.Delivery' +
      'Install_Scheduled'#13#10#9',AJ.DeliveryInstall_Scheduled'#13#10#9',JD.Finish_T' +
      'ype'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete_Of_Job'#13#10#9',JD.Committed_' +
      'Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',AJ.DeliveryInstall_C' +
      'omplete'#13#10#9',AJ.DeliveryInstall_Comments'#13#10#9',AJ.BidSent_Date'#13#10#9',AJ.' +
      'BidSent_Amount'#13#10#9',NULL'#13#10#9',AJ.Sold_Date'#13#10#9',AJ.Sold_Amount'#13#10#9',JD.L' +
      'F_Size'#13#10#9',JD.Buyer'#13#10#9',NULL'#13#10#9',AJ.PreBill_Sent'#13#10#9',AJ.Final_Invoic' +
      'e'#13#10#9',AJ.Closed_by_Payment'#13#10#9',AJ.DeliveryInstall_Comments'#13#10#9',AJ.D' +
      'eposit_Invoiced'#13#10#9',AJ.Deposit_Received'#13#10#9',AJ.Deposit_Amount'#13#10#9',J' +
      'D.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13 +
      #10#9',JD.In_Collections'#13#10#9',NULL AS Design_Deposit_Received'#13#10#9',NULL ' +
      'AS Design_Deposit_Amount'#13#10#9',AJ.LostBid_Date'#13#10#9','#39'Appliance'#39' AS Pr' +
      'oductLine'#13#10#9',2 AS ProductLineID'#13#10#9',AJ.Description'#13#10#9',CPL.Billing' +
      'Terms'#13#10#9',AJ.DiscountAmount'#13#10'  '#9',(AJ.ProductAmount + AJ.SalesTaxA' +
      'mount + AJ.FreightAmount + AJ.InstallAmount - AJ.DiscountAmount)' +
      ' AS ContractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Applian' +
      'ce_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ContractorProdu' +
      'ctLine CPL ON CPL.ContractorID = JD.ContractorID AND CPL.Product' +
      'Line = '#39'Appliance'#39#13#10'WHERE (AJ.Sold_Date IS NOT NULL) '#13#10#9'AND (AJ.' +
      'Closed_by_payment IS NULL) '#13#10#9'AND NOT(JD.JobNum IN (888,999)) AN' +
      'D (JD.JobNum <> '#39'1000'#39') '#13#10#13#10'UNION ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS Job' +
      'ID'#13#10#9',CJ.ID AS ProductID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Cla' +
      'ss'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sale' +
      's_Initial'#13#10#9',CJ.Finalized_Date'#13#10#9',CJ.Finalized_Amount'#13#10#9',JD.LF_S' +
      'ize_Final'#13#10#9',CJ.DeliveryInstall_Scheduled'#13#10#9',CJ.DeliveryInstall_' +
      'Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete' +
      '_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup' +
      #13#10#9',CJ.DeliveryInstall_Complete'#13#10#9',CJ.DeliveryInstall_Comments'#13#10 +
      #9',CJ.BidSent_Date'#13#10#9',CJ.BidSent_Amount'#13#10#9',NULL'#13#10#9',CJ.Sold_Date'#13#10 +
      #9',CJ.Sold_Amount'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',NULL'#13#10#9',CJ.PreBill' +
      '_Sent'#13#10#9',CJ.Final_Invoice'#13#10#9',CJ.Closed_by_Payment'#13#10#9',CJ.Delivery' +
      'Install_Comments'#13#10#9',CJ.Deposit_Invoiced'#13#10#9',CJ.Deposit_Received'#13#10 +
      #9',CJ.Deposit_Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.Offi' +
      'cePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',NULL AS Design_D' +
      'eposit_Received'#13#10#9',NULL AS Design_Deposit_Amount'#13#10#9',CJ.LostBid_D' +
      'ate'#13#10#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',C' +
      'J.Description'#13#10#9',CPL.BillingTerms'#13#10#9',CJ.DiscountAmount'#13#10'  '#9',(CJ.' +
      'ProductAmount + CJ.SalesTaxAmount + CJ.InstallAmount - CJ.Discou' +
      'ntAmount) AS ContractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOI' +
      'N CounterTop_Jobs CJ ON CJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN Contr' +
      'actorProductLine CPL ON CPL.ContractorID = JD.ContractorID AND C' +
      'PL.ProductLine = '#39'Solid Surface'#39#13#10'WHERE (CJ.Sold_Date IS NOT NUL' +
      'L) '#13#10#9'AND (CJ.Closed_by_payment IS NULL) '#13#10#9'AND NOT(JD.JobNum IN' +
      ' (888,999)) AND (JD.JobNum <> '#39'1000'#39') '#13#10#13#10'UNION ALL'#13#10#13#10'SELECT '#13#10 +
      #9' JD.ID AS JobID'#13#10#9',CJ.ID AS ProductID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10 +
      #9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Locat' +
      'ion'#13#10#9',JD.Sales_Initial'#13#10#9',CJ.Finalized_Date'#13#10#9',CJ.Finalized_Amo' +
      'unt'#13#10#9',JD.LF_Size_Final'#13#10#9',CJ.DeliveryInstall_Scheduled'#13#10#9',CJ.De' +
      'liveryInstall_Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Pe' +
      'rcent_Complete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Acctng' +
      '_Next_Followup'#13#10#9',CJ.DeliveryInstall_Complete'#13#10#9',CJ.DeliveryInst' +
      'all_Comments'#13#10#9',CJ.BidSent_Date'#13#10#9',CJ.BidSent_Amount'#13#10#9',NULL'#13#10#9',' +
      'CJ.Sold_Date'#13#10#9',CJ.Sold_Amount'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',NULL' +
      #13#10#9',CJ.PreBill_Sent'#13#10#9',CJ.Final_Invoice'#13#10#9',CJ.Closed_by_Payment'#13 +
      #10#9',CJ.DeliveryInstall_Comments'#13#10#9',CJ.Deposit_Invoiced'#13#10#9',CJ.Depo' +
      'sit_Received'#13#10#9',CJ.Deposit_Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSu' +
      'per'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',NU' +
      'LL AS Design_Deposit_Received'#13#10#9',NULL AS Design_Deposit_Amount'#13#10 +
      #9',CJ.LostBid_Date'#13#10#9','#39'Tile'#39' AS ProductLine'#13#10#9',5 AS ProductLineID' +
      #13#10#9',CJ.Description'#13#10#9',CPL.BillingTerms'#13#10#9',CJ.DiscountAmount'#13#10'  '#9 +
      ',(CJ.ProductAmount + CJ.SalesTaxAmount + CJ.InstallAmount - CJ.D' +
      'iscountAmount) AS ContractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNE' +
      'R JOIN Tile_Jobs CJ ON CJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN Contra' +
      'ctorProductLine CPL ON CPL.ContractorID = JD.ContractorID AND CP' +
      'L.ProductLine = '#39'Tile'#39#13#10'WHERE (CJ.Sold_Date IS NOT NULL) '#13#10#9'AND ' +
      '(CJ.Closed_by_payment IS NULL) '#13#10#9'AND NOT(JD.JobNum IN (888,999)' +
      ') AND (JD.JobNum <> '#39'1000'#39') '#13#10'UNION ALL'#13#10#13#10#13#10'SELECT '#13#10#9' JD.ID AS' +
      ' JobID'#13#10#9',CJ.ID AS ProductID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales' +
      '_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.' +
      'Sales_Initial'#13#10#9',CJ.Finalized_Date'#13#10#9',CJ.Finalized_Amount'#13#10#9',JD.' +
      'LF_Size_Final'#13#10#9',CJ.DeliveryInstall_Scheduled'#13#10#9',CJ.DeliveryInst' +
      'all_Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Comp' +
      'lete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Acctng_Next_Foll' +
      'owup'#13#10#9',CJ.DeliveryInstall_Complete'#13#10#9',CJ.DeliveryInstall_Commen' +
      'ts'#13#10#9',CJ.BidSent_Date'#13#10#9',CJ.BidSent_Amount'#13#10#9',NULL'#13#10#9',CJ.Sold_Da' +
      'te'#13#10#9',CJ.Sold_Amount'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',NULL'#13#10#9',CJ.Pre' +
      'Bill_Sent'#13#10#9',CJ.Final_Invoice'#13#10#9',CJ.Closed_by_Payment'#13#10#9',CJ.Deli' +
      'veryInstall_Comments'#13#10#9',CJ.Deposit_Invoiced'#13#10#9',CJ.Deposit_Receiv' +
      'ed'#13#10#9',CJ.Deposit_Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.' +
      'OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',NULL AS Desi' +
      'gn_Deposit_Received'#13#10#9',NULL AS Design_Deposit_Amount'#13#10#9',CJ.LostB' +
      'id_Date'#13#10#9','#39'Wood'#39' AS ProductLine'#13#10#9',6 AS ProductLineID'#13#10#9',CJ.Des' +
      'cription'#13#10#9',CPL.BillingTerms'#13#10#9',CJ.DiscountAmount'#13#10'  '#9',(CJ.Produ' +
      'ctAmount + CJ.SalesTaxAmount + CJ.InstallAmount - CJ.DiscountAmo' +
      'unt) AS ContractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Woo' +
      'd_Jobs CJ ON CJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ContractorProduc' +
      'tLine CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductL' +
      'ine = '#39'Wood'#39#13#10'WHERE (CJ.Sold_Date IS NOT NULL) '#13#10#9'AND (CJ.Closed' +
      '_by_payment IS NULL) '#13#10#9'AND NOT(JD.JobNum IN (888,999)) AND (JD.' +
      'JobNum <> '#39'1000'#39') '#13#10'UNION ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',CJ' +
      '.ID AS ProductID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD' +
      '.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initia' +
      'l'#13#10#9',CJ.Finalized_Date'#13#10#9',CJ.Finalized_Amount'#13#10#9',JD.LF_Size_Fina' +
      'l'#13#10#9',CJ.DeliveryInstall_Scheduled'#13#10#9',CJ.DeliveryInstall_Schedule' +
      'd'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete_Of_Job'#13 +
      #10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',CJ.D' +
      'eliveryInstall_Complete'#13#10#9',CJ.DeliveryInstall_Comments'#13#10#9',CJ.Bid' +
      'Sent_Date'#13#10#9',CJ.BidSent_Amount'#13#10#9',NULL'#13#10#9',CJ.Sold_Date'#13#10#9',CJ.Sol' +
      'd_Amount'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',NULL'#13#10#9',CJ.PreBill_Sent'#13#10#9 +
      ',CJ.Final_Invoice'#13#10#9',CJ.Closed_by_Payment'#13#10#9',CJ.DeliveryInstall_' +
      'Comments'#13#10#9',CJ.Deposit_Invoiced'#13#10#9',CJ.Deposit_Received'#13#10#9',CJ.Dep' +
      'osit_Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13 +
      #10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',NULL AS Design_Deposit_R' +
      'eceived'#13#10#9',NULL AS Design_Deposit_Amount'#13#10#9',CJ.LostBid_Date'#13#10#9','#39 +
      'Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLineID'#13#10#9',CJ.Description'#13#10 +
      #9',CPL.BillingTerms'#13#10#9',CJ.DiscountAmount'#13#10'  '#9',(CJ.ProductAmount +' +
      ' CJ.SalesTaxAmount + CJ.InstallAmount - CJ.DiscountAmount) AS Co' +
      'ntractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Carpet_Jobs C' +
      'J ON CJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ContractorProductLine CP' +
      'L ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLine = '#39'C' +
      'arpet'#39#13#10'WHERE (CJ.Sold_Date IS NOT NULL) '#13#10#9'AND (CJ.Closed_by_pa' +
      'yment IS NULL) '#13#10#9'AND NOT(JD.JobNum IN (888,999)) AND (JD.JobNum' +
      ' <> '#39'1000'#39') '#13#10'UNION ALL'#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',CJ.ID AS P' +
      'roductID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contrac' +
      'tor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',CJ.' +
      'Finalized_Date'#13#10#9',CJ.Finalized_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',CJ.' +
      'DeliveryInstall_Scheduled'#13#10#9',CJ.DeliveryInstall_Scheduled'#13#10#9',JD.' +
      'Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete_Of_Job'#13#10#9',JD.Co' +
      'mmitted_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',CJ.DeliveryI' +
      'nstall_Complete'#13#10#9',CJ.DeliveryInstall_Comments'#13#10#9',CJ.BidSent_Dat' +
      'e'#13#10#9',CJ.OrginalBid_Amount'#13#10#9',NULL'#13#10#9',CJ.Sold_Date'#13#10#9',CJ.Sold_Amo' +
      'unt'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',NULL'#13#10#9',CJ.PreBill_Sent'#13#10#9',CJ.F' +
      'inal_Invoice'#13#10#9',CJ.Closed_by_Payment'#13#10#9',CJ.DeliveryInstall_Comme' +
      'nts'#13#10#9',CJ.Deposit_Invoiced'#13#10#9',CJ.Deposit_Received'#13#10#9',CJ.Deposit_' +
      'Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD' +
      '.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',NULL AS Design_Deposit_Receiv' +
      'ed'#13#10#9',NULL AS Design_Deposit_Amount'#13#10#9',CJ.LostBid_Date'#13#10#9','#39'Desig' +
      'n Service'#39' AS ProductLine'#13#10#9',9 AS ProductLineID'#13#10#9',CJ.Descriptio' +
      'n'#13#10#9',CPL.BillingTerms'#13#10#9',CJ.DiscountAmount'#13#10'  '#9',(CJ.ProductAmoun' +
      't + CJ.SalesTaxAmount + CJ.InstallAmount - CJ.DiscountAmount) AS' +
      ' ContractLessDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Design_Job' +
      's CJ ON CJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ContractorProductLine' +
      ' CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLine =' +
      ' '#39'Design Service'#39#13#10'WHERE (CJ.Sold_Date IS NOT NULL) '#13#10#9'AND (CJ.C' +
      'losed_by_payment IS NULL) '#13#10#9'AND NOT(JD.JobNum IN (888,999)) AND' +
      ' (JD.JobNum <> '#39'1000'#39') '#13#10'UNION ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13 +
      #10#9',CJ.ID AS ProductID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13 +
      #10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_I' +
      'nitial'#13#10#9',CJ.Finalized_Date'#13#10#9',CJ.Finalized_Amount'#13#10#9',JD.LF_Size' +
      '_Final'#13#10#9',CJ.DeliveryInstall_Scheduled'#13#10#9',CJ.DeliveryInstall_Sch' +
      'eduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete_Of' +
      '_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9 +
      ',CJ.DeliveryInstall_Complete'#13#10#9',CJ.DeliveryInstall_Comments'#13#10#9',C' +
      'J.BidSent_Date'#13#10#9',CJ.OrginalBid_Amount'#13#10#9',NULL'#13#10#9',CJ.Sold_Date'#13#10 +
      #9',CJ.Sold_Amount'#13#10#9',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',NULL'#13#10#9',CJ.PreBill' +
      '_Sent'#13#10#9',CJ.Final_Invoice'#13#10#9',CJ.Closed_by_Payment'#13#10#9',CJ.Delivery' +
      'Install_Comments'#13#10#9',CJ.Deposit_Invoiced'#13#10#9',CJ.Deposit_Received'#13#10 +
      #9',CJ.Deposit_Amount'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.Offi' +
      'cePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',NULL AS Design_D' +
      'eposit_Received'#13#10#9',NULL AS Design_Deposit_Amount'#13#10#9',CJ.LostBid_D' +
      'ate'#13#10#9','#39'Window Covering'#39' AS ProductLine'#13#10#9',8 AS ProductLineID'#13#10#9 +
      ',CJ.Description'#13#10#9',CPL.BillingTerms'#13#10#9',CJ.DiscountAmount'#13#10'  '#9',(C' +
      'J.ProductAmount + CJ.SalesTaxAmount + CJ.FreightAmount + CJ.Inst' +
      'allAmount - CJ.DiscountAmount) AS ContractLessDiscount'#13#10'FROM PCJ' +
      'obData JD'#13#10#9'INNER JOIN Window_Jobs CJ ON CJ.JobID = JD.ID'#13#10#9'LEFT' +
      ' OUTER JOIN ContractorProductLine CPL ON CPL.ContractorID = JD.C' +
      'ontractorID AND CPL.ProductLine = '#39'Window Covering'#39#13#10'WHERE (CJ.S' +
      'old_Date IS NOT NULL) '#13#10#9'AND (CJ.Closed_by_payment IS NULL) '#13#10#9'A' +
      'ND NOT(JD.JobNum IN (888,999)) AND (JD.JobNum <> '#39'1000'#39') '#13#10
    Parameters = <>
    Left = 48
    Top = 160
  end
  object qryPreBill: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' JobID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Sales_Class'#13#10#9',Contractor'#13#10 +
      #9',Job_Name'#13#10#9',Job_Location'#13#10#9',Sales_Initial'#13#10#9',Finalized_Sales'#13#10 +
      #9',Approved_Sales'#13#10#9',Finalized_Sales_Amount'#13#10#9',LF_Size_Final'#13#10#9',P' +
      'lanned_Shipped_Date'#13#10#9',Planned_Install_Date'#13#10#9',Finish_Type'#13#10#9',In' +
      'stall'#13#10#9',Percent_Complete_Of_Job'#13#10#9',Committed_Delivery_Date'#13#10#9',A' +
      'cctng_Next_Followup'#13#10#9',Shipped'#13#10#9',InstallComments'#13#10#9',Bidsubmitte' +
      'd'#13#10#9',BidAmount'#13#10#9',LFBid'#13#10#9',Sales_Amount'#13#10#9',LF_Size'#13#10#9',Buyer'#13#10#9',P' +
      'reLien_Sent'#13#10#9',PreBill_Sent'#13#10#9',Delivery_Comments'#13#10#9',Deposit_Rece' +
      'ived'#13#10#9',Final_Invoice'#13#10#9',Closed_by_Payment'#13#10#9',Comments'#13#10#9',Projec' +
      'tSuper'#13#10#9',OfficePhone'#13#10#9',CellPhone'#13#10#9',In_Collections'#13#10#9',Deposit_' +
      'Invoiced'#13#10#9',ProductLine'#13#10#9',ProductLineID'#13#10#9',PreBillStage'#13#10#9',Sche' +
      'dMaterialDelv'#13#10#9',SchedInstallComplete'#13#10#9',ProjectType'#13#10#9',BillingT' +
      'erms'#13#10#9',DiscountAmount'#13#10'  '#9',ContractLessDiscount'#13#10'FROM'#13#10'(SELECT ' +
      #13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',' +
      'JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Init' +
      'ial'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Finalized_S' +
      'ales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Planned_Shipped_Date'#13#10#9',JD' +
      '.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Perc' +
      'ent_Complete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Acctng_N' +
      'ext_Followup'#13#10#9',JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',CTL.Bidsubmi' +
      'tted'#13#10#9',CTL.BidAmount'#13#10#9',CTL.LFBid'#13#10#9',JD.Sales_Amount'#13#10#9',JD.LF_S' +
      'ize'#13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent'#13#10#9',JD.PreBill_Sent'#13#10#9',JD.Deli' +
      'very_Comments'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',JD.C' +
      'losed_by_Payment'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficeP' +
      'hone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',JD.Deposit_Invoiced' +
      #13#10#9','#39'Cabinets'#39' AS ProductLine'#13#10#9',1 AS ProductLineID'#13#10#9',S.PreBill' +
      'Stage'#13#10#9',PJS.MaterialDeliveryDate AS SchedMaterialDelv'#13#10#9',PJS.In' +
      'stallCompleteDate AS SchedInstallComplete'#13#10#9',PP.ProjectType'#13#10#9',C' +
      'PL.BillingTerms'#13#10#9',NULL AS DiscountAmount'#13#10'  '#9',NULL AS ContractL' +
      'essDiscount'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON' +
      ' CTL.JobNum = JD.ID'#13#10#9'LEFT OUTER JOIN vPreBillStage S ON S.ID = ' +
      'JD.ID AND S.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN dbo.ProductJobSc' +
      'hedule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.Projec' +
      'tID AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN ProductProjects ' +
      'PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN ContractorProductLi' +
      'ne CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLine' +
      ' = '#39'Cabinets'#39#13#10'WHERE JD.Approved_Sales IS NOT NULL '#13#10#9'AND (CTL.L' +
      'ost_Sales_Date IS NULL)'#13#10#9'AND (JD.JobNum <> '#39'999'#39')'#13#10#9'AND (JD.Job' +
      'Num <> '#39'1000'#39')'#13#10#9'AND JD.Committed_Delivery_Date BETWEEN GETDATE(' +
      ') AND DATEADD(dd,21,GETDATE())'#13#10'UNION ALL'#13#10'SELECT P.JobID'#13#10#9',JD.' +
      'JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_N' +
      'ame'#13#10#9',JD.Job_Location'#13#10#9',P.SalesRep'#13#10#9',P.Finalized_Date'#13#10#9',P.So' +
      'ld_Date'#13#10#9'--,ISNULL(P.Finalized_Amount,0) - ISNULL(P.DiscountAmo' +
      'unt,0) AS Finalized_Amount'#13#10#9',P.Finalized_Amount'#13#10#9',JD.LF_Size_F' +
      'inal'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.InstallInspected_Schedul' +
      'ed'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete_Of_Job' +
      #13#10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',P.' +
      'DeliveryInstall_Complete'#13#10#9',JD.InstallComments'#13#10#9',P.BidSent_Date' +
      #13#10#9',P.BidSent_Amount'#13#10#9',CTL.LFBid'#13#10#9',P.Sold_Amount'#13#10#9',JD.LF_Size' +
      #13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent'#13#10#9',P.PreBill_Sent'#13#10#9',JD.Delivery' +
      '_Comments'#13#10#9',P.Deposit_Received'#13#10#9',P.Final_Invoice'#13#10#9',P.Closed_b' +
      'y_Payment'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9 +
      ',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',P.Deposit_Invoiced'#13#10#9','#39'App' +
      'liance'#39' AS ProductLine'#13#10#9',2 AS ProductLineID '#13#10#9',S.PreBillStage'#13 +
      #10#9',PJS.MaterialDeliveryDate AS SchedMaterialDelv'#13#10#9',PJS.InstallC' +
      'ompleteDate AS SchedInstallComplete'#13#10#9',PP.ProjectType'#13#10#9',CPL.Bil' +
      'lingTerms'#13#10#9',P.DiscountAmount'#13#10'  '#9',(P.ProductAmount + P.SalesTax' +
      'Amount + P.FreightAmount + P.InstallAmount - P.DiscountAmount) A' +
      'S ContractLessDiscount'#13#10'FROM Appliance_Jobs P'#13#10#9'INNER JOIN PCJob' +
      'Data JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN customteamlog CTL ON CTL' +
      '.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillStage S ON S.ID = P.' +
      'ID AND S.ProductLineID = 2'#13#10#9'LEFT OUTER JOIN dbo.ProductJobSched' +
      'ule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.ProjectID' +
      ' AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN ProductProjects PP ' +
      'ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN ContractorProductLine ' +
      'CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLine = ' +
      #39'Appliance'#39#13#10'WHERE P.LostBid_Date IS NULL AND P.LostSale_Date IS' +
      ' NULL AND P.InstallInspected_Complete IS NULL'#13#10#9'AND PJS.InstallC' +
      'ompleteDate IS NOT NULL AND ProjectType <> '#39'Prod.'#39#13#10'UNION ALL'#13#10'S' +
      'ELECT P.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Co' +
      'ntractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',P.SalesRep'#13#10#9',P.Fi' +
      'nalized_Date'#13#10#9',P.Sold_Date'#13#10#9',P.Finalized_Amount'#13#10#9',P.Finalized' +
      '_Squarefoot'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.InstallInspected_' +
      'Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete' +
      '_Of_Job'#13#10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acctng_Next_Followu' +
      'p'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',JD.InstallComments'#13#10#9',P.BidSe' +
      'nt_Date'#13#10#9',P.BidSent_Amount'#13#10#9',P.BidSent_SquareFoot'#13#10#9',P.Sold_Am' +
      'ount'#13#10#9',P.Sold_Squarefoot'#13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent'#13#10#9',P.Pr' +
      'eBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',P.Deposit_Received'#13#10#9',P.Fi' +
      'nal_Invoice'#13#10#9',P.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',JD.ProjectS' +
      'uper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',P' +
      '.Deposit_Invoiced'#13#10#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9',3 AS Prod' +
      'uctLineID '#13#10#9',S.PreBillStage'#13#10#9',PJS.MaterialDeliveryDate AS Sche' +
      'dMaterialDelv'#13#10#9',PJS.InstallCompleteDate AS SchedInstallComplete' +
      #13#10#9',PP.ProjectType'#13#10#9',CPL.BillingTerms'#13#10#9',P.DiscountAmount'#13#10'  '#9',' +
      '(P.ProductAmount + P.SalesTaxAmount + P.InstallAmount - P.Discou' +
      'ntAmount) AS ContractLessDiscount'#13#10'FROM CounterTop_Jobs P'#13#10#9'INNE' +
      'R JOIN PCJobData JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN customteamlo' +
      'g CTL ON CTL.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillStage S ' +
      'ON S.ID = P.ID AND S.ProductLineID = 3'#13#10#9'LEFT OUTER JOIN dbo.Pro' +
      'ductJobSchedule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = ' +
      'JD.ProjectID AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN Product' +
      'Projects PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor' +
      'ProductLine CPL ON CPL.ContractorID = JD.ContractorID AND CPL.Pr' +
      'oductLine = '#39'Solid Surface'#39#13#10'WHERE P.LostBid_Date IS NULL AND P.' +
      'LostSale_Date IS NULL AND P.InstallInspected_Complete IS NULL'#13#10#9 +
      'AND PJS.InstallCompleteDate IS NOT NULL AND ProjectType <> '#39'Prod' +
      '.'#39#13#10'UNION ALL'#13#10'SELECT P.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sale' +
      's_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',P.' +
      'SalesRep'#13#10#9',P.Finalized_Date'#13#10#9',P.Sold_Date'#13#10#9',P.Finalized_Amoun' +
      't'#13#10#9',P.Finalized_SquareFoot'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.I' +
      'nstallInspected_Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.' +
      'Percent_Complete_Of_Job'#13#10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acc' +
      'tng_Next_Followup'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',JD.InstallCom' +
      'ments'#13#10#9',P.BidSent_Date'#13#10#9',P.BidSent_Amount'#13#10#9',P.BidSent_SquareF' +
      'oot'#13#10#9',P.Sold_Amount'#13#10#9',P.Sold_SquareFoot'#13#10#9',JD.Buyer'#13#10#9',JD.PreL' +
      'ien_Sent'#13#10#9',P.PreBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',P.Deposit_' +
      'Received'#13#10#9',P.Final_Invoice'#13#10#9',P.Closed_by_Payment'#13#10#9',JD.Comment' +
      's'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_' +
      'Collections'#13#10#9',P.Deposit_Invoiced'#13#10#9','#39'Tile'#39' AS ProductLine'#13#10#9',5 ' +
      'AS ProductLineID '#13#10#9',S.PreBillStage'#13#10#9',PJS.MaterialDeliveryDate ' +
      'AS SchedMaterialDelv'#13#10#9',PJS.InstallCompleteDate AS SchedInstallC' +
      'omplete'#13#10#9',PP.ProjectType'#13#10#9',CPL.BillingTerms'#13#10#9',P.DiscountAmoun' +
      't'#13#10'  '#9',(P.ProductAmount + P.SalesTaxAmount + P.InstallAmount - P' +
      '.DiscountAmount) AS ContractLessDiscount'#13#10'FROM Tile_Jobs P'#13#10#9'INN' +
      'ER JOIN PCJobData JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN customteaml' +
      'og CTL ON CTL.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillStage S' +
      ' ON S.ID = P.ID AND S.ProductLineID = 5'#13#10#9'LEFT OUTER JOIN dbo.Pr' +
      'oductJobSchedule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID =' +
      ' JD.ProjectID AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN Produc' +
      'tProjects PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contracto' +
      'rProductLine CPL ON CPL.ContractorID = JD.ContractorID AND CPL.P' +
      'roductLine = '#39'Tile'#39#13#10'WHERE P.LostBid_Date IS NULL AND P.LostSale' +
      '_Date IS NULL AND P.InstallInspected_Complete IS NULL'#13#10#9'AND PJS.' +
      'InstallCompleteDate IS NOT NULL AND ProjectType <> '#39'Prod.'#39#13#10'UNIO' +
      'N ALL'#13#10'SELECT P.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13 +
      #10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',P.SalesRep' +
      #13#10#9',P.Finalized_Date'#13#10#9',P.Sold_Date'#13#10#9',P.Finalized_Amount'#13#10#9',P.F' +
      'inalized_SquareFoot'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.InstallIn' +
      'spected_Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_' +
      'Complete_Of_Job'#13#10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acctng_Next' +
      '_Followup'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',JD.InstallComments'#13#10#9 +
      ',P.BidSent_Date'#13#10#9',P.BidSent_Amount'#13#10#9',P.BidSent_SquareFoot'#13#10#9',P' +
      '.Sold_Amount'#13#10#9',P.Sold_SquareFoot'#13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent' +
      #13#10#9',P.PreBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',P.Deposit_Received' +
      #13#10#9',P.Final_Invoice'#13#10#9',P.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',JD.' +
      'ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collecti' +
      'ons'#13#10#9',P.Deposit_Invoiced'#13#10#9','#39'Wood'#39' AS ProductLine'#13#10#9',6 AS Produ' +
      'ctLineID '#13#10#9',S.PreBillStage'#13#10#9',PJS.MaterialDeliveryDate AS Sched' +
      'MaterialDelv'#13#10#9',PJS.InstallCompleteDate AS SchedInstallComplete'#13 +
      #10#9',PP.ProjectType'#13#10#9',CPL.BillingTerms'#13#10#9',P.DiscountAmount'#13#10'  '#9',(' +
      'P.ProductAmount + P.SalesTaxAmount + P.InstallAmount - P.Discoun' +
      'tAmount) AS ContractLessDiscount'#13#10'FROM Wood_Jobs P'#13#10#9'INNER JOIN ' +
      'PCJobData JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN customteamlog CTL O' +
      'N CTL.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillStage S ON S.ID' +
      ' = P.ID AND S.ProductLineID = 6'#13#10#9'LEFT OUTER JOIN dbo.ProductJob' +
      'Schedule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.Proj' +
      'ectID AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN ProductProject' +
      's PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN ContractorProduct' +
      'Line CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLi' +
      'ne = '#39'Wood'#39#13#10'WHERE P.LostBid_Date IS NULL AND P.LostSale_Date IS' +
      ' NULL AND P.InstallInspected_Complete IS NULL'#13#10#9'AND PJS.InstallC' +
      'ompleteDate IS NOT NULL AND ProjectType <> '#39'Prod.'#39#13#10'UNION ALL'#13#10'S' +
      'ELECT P.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Co' +
      'ntractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',P.SalesRep'#13#10#9',P.Fi' +
      'nalized_Date'#13#10#9',P.Sold_Date'#13#10#9',P.Finalized_Amount'#13#10#9',P.Finalized' +
      '_SquareFoot'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.InstallInspected_' +
      'Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete' +
      '_Of_Job'#13#10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acctng_Next_Followu' +
      'p'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',JD.InstallComments'#13#10#9',P.BidSe' +
      'nt_Date'#13#10#9',P.BidSent_Amount'#13#10#9',P.BidSent_SquareFoot'#13#10#9',P.Sold_Am' +
      'ount'#13#10#9',P.Sold_SquareFoot'#13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent'#13#10#9',P.Pr' +
      'eBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',P.Deposit_Received'#13#10#9',P.Fi' +
      'nal_Invoice'#13#10#9',P.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',JD.ProjectS' +
      'uper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',P' +
      '.Deposit_Invoiced'#13#10#9','#39'Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLine' +
      'ID '#13#10#9',S.PreBillStage'#13#10#9',PJS.MaterialDeliveryDate AS SchedMateri' +
      'alDelv'#13#10#9',PJS.InstallCompleteDate AS SchedInstallComplete'#13#10#9',PP.' +
      'ProjectType'#13#10#9',CPL.BillingTerms'#13#10#9',P.DiscountAmount'#13#10'  '#9',(P.Prod' +
      'uctAmount + P.SalesTaxAmount + P.InstallAmount - P.DiscountAmoun' +
      't) AS ContractLessDiscount'#13#10'FROM Carpet_Jobs P'#13#10#9'INNER JOIN PCJo' +
      'bData JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN customteamlog CTL ON CT' +
      'L.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillStage S ON S.ID = P' +
      '.ID AND S.ProductLineID = 7'#13#10#9'LEFT OUTER JOIN dbo.ProductJobSche' +
      'dule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.ProjectI' +
      'D AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN ProductProjects PP' +
      ' ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN ContractorProductLine' +
      ' CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLine =' +
      ' '#39'Carpet'#39#13#10'WHERE P.LostBid_Date IS NULL AND P.LostSale_Date IS N' +
      'ULL AND P.InstallInspected_Complete IS NULL'#13#10#9'AND PJS.InstallCom' +
      'pleteDate IS NOT NULL AND ProjectType <> '#39'Prod.'#39#13#10'UNION ALL'#13#10'SEL' +
      'ECT P.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13#10#9',JD.Cont' +
      'ractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',P.SalesRep'#13#10#9',P.Fina' +
      'lized_Date'#13#10#9',P.Sold_Date'#13#10#9',P.Finalized_Amount'#13#10#9',JD.LF_Size_Fi' +
      'nal'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.InstallInspected_Schedule' +
      'd'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complete_Of_Job'#13 +
      #10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',P.D' +
      'eliveryInstall_Complete'#13#10#9',JD.InstallComments'#13#10#9',P.BidSent_Date'#13 +
      #10#9',P.BidSent_Amount'#13#10#9',CTL.LFbid'#13#10#9',P.Sold_Amount'#13#10#9',JD.LF_SIZE'#13 +
      #10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent'#13#10#9',P.PreBill_Sent'#13#10#9',JD.Delivery_' +
      'Comments'#13#10#9',P.Deposit_Received'#13#10#9',P.Final_Invoice'#13#10#9',P.Closed_by' +
      '_Payment'#13#10#9',JD.Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',' +
      'JD.CellPhone'#13#10#9',JD.In_Collections'#13#10#9',P.Deposit_Invoiced'#13#10#9','#39'Wind' +
      'ow Covering'#39' AS ProductLine'#13#10#9',8 AS ProductLineID '#13#10#9',S.PreBillS' +
      'tage'#13#10#9',PJS.MaterialDeliveryDate AS SchedMaterialDelv'#13#10#9',PJS.Ins' +
      'tallCompleteDate AS SchedInstallComplete'#13#10#9',PP.ProjectType'#13#10#9',CP' +
      'L.BillingTerms'#13#10#9',P.DiscountAmount'#13#10'  '#9',(P.ProductAmount + P.Sal' +
      'esTaxAmount + P.FreightAmount + P.InstallAmount - P.DiscountAmou' +
      'nt) AS ContractLessDiscount'#13#10'FROM Window_Jobs P'#13#10#9'INNER JOIN PCJ' +
      'obData JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN customteamlog CTL ON C' +
      'TL.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillStage S ON S.ID = ' +
      'P.ID AND S.ProductLineID = 8'#13#10#9'LEFT OUTER JOIN dbo.ProductJobSch' +
      'edule AS PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.Project' +
      'ID AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN ProductProjects P' +
      'P ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN ContractorProductLin' +
      'e CPL ON CPL.ContractorID = JD.ContractorID AND CPL.ProductLine ' +
      '= '#39'Window Covering'#39#13#10'WHERE P.LostBid_Date IS NULL AND P.LostSale' +
      '_Date IS NULL AND P.InstallInspected_Complete IS NULL'#13#10#9'AND PJS.' +
      'InstallCompleteDate IS NOT NULL AND ProjectType <> '#39'Prod.'#39#13#10'UNIO' +
      'N ALL'#13#10'SELECT P.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Class'#13 +
      #10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',P.SalesRep' +
      #13#10#9',P.Finalized_Date'#13#10#9',P.Sold_Date'#13#10#9',P.Finalized_Amount'#13#10#9',P.F' +
      'inalized_SquareFoot'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',P.InstallIn' +
      'spected_Scheduled'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_' +
      'Complete_Of_Job'#13#10#9',P.DeliveryInstall_Scheduled'#13#10#9',JD.Acctng_Next' +
      '_Followup'#13#10#9',P.DeliveryInstall_Complete'#13#10#9',JD.InstallComments'#13#10#9 +
      ',P.BidSent_Date'#13#10#9',P.BidSent_Amount'#13#10#9',P.BidSent_SquareFoot'#13#10#9',P' +
      '.Sold_Amount'#13#10#9',P.Sold_SquareFoot'#13#10#9',JD.Buyer'#13#10#9',JD.PreLien_Sent' +
      #13#10#9',P.PreBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',P.Deposit_Received' +
      #13#10#9',P.Final_Invoice'#13#10#9',P.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',JD.' +
      'ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Collecti' +
      'ons'#13#10#9',P.Deposit_Invoiced'#13#10#9','#39'Design Services'#39' AS ProductLine'#13#10#9 +
      ',9 AS ProductLineID '#13#10#9',S.PreBillStage'#13#10#9',PJS.MaterialDeliveryDa' +
      'te AS SchedMaterialDelv'#13#10#9',PJS.InstallCompleteDate AS SchedInsta' +
      'llComplete'#13#10#9',PP.ProjectType'#13#10#9',CPL.BillingTerms'#13#10#9',P.DiscountAm' +
      'ount'#13#10'  '#9',(P.ProductAmount + P.SalesTaxAmount + P.InstallAmount ' +
      '- P.DiscountAmount) AS ContractLessDiscount'#13#10'FROM Design_Jobs P'#13 +
      #10#9'INNER JOIN PCJobData JD ON JD.ID = P.JobID'#13#10#9'INNER JOIN custom' +
      'teamlog CTL ON CTL.jobnum = P.JobID'#13#10#9'LEFT OUTER JOIN vPreBillSt' +
      'age S ON S.ID = P.ID AND S.ProductLineID = 9'#13#10#9'LEFT OUTER JOIN d' +
      'bo.ProductJobSchedule AS PJS ON PJS.JobID = JD.ID AND PJS.Projec' +
      'tID = JD.ProjectID AND PJS.ProductLineID = 1'#13#10#9'LEFT OUTER JOIN P' +
      'roductProjects PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Cont' +
      'ractorProductLine CPL ON CPL.ContractorID = JD.ContractorID AND ' +
      'CPL.ProductLine = '#39'Design Services'#39#13#10'WHERE P.LostBid_Date IS NUL' +
      'L AND P.LostSale_Date IS NULL AND P.InstallInspected_Complete IS' +
      ' NULL'#13#10#9'AND PJS.InstallCompleteDate IS NOT NULL AND ProjectType ' +
      '<> '#39'Prod.'#39#13#10') PRE'#13#10'WHERE Pre.PreBillStage IN ('#39'1- Need to Prebil' +
      'l'#39','#39'2- Prebilled'#39') AND ISNULL(PRE.Finalized_Sales_Amount,0) <> 0' +
      #13#10
    Parameters = <>
    Left = 120
    Top = 184
  end
  object qryPreLien: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Cla' +
      'ss'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sale' +
      's_Initial'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Final' +
      'ized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Planned_Shipped_Date' +
      #13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',J' +
      'D.Percent_Complete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Ac' +
      'ctng_Next_Followup'#13#10#9',JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',CTL.Bi' +
      'dsubmitted'#13#10#9',CTL.BidAmount'#13#10#9',CTL.LFBid'#13#10#9',JD.Sales_Amount'#13#10#9',J' +
      'D.LF_Size'#13#10#9',JD.Buyer'#13#10#9',JD.Deposit_Invoiced'#13#10#9',JD.PreLien_Sent'#13 +
      #10#9',JD.PreBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',JD.Deposit_Receive' +
      'd'#13#10#9',JD.Final_Invoice'#13#10#9',JD.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',' +
      'JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Colle' +
      'ctions'#13#10#9',JD.Deposit_Invoiced'#13#10#9',CPL.BillingTerms'#13#10'FROM PCJobDat' +
      'a JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'LEFT' +
      ' OUTER JOIN ContractorProductLine CPL ON CPL.ContractorID = JD.C' +
      'ontractorID AND CPL.ProductLine = '#39'Cabinets'#39#13#10'WHERE  (JD.Shipped' +
      ' IS NULL)'#13#10#9'AND (JD.Finalized_Sales IS NOT NULL)'#13#10#9'AND (JD.Sales' +
      '_Class <> '#39' CC '#39')'#13#10#9'AND (JD.JobNum <> '#39' 999 '#39')'#13#10#9'AND (JD.JobNum ' +
      '<> '#39' 1000 '#39')'#13#10
    Parameters = <>
    Left = 192
    Top = 200
  end
  object qryInCollections: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Cla' +
      'ss'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sale' +
      's_Initial'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Final' +
      'ized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Planned_Shipped_Date' +
      #13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',J' +
      'D.Percent_Complete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Ac' +
      'ctng_Next_Followup'#13#10#9',JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',CTL.Bi' +
      'dsubmitted'#13#10#9',CTL.BidAmount'#13#10#9',CTL.LFBid'#13#10#9',JD.Sales_Amount'#13#10#9',J' +
      'D.LF_Size'#13#10#9',JD.Buyer'#13#10#9',JD.Deposit_Invoiced'#13#10#9',JD.PreLien_Sent'#13 +
      #10#9',JD.PreBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',JD.Deposit_Receive' +
      'd'#13#10#9',JD.Final_Invoice'#13#10#9',JD.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',' +
      'JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Colle' +
      'ctions'#13#10#9',JD.Deposit_Invoiced'#13#10#9',CPL.BillingTerms'#13#10'FROM PCJobDat' +
      'a JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'LEFT' +
      ' OUTER JOIN ContractorProductLine CPL ON CPL.ContractorID = JD.C' +
      'ontractorID AND CPL.ProductLine = '#39'Cabinets'#39#13#10'WHERE (JD.In_Colle' +
      'ctions IS NOT NULL)'#13#10#9'AND (JD.JobNum <> '#39'999'#39')'#13#10#9'AND (JD.JobNum ' +
      '<> '#39'1000'#39')'#13#10
    Parameters = <>
    Left = 272
    Top = 224
  end
  object dsInProcess: TDataSource
    DataSet = qryInProcess
    Left = 48
    Top = 216
  end
  object dsPreBill: TDataSource
    DataSet = qryPreBill
    Left = 120
    Top = 240
  end
  object dsPreLien: TDataSource
    DataSet = qryPreLien
    Left = 192
    Top = 256
  end
  object dsInCollections: TDataSource
    DataSet = qryInCollections
    Left = 272
    Top = 280
  end
  object qryPCTWO: TADOQuery
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Workorder_View'
      'WHERE woFinalizedDate IS NOT NULL AND '
      #9'woCancel IS NULL AND '
      #9'(JobNum <> '#39'999'#39') AND'
      #9'(JobNum <> '#39'1000'#39')')
    Left = 360
    Top = 246
  end
  object dsPCTWO: TDataSource
    DataSet = qryPCTWO
    Left = 364
    Top = 302
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 240
    Top = 448
  end
  object qryPreBillwithPL: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Cla' +
      'ss'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sale' +
      's_Initial'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Final' +
      'ized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Planned_Shipped_Date' +
      #13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',J' +
      'D.Percent_Complete_Of_Job'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Ac' +
      'ctng_Next_Followup'#13#10#9',JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',CTL.Bi' +
      'dsubmitted'#13#10#9',CTL.BidAmount'#13#10#9',CTL.LFBid'#13#10#9',JD.Sales_Amount'#13#10#9',J' +
      'D.LF_Size'#13#10#9',JD.Buyer'#13#10#9',JD.Deposit_Invoiced'#13#10#9',JD.PreLien_Sent'#13 +
      #10#9',JD.PreBill_Sent'#13#10#9',JD.Delivery_Comments'#13#10#9',JD.Deposit_Receive' +
      'd'#13#10#9',JD.Final_Invoice'#13#10#9',JD.Closed_by_Payment'#13#10#9',JD.Comments'#13#10#9',' +
      'JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In_Colle' +
      'ctions'#13#10#9',JD.Deposit_Amount'#13#10#9','#39'Cabinets'#39' AS ProductLine'#13#10#9',JD.D' +
      'escription'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON ' +
      'CTL.JobNum = JD.ID'#13#10'WHERE  (JD.Shipped IS NULL)'#13#10#9'AND (JD.Finali' +
      'zed_Sales IS NOT NULL)'#13#10#9'AND (JD.Sales_Class <> '#39' CC '#39')'#13#10#9'AND (J' +
      'D.JobNum <> '#39' 999 '#39')'#13#10#9'AND (JD.JobNum <> '#39' 1000 '#39')'#13#10#13#10'UNION ALL'#13 +
      #10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales' +
      '_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.' +
      'Sales_Initial'#13#10#9',AJ.Finalized_Date'#9#9#9#9'--,JD.Finalized_Sales'#13#10#9',A' +
      'J.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',AJ.Finalized_Amount'#9#9#9'--' +
      ',JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',NULL AS Planne' +
      'd_Shipped_Date'#13#10#9',AJ.InstallInspected_Scheduled --,JD.Planned_In' +
      'stall_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Complet' +
      'e_Of_Job'#13#10#9',AJ.DeliveryInstall_Scheduled'#9'--,JD.Committed_Deliver' +
      'y_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',AJ.DeliveryInstall_Complete' +
      #9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',AJ.BidSent_Date'#9#9#9#9'--,C' +
      'TL.Bidsubmitted'#13#10#9',AJ.BidSent_Amount'#9#9#9#9'--,CTL.BidAmount'#13#10#9',CTL.' +
      'LFBid'#13#10#9',AJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9',JD.LF_Size'#13#10#9',' +
      'JD.Buyer'#13#10#9',AJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_Invoiced'#13#10#9',JD.' +
      'PreLien_Sent'#13#10#9',AJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill_Sent'#13#10#9',AJ.Del' +
      'iveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',AJ.Deposit_Rece' +
      'ived'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',AJ.Closed_B' +
      'y_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',AJ.DeliveryInstall_Commen' +
      'ts'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.In' +
      '_Collections'#13#10#9',AJ.Deposit_Amount'#13#10#9','#39'Appliance'#39' AS ProductLine'#13 +
      #10#9',AJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog ' +
      'CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN Appliance_Jobs AJ ON AJ.J' +
      'obID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'AND (AJ.LostB' +
      'id_Date IS NULL AND AJ.LostSale_Date IS NULL)'#13#10#9'AND (JD.JobNum <' +
      '> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND AJ.DeliveryInstall_Sc' +
      'heduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE()) '#13#10#13#10'UNION' +
      ' ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.' +
      'Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10 +
      #9',JD.Sales_Initial'#13#10#9',CJ.Finalized_Date'#9#9#9#9'--,JD.Finalized_Sales' +
      #13#10#9',CJ.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',CJ.Finalized_Amount' +
      #9#9#9'--,JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',NULL AS P' +
      'lanned_Shipped_Date'#13#10#9',CJ.InstallInspected_Scheduled --,JD.Plann' +
      'ed_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Co' +
      'mplete_Of_Job'#13#10#9',CJ.DeliveryInstall_Scheduled'#9'--,JD.Committed_De' +
      'livery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',CJ.DeliveryInstall_Com' +
      'plete'#9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',CJ.BidSent_Date'#9#9#9 +
      #9'--,CTL.Bidsubmitted'#13#10#9',CJ.BidSent_Amount'#9#9#9#9'--,CTL.BidAmount'#13#10#9 +
      ',CTL.LFBid'#13#10#9',CJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9',JD.LF_Siz' +
      'e'#13#10#9',JD.Buyer'#13#10#9',CJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_Invoiced'#13#10 +
      #9',JD.PreLien_Sent'#13#10#9',CJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill_Sent'#13#10#9',C' +
      'J.DeliveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',CJ.Deposit' +
      '_Received'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',CJ.Clo' +
      'sed_By_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',CJ.DeliveryInstall_C' +
      'omments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',' +
      'JD.In_Collections'#13#10#9',CJ.Deposit_Amount'#13#10#9','#39'Solid Surface'#39' AS Pro' +
      'ductLine'#13#10#9',CJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN custo' +
      'mteamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN CounterTop_Jobs ' +
      'CJ ON CJ.JobID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'AND' +
      ' (CJ.LostBid_Date IS NULL AND CJ.LostSale_Date IS NULL)'#13#10#9'AND (J' +
      'D.JobNum <> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND CJ.Delivery' +
      'Install_Scheduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE())' +
      ' '#13#10#13#10'UNION ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.P' +
      'art'#13#10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_' +
      'Location'#13#10#9',JD.Sales_Initial'#13#10#9',FJ.Finalized_Date'#9#9#9#9'--,JD.Final' +
      'ized_Sales'#13#10#9',FJ.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',FJ.Finali' +
      'zed_Amount'#9#9#9'--,JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9 +
      ',NULL AS Planned_Shipped_Date'#13#10#9',FJ.InstallInspected_Scheduled -' +
      '-,JD.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.' +
      'Percent_Complete_Of_Job'#13#10#9',FJ.DeliveryInstall_Scheduled'#9'--,JD.Co' +
      'mmitted_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',FJ.DeliveryI' +
      'nstall_Complete'#9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',FJ.BidSe' +
      'nt_Date'#9#9#9#9'--,CTL.Bidsubmitted'#13#10#9',FJ.BidSent_Amount'#9#9#9#9'--,CTL.Bi' +
      'dAmount'#13#10#9',CTL.LFBid'#13#10#9',FJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9 +
      ',JD.LF_Size'#13#10#9',JD.Buyer'#13#10#9',FJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_' +
      'Invoiced'#13#10#9',JD.PreLien_Sent'#13#10#9',FJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill' +
      '_Sent'#13#10#9',FJ.DeliveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',' +
      'FJ.Deposit_Received'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice' +
      #13#10#9',FJ.Closed_By_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',FJ.Deliver' +
      'yInstall_Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.Cel' +
      'lPhone'#13#10#9',JD.In_Collections'#13#10#9',FJ.Deposit_Amount'#13#10#9','#39'Tile'#39' AS Pr' +
      'oductLine'#13#10#9',FJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN cust' +
      'omteamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN Tile_Jobs FJ ON' +
      ' FJ.JobID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'AND (FJ.' +
      'LostBid_Date IS NULL AND FJ.LostSale_Date IS NULL)'#13#10#9'AND (JD.Job' +
      'Num <> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND FJ.DeliveryInsta' +
      'll_Scheduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE()) '#13#10#13#10 +
      #9'UNION ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13 +
      #10#9',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Loca' +
      'tion'#13#10#9',JD.Sales_Initial'#13#10#9',FJ.Finalized_Date'#9#9#9#9'--,JD.Finalized' +
      '_Sales'#13#10#9',FJ.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',FJ.Finalized_' +
      'Amount'#9#9#9'--,JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',NUL' +
      'L AS Planned_Shipped_Date'#13#10#9',FJ.InstallInspected_Scheduled --,JD' +
      '.Planned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Perc' +
      'ent_Complete_Of_Job'#13#10#9',FJ.DeliveryInstall_Scheduled'#9'--,JD.Commit' +
      'ted_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',FJ.DeliveryInsta' +
      'll_Complete'#9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',FJ.BidSent_D' +
      'ate'#9#9#9#9'--,CTL.Bidsubmitted'#13#10#9',FJ.BidSent_Amount'#9#9#9#9'--,CTL.BidAmo' +
      'unt'#13#10#9',CTL.LFBid'#13#10#9',FJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9',JD.' +
      'LF_Size'#13#10#9',JD.Buyer'#13#10#9',FJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_Invo' +
      'iced'#13#10#9',JD.PreLien_Sent'#13#10#9',FJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill_Sen' +
      't'#13#10#9',FJ.DeliveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',FJ.D' +
      'eposit_Received'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',' +
      'FJ.Closed_By_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',FJ.DeliveryIns' +
      'tall_Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPho' +
      'ne'#13#10#9',JD.In_Collections'#13#10#9',FJ.Deposit_Amount'#13#10#9','#39'Wood'#39' AS Produc' +
      'tLine'#13#10#9',FJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customte' +
      'amlog CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN Wood_Jobs FJ ON FJ.' +
      'JobID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'AND (FJ.Lost' +
      'Bid_Date IS NULL AND FJ.LostSale_Date IS NULL)'#13#10#9'AND (JD.JobNum ' +
      '<> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND FJ.DeliveryInstall_S' +
      'cheduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE()) '#13#10#13#10'UNIO' +
      'N ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD' +
      '.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13 +
      #10#9',JD.Sales_Initial'#13#10#9',FJ.Finalized_Date'#9#9#9#9'--,JD.Finalized_Sale' +
      's'#13#10#9',FJ.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',FJ.Finalized_Amoun' +
      't'#9#9#9'--,JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',NULL AS ' +
      'Planned_Shipped_Date'#13#10#9',FJ.InstallInspected_Scheduled --,JD.Plan' +
      'ned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_C' +
      'omplete_Of_Job'#13#10#9',FJ.DeliveryInstall_Scheduled'#9'--,JD.Committed_D' +
      'elivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',FJ.DeliveryInstall_Co' +
      'mplete'#9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',FJ.BidSent_Date'#9#9 +
      #9#9'--,CTL.Bidsubmitted'#13#10#9',FJ.BidSent_Amount'#9#9#9#9'--,CTL.BidAmount'#13#10 +
      #9',CTL.LFBid'#13#10#9',FJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9',JD.LF_Si' +
      'ze'#13#10#9',JD.Buyer'#13#10#9',FJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_Invoiced'#13 +
      #10#9',JD.PreLien_Sent'#13#10#9',FJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill_Sent'#13#10#9',' +
      'FJ.DeliveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',FJ.Deposi' +
      't_Received'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',FJ.Cl' +
      'osed_By_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',FJ.DeliveryInstall_' +
      'Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9 +
      ',JD.In_Collections'#13#10#9',FJ.Deposit_Amount'#13#10#9','#39'Carpet'#39' AS ProductLi' +
      'ne'#13#10#9',FJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteaml' +
      'og CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN Carpet_Jobs FJ ON FJ.J' +
      'obID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'AND (FJ.LostB' +
      'id_Date IS NULL AND FJ.LostSale_Date IS NULL)'#13#10#9'AND (JD.JobNum <' +
      '> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND FJ.DeliveryInstall_Sc' +
      'heduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE()) '#13#10'UNION A' +
      'LL'#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sale' +
      's_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD' +
      '.Sales_Initial'#13#10#9',DJ.Finalized_Date'#9#9#9#9'--,JD.Finalized_Sales'#13#10#9',' +
      'DJ.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',DJ.Finalized_Amount'#9#9#9'-' +
      '-,JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',NULL AS Plann' +
      'ed_Shipped_Date'#13#10#9',DJ.InstallInspected_Scheduled --,JD.Planned_I' +
      'nstall_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percent_Comple' +
      'te_Of_Job'#13#10#9',DJ.DeliveryInstall_Scheduled'#9'--,JD.Committed_Delive' +
      'ry_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',DJ.DeliveryInstall_Complet' +
      'e'#9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',DJ.BidSent_Date'#9#9#9#9'--,' +
      'CTL.Bidsubmitted'#13#10#9',DJ.BidSent_Amount'#9#9#9#9'--,CTL.BidAmount'#13#10#9',CTL' +
      '.LFBid'#13#10#9',DJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9',JD.LF_Size'#13#10#9 +
      ',JD.Buyer'#13#10#9',DJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_Invoiced'#13#10#9',JD' +
      '.PreLien_Sent'#13#10#9',DJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill_Sent'#13#10#9',DJ.De' +
      'liveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',DJ.Deposit_Rec' +
      'eived'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',DJ.Closed_' +
      'By_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',DJ.DeliveryInstall_Comme' +
      'nts'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone'#13#10#9',JD.I' +
      'n_Collections'#13#10#9',DJ.Deposit_Amount'#13#10#9','#39'Design Covering'#39' AS Produ' +
      'ctLine'#13#10#9',DJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customt' +
      'eamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN Design_Jobs DJ ON ' +
      'DJ.JobID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'AND (DJ.L' +
      'ostBid_Date IS NULL AND DJ.LostSale_Date IS NULL)'#13#10#9'AND (JD.JobN' +
      'um <> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND DJ.DeliveryInstal' +
      'l_Scheduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE()) '#13#10#13#10'U' +
      'NION ALL'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9 +
      ',JD.Sales_Class'#13#10#9',JD.Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Locati' +
      'on'#13#10#9',JD.Sales_Initial'#13#10#9',WJ.Finalized_Date'#9#9#9#9'--,JD.Finalized_S' +
      'ales'#13#10#9',WJ.Sold_Date'#9#9#9#9#9'--,JD.Approved_Sales'#13#10#9',WJ.Finalized_Am' +
      'ount'#9#9#9'--,JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',NULL ' +
      'AS Planned_Shipped_Date'#13#10#9',WJ.InstallInspected_Scheduled --,JD.P' +
      'lanned_Install_Date'#13#10#9',JD.Finish_Type'#13#10#9',JD.Install'#13#10#9',JD.Percen' +
      't_Complete_Of_Job'#13#10#9',WJ.DeliveryInstall_Scheduled'#9'--,JD.Committe' +
      'd_Delivery_Date'#13#10#9',JD.Acctng_Next_Followup'#13#10#9',WJ.DeliveryInstall' +
      '_Complete'#9'-- ,JD.Shipped'#13#10#9',JD.InstallComments'#13#10#9',WJ.BidSent_Dat' +
      'e'#9#9#9#9'--,CTL.Bidsubmitted'#13#10#9',WJ.BidSent_Amount'#9#9#9#9'--,CTL.BidAmoun' +
      't'#13#10#9',CTL.LFBid'#13#10#9',WJ.Sold_Amount'#9#9#9#9#9'--,JD.Sales_Amount'#13#10#9',JD.LF' +
      '_Size'#13#10#9',JD.Buyer'#13#10#9',WJ.Deposit_Invoiced'#9#9#9'-- ,JD.Deposit_Invoic' +
      'ed'#13#10#9',JD.PreLien_Sent'#13#10#9',WJ.PreBill_Sent'#9#9#9#9'-- ,JD.PreBill_Sent'#13 +
      #10#9',WJ.DeliveryInstall_Comments'#9'--,JD.Delivery_Comments'#13#10#9',WJ.Dep' +
      'osit_Received'#9#9#9'--,JD.Deposit_Received'#13#10#9',JD.Final_Invoice'#13#10#9',WJ' +
      '.Closed_By_Payment'#9#9#9'--,JD.Closed_by_Payment'#13#10#9',WJ.DeliveryInsta' +
      'll_Comments'#13#10#9',JD.ProjectSuper'#13#10#9',JD.OfficePhone'#13#10#9',JD.CellPhone' +
      #13#10#9',JD.In_Collections'#13#10#9',WJ.Deposit_Amount'#13#10#9','#39'Window Covering'#39' ' +
      'AS ProductLine'#13#10#9',WJ.Description'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN' +
      ' customteamlog CTL ON CTL.JobNum = JD.ID'#13#10#9'INNER JOIN Window_Job' +
      's WJ ON WJ.JobID = JD.ID'#13#10'WHERE (Approved_Sales IS NOT NULL)'#13#10#9'A' +
      'ND (WJ.LostBid_Date IS NULL AND WJ.LostSale_Date IS NULL)'#13#10#9'AND ' +
      '(JD.JobNum <> '#39'999'#39')'#13#10#9'AND (JD.JobNum <> '#39'1000'#39')'#13#10#9'AND WJ.Delive' +
      'ryInstall_Scheduled BETWEEN GETDATE() AND DATEADD(dd,21,GETDATE(' +
      ')) '#13#10
    Parameters = <>
    Left = 664
    Top = 360
  end
  object pmPeriod: TPopupMenu
    Left = 696
    Top = 165
    object MenuItem1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = MenuItem1Click
    end
    object MenuItem2: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = MenuItem2Click
    end
    object MenuItem3: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = MenuItem3Click
    end
    object MenuItem4: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = MenuItem4Click
    end
    object MenuItem5: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = MenuItem5Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object Clear2: TMenuItem
      Caption = 'Clear'
      OnClick = Clear2Click
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 10486552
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
  object dsPDSWO: TDataSource
    DataSet = qryPDSWO
    Left = 432
    Top = 320
  end
  object qryPDSWO: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' WO.ID'#13#10#9',WO.JobID'#13#10#9',WO.ProductID'#13#10#9',WO.ProductLineID'#13 +
      #10#9',WO.TypeID'#13#10#9',WO.AssignedToID'#13#10#9',WO.Description'#13#10#9',WO.Comments' +
      #13#10#9',WO.Billable'#13#10#9',WO.Amount'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO' +
      '.ProcessedBy'#13#10#9',WO.ProcessedDate'#13#10#9',WO.ReadyToScheduleBy'#13#10#9',WO.R' +
      'eadyToScheduleDate'#13#10#9',WO.StartBy'#13#10#9',WO.StartDate'#13#10#9',WO.CompleteB' +
      'y'#13#10#9',WO.CompleteDate'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedDate'#13#10#9',WO.Stage' +
      #13#10#9',WO.StageDate'#13#10#9',WO.MiscChargeSent'#13#10#9',WO.PaidDate'#13#10#9',WO.PaidB' +
      'y'#13#10#9',WO.OrderedDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.CancelledDate'#13#10#9',WO.' +
      'CancelledReasonID'#13#10#9',WO.CancelledReason'#13#10#9',WO.CostsCompleteBy'#13#10#9 +
      ',WO.CostsCompleteDate'#13#10#9',WO.InvoiceNumber'#13#10#9',WO.BuilderPO'#13#10#9',WO.' +
      'MiscChargeSentBy'#13#10#9',WO.BuilderPOLink'#13#10#9',WO.PaymentNotes'#13#10#9',PC.Ma' +
      'rgin'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.ContractorID'#13#10 +
      #9',JD.CSRegion'#13#10#9',P.ProductDescription'#13#10#9',PO.LaborCount'#13#10#9',PO.Mat' +
      'erialCount'#13#10#9',PO.LaborCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.TotalPOCost'#13 +
      #10#9',PL.ProductLine'#13#10#9',PAA.Description AS AssignedTo'#13#10#9',PAT.Descri' +
      'ption AS WOType'#13#10#9',C.Name AS Contractor'#13#10#9',WPO.WOPOCount'#13#10#9',CASE' +
      ' '#13#10#9#9'WHEN LEFT(WO.Stage,1) = 1 THEN  DATEDIFF(dd, WO.LoginDate, ' +
      'ISNULL(WO.ProcessedDate,GETDATE()))'#13#10#9#9'WHEN LEFT(WO.Stage,1) = 2' +
      ' THEN  DATEDIFF(dd, WO.ProcessedDate, ISNULL(WO.ReadyToScheduleD' +
      'ate,GETDATE()))'#13#10#9#9'WHEN LEFT(WO.Stage,1) = 3 THEN  DATEDIFF(dd, ' +
      'WO.ReadyToScheduleDate, ISNULL(WO.StartDate,GETDATE()))'#13#10#9#9'WHEN ' +
      'LEFT(WO.Stage,1) = 4 THEN  DATEDIFF(dd, WO.StartDate, ISNULL(WO.' +
      'CompleteDate,GETDATE()))'#13#10#9#9'WHEN LEFT(WO.Stage,1) = 5 THEN  DATE' +
      'DIFF(dd, WO.CompleteDate, ISNULL(WO.ClosedDate,GETDATE()))'#13#10#9#9'WH' +
      'EN LEFT(WO.Stage,1) = 6 THEN  DATEDIFF(dd, WO.ClosedDate, GETDAT' +
      'E()) '#13#10#9' END AS DaysInStage'#13#10#9',NF.FollowUpDate'#13#10#9',NF.FollowUpNot' +
      'es'#13#10#9',(SELECT COUNT(*) FROM ProductReworks WHERE WOID = WO.ID) A' +
      'S ReworkCount'#13#10#9',CASE WHEN '#13#10#9#9'CASE '#13#10#9#9'WHEN WO.TypeID = 3 THEN ' +
      '(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,0)+IS' +
      'NULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.OffSite' +
      'LaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMount,0' +
      ')+ISNULL(PC.Markup,0)'#13#10#9#9'ELSE'#13#10#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+' +
      'ISNULL(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC' +
      '.DeliveryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSite' +
      'Material,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'#13#10#9#9'END =' +
      ' 0 THEN NULL'#13#10#9#9'ELSE '#13#10#9'CASE '#13#10#9#9'WHEN WO.TypeID = 3 THEN (ISNULL' +
      '(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,0)+ISNULL(PC' +
      '.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.OffSiteLaborCo' +
      'st,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMount,0)+ISNUL' +
      'L(PC.Markup,0)'#13#10#9#9'ELSE'#13#10#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(' +
      'PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Delive' +
      'ryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMateria' +
      'l,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'#13#10#9#9'END'#13#10#9' END A' +
      'S MiscChargeAmount'#13#10#9',CPL.BillingTerms'#13#10'FROM ProductWorkOrders W' +
      'O'#13#10#9'INNER JOIN ProductCosting PC ON PC.WOID = WO.ID'#13#10#9'INNER JOIN' +
      ' ProductWOType PAT ON PAT.ID = WO.TypeID AND WO.TypeID = 3'#13#10#9'LEF' +
      'T OUTER JOIN '#13#10#9#9'(SELECT '#13#10#9#9#9'J.ID AS ProductID'#13#10#9#9#9',J.JobID'#13#10#9#9 +
      #9',J.Description As ProductDescription'#13#10#9#9#9',S.ApplianceStage AS S' +
      'tage'#13#10#9#9#9',S.ApplianceStageDate AS StageDate'#13#10#9#9#9',2 AS ProductLin' +
      'eID'#13#10#9#9'FROM Appliance_Jobs J'#13#10#9#9#9'INNER JOIN vApplianceStage S ON' +
      ' S.ID = J.ID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'J.ID AS ProductID'#13#10#9#9#9',' +
      'J.JobID'#13#10#9#9#9',J.Description As ProductDescription'#13#10#9#9#9',S.CounterT' +
      'opStage AS Stage'#13#10#9#9#9',S.CounterTopStageDate AS StageDate'#13#10#9#9#9',3 ' +
      'AS ProductLineID'#13#10#9#9'FROM CounterTop_Jobs J'#13#10#9#9#9'INNER JOIN vCount' +
      'erTopStage S ON S.ID = J.ID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'J.ID AS ' +
      'ProductID'#13#10#9#9#9',J.JobID'#13#10#9#9#9',J.Description As ProductDescription'#13 +
      #10#9#9#9',S.TileStage AS Stage'#13#10#9#9#9',S.TileStageDate AS StageDate'#13#10#9#9#9 +
      ',5 AS ProductLineID'#13#10#9#9'FROM Tile_Jobs J'#13#10#9#9#9'INNER JOIN vTileStag' +
      'e S ON S.ID = J.ID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'J.ID AS ProductID' +
      #13#10#9#9#9',J.JobID'#13#10#9#9#9',J.Description As ProductDescription'#13#10#9#9#9',S.Wo' +
      'odStage AS Stage'#13#10#9#9#9',S.WoodStageDate AS StageDate'#13#10#9#9#9',6 AS Pro' +
      'ductLineID'#13#10#9#9'FROM Wood_Jobs J'#13#10#9#9#9'INNER JOIN vWoodStage S ON S.' +
      'ID = J.ID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'J.ID AS ProductID'#13#10#9#9#9',J.J' +
      'obID'#13#10#9#9#9',J.Description As ProductDescription'#13#10#9#9#9',S.CarpetStage' +
      ' AS Stage'#13#10#9#9#9',S.CarpetStageDate AS StageDate'#13#10#9#9#9',7 AS ProductL' +
      'ineID'#13#10#9#9'FROM Carpet_Jobs J'#13#10#9#9#9'INNER JOIN vCarpetStage S ON S.I' +
      'D = J.ID'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'J.ID AS ProductID'#13#10#9#9#9',J.Jo' +
      'bID'#13#10#9#9#9',J.Description As ProductDescription'#13#10#9#9#9',S.WindowStage ' +
      'AS Stage'#13#10#9#9#9',S.WindowStageDate AS StageDate'#13#10#9#9#9',8 AS ProductLi' +
      'neID'#13#10#9#9'FROM Window_Jobs J'#13#10#9#9#9'INNER JOIN vWindowStage S ON S.ID' +
      ' = J.ID) P ON P.JobID = WO.JobID AND P.ProductID = WO.ProductID ' +
      'AND P.ProductLineID =  WO.ProductLineID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(S' +
      'ELECT JobID, ProductLineID'#13#10#9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0' +
      ') = 1 THEN 1 ELSE 0 END) AS LaborCount'#13#10#9#9#9',SUM(CASE WHEN ISNULL' +
      '(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS MaterialCount'#13#10#9#9#9',SUM(C' +
      'ASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END) AS Labo' +
      'rCost'#13#10#9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELS' +
      'E 0 END) AS MaterialCost'#13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9'FROM' +
      ' _MTO_PurchaseOrders'#13#10#9#9'GROUP BY JobID, ProductLineID) PO ON PO.' +
      'JobID = WO.JobID AND PO.ProductLineID = WO.ProductLineID'#13#10#9'INNER' +
      ' JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID, CSRegion' +
      ' FROM PCJobData) JD ON JD.ID = WO.JobID'#13#10#9'LEFT OUTER JOIN Contra' +
      'ctor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN ProductLine P' +
      'L ON PL.ID = P.ProductLineID'#13#10#9'LEFT OUTER JOIN ProductWOAssigned' +
      'To PAA ON PAA.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN (SELECT WOI' +
      'D, COUNT(*) WOPOCount FROM _MTO_PurchaseOrders GROUP BY WOID) WP' +
      'O ON WPO.WOID = WO.ID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT ID'#13#10#9#9#9',JobI' +
      'D'#13#10#9#9#9',ProductLineID'#13#10#9#9#9',FollowUpDate'#13#10#9#9#9',FollowUpNotes'#13#10#9#9'FRO' +
      'M dbo.Operations_FollowUp AS CL1'#13#10#9#9'WHERE (ID = ('#13#10#9#9#9#9#9'SELECT M' +
      'AX(ID) AS MaxID'#13#10#9#9#9#9#9'FROM dbo.Operations_FollowUp AS CL2'#13#10#9#9#9#9#9 +
      'WHERE (CL1.JobID = CL2.JobID)'#13#10#9#9#9#9#9#9'AND (CL1.ProductLineID = CL' +
      '2.ProductLineID)'#13#10#9#9#9#9#9'GROUP BY JobID, ProductLineID))'#13#10#9#9') AS N' +
      'F ON JD.ID = NF.JobID AND NF.ProductLineID = WO.ProductLineID'#13#10#9 +
      'LEFT OUTER JOIN (SELECT WOID,SUM(Amount) AS POAMount FROM _MTO_P' +
      'urchaseOrders GROUP BY WOID) POM ON POM.WOID = PC.WOID'#13#10#9'LEFT OU' +
      'TER JOIN ContractorProductLine CPL ON CPL.ContractorID = JD.Cont' +
      'ractorID AND CPL.ProductLine = '#39'Cabinets'#39#13#10
    Parameters = <>
    Left = 432
    Top = 264
  end
  object dsPayments: TDataSource
    DataSet = datPayments
    Left = 576
    Top = 360
  end
  object MainMenu1: TMainMenu
    Left = 440
    Top = 160
    object Modules1: TMenuItem
      Caption = 'Modules'
      object InvoiceProcesses1: TMenuItem
        Caption = 'Invoice Process Instructions'
        OnClick = InvoiceProcesses1Click
      end
    end
    object Reports1: TMenuItem
      Caption = 'Reports'
      object NewRevenueReports1: TMenuItem
        Caption = 'Revenue Reports'
        object CabinetsRevenueReport1: TMenuItem
          Caption = 'Shipped Revenue Report'
          OnClick = CabinetsRevenueReport1Click
        end
        object MiscChargeRevenueReport1: TMenuItem
          Caption = 'Misc Charge Revenue Report'
          OnClick = MiscChargeRevenueReport1Click
        end
        object MiscChargesByShippedDate1: TMenuItem
          Caption = 'Misc Charge Revenue By Shipped Date'
          OnClick = MiscChargesByShippedDate1Click
        end
        object PDSRevenueReport1: TMenuItem
          Caption = 'PDS Revenue Report'
          OnClick = PDSRevenueReport1Click
        end
        object PDSMiscChargeRevenueReport1: TMenuItem
          Caption = 'PDS Misc Charge Revenue Report'
          OnClick = PDSMiscChargeRevenueReport1Click
        end
        object ManufacturingRevenueReport1: TMenuItem
          Caption = 'Manufacturing Revenue Report'
          OnClick = ManufacturingRevenueReport1Click
        end
      end
      object JobPaymentsReport1: TMenuItem
        Caption = 'Job Payments Report'
        OnClick = JobPaymentsReport1Click
      end
      object PaymentAllocationReport1: TMenuItem
        Caption = 'Payment Allocation Report'
        OnClick = PaymentAllocationReport1Click
      end
      object AccountsReceivableReport1: TMenuItem
        Caption = 'Accounts Receivable Report'
        OnClick = AccountsReceivableReport1Click
      end
    end
  end
  object qryShipped: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM DataEntryView '#13#10'WHERE JobNum <>  999 '#13#10#9'AND DATE' +
      'PART(YEAR,Shipped) = DATEPART(YEAR,GETDATE())'#13#10#9'AND DATEPART(WEE' +
      'K,Shipped) = DATEPART(WEEK,GETDATE())'
    Parameters = <>
    Left = 56
    Top = 368
  end
  object dsShipped: TDataSource
    DataSet = qryShipped
    Left = 88
    Top = 368
  end
  object SaveDialog1: TSaveDialog
    Left = 632
    Top = 248
  end
  object qryReceivable: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      ';WITH P AS ('#13#10'    SELECT '#13#10'        P.ID AS JobID,'#13#10'        1 AS ' +
      'ProductlineID,'#13#10'        P.Sales_Initial AS SalesRep,'#13#10'        --' +
      'P.Finalized_Sales_Amount AS FinalizedAmount,'#13#10#9#9'P.Finalized_Sale' +
      's_Amount_Gross AS FinalizedAmount,'#13#10#9#9'P.Finalized_Sales AS Final' +
      'izedDate,'#13#10'        NULL AS DiscountAmount,'#13#10'        P.Committed_' +
      'Delivery_Date AS ScheduledMaterialDelivery,'#13#10'        P.Planned_I' +
      'nstall_Date AS ScheduleInstallCompleteDate,'#13#10'        P.PreBill_S' +
      'ent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10#9#9'P.Closed_by_paym' +
      'ent AS ClosedByPayment,'#13#10#9#9'NULL AS ActualMaterialDeliveredDate,'#13 +
      #10#9#9'NULL AS ActualTemplateDate,'#13#10#9#9'NULL AS DeliveryInstallSchedul' +
      'ed'#13#10'    FROM PCJobData P'#13#10'    WHERE P.Closed_by_payment IS NULL'#13 +
      #10#13#10'    UNION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        2 AS ' +
      'ProductlineID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amount,' +
      #13#10'        P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'        ' +
      'P.Materials_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'      ' +
      '  P.InstallInspected_Complete AS ScheduleInstallCompleteDate,'#13#10' ' +
      '       P.PreBill_Sent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10 +
      #9#9'P.Closed_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Receive' +
      'd_Date AS ActualMaterialDeliveredDate,'#13#10#9#9'NULL AS ActualTemplate' +
      'Date,'#13#10#9#9'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled' +
      #13#10'    FROM Appliance_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NU' +
      'LL'#13#10#13#10'    UNION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        3 ' +
      'AS ProductlineID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amou' +
      'nt,'#13#10'        P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'     ' +
      '   P.Materials_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'   ' +
      '     P.InstallInspected_Complete AS ScheduleInstallCompleteDate,' +
      #13#10'        P.PreBill_Sent,'#13#10'        P.ScheduledTemplateDate,'#13#10#9#9'P' +
      '.Closed_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Received_D' +
      'ate AS ActualMaterialDeliveredDate,'#13#10#9#9'P.ActualTemplateDate,'#13#10#9#9 +
      'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled'#13#10'    FRO' +
      'M CounterTop_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NULL'#13#10#13#10'  ' +
      '  UNION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        5 AS Produ' +
      'ctlineID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amount,'#13#10'   ' +
      '     P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'        P.Mat' +
      'erials_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'        P.I' +
      'nstallInspected_Complete AS ScheduleInstallCompleteDate,'#13#10'      ' +
      '  P.PreBill_Sent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10#9#9'P.C' +
      'losed_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Received_Dat' +
      'e AS ActualMaterialDeliveredDate,'#13#10#9#9'NULL AS ActualTemplateDate,' +
      #13#10#9#9'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled'#13#10'   ' +
      ' FROM Tile_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NULL'#13#10#13#10'    ' +
      'UNION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        6 AS Product' +
      'lineID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amount,'#13#10'     ' +
      '   P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'        P.Mater' +
      'ials_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'        P.Ins' +
      'tallInspected_Complete AS ScheduleInstallCompleteDate,'#13#10'        ' +
      'P.PreBill_Sent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10#9#9'P.Clo' +
      'sed_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Received_Date ' +
      'AS ActualMaterialDeliveredDate,'#13#10#9#9'NULL AS ActualTemplateDate,'#13#10 +
      #9#9'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled'#13#10'    F' +
      'ROM Wood_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NULL'#13#10#13#10'    UN' +
      'ION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        7 AS Productli' +
      'neID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amount,'#13#10'       ' +
      ' P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'        P.Materia' +
      'ls_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'        P.Insta' +
      'llInspected_Complete AS ScheduleInstallCompleteDate,'#13#10'        P.' +
      'PreBill_Sent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10#9#9'P.Close' +
      'd_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Received_Date AS' +
      ' ActualMaterialDeliveredDate,'#13#10#9#9'NULL AS ActualTemplateDate,'#13#10#9#9 +
      'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled'#13#10'    FRO' +
      'M Carpet_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NULL'#13#10#13#10'    UN' +
      'ION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        8 AS Productli' +
      'neID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amount,'#13#10'       ' +
      ' P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'        P.Materia' +
      'ls_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'        P.Insta' +
      'llInspected_Complete AS ScheduleInstallCompleteDate,'#13#10'        P.' +
      'PreBill_Sent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10#9#9'P.Close' +
      'd_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Received_Date AS' +
      ' ActualMaterialDeliveredDate,'#13#10#9#9'NULL AS ActualTemplateDate,'#13#10#9#9 +
      'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled'#13#10'    FRO' +
      'M Window_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NULL'#13#10#13#10'    UN' +
      'ION ALL'#13#10#13#10'    SELECT '#13#10'        P.JobID,'#13#10'        9 AS Productli' +
      'neID,'#13#10'        P.SalesRep,'#13#10'        P.Finalized_Amount,'#13#10'       ' +
      ' P.Finalized_Date,'#13#10'        P.DiscountAmount,'#13#10'        P.Materia' +
      'ls_Scheduled_Date AS ScheduledMaterialDelivery,'#13#10'        P.Insta' +
      'llInspected_Complete AS ScheduleInstallCompleteDate,'#13#10'        P.' +
      'PreBill_Sent,'#13#10'        NULL AS ScheduledTemplateDate,'#13#10#9#9'P.Close' +
      'd_By_Payment AS ClosedByPayment,'#13#10#9#9'P.Materials_Received_Date AS' +
      ' ActualMaterialDeliveredDate,'#13#10#9#9'NULL AS ActualTemplateDate,'#13#10#9#9 +
      'P.DeliveryInstall_Scheduled AS DeliveryInstallScheduled'#13#10'    FRO' +
      'M Design_Jobs P'#13#10'    WHERE P.Closed_By_Payment IS NULL'#13#10'),'#13#10'BT A' +
      'S ('#13#10'    SELECT '#13#10'        CPL.ContractorID,'#13#10'        CPL.Product' +
      'LineID,'#13#10'        CPL.BillingTerms,'#13#10'        dbo.NumericOnly(CPL.' +
      'BillingTerms) AS NetDays,'#13#10'        CPL.Retention'#13#10'    FROM Contr' +
      'actorProductLine CPL'#13#10')'#13#10#13#10'SELECT '#13#10'    P.JobID,'#13#10'    JD.JobNum,' +
      #13#10'    JD.Part,'#13#10'    JD.ContractorID,'#13#10'    C.Name AS Contractor,'#13 +
      #10'    P.ProductLineID,'#13#10'    PL.ProductLine,'#13#10'    JD.OWNER,'#13#10'    B' +
      'T.BillingTerms,'#13#10'    BT.NetDays,'#13#10'    BT.Retention,'#13#10'    JD.Job_' +
      'Name,'#13#10'    CTL.Street_Name,'#13#10'    JD.Job_Location,'#13#10#9'JD.JobFolder' +
      'Link,'#13#10#9'JD.Shipped,'#13#10'    P.SalesRep,'#13#10'    P.FinalizedAmount,'#13#10#9'P' +
      '.FinalizedAmount - ISNULL((SELECT SUM(Amount) FROM CustomerPayme' +
      'nt WHERE JobNum = JD.JobNum),0) AS RemainingBalance,'#13#10'    P.Disc' +
      'ountAmount,'#13#10'    P.FinalizedDate,'#13#10'    P.ScheduledMaterialDelive' +
      'ry,'#13#10'    P.ScheduleInstallCompleteDate,'#13#10'    P.PreBill_Sent,'#13#10'  ' +
      '  CAST(CASE '#13#10'        WHEN BT.NetDays IS NULL AND P.ProductlineI' +
      'D = 1 THEN JD.Committed_Delivery_Date'#13#10'        WHEN BT.NetDays I' +
      'S NULL AND P.ProductlineID = 2 THEN P.ScheduledMaterialDelivery'#13 +
      #10'        WHEN BT.NetDays IS NULL AND P.ProductlineID = 3 THEN P.' +
      'ScheduledTemplateDate'#13#10'        WHEN BT.NetDays IS NULL AND P.Pro' +
      'ductlineID IN (5,6,7,8,9) THEN P.ScheduleInstallCompleteDate'#13#10#13#10 +
      '        WHEN BT.NetDays IS NOT NULL AND P.ProductlineID = 1 THEN' +
      ' '#13#10'            (SELECT C.CalendarDays'#13#10'             FROM ('#13#10'    ' +
      '             SELECT CalendarDays,'#13#10'                        ROW_N' +
      'UMBER() OVER(ORDER BY CalendarDays) AS WorkDays'#13#10'               ' +
      '  FROM Calendar'#13#10'                 WHERE CalendarDays >= JD.Commi' +
      'tted_Delivery_Date'#13#10'             ) C'#13#10'             WHERE C.WorkD' +
      'ays = BT.NetDays+1)'#13#10'        WHEN BT.NetDays IS NOT NULL AND P.P' +
      'roductlineID = 2 THEN '#13#10'            (SELECT C.CalendarDays'#13#10'    ' +
      '         FROM ('#13#10'                 SELECT CalendarDays,'#13#10'        ' +
      '                ROW_NUMBER() OVER(ORDER BY CalendarDays) AS Work' +
      'Days'#13#10'                 FROM Calendar'#13#10'                 WHERE Cal' +
      'endarDays >= P.ScheduledMaterialDelivery'#13#10'             ) C'#13#10'    ' +
      '         WHERE C.WorkDays = BT.NetDays+1)'#13#10'        WHEN BT.NetDa' +
      'ys IS NOT NULL AND P.ProductlineID IN (5,6,7,8,9) THEN '#13#10'       ' +
      '     (SELECT C.CalendarDays'#13#10'             FROM ('#13#10'              ' +
      '   SELECT CalendarDays,'#13#10'                        ROW_NUMBER() OV' +
      'ER(ORDER BY CalendarDays) AS WorkDays'#13#10'                 FROM Cal' +
      'endar'#13#10'                 WHERE CalendarDays >= P.ScheduleInstallC' +
      'ompleteDate'#13#10'             ) C'#13#10'             WHERE C.WorkDays = B' +
      'T.NetDays+1)'#13#10'    END AS DATE) AS FinalPaymentDate,'#13#10#13#10#9'CASE '#13#10#9 +
      #9'WHEN P.ClosedByPayment IS NOT NULL THEN '#39'6 - Closed By Payment'#39 +
      #13#10#9#9'WHEN     CAST(CASE '#13#10'        WHEN BT.NetDays IS NULL AND P.P' +
      'roductlineID = 1 THEN JD.Committed_Delivery_Date'#13#10'        WHEN B' +
      'T.NetDays IS NULL AND P.ProductlineID = 2 THEN P.ScheduledMateri' +
      'alDelivery'#13#10'        WHEN BT.NetDays IS NULL AND P.ProductlineID ' +
      '= 3 THEN P.ScheduledTemplateDate'#13#10'        WHEN BT.NetDays IS NUL' +
      'L AND P.ProductlineID IN (5,6,7,8,9) THEN P.ScheduleInstallCompl' +
      'eteDate'#13#10'        WHEN BT.NetDays IS NOT NULL AND P.ProductlineID' +
      ' = 1 THEN '#13#10'            (SELECT C.CalendarDays'#13#10'             FRO' +
      'M ('#13#10'                 SELECT CalendarDays,'#13#10'                    ' +
      '    ROW_NUMBER() OVER(ORDER BY CalendarDays) AS WorkDays'#13#10'      ' +
      '           FROM Calendar'#13#10'                 WHERE OfficeWorkdays ' +
      '= '#39'WorkDay'#39#13#10'                   AND CalendarDays >= JD.Committed' +
      '_Delivery_Date'#13#10'             ) C'#13#10'             WHERE C.WorkDays ' +
      '= BT.NetDays)'#13#10'        WHEN BT.NetDays IS NOT NULL AND P.Product' +
      'lineID = 2 THEN '#13#10'            (SELECT C.CalendarDays'#13#10'          ' +
      '   FROM ('#13#10'                 SELECT CalendarDays,'#13#10'              ' +
      '          ROW_NUMBER() OVER(ORDER BY CalendarDays) AS WorkDays'#13#10 +
      '                 FROM Calendar'#13#10'                 WHERE OfficeWor' +
      'kdays = '#39'WorkDay'#39#13#10'                   AND CalendarDays >= P.Sche' +
      'duledMaterialDelivery'#13#10'             ) C'#13#10'             WHERE C.Wo' +
      'rkDays = BT.NetDays)'#13#10'        WHEN BT.NetDays IS NOT NULL AND P.' +
      'ProductlineID IN (5,6,7,8,9) THEN '#13#10'            (SELECT C.Calend' +
      'arDays'#13#10'             FROM ('#13#10'                 SELECT CalendarDay' +
      's,'#13#10'                        ROW_NUMBER() OVER(ORDER BY CalendarD' +
      'ays) AS WorkDays'#13#10'                 FROM Calendar'#13#10'              ' +
      '   WHERE OfficeWorkdays = '#39'WorkDay'#39#13#10'                   AND Cale' +
      'ndarDays >= P.ScheduleInstallCompleteDate'#13#10'             ) C'#13#10'   ' +
      '          WHERE C.WorkDays = BT.NetDays)'#13#10'    END AS DATE) < CAS' +
      'T(GETDATE() AS DATE) THEN '#39'5 - Balance Past Due'#39#13#10#13#10#9#9'WHEN BT.Re' +
      'tention = 1 AND P.PreBill_Sent IS NOT NULL AND '#13#10#9#9#9'((P.ProductL' +
      'ineID = 1 AND JD.Shipped IS NOT NULL AND P.ScheduleInstallComple' +
      'teDate > GETDATE()) OR'#13#10#9#9#9'(P.ProductLineID IN (2,4,5,6,7,8,9) A' +
      'ND P.ActualMaterialDeliveredDate IS NOT NULL AND P.DeliveryInsta' +
      'llScheduled > GETDATE()) OR'#13#10#9#9#9'(P.ProductLineID = 3 AND P.Actua' +
      'lTemplateDate IS NOT NULL AND P.DeliveryInstallScheduled > GETDA' +
      'TE())) THEN '#39'4 - Retention'#39#13#10#13#10#9#9'WHEN DATEDIFF(dd,GETDATE(), CAS' +
      'T(CASE '#13#10'        WHEN BT.NetDays IS NULL AND P.ProductlineID = 1' +
      ' THEN JD.Committed_Delivery_Date'#13#10'        WHEN BT.NetDays IS NUL' +
      'L AND P.ProductlineID = 2 THEN P.ScheduledMaterialDelivery'#13#10'    ' +
      '    WHEN BT.NetDays IS NULL AND P.ProductlineID = 3 THEN P.Sched' +
      'uledTemplateDate'#13#10'        WHEN BT.NetDays IS NULL AND P.Productl' +
      'ineID IN (5,6,7,8,9) THEN P.ScheduleInstallCompleteDate'#13#10'       ' +
      ' WHEN BT.NetDays IS NOT NULL AND P.ProductlineID = 1 THEN '#13#10'    ' +
      '        (SELECT C.CalendarDays'#13#10'             FROM ('#13#10'           ' +
      '      SELECT CalendarDays,'#13#10'                        ROW_NUMBER()' +
      ' OVER(ORDER BY CalendarDays) AS WorkDays'#13#10'                 FROM ' +
      'Calendar'#13#10'                 WHERE OfficeWorkdays = '#39'WorkDay'#39#13#10'   ' +
      '                AND CalendarDays >= JD.Committed_Delivery_Date'#13#10 +
      '             ) C'#13#10'             WHERE C.WorkDays = BT.NetDays)'#13#10' ' +
      '       WHEN BT.NetDays IS NOT NULL AND P.ProductlineID = 2 THEN ' +
      #13#10'            (SELECT C.CalendarDays'#13#10'             FROM ('#13#10'     ' +
      '            SELECT CalendarDays,'#13#10'                        ROW_NU' +
      'MBER() OVER(ORDER BY CalendarDays) AS WorkDays'#13#10'                ' +
      ' FROM Calendar'#13#10'                 WHERE OfficeWorkdays = '#39'WorkDay' +
      #39#13#10'                   AND CalendarDays >= P.ScheduledMaterialDel' +
      'ivery'#13#10'             ) C'#13#10'             WHERE C.WorkDays = BT.NetD' +
      'ays)'#13#10'        WHEN BT.NetDays IS NOT NULL AND P.ProductlineID IN' +
      ' (5,6,7,8,9) THEN '#13#10'            (SELECT C.CalendarDays'#13#10'        ' +
      '     FROM ('#13#10'                 SELECT CalendarDays,'#13#10'            ' +
      '            ROW_NUMBER() OVER(ORDER BY CalendarDays) AS WorkDays' +
      #13#10'                 FROM Calendar'#13#10'                 WHERE OfficeW' +
      'orkdays = '#39'WorkDay'#39#13#10'                   AND CalendarDays >= P.Sc' +
      'heduleInstallCompleteDate'#13#10'             ) C'#13#10'             WHERE ' +
      'C.WorkDays = BT.NetDays)'#13#10'    END AS DATE)) < 5 THEN '#39'3 - Final ' +
      'Balance Needed'#39#13#10#13#10#9#9'WHEN P.PreBill_Sent IS NOT NULL OR '#13#10'CAST(C' +
      'ASE '#13#10'        WHEN BT.NetDays IS NULL AND P.ProductlineID = 1 TH' +
      'EN JD.Committed_Delivery_Date'#13#10'        WHEN BT.NetDays IS NULL A' +
      'ND P.ProductlineID = 2 THEN P.ScheduledMaterialDelivery'#13#10'       ' +
      ' WHEN BT.NetDays IS NULL AND P.ProductlineID = 3 THEN P.Schedule' +
      'dTemplateDate'#13#10'        WHEN BT.NetDays IS NULL AND P.Productline' +
      'ID IN (5,6,7,8,9) THEN P.ScheduleInstallCompleteDate'#13#10'        WH' +
      'EN BT.NetDays IS NOT NULL AND P.ProductlineID = 1 THEN '#13#10'       ' +
      '     (SELECT C.CalendarDays'#13#10'             FROM ('#13#10'              ' +
      '   SELECT CalendarDays,'#13#10'                        ROW_NUMBER() OV' +
      'ER(ORDER BY CalendarDays) AS WorkDays'#13#10'                 FROM Cal' +
      'endar'#13#10'                 WHERE OfficeWorkdays = '#39'WorkDay'#39#13#10'      ' +
      '             AND CalendarDays >= JD.Committed_Delivery_Date'#13#10'   ' +
      '          ) C'#13#10'             WHERE C.WorkDays = BT.NetDays)'#13#10'    ' +
      '    WHEN BT.NetDays IS NOT NULL AND P.ProductlineID = 2 THEN '#13#10' ' +
      '           (SELECT C.CalendarDays'#13#10'             FROM ('#13#10'        ' +
      '         SELECT CalendarDays,'#13#10'                        ROW_NUMBE' +
      'R() OVER(ORDER BY CalendarDays) AS WorkDays'#13#10'                 FR' +
      'OM Calendar'#13#10'                 WHERE OfficeWorkdays = '#39'WorkDay'#39#13#10 +
      '                   AND CalendarDays >= P.ScheduledMaterialDelive' +
      'ry'#13#10'             ) C'#13#10'             WHERE C.WorkDays = BT.NetDays' +
      ')'#13#10'        WHEN BT.NetDays IS NOT NULL AND P.ProductlineID IN (5' +
      ',6,7,8,9) THEN '#13#10'            (SELECT C.CalendarDays'#13#10'           ' +
      '  FROM ('#13#10'                 SELECT CalendarDays,'#13#10'               ' +
      '         ROW_NUMBER() OVER(ORDER BY CalendarDays) AS WorkDays'#13#10' ' +
      '                FROM Calendar'#13#10'                 WHERE OfficeWork' +
      'days = '#39'WorkDay'#39#13#10'                   AND CalendarDays >= P.Sched' +
      'uleInstallCompleteDate'#13#10'             ) C'#13#10'             WHERE C.W' +
      'orkDays = BT.NetDays)'#13#10'    END AS DATE) IS NOT NULL'#13#10'           ' +
      '  THEN '#39'2 - Invoiced'#39#9#9#9#13#10#13#10#9#9'WHEN ((P.ProductLineID = 1 AND P.S' +
      'alesRep <> '#39'PD'#39' AND P.ScheduledMaterialDelivery <=  '#13#10#9#9#9'(SELECT' +
      ' C.CalendarDays '#13#10#9#9#9' FROM '#13#10#9#9#9#9'(SELECT CalendarDays ,ROW_NUMBE' +
      'R() OVER(ORDER BY CalendarDays) AS WorkDays '#13#10#9#9#9#9' FROM Calendar' +
      ' '#13#10#9#9#9#9' WHERE OfficeWorkdays = '#39'WorkDay'#39' AND CalendarDays >= GET' +
      'DATE()) C'#13#10#9#9#9' WHERE WorkDays = 15))) OR'#13#10#9#9#9'(P.ProductLineID = ' +
      '1 AND P.SalesRep = '#39'PD'#39' AND P.ScheduledMaterialDelivery <= GETDA' +
      'TE()) OR'#13#10#9#9#9#13#10#9#9#9'((P.ProductLineID = 2 AND P.SalesRep <> '#39'PD'#39' A' +
      'ND P.ScheduledMaterialDelivery <=  '#13#10#9#9#9'(SELECT C.CalendarDays '#13 +
      #10#9#9#9' FROM '#13#10#9#9#9#9'(SELECT CalendarDays ,ROW_NUMBER() OVER(ORDER BY' +
      ' CalendarDays) AS WorkDays '#13#10#9#9#9#9' FROM Calendar '#13#10#9#9#9#9' WHERE Off' +
      'iceWorkdays = '#39'WorkDay'#39' AND CalendarDays >= GETDATE()) C'#13#10#9#9#9' WH' +
      'ERE WorkDays = 15))) OR'#13#10#9#9#9'(P.ProductLineID = 2 AND P.SalesRep ' +
      '= '#39'PD'#39' AND P.ScheduledMaterialDelivery <= GETDATE()) OR'#9#9#9#13#10#9#9#9'(' +
      '(P.ProductLineID = 3 AND P.SalesRep <> '#39'PD'#39' AND P.ScheduledMater' +
      'ialDelivery <=  '#13#10#9#9#9'(SELECT C.CalendarDays '#13#10#9#9#9' FROM '#13#10#9#9#9#9'(SE' +
      'LECT CalendarDays ,ROW_NUMBER() OVER(ORDER BY CalendarDays) AS W' +
      'orkDays '#13#10#9#9#9#9' FROM Calendar '#13#10#9#9#9#9' WHERE OfficeWorkdays = '#39'Work' +
      'Day'#39' AND CalendarDays >= GETDATE()) C'#13#10#9#9#9' WHERE WorkDays = 10))' +
      ') OR'#13#10#9#9#9'(P.ProductLineID = 3 AND P.SalesRep = '#39'PD'#39' AND P.Schedu' +
      'ledMaterialDelivery <= GETDATE()) OR'#9#9#9#13#10#9#9#9'((P.ProductLineID IN' +
      ' (6,7,8) AND P.SalesRep <> '#39'PD'#39' AND P.ScheduleInstallCompleteDat' +
      'e <=  '#13#10#9#9#9'(SELECT C.CalendarDays '#13#10#9#9#9' FROM '#13#10#9#9#9#9'(SELECT Calen' +
      'darDays ,ROW_NUMBER() OVER(ORDER BY CalendarDays) AS WorkDays '#13#10 +
      #9#9#9#9' FROM Calendar '#13#10#9#9#9#9' WHERE OfficeWorkdays = '#39'WorkDay'#39' AND C' +
      'alendarDays >= GETDATE()) C'#13#10#9#9#9' WHERE WorkDays = 15))) OR'#13#10#9#9#9'(' +
      'P.ProductLineID IN (6,7,8) AND P.SalesRep = '#39'PD'#39' AND  P.Schedule' +
      'InstallCompleteDate <= GETDATE()) THEN '#39' 1 - Need to Prebill'#39' '#13#10 +
      #9'END AS Stage'#13#10'    ,SC.CompleteInstall'#13#10'    ,SC.CompletePunchlis' +
      't'#13#10'    ,(SELECT COUNT(ID) FROM workorder WHERE woappt_completeda' +
      'te IS NULL AND woJobID = P.JobID) AS OpenWorkOrders'#13#10'    ,BP.Bil' +
      'lingNotes'#13#10'FROM P'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = P.JobID'#13#10 +
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = P.JobID'#13#10#9'INNER JO' +
      'IN ProductLine PL ON PL.ID = P.ProductlineID'#13#10#9'LEFT JOIN Contrac' +
      'tor C ON C.ID = JD.ContractorID'#13#10#9'LEFT JOIN BT ON BT.ContractorI' +
      'D = JD.ContractorID AND BT.ProductLineID = P.ProductlineID'#13#10'    ' +
      'LEFT OUTER JOIN '#13#10'        ('#13#10'        SELECT KeyID AS JobID'#13#10#9'   ' +
      '     ,MAX(CASE WHEN Type = '#39'Install'#39' THEN Complete END) AS Compl' +
      'eteInstall'#13#10#9'        ,MAX(CASE WHEN Type = '#39'Punchlist'#39' THEN Comp' +
      'lete END) AS CompletePunchlist'#13#10'        FROM dbo.Scorecards'#13#10'   ' +
      '     WHERE Type IN ('#39'Install'#39','#39'Punchlist'#39')'#13#10'        GROUP By Key' +
      'ID'#13#10'        ) SC ON SC.JobID = P.JobID'#13#10'    LEFT OUTER JOIN Buil' +
      'derBillingProfiles BP ON BP.BuilderID = JD.ContractorID AND JD.C' +
      'ustomProduction = '#39'Custom'#39#13#10'WHERE JD.JobNum NOT IN ('#39'777'#39','#39'888'#39',' +
      #39'999'#39')'#13#10#9'AND CTL.bidresultdate IS NULL AND P.FinalizedDate IS NO' +
      'T NULL'#13#10
    Parameters = <>
    Left = 640
    Top = 456
  end
  object dsReceivable: TDataSource
    DataSet = qryReceivable
    Left = 672
    Top = 456
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 744
    Top = 216
  end
  object qryPDSShipped: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'DECLARE @REVCOST TABLE (JobID INT'#13#10#9',ID INT'#13#10' ' +
      '   ,FinalizedAmount MONEY'#13#10#9',ProductAmount MONEY'#13#10#9',SalesTax MON' +
      'EY'#13#10'    ,InstallAmount MONEY'#13#10#9',DiscountAmount MONEY'#13#10#9',POCost M' +
      'ONEY '#13#10#9',POProductCost MONEY'#13#10#9',POInstallCost MONEY'#13#10#9',POInstall' +
      'CostIn MONEY'#13#10#9',POProduct INT'#13#10#9',POInstall INT'#13#10#9',POInstallIn IN' +
      'T'#13#10#9',CostDate DATETIME'#13#10#9',DateIssued DATETIME'#13#10#9',OrderCompleteDa' +
      'te DATETIME'#13#10#9',ShippedDate DATETIME'#13#10#9',InstalledDate DATETIME'#13#10#9 +
      ',Description VARCHAR(200)'#13#10#9',SalesRep VARCHAR(30)'#13#10#9',ProductLine' +
      ' VARCHAR(50)'#13#10#9',ProductLineID INT'#13#10#9',AccruedDate DATETIME'#13#10#9',Fin' +
      'alInvoiceDate DATETIME)'#13#10#13#10'/* ----------------------------------' +
      '------------------ */'#13#10'/* -----Sales----------------------------' +
      '-------------- */'#13#10'/* ------------------------------------------' +
      '---------- */'#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,Pr' +
      'oductAmount,SalesTax,InstallAmount,DiscountAmount,OrderCompleteD' +
      'ate,ShippedDate,InstalledDate,Description,SalesRep,ProductLine,P' +
      'roductLineID,AccruedDate,FinalInvoiceDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',' +
      'ID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',SalesTaxAmount'#13#10'  ' +
      '  ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS Orde' +
      'rCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',Inst' +
      'allInspected_Complete AS InstalledDate'#13#10#9',CAST(Description AS VA' +
      'RCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'1 - Appliance'#39' AS Pro' +
      'ductLine'#13#10#9',2 AS ProductLineID'#13#10#9',InstallInspected_Complete AS A' +
      'ccruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM Appliance_' +
      'Jobs'#13#10'WHERE InstallInspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO' +
      ' @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,SalesTax,Insta' +
      'llAmount,DiscountAmount,OrderCompleteDate,ShippedDate,InstalledD' +
      'ate,Description,SalesRep,ProductLine,ProductLineID,AccruedDate,F' +
      'inalInvoiceDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID'#13#10'    ,Finalized_Amount'#13 +
      #10#9',ProductAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',O' +
      'rderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Comple' +
      'te AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13 +
      #10#9',CAST(Description AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13 +
      #10#9','#39'2 - Solid Surface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',I' +
      'nstallInspected_Complete AS AccruedDate'#13#10#9',Final_Invoice AS Fina' +
      'lInvoiceDate'#13#10'FROM CounterTop_Jobs'#13#10'WHERE InstallInspected_Compl' +
      'ete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmoun' +
      't,ProductAmount,SalesTax,InstallAmount,DiscountAmount,OrderCompl' +
      'eteDate,ShippedDate,InstalledDate,Description,SalesRep,ProductLi' +
      'ne,ProductLineID,AccruedDate,FinalInvoiceDate)'#13#10'SELECT '#13#10#9' JobID' +
      #13#10#9',ID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10'    ,Instal' +
      'lAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS OrderComplete' +
      'Date'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspec' +
      'ted_Complete AS InstalledDate'#13#10#9',CAST(Description AS VARCHAR(200' +
      ')) AS Description'#13#10#9',SalesRep'#13#10#9','#39'3 - Tile'#39' AS ProductLine'#13#10#9',5 ' +
      'AS ProductLineID'#13#10#9',InstallInspected_Complete AS AccruedDate'#13#10#9',' +
      'Final_Invoice AS FinalInvoiceDate'#13#10'FROM Tile_Jobs'#13#10'WHERE Install' +
      'Inspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID' +
      ',FinalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAm' +
      'ount,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sal' +
      'esRep,ProductLine,ProductLineID,AccruedDate,FinalInvoiceDate)'#13#10'S' +
      'ELECT '#13#10#9' JobID'#13#10#9',ID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9 +
      ',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date A' +
      'S OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10 +
      #9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(Description' +
      ' AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'4 - Wood'#39' AS Pr' +
      'oductLine'#13#10#9',6 AS ProductLineID'#13#10#9',InstallInspected_Complete AS ' +
      'AccruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM Wood_Jobs' +
      #13#10'WHERE InstallInspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @RE' +
      'VCOST (JobID,ID,FinalizedAmount,ProductAmount,SalesTax,InstallAm' +
      'ount,DiscountAmount,OrderCompleteDate,ShippedDate,InstalledDate,' +
      'Description,SalesRep,ProductLine,ProductLineID,AccruedDate,Final' +
      'InvoiceDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID'#13#10'    ,Finalized_Amount'#13#10#9',P' +
      'roductAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',Order' +
      'Complete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete A' +
      'S ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',C' +
      'AST(Description AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39 +
      '5 - Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLineID'#13#10#9',InstallInspe' +
      'cted_Complete AS AccruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDat' +
      'e'#13#10'FROM Carpet_Jobs'#13#10'WHERE InstallInspected_Complete IS NOT NULL' +
      #13#10#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount' +
      ',SalesTax,InstallAmount,DiscountAmount,OrderCompleteDate,Shipped' +
      'Date,InstalledDate,Description,SalesRep,ProductLine,ProductLineI' +
      'D,AccruedDate,FinalInvoiceDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID'#13#10'    ,Fi' +
      'nalized_Amount'#13#10#9',ProductAmount'#13#10#9',SalesTaxAmount'#13#10'    ,InstallA' +
      'mount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS OrderCompleteDa' +
      'te'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspecte' +
      'd_Complete AS InstalledDate'#13#10#9',CAST(Description AS VARCHAR(200))' +
      ' AS Description'#13#10#9',SalesRep'#13#10#9','#39'7 - Window Covering'#39' AS ProductL' +
      'ine'#13#10#9',8 AS ProductLineID'#13#10#9',InstallInspected_Complete AS Accrue' +
      'dDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM Window_Jobs'#13#10'WH' +
      'ERE InstallInspected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOS' +
      'T (JobID,ID,FinalizedAmount,ProductAmount,SalesTax,InstallAmount' +
      ',DiscountAmount,OrderCompleteDate,ShippedDate,InstalledDate,Desc' +
      'ription,SalesRep,ProductLine,ProductLineID,AccruedDate,FinalInvo' +
      'iceDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID'#13#10'    ,Finalized_Amount'#13#10#9',Produ' +
      'ctAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComp' +
      'lete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS Sh' +
      'ippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(' +
      'Description AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'6 - ' +
      'Design Services'#39' AS ProductLine'#13#10#9',9 AS ProductLineID'#13#10#9',Install' +
      'Inspected_Complete AS AccruedDate'#13#10#9',Final_Invoice AS FinalInvoi' +
      'ceDate'#13#10'FROM Design_Jobs'#13#10'WHERE InstallInspected_Complete IS NOT' +
      ' NULL'#13#10#13#10'/* --------------------------------------------------- ' +
      '*/'#13#10'/* -----Cost------------------------------------------ */'#13#10'/' +
      '* --------------------------------------------------- */'#13#10'INSERT' +
      ' INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCost,POIn' +
      'stallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateIssued,' +
      'OrderCompleteDate,ShippedDate,InstalledDate,Description,SalesRep' +
      ',ProductLine,ProductLineID,AccruedDate,FinalInvoiceDate)'#13#10'SELECT' +
      ' '#13#10#9'PO.JobID'#13#10#9',AJ.ID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNUL' +
      'L(InstallPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE W' +
      'HEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148 THEN P' +
      'O.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) =' +
      ' 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END AS POInstallC' +
      'ostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS' +
      ' POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(Vendo' +
      'rID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL' +
      '(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE 0 END' +
      ' AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date' +
      ' AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate' +
      #13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.Descri' +
      'ption AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'1 - Appliance'#39' AS Product' +
      'Line'#13#10#9',2 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10#9',Final_I' +
      'nvoice AS FinalInvoiceDate'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER ' +
      'JOIN Appliance_Jobs AJ ON AJ.JobID = PO.JobID AND AJ.InstallInsp' +
      'ected_Complete IS NOT NULL'#13#10#9'LEFT OUTER JOIN dbo.ProductWorkOrde' +
      'rs WO ON WO.ID = PO.WOID'#13#10'WHERE PO.ProductLineID = 2 AND PO.Canc' +
      'elledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#13#10'INSERT INTO @R' +
      'EVCOST (JobID,ID,POCost,POProductCost,POInstallCost,POInstallCos' +
      'tIn,POProduct,POInstall,POInstallIn,CostDate,DateIssued,OrderCom' +
      'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
      'Line,ProductLineID,AccruedDate,FinalInvoiceDate)'#13#10'SELECT '#13#10#9'PO.J' +
      'obID'#13#10#9',AJ.ID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL(Instal' +
      'lPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE WHEN ISNU' +
      'LL(InstallPO,0) = 1 AND VendorID <> 148  THEN PO.Amount END AS P' +
      'OInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID =' +
      ' 148  THEN PO.Amount END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(' +
      'InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN IS' +
      'NULL(InstallPO,0) = 1 AND VendorID <> 148 THEN 1 ELSE 0 END AS P' +
      'OInstall'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID = 148' +
      ' THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',' +
      'OrderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Compl' +
      'ete AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate' +
      #13#10#9',CAST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'2 - Sol' +
      'id Surface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',CostDate AS ' +
      'AccruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM _MTO_Purc' +
      'haseOrders PO'#13#10#9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = PO.J' +
      'obID AND AJ.InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT OUTER J' +
      'OIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'#13#10'WHERE PO.Produc' +
      'tLineID = 3 AND PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0)' +
      ' <> 3'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POI' +
      'nstallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,CostD' +
      'ate,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Descr' +
      'iption,SalesRep,ProductLine,ProductLineID,AccruedDate,FinalInvoi' +
      'ceDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID'#13#10#9',PO.Amount AS POCost '#13#10#9',' +
      'CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProduc' +
      'tCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0' +
      ') <> 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL' +
      '(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount EN' +
      'D AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1' +
      ' ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 A' +
      'ND ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',C' +
      'ASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 TH' +
      'EN 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',Ord' +
      'erComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete' +
      ' AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9 +
      ',CAST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'3 - Tile'#39' ' +
      'AS ProductLine'#13#10#9',5 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13 +
      #10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM _MTO_PurchaseOrders P' +
      'O'#13#10#9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIn' +
      'spected_Complete IS NOT NULL'#13#10#9'LEFT OUTER JOIN dbo.ProductWorkOr' +
      'ders WO ON WO.ID = PO.WOID'#13#10'WHERE PO.ProductLineID = 5 AND PO.Ca' +
      'ncelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#13#10#13#10'INSERT INT' +
      'O @REVCOST (JobID,ID,POCost,POProductCost,POInstallCost,POInstal' +
      'lCostIn,POProduct,POInstall,POInstallIn,CostDate,DateIssued,Orde' +
      'rCompleteDate,ShippedDate,InstalledDate,Description,SalesRep,Pro' +
      'ductLine,ProductLineID,AccruedDate,FinalInvoiceDate)'#13#10'SELECT '#13#10#9 +
      'PO.JobID'#13#10#9',AJ.ID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL(In' +
      'stallPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE WHEN ' +
      'ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148 THEN PO.Am' +
      'ount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 A' +
      'ND ISNULL(VendorID,0) = 148 THEN PO.Amount END AS POInstallCostI' +
      'n'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POP' +
      'roduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,' +
      '0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL(Ins' +
      'tallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE 0 END AS ' +
      'POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS ' +
      'OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',' +
      'InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.Descriptio' +
      'n AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'4 - Wood'#39' AS ProductLine'#13#10#9',6' +
      ' AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10#9',Final_Invoice AS' +
      ' FinalInvoiceDate'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Wood' +
      '_Jobs AJ ON AJ.JobID = PO.JobID AND InstallInspected_Complete IS' +
      ' NOT NULL'#13#10#9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = ' +
      'PO.WOID'#13#10'WHERE PO.ProductLineID = 6 AND PO.CancelledDate IS NULL' +
      ' AND ISNULL(WO.TypeID,0) <> 3'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,' +
      'POCost,POProductCost,POInstallCost,POInstallCostIn,POProduct,POI' +
      'nstall,POInstallIn,CostDate,DateIssued,OrderCompleteDate,Shipped' +
      'Date,InstalledDate,Description,SalesRep,ProductLine,ProductLineI' +
      'D,AccruedDate,FinalInvoiceDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID'#13#10#9',' +
      'PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN P' +
      'O.Amount END AS POProductCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) =' +
      ' 1 AND ISNULL(VendorID,0) <> 148 THEN PO.Amount END AS POInstall' +
      'Cost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
      ' = 148 THEN PO.Amount END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL' +
      '(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN I' +
      'SNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148 THEN 1 ELSE' +
      ' 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISN' +
      'ULL(VendorID,0) = 148 THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDa' +
      'te'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10#9',' +
      'DeliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspected_Comp' +
      'lete AS InstalledDate'#13#10#9',CAST(AJ.Description AS VARCHAR(200))'#13#10#9 +
      ',SalesRep'#13#10#9','#39'5 - Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLineID'#13#10 +
      #9',CostDate AS AccruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10 +
      'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Carpet_Jobs AJ ON AJ.Jo' +
      'bID = PO.JobID AND InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT ' +
      'OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'#13#10'WHERE PO' +
      '.ProductLineID = 7 AND PO.CancelledDate IS NULL AND ISNULL(WO.Ty' +
      'peID,0) <> 3'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductC' +
      'ost,POInstallCost,POInstallCostIn,POProduct,POInstall,POInstallI' +
      'n,CostDate,DateIssued,OrderCompleteDate,ShippedDate,InstalledDat' +
      'e,Description,SalesRep,ProductLine,ProductLineID,AccruedDate,Fin' +
      'alInvoiceDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID'#13#10#9',PO.Amount AS POCo' +
      'st '#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS P' +
      'OProductCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(Ven' +
      'dorID,0) <> 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN' +
      ' ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Am' +
      'ount END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0' +
      ' THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0' +
      ') = 1 AND ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInsta' +
      'll'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) =' +
      ' 148 THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued' +
      #13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_C' +
      'omplete AS ShippedDate'#13#10#9',InstallInspected_Complete AS Installed' +
      'Date'#13#10#9',CAST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'7 -' +
      ' Window Covering'#39' AS ProductLine'#13#10#9',8 AS ProductLineID'#13#10#9',CostDa' +
      'te AS AccruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM _MT' +
      'O_PurchaseOrders PO'#13#10#9'INNER JOIN Window_Jobs AJ ON AJ.JobID = PO' +
      '.JobID AND InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT OUTER JO' +
      'IN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'#13#10'WHERE PO.Product' +
      'LineID = 8 AND PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) ' +
      '<> 3'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POIn' +
      'stallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDa' +
      'te,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Descri' +
      'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,FinalInvoic' +
      'eDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID'#13#10#9',PO.Amount AS POCost '#13#10#9',C' +
      'ASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProduct' +
      'Cost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
      ' <> 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END' +
      ' AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ' +
      'ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AN' +
      'D ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CA' +
      'SE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THE' +
      'N 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',Orde' +
      'rComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete ' +
      'AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',' +
      'CAST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'6 - Design ' +
      'Services'#39' AS ProductLine'#13#10#9',9 AS ProductLineID'#13#10#9',CostDate AS Ac' +
      'cruedDate'#13#10#9',Final_Invoice AS FinalInvoiceDate'#13#10'FROM _MTO_Purcha' +
      'seOrders PO'#13#10#9'INNER JOIN Design_Jobs AJ ON AJ.JobID = PO.JobID A' +
      'ND InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT OUTER JOIN dbo.P' +
      'roductWorkOrders WO ON WO.ID = PO.WOID'#13#10'WHERE PO.ProductLineID =' +
      ' 9 AND PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#13#10 +
      'SELECT *'#13#10#9',CASE WHEN PRT.FinalizedAmount <> 0 THEN RevSummedCos' +
      't ELSE 0 END AS SummedCost'#13#10#9',CASE WHEN PRT.FinalizedAmount <> 0' +
      ' THEN ((PRT.FinalizedAmount - RevSummedCost)/PRT.FinalizedAmount' +
      ') * 100 ELSE 0 END AS SummedMargin'#13#10'FROM'#13#10#9'(SELECT'#13#10#9#9'CAST(JD.ID' +
      ' AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10)) AS KeyField'#13#10#9#9',JD' +
      '.ID AS JobID'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum ' +
      'AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part ' +
      'END AS JobNumPart'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9 +
      #9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial AS PCTJob' +
      'Rep'#13#10#9#9',JD.PDSSalesRep AS PDSJobRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.' +
      'ID AS ProductID'#13#10#9#9',RC.Description AS ProductJobDescription'#13#10#9#9',' +
      'RC.SalesRep AS ProductSalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.Product' +
      'LineID'#13#10#9#9',RC.InstalledDate'#13#10#9#9',RC.FinalInvoiceDate'#13#10#9#9'--,RC.Cos' +
      'tDate'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN '#39'1 - '#39' + RC.P' +
      'roductLine '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN '#39'2 - '#39' + RC.Produ' +
      'ctLine '#13#10#9#9#9'WHEN RC.ProductLineID = 6 THEN '#39'3 - '#39' + RC.ProductLi' +
      'ne '#13#10#9#9#9'WHEN RC.ProductLineID = 7 THEN '#39'4 - '#39' + RC.ProductLine '#13 +
      #10#9#9#9'WHEN RC.ProductLineID = 8 THEN '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9 +
      'WHEN RC.ProductLineID = 9 THEN '#39'6 - '#39' + RC.ProductLine '#13#10#9#9' END ' +
      'AS ProdictLineSort'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN ' +
      'CAST(SSMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID =' +
      ' 5 THEN CAST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductL' +
      'ineID = 6 THEN CAST(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.P' +
      'roductLineID = 7 THEN CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WH' +
      'EN RC.ProductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(200))' +
      ' '#13#10#9#9#9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHA' +
      'R(200)) '#13#10#9#9'END AS Comments'#13#10#9#9',SUM(RC.FinalizedAmount) AS Final' +
      'izedAmount'#13#10#9#9',SUM(RC.ProductAmount) AS ProductAmount'#13#10#9#9',SUM(RC' +
      '.InstallAmount) AS InstallAmout'#13#10#9#9',SUM(RC.SalesTax) AS SalesTax' +
      'Amount'#13#10#9#9',SUM(RC.DiscountAmount) AS DiscountAmount'#13#10#9#9',SUM(ISNU' +
      'LL(RC.FinalizedAmount,0)-ISNULL(RC.DiscountAmount,0)) AS LessDis' +
      'count'#13#10#9#9',SUM(RC.POCost) AS POTotalCost'#13#10#9#9',SUM(RC.POProductCost' +
      ') AS POProductCost'#13#10#9#9',SUM(RC.POInstallCost) AS POInstallCost'#13#10#9 +
      #9',SUM(RC.POInstallCostIn) AS POInstallCostIn'#13#10#9#9',SUM(ISNULL(RC.P' +
      'OProductCost,0)+ISNULL(RC.POInstallCost,0)+ISNULL(RC.SalesTax,0)' +
      ') AS TotalCost'#13#10'   '#9#9',SUM(RC.POProduct) AS POProductCount'#13#10#9#9',SU' +
      'M(RC.POInstall) AS POInstallCount'#13#10#9#9',SUM(RC.POInstallIn) AS POI' +
      'nstallCountIn'#13#10#9#9',SUM(RC.POProduct+RC.POInstall) AS TotalPOCount' +
      #13#10#9#9',SUM((ISNULL(RC.FinalizedAmount,0)-ISNULL(RC.DiscountAmount,' +
      '0))-(ISNULL(RC.POProductCost,0)+ISNULL(RC.POInstallCost,0)+ISNUL' +
      'L(RC.SalesTax,0))) AS GrossProfit'#13#10#9#9',(CASE WHEN SUM(RC.Finalize' +
      'dAmount - ISNULL(RC.DiscountAmount,0)) <> 0 THEN ((ISNULL(SUM(RC' +
      '.FinalizedAmount),0) - (ISNULL(SUM(RC.POProductCost),0) + ISNULL' +
      '(SUM(RC.POInstallCost),0)+ISNULL(SUM(SalesTax),0)))) / '#13#10#9#9#9'SUM(' +
      'RC.FinalizedAmount - ISNULL(RC.DiscountAmount,0)) ELSE 0 END) * ' +
      '100 AS Margin'#13#10#9#9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN' +
      ' CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL A' +
      'ND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) THEN Installe' +
      'dDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR' +
      '('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHE' +
      'N CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledD' +
      'ate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(4)),4) AS DATETIME' +
      ') AS AutoAccruedDate'#13#10#9#9',CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN' +
      ' CostDate'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ' +
      'ISNULL(InstalledDate,0) THEN InstalledDate '#13#10#9#9' END AS AccruedDa' +
      'te'#13#10#13#10#9#9',(SELECT SUM(ISNULL(R1.POProductCost,0))+SUM(ISNULL(R1.P' +
      'OInstallCost,0)) FROM @REVCOST R1 WHERE R1.JobID = JD.ID AND R1.' +
      'ProductLineID = RC.ProductLineID) AS RevSummedCost'#13#10#9'FROM @REVCO' +
      'ST RC'#13#10#9#9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'#13#10#9#9'LEFT OUT' +
      'ER JOIN CounterTopMarginComments SSMC ON SSMC.CounterTopID = RC.' +
      'ID AND RC.ProductLineID = 3'#13#10#9#9'LEFT OUTER JOIN TileMarginComment' +
      's TMC ON TMC.TileID = RC.ID AND RC.ProductLineID = 5'#13#10#9#9'LEFT OUT' +
      'ER JOIN WoodMarginComments WMC ON WMC.WoodID = RC.ID AND RC.Prod' +
      'uctLineID = 6'#13#10#9#9'LEFT OUTER JOIN CarpetMarginComments CMC ON CMC' +
      '.CarpetID = RC.ID AND RC.ProductLineID = 7'#13#10#9#9'LEFT OUTER JOIN Wi' +
      'ndowMarginComments WCMC ON WCMC.WindowID = RC.ID AND RC.ProductL' +
      'ineID = 8'#13#10#9#9'LEFT OUTER JOIN DesignMarginComments DMC ON DMC.Des' +
      'ignID = RC.ID AND RC.ProductLineID = 9'#13#10#9'WHERE CAST(RIGHT('#39'00'#39'+C' +
      'AST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate' +
      #13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(I' +
      'nstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) +'#39 +
      '/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NO' +
      'T NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateI' +
      'ssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) ' +
      'AS VARCHAR(4)),4) AS DATETIME) IS NOT NULL'#13#10#9#9'AND CAST(CASE'#13#10#9#9#9 +
      #9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS N' +
      'ULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) THEN Ins' +
      'talledDate '#13#10#9#9' END AS DATE) BETWEEN CAST(@STARTDATE AS DATE) AN' +
      'D CAST(@ENDDATE AS DATE)'#13#10#9'GROUP BY'#13#10#9#9'CAST(JD.ID AS VARCHAR(10)' +
      ') + CAST(RC.ID AS VARCHAR(10))'#13#10#9#9',JD.ID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Pa' +
      'rt'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.' +
      'Sales_Initial'#13#10#9#9',JD.PDSSalesRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.ID'#13 +
      #10#9#9',RC.Description'#13#10#9#9',RC.SalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.Pro' +
      'ductLineID'#13#10#9#9',RC.InstalledDate'#13#10#9#9',RC.FinalInvoiceDate'#13#10#9#9'--,RC' +
      '.CostDate'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC' +
      '.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN C' +
      'AST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6' +
      ' THEN CAST(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLin' +
      'eID = 7 THEN CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Pro' +
      'ductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHE' +
      'N RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(200)) '#13 +
      #10#9#9'END'#13#10#9#9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDa' +
      'te IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNU' +
      'LL(DateIssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10 +
      #9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'C' +
      'ASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostD' +
      'ate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) ' +
      'THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(4)),4) AS DATETIME)'#13#10#9#9',C' +
      'ASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9'WHEN CostDat' +
      'e IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) TH' +
      'EN InstalledDate'#13#10#9#9' END'#13#10#9') AS PRT'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 432
    Top = 512
  end
  object dsPDSShipped: TDataSource
    DataSet = qryPDSShipped
    Left = 536
    Top = 528
  end
  object datPayments: TFDQuery
    BeforePost = datPaymentsBeforePost
    Filter = 'Changed = True'
    CachedUpdates = True
    Connection = dmAccounting.conMPCS
    SQL.Strings = (
      'SELECT P.* '
      #9',CASE WHEN P.PaymentTypeID = 1 THEN '
      
        #9#9'ISNULL(CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCH' +
        'AR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END,P.Jo' +
        'bNum) '
      #9'ELSE CAST(P.Jobnum AS VARCHAR(10)) END AS JobNumPart'
      'FROM '
      '('
      #9'SELECT DISTINCT CP.ID AS PaymentID'
      #9#9',CP.JobNum'
      
        #9#9',CASE WHEN CPS.ProductLineID = 1 THEN CPS.ProductID ELSE NULL ' +
        'END AS JobID'
      #9#9',CP.Amount AS TotalPaymentAmount'
      #9#9',CP.MerchantFees'
      #9#9',CP.Received AS PaymentReceivedDate'
      #9#9',CP.MethodID'
      #9#9',CP.LoggedBy'
      #9#9',PM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      #9#9',C.Name AS Contractor'
      #9#9',CP.PaymentTypeID'
      #9#9',PT.Description AS PaymentType'
      
        #9#9',(SELECT SUM(CPS.Amount) FROM CustomerPayments CPS WHERE CPS.P' +
        'aymentID = CP.ID) AS AllocatedAmount'
      #9#9',CP.SupportDocument'
      
        #9#9',CAST(CASE WHEN ISNULL(CP.Amount,0)-ISNULL(CP.MerchantFees,0)-' +
        'ISNULL((SELECT SUM(CPS.Amount) FROM CustomerPayments CPS WHERE C' +
        'PS.PaymentID = CP.ID),0) = 0 THEN 1 ELSE 0 END AS BIT) AS Alloca' +
        'tionChecked'
      #9#9',CP.AllocationCheckedBy'
      #9#9',CP.AllocationCheckedDate'
      #9#9',CP.SageChecked'
      #9#9',CP.SageCheckedBy'
      #9#9',CP.SageCheckedDate'
      #9#9',CP.BankChecked'
      #9#9',CP.BankCheckedBy'
      #9#9',CP.BankCheckedDate'
      #9#9',CP.CancelledBy'
      #9#9',CP.CancelledDate'
      #9#9',CP.CancelledReason'
      
        #9#9',CAST(CASE WHEN ISNULL(CP.Amount,0)-ISNULL(CP.MerchantFees,0)-' +
        'ISNULL((SELECT SUM(CPS.Amount) FROM CustomerPayments CPS WHERE C' +
        'PS.PaymentID = CP.ID),0) = 0 THEN 1 ELSE 0 END AS INT) + ISNULL(' +
        'CAST(CP.SageChecked AS INT),0) + ISNULL(CAST(CP.BankChecked AS I' +
        'NT),0) AS Score'
      #9'FROM CustomerPayment CP'
      #9#9'LEFT OUTER JOIN CustomerPayments CPS ON CPS.PaymentID = CP.ID'
      
        #9#9'LEFT OUTER JOIN Contractor C ON C.ID = ISNULL(CP.ContractorID,' +
        '(SELECT TOP 1 ContractorID FROM PCJobData WHERE JobNum = CP.JobN' +
        'um))'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentTypes PT ON PT.ID = CP.PaymentT' +
        'ypeID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentMethod PM ON PM.ID = CP.MethodI' +
        'D'
      #9#9'LEFT OUTER JOIN'
      #9#9#9'(-- Cabinets'
      
        #9#9#9'SELECT JD.ID AS JobID, JD.ID AS ProductID, 1 AS ProductLineID' +
        ' FROM PCJobData JD WHERE ISNULL(JD.SplitPart,'#39#39') IN ('#39#39','#39'A'#39')'
      #9#9#9'UNION ALL'
      #9#9#9'-- Cabinet WorkOrders'
      
        #9#9#9'SELECT W.woJobID, W.ID AS ProductID, 100 FROM workorder W INN' +
        'ER JOIN CustomerPayments CPS ON CPS.ProductID = W.ID AND CPS.Pro' +
        'ductLineID = 1'
      #9#9#9'UNION ALL'
      #9#9#9'-- Product line WorkOrders'
      
        #9#9#9'SELECT PWO.JobID, PWO.ProductID, PWO.ProductLineID FROM Produ' +
        'ctWorkOrders PWO INNER JOIN CustomerPayments CPS ON CPS.ProductI' +
        'D = PWO.ProductID AND CPS.ProductLineID = 100'
      #9#9#9'UNION ALL'
      #9#9#9'-- Appliances'
      
        #9#9#9'SELECT AJ.JobID, AJ.ID, 2 FROM Appliance_Jobs AJ INNER JOIN C' +
        'ustomerPayments CPS ON CPS.ProductID = AJ.ID AND CPS.ProductLine' +
        'ID = 2'
      #9#9#9'UNION ALL'
      #9#9#9'-- Solid Surface'
      
        #9#9#9'SELECT CT.JobID, CT.ID, 3 FROM CounterTop_Jobs CT INNER JOIN ' +
        'CustomerPayments CPS ON CPS.ProductID = CT.ID AND CPS.ProductLin' +
        'eID = 3'
      #9#9#9'UNION ALL'
      #9#9#9'-- Floor'
      
        #9#9#9'SELECT FJ.JobID, FJ.ID, 4 FROM Floor_Jobs FJ INNER JOIN Custo' +
        'merPayments CPS ON CPS.ProductID = FJ.ID AND CPS.ProductLineID =' +
        ' 4'
      #9#9#9'UNION ALL'
      #9#9#9'-- Tile'
      
        #9#9#9'SELECT TJ.JobID, TJ.ID, 5 FROM Tile_Jobs TJ INNER JOIN Custom' +
        'erPayments CPS ON CPS.ProductID = TJ.ID AND CPS.ProductLineID = ' +
        '5'
      #9#9#9'UNION ALL'
      #9#9#9'-- Wood'
      
        #9#9#9'SELECT WJ.JobID, WJ.ID, 6 FROM Wood_Jobs WJ INNER JOIN Custom' +
        'erPayments CPS ON CPS.ProductID = WJ.ID AND CPS.ProductLineID = ' +
        '6'
      #9#9#9'UNION ALL'
      #9#9#9'-- Carpet'
      
        #9#9#9'SELECT CJ.JobID, CJ.ID, 7 FROM Carpet_Jobs CJ INNER JOIN Cust' +
        'omerPayments CPS ON CPS.ProductID = CJ.ID AND CPS.ProductLineID ' +
        '= 7'
      #9#9#9'UNION ALL'
      #9#9#9'-- Window Coverings'
      
        #9#9#9'SELECT WC.JobID, WC.ID, 8 FROM Window_Jobs WC INNER JOIN Cust' +
        'omerPayments CPS ON CPS.ProductID = WC.ID AND CPS.ProductLineID ' +
        '= 8'
      #9#9#9'UNION ALL'
      #9#9#9'-- Design Services'
      
        #9#9#9'SELECT DS.JobID, DS.ID, 9 FROM Design_Jobs DS INNER JOIN Cust' +
        'omerPayments CPS ON CPS.ProductID = DS.ID AND CPS.ProductLineID ' +
        '= 9'
      
        #9#9#9') PJ ON PJ.ProductID = CPS.ProductID AND PJ.ProductLineID = C' +
        'PS.ProductLineID'
      #9'WHERE CP.PaymentTypeID <> 2 '
      ''
      #9'UNION ALL'
      ''
      #9'SELECT CP.ID AS PaymentID'
      #9#9',CP.JobNum'
      #9#9',CPS.JobID'
      #9#9',CP.Amount AS TotalPaymentAmount'
      #9#9',CP.MerchantFees'
      #9#9',CP.Received AS PaymentReceivedDate'
      #9#9',CP.MethodID'
      #9#9',CP.LoggedBy'
      #9#9',PM.Method AS PaymentMethod'
      #9#9',CP.Reference'
      
        #9#9',CASE WHEN C.Name IS NULL THEN (SELECT C.Name FROM Contractor ' +
        'C WHERE C.ID = (SELECT TOP 1 ContractorID FROM PCJobData WHERE J' +
        'obNum = CP.JobNum)) ELSE C.Name END AS Contractor'
      #9#9',CP.PaymentTypeID'
      #9#9',PT.Description AS PaymentType'
      
        #9#9',(SELECT SUM(CPS.Amount) FROM CustomerPayments CPS WHERE CPS.P' +
        'aymentID = CP.ID) AS AllocatedAmount'
      #9#9',CP.SupportDocument'
      
        #9#9',CAST(CASE WHEN ISNULL(CP.Amount,0)-ISNULL(CP.MerchantFees,0)-' +
        'ISNULL((SELECT SUM(CPS.Amount) FROM CustomerPayments CPS WHERE C' +
        'PS.PaymentID = CP.ID),0) = 0 THEN 1 ELSE 0 END AS BIT) AS Alloca' +
        'tionChecked'
      #9#9',CP.AllocationCheckedBy'
      #9#9',CP.AllocationCheckedDate'
      #9#9',CP.SageChecked'
      #9#9',CP.SageCheckedBy'
      #9#9',CP.SageCheckedDate'
      #9#9',CP.BankChecked'
      #9#9',CP.BankCheckedBy'
      #9#9',CP.BankCheckedDate'
      #9#9',CP.CancelledBy'
      #9#9',CP.CancelledDate'
      #9#9',CP.CancelledReason'
      
        #9#9',CAST(CASE WHEN ISNULL(CP.Amount,0)-ISNULL(CP.MerchantFees,0)-' +
        'ISNULL((SELECT SUM(CPS.Amount) FROM CustomerPayments CPS WHERE C' +
        'PS.PaymentID = CP.ID),0) = 0 THEN 1 ELSE 0 END AS INT) + ISNULL(' +
        'CAST(CP.SageChecked AS INT),0) + ISNULL(CAST(CP.BankChecked AS I' +
        'NT),0) AS Score'
      #9'FROM CustomerPayment CP'
      
        #9#9'LEFT OUTER JOIN (SELECT TOP 1 PaymentID, ProductID AS JobID FR' +
        'OM CustomerPayments WHERE ProductLineID = 1) CPS ON CPS.PaymentI' +
        'D = CP.ID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = CP.ContractorID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentTypes PT ON PT.ID = CP.PaymentT' +
        'ypeID'
      
        #9#9'LEFT OUTER JOIN CustomerPaymentMethod PM ON PM.ID = CP.MethodI' +
        'D'
      #9'WHERE CP.PaymentTypeID = 2 '
      #9') P'
      
        #9'LEFT OUTER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      '')
    Left = 576
    Top = 304
    object datPaymentsPaymentID: TIntegerField
      FieldName = 'PaymentID'
      Origin = 'PaymentID'
      ReadOnly = True
      Required = True
    end
    object datPaymentsJobNum: TIntegerField
      FieldName = 'JobNum'
      ReadOnly = True
    end
    object datPaymentsTotalPaymentAmount: TCurrencyField
      FieldName = 'TotalPaymentAmount'
      Origin = 'TotalPaymentAmount'
      ReadOnly = True
    end
    object datPaymentsMerchantFees: TCurrencyField
      FieldName = 'MerchantFees'
      Origin = 'MerchantFees'
      ReadOnly = True
    end
    object datPaymentsPaymentReceivedDate: TSQLTimeStampField
      FieldName = 'PaymentReceivedDate'
      Origin = 'PaymentReceivedDate'
      ReadOnly = True
    end
    object datPaymentsMethodID: TIntegerField
      FieldName = 'MethodID'
      Origin = 'MethodID'
      ReadOnly = True
    end
    object datPaymentsLoggedBy: TWideStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      ReadOnly = True
      Size = 50
    end
    object datPaymentsPaymentMethod: TStringField
      FieldName = 'PaymentMethod'
      Origin = 'PaymentMethod'
      ReadOnly = True
      Size = 150
    end
    object datPaymentsReference: TWideStringField
      FieldName = 'Reference'
      Origin = 'Reference'
      ReadOnly = True
      Size = 150
    end
    object datPaymentsContractor: TWideStringField
      FieldName = 'Contractor'
      Origin = 'Contractor'
      ReadOnly = True
      Size = 50
    end
    object datPaymentsPaymentTypeID: TIntegerField
      FieldName = 'PaymentTypeID'
      Origin = 'PaymentTypeID'
      ReadOnly = True
    end
    object datPaymentsPaymentType: TStringField
      FieldName = 'PaymentType'
      Origin = 'PaymentType'
      ReadOnly = True
      Size = 150
    end
    object datPaymentsAllocatedAmount: TCurrencyField
      FieldName = 'AllocatedAmount'
      Origin = 'AllocatedAmount'
      ReadOnly = True
    end
    object datPaymentsSupportDocument: TWideStringField
      FieldName = 'SupportDocument'
      Origin = 'SupportDocument'
      ReadOnly = True
      Size = 250
    end
    object datPaymentsAllocationChecked: TBooleanField
      FieldName = 'AllocationChecked'
      Origin = 'AllocationChecked'
      ProviderFlags = [pfInWhere]
      ReadOnly = True
    end
    object datPaymentsAllocationCheckedBy: TStringField
      FieldName = 'AllocationCheckedBy'
      Origin = 'AllocationCheckedBy'
      ReadOnly = True
      Size = 50
    end
    object datPaymentsAllocationCheckedDate: TSQLTimeStampField
      FieldName = 'AllocationCheckedDate'
      Origin = 'AllocationCheckedDate'
      ReadOnly = True
    end
    object datPaymentsSageChecked: TBooleanField
      FieldName = 'SageChecked'
      Origin = 'SageChecked'
      ProviderFlags = [pfInWhere]
    end
    object datPaymentsSageCheckedBy: TStringField
      FieldName = 'SageCheckedBy'
      Origin = 'SageCheckedBy'
      ReadOnly = True
      Size = 50
    end
    object datPaymentsSageCheckedDate: TSQLTimeStampField
      FieldName = 'SageCheckedDate'
      Origin = 'SageCheckedDate'
      ReadOnly = True
    end
    object datPaymentsBankChecked: TBooleanField
      FieldName = 'BankChecked'
      Origin = 'BankChecked'
      ProviderFlags = [pfInWhere]
    end
    object datPaymentsBankCheckedBy: TStringField
      FieldName = 'BankCheckedBy'
      Origin = 'BankCheckedBy'
      ReadOnly = True
      Size = 50
    end
    object datPaymentsBankCheckedDate: TSQLTimeStampField
      FieldName = 'BankCheckedDate'
      Origin = 'BankCheckedDate'
      ReadOnly = True
    end
    object datPaymentsChanged: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Changed'
    end
    object datPaymentsCancelledBy: TStringField
      FieldName = 'CancelledBy'
      Origin = 'CancelledBy'
      ReadOnly = True
      Size = 50
    end
    object datPaymentsCancelledDate: TSQLTimeStampField
      FieldName = 'CancelledDate'
      Origin = 'CancelledDate'
      ReadOnly = True
    end
    object datPaymentsCancelledReason: TStringField
      FieldName = 'CancelledReason'
      Origin = 'CancelledReason'
      ReadOnly = True
      Size = 1000
    end
    object datPaymentsScore: TIntegerField
      FieldName = 'Score'
      Origin = 'Score'
      ReadOnly = True
    end
    object datPaymentsJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
      ReadOnly = True
    end
    object datPaymentsJobNumPart: TWideStringField
      FieldName = 'JobNumPart'
      Origin = 'JobNumPart'
      ReadOnly = True
      Size = 21
    end
  end
  object ActionList1: TActionList
    Images = dmAccounting.imgList
    OnUpdate = ActionList1Update
    Left = 552
    Top = 158
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object updChecked: TFDCommand
    Connection = dmAccounting.conMPCS
    CommandText.Strings = (
      'DECLARE @PAYMENTID INT = :PaymentID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @ALLOCATIONCHECKED BIT = :AllocationChecked'
      'DECLARE @SAGECHECKED BIT = :SageChecked'
      'DECLARE @BANKCHECKED BIT = :BankChecked'
      ''
      ';WITH inputTable AS '
      
        #9'(SELECT @PAYMENTID AS PaymentID, @ALLOCATIONCHECKED AS Allocati' +
        'onChecked, @SAGECHECKED AS SageChecked, @BANKCHECKED AS BankChec' +
        'ked)'
      ''
      ' MERGE dbo.CustomerPayment cp'
      ' USING inputTable it ON cp.ID = it.PaymentID'
      ' WHEN MATCHED '
      #9'THEN UPDATE'
      #9#9'SET  cp.AllocationChecked = it.AllocationChecked'
      
        #9#9#9',cp.AllocationCheckedBy = CASE WHEN ISNULL(it.AllocationCheck' +
        'ed,0) = 1 THEN @USERID ELSE NULL END'
      
        #9#9#9',cp.AllocationCheckedDate = CASE WHEN ISNULL(it.AllocationChe' +
        'cked,0) = 1 THEN GETDATE() ELSE NULL END'
      #9#9#9',cp.SageChecked = it.SageChecked'
      
        #9#9#9',cp.SageCheckedBy = CASE WHEN ISNULL(it.SageChecked,0) = 1 TH' +
        'EN @USERID ELSE NULL END'
      
        #9#9#9',cp.SageCheckedDate = CASE WHEN ISNULL(it.SageChecked,0) = 1 ' +
        'THEN GETDATE() ELSE NULL END'
      #9#9#9',cp.BankChecked = it.BankChecked'
      
        #9#9#9',cp.BankCheckedBy = CASE WHEN ISNULL(it.BankChecked,0) = 1 TH' +
        'EN @USERID ELSE NULL END'
      
        #9#9#9',cp.BankCheckedDate = CASE WHEN ISNULL(it.BankChecked,0) = 1 ' +
        'THEN GETDATE() ELSE NULL END;'
      '')
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALLOCATIONCHECKED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SAGECHECKED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BANKCHECKED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 576
    Top = 424
  end
end
