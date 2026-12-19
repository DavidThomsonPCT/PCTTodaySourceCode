object frmSearchResults: TfrmSearchResults
  Left = 493
  Top = 192
  Caption = 'Accounting Grid Search Results'
  ClientHeight = 713
  ClientWidth = 1793
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1793
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmAccounting.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = grdResults
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdResults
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
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton3: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 229
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = grdResults
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdResults
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object grdResults: TcxGrid
    Left = 0
    Top = 39
    Width = 1793
    Height = 674
    Align = alClient
    TabOrder = 0
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvResults: TcxGridDBTableView
      OnDblClick = tvResultsDblClick
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsSearchTable
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'JobNum'
          Column = tvResultsJobNum
        end
        item
          Format = '$0,'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvResultsFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'JobNum'
          Column = tvResultsJobNum
        end
        item
          Format = '$0,'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvResultsFinalized_Sales_Amount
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
      object tvResultsJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvResultsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 50
      end
      object tvResultsProductLineID: TcxGridDBColumn
        Caption = 'Product LineID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        GroupSummaryAlignment = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvResultsProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvResultsProductLineStylesGetContentStyle
      end
      object tvResultsSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvResultsBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvResultsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvResultsJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvResultsDescription: TcxGridDBColumn
        Caption = 'Product Job Description'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 248
      end
      object tvResultsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsBidSubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'BidSubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsBidAmount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'BidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvResultsLFBid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFBid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 70
      end
      object tvResultsSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvResultsLF_Size: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvResultsLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsInstall: TcxGridDBColumn
        DataBinding.FieldName = 'Install'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsPercent_Complete_Of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_Of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvResultsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Cabinet Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsInstallStartDate: TcxGridDBColumn
        Caption = 'Scheduled Install Start'
        DataBinding.FieldName = 'InstallStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsInstallCompleteDate: TcxGridDBColumn
        Caption = 'Scheduled Install Complete'
        DataBinding.FieldName = 'InstallCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsPlanned_Shipped_Date: TcxGridDBColumn
        Caption = 'Planned Shipped Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsPreLien_Sent: TcxGridDBColumn
        Caption = 'PreLien Sent'
        DataBinding.FieldName = 'PreLien_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsPreBill_Sent: TcxGridDBColumn
        Caption = 'PreBill Sent'
        DataBinding.FieldName = 'PreBill_Sent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsFinal_Invoice: TcxGridDBColumn
        Caption = 'Final Invoice'
        DataBinding.FieldName = 'Final_Invoice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsClosed_By_Payment: TcxGridDBColumn
        Caption = 'Closed By Payment'
        DataBinding.FieldName = 'Closed_By_Payment'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsIn_Collections: TcxGridDBColumn
        Caption = 'In Collections'
        DataBinding.FieldName = 'In_Collections'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvResultsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvResultsProjectSuper: TcxGridDBColumn
        Caption = 'Project Super'
        DataBinding.FieldName = 'ProjectSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvResultsOfficePhone: TcxGridDBColumn
        Caption = 'Office Phone'
        DataBinding.FieldName = 'OfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvResultsCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvResultsAcctng_Next_Followup: TcxGridDBColumn
        Caption = 'Next Follow-Up'
        DataBinding.FieldName = 'Acctng_Next_Followup'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvResults: TcxGridLevel
      GridView = tvResults
    end
  end
  object srProductLines: TcxStyleRepository
    Left = 302
    Top = 328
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
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
  end
  object dsSearchTable: TDataSource
    DataSet = qrySearchTable
    Left = 200
    Top = 288
  end
  object qrySearchTable: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM VARCHAR(20) = :JobNum'
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERE VARCHAR(MAX)'
      ''
      'SET @SQL = '
      #9#39'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',JD.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',JD.Finalized_Sales'
      #9#9',JD.Finalized_Sales_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',JD.Planned_Shipped_Date'
      #9#9',JD.Planned_Install_Date'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',JD.Shipped'
      #9#9',JD.InstallComments'
      #9#9',CTL.Bidsubmitted'
      #9#9',CTL.BidAmount'
      #9#9',CTL.LFBid'
      #9#9',JD.Approved_Sales'
      #9#9',JD.Sales_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',JD.PreLien_Sent'
      #9#9',JD.PreBill_Sent'
      #9#9',JD.Final_Invoice'
      #9#9',JD.Closed_by_Payment'
      #9#9',JD.Delivery_Comments'
      #9#9',JD.Deposit_Invoiced'
      #9#9',JD.Deposit_Received'
      #9#9',JD.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CTL.Lost_Sales_Date'
      #9#9','#39#39'Cabinets'#39#39' AS ProductLine'
      #9#9',1 AS ProductLineID'
      #9#9',JD.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN customteamlog CTL ON CTL.JobNum = JD.ID'
      #9'<WHERE>'
      #9'UNION All'
      ''
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',AJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',AJ.Finalized_Date'
      
        #9#9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) A' +
        'S Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',AJ.DeliveryInstall_Scheduled'
      #9#9',AJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',AJ.DeliveryInstall_Complete'
      #9#9',AJ.DeliveryInstall_Comments'
      #9#9',AJ.BidSent_Date'
      #9#9',AJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',AJ.Sold_Date'
      #9#9',AJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',AJ.PreBill_Sent'
      #9#9',AJ.Final_Invoice'
      #9#9',AJ.Closed_by_Payment'
      #9#9',AJ.DeliveryInstall_Comments'
      #9#9',AJ.Deposit_Invoiced'
      #9#9',AJ.Deposit_Received'
      #9#9',AJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',AJ.LostBid_Date'
      #9#9','#39#39'Appliance'#39#39' AS ProductLine'
      #9#9',2 AS ProductLineID'
      #9#9',AJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'<WHERE>'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',CJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',CJ.Finalized_Date'
      #9#9',CJ.Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',CJ.DeliveryInstall_Complete'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.BidSent_Date'
      #9#9',CJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',CJ.Sold_Date'
      #9#9',CJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',CJ.PreBill_Sent'
      #9#9',CJ.Final_Invoice'
      #9#9',CJ.Closed_by_Payment'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.Deposit_Invoiced'
      #9#9',CJ.Deposit_Received'
      #9#9',CJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CJ.LostBid_Date'
      #9#9','#39#39'Solid Surface'#39#39' AS ProductLine'
      #9#9',3 AS ProductLineID'
      #9#9',CJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID'
      #9'<WHERE> '
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',CJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',CJ.Finalized_Date'
      #9#9',CJ.Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',CJ.DeliveryInstall_Complete'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.BidSent_Date'
      #9#9',CJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',CJ.Sold_Date'
      #9#9',CJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',CJ.PreBill_Sent'
      #9#9',CJ.Final_Invoice'
      #9#9',CJ.Closed_by_Payment'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.Deposit_Invoiced'
      #9#9',CJ.Deposit_Received'
      #9#9',CJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CJ.LostBid_Date'
      #9#9','#39#39'Tile'#39#39' AS ProductLine'
      #9#9',5 AS ProductLineID'
      #9#9',CJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN Tile_Jobs CJ ON CJ.JobID = JD.ID'
      #9'<WHERE> '
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',CJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',CJ.Finalized_Date'
      #9#9',CJ.Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',CJ.DeliveryInstall_Complete'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.BidSent_Date'
      #9#9',CJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',CJ.Sold_Date'
      #9#9',CJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',CJ.PreBill_Sent'
      #9#9',CJ.Final_Invoice'
      #9#9',CJ.Closed_by_Payment'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.Deposit_Invoiced'
      #9#9',CJ.Deposit_Received'
      #9#9',CJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CJ.LostBid_Date'
      #9#9','#39#39'Wood'#39#39' AS ProductLine'
      #9#9',6 AS ProductLineID'
      #9#9',CJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN Wood_Jobs CJ ON CJ.JobID = JD.ID'
      #9'<WHERE> '#9
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',CJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',CJ.Finalized_Date'
      #9#9',CJ.Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',CJ.DeliveryInstall_Complete'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.BidSent_Date'
      #9#9',CJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',CJ.Sold_Date'
      #9#9',CJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',CJ.PreBill_Sent'
      #9#9',CJ.Final_Invoice'
      #9#9',CJ.Closed_by_Payment'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.Deposit_Invoiced'
      #9#9',CJ.Deposit_Received'
      #9#9',CJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CJ.LostBid_Date'
      #9#9','#39#39'Carpet'#39#39' AS ProductLine'
      #9#9',7 AS ProductLineID'
      #9#9',CJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN Carpet_Jobs CJ ON CJ.JobID = JD.ID'
      #9'<WHERE> '
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',CJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',CJ.Finalized_Date'
      #9#9',CJ.Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',CJ.DeliveryInstall_Complete'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.BidSent_Date'
      #9#9',CJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',CJ.Sold_Date'
      #9#9',CJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',CJ.PreBill_Sent'
      #9#9',CJ.Final_Invoice'
      #9#9',CJ.Closed_by_Payment'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.Deposit_Invoiced'
      #9#9',CJ.Deposit_Received'
      #9#9',CJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CJ.LostBid_Date'
      #9#9','#39#39'Design Service'#39#39' AS ProductLine'
      #9#9',9 AS ProductLineID'
      #9#9',CJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN Design_Jobs CJ ON CJ.JobID = JD.ID'
      #9'<WHERE> '
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID AS JobID'
      #9#9',CJ.ID AS ProductID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Sales_Class'
      #9#9',JD.Contractor'
      #9#9',JD.Job_Name'
      #9#9',JD.Job_Location'
      #9#9',JD.Sales_Initial'
      #9#9',CJ.Finalized_Date'
      #9#9',CJ.Finalized_Amount'
      #9#9',JD.LF_Size_Final'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',CJ.DeliveryInstall_Scheduled'
      #9#9',JD.Finish_Type'
      #9#9',JD.Install'
      #9#9',JD.Percent_Complete_Of_Job'
      #9#9',JD.Committed_Delivery_Date'
      #9#9',JD.Acctng_Next_Followup'
      #9#9',CJ.DeliveryInstall_Complete'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.BidSent_Date'
      #9#9',CJ.BidSent_Amount'
      #9#9',NULL'
      #9#9',CJ.Sold_Date'
      #9#9',CJ.Sold_Amount'
      #9#9',JD.LF_Size'
      #9#9',JD.Buyer'
      #9#9',NULL'
      #9#9',CJ.PreBill_Sent'
      #9#9',CJ.Final_Invoice'
      #9#9',CJ.Closed_by_Payment'
      #9#9',CJ.DeliveryInstall_Comments'
      #9#9',CJ.Deposit_Invoiced'
      #9#9',CJ.Deposit_Received'
      #9#9',CJ.Deposit_Amount'
      #9#9',JD.Comments'
      #9#9',JD.ProjectSuper'
      #9#9',JD.OfficePhone'
      #9#9',JD.CellPhone'
      #9#9',JD.In_Collections'
      #9#9',JD.Design_Deposit_Received'
      #9#9',JD.Design_Deposit_Amount'
      #9#9',CJ.LostBid_Date'
      #9#9','#39#39'Window Covering'#39#39' AS ProductLine'
      #9#9',8 AS ProductLineID'
      #9#9',CJ.Description'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN Window_Jobs CJ ON CJ.JobID = JD.ID'
      #9'<WHERE> '#39
      ''
      'IF CHARINDEX('#39'-'#39',@JOBNUM) = 0'
      'BEGIN'
      #9'SET @WHERE = '#39'WHERE JD.JobNum LIKE '#39#39#39'+@JOBNUM+'#39'%'#39#39#39
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @WHERE = '
      #9#39'WHERE '
      #9#9'CASE '
      #9#9#9'WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) '
      #9#9'ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39#39'-'#39#39'+JD.Part '
      #9#9'END = '#39#39#39'+@JOBNUM+'#39#39#39#39
      'END'
      ''
      'SET @SQL = REPLACE(@SQL,'#39'<WHERE>'#39',@WHERE)'
      'SET @SQL = '
      #9#39'SELECT R.* '
      #9#9',InstallStartDate'
      #9#9',InstallCompleteDate'
      #9'FROM'
      #9'('#39'+@SQL+'#39') AS R'
      
        #9'LEFT OUTER JOIN ProductJobSchedule PJS ON PJS.JobID = R.JobID A' +
        'ND PJS.ProductLineID = R.ProductLineID'#39
      ''
      'EXEC (@SQL)'
      '')
    Left = 200
    Top = 232
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
