object frmManufacturingForecast: TfrmManufacturingForecast
  Left = 0
  Top = 0
  Caption = 'Manufacturing Forecast'
  ClientHeight = 766
  ClientWidth = 1808
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1808
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object Label3: TLabel
      Left = 646
      Top = 12
      Width = 123
      Height = 15
      Caption = 'Balance MFG Start Date'
    end
    object Label1: TLabel
      Left = 950
      Top = 12
      Width = 113
      Height = 15
      Caption = 'Balance Delivery Date'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 399
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmMfgQuantities.imgList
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
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBalance
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBalance
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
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
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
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
        GridLink = grdBalance
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBalance
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 352
        Top = 0
        Caption = 'Date Range'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton6: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 424
      Top = 4
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
    end
    object edtBalanceDate: TcxDateEdit
      Left = 775
      Top = 9
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnEditValueChanged = edtBalanceDatePropertiesEditValueChanged
      TabOrder = 2
      Width = 98
    end
    object edtCalDate: TcxDBDateEdit
      Left = 1069
      Top = 9
      DataBinding.DataField = 'CalDate'
      DataBinding.DataSource = dsBalanceDeliveryDate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
  end
  object grdBalance: TcxGrid
    Left = 0
    Top = 41
    Width = 1808
    Height = 725
    Align = alClient
    TabOrder = 1
    object tvBalance: TcxGridDBTableView
      OnMouseDown = tvBalanceMouseDown
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvBalanceEditing
      DataController.DataSource = dsBalance
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceMfg_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceFF_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceMil_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceNail_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceCDR_Total_Hours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceHoursPerJob
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceLF_Size_Final
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceFinal_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceFinishing_Total_Baseline_Total
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceMfg_Total_Hours_FirstHalf
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceMfgEng_Baseline_Hours_Total
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceMfg_Cost_Amount_Total
        end
        item
          Format = '$0;($0)'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceRevenuePerShopHour
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceJobMargin
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceCabinetMargin
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceCabinetCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceComputerCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceTotalCost
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceField_Custom_BaselineTotal
        end
        item
          Format = '$0;($0)'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceRevenuePerFinalLF
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceShopHourPerLF
        end
        item
          Kind = skCount
          Position = spFooter
          Column = tvBalanceJobNum
        end
        item
          Format = '0.0;-0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceEst_Mfg_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceShopHourPerLF
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceMfgShopHours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceField_Sanding_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = tvBalanceField_Storage_BaselineTotal
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceMillingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceFaceFrameRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceNailingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceSandingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceDoorsRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceCustomRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceFinishingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceFinalRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = tvBalanceStorageRatio
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceMfg_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceFF_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceMil_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceNail_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceCDR_Total_Hours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvBalanceHoursPerJob
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvBalanceFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvBalanceLF_Size_Final
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceFinal_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceFinishing_Total_Baseline_Total
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceMfg_Total_Hours_FirstHalf
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceMfgEng_Baseline_Hours_Total
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvBalanceMfg_Cost_Amount_Total
        end
        item
          Format = '$0;($0)'
          Kind = skAverage
          Column = tvBalanceRevenuePerShopHour
        end
        item
          Format = '0.00'
          Kind = skCount
          Column = tvBalanceJobMargin
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvBalanceCabinetMargin
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvBalanceCabinetCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvBalanceComputerCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvBalanceTotalCost
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceField_Custom_BaselineTotal
        end
        item
          Format = '$0;($0)'
          Kind = skAverage
          Column = tvBalanceRevenuePerFinalLF
        end
        item
          Format = '0.00'
          Kind = skAverage
          Column = tvBalanceShopHourPerLF
        end
        item
          Kind = skCount
          Column = tvBalanceJobNum
        end
        item
          Format = '0.0;-0.0'
          Kind = skSum
          Column = tvBalanceEst_Mfg_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceMfgShopHours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceField_Sanding_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = tvBalanceField_Storage_BaselineTotal
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceMillingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceFaceFrameRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceNailingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceSandingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceDoorsRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceCustomRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceFinishingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceFinalRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = tvBalanceStorageRatio
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvBalanceDataControllerSummaryAfterSummary
      DataController.OnCompare = tvBalanceDataControllerCompare
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CellMultiSelect = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.GroupSummary = dmManufQuantities.cxStyle6
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = tvBalanceCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvBalanceCustomDrawGroupCell
      object tvBalanceJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        Width = 50
      end
      object tvBalanceID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        VisibleForCustomization = False
        Width = 50
      end
      object tvBalanceJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvBalancePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvBalanceOrdersEdit: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = tvBalanceOrdersEditPropertiesValidate
        OnGetDisplayText = tvBalanceOrdersEditGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvBalanceOrdersEditStylesGetContentStyle
        Width = 30
      end
      object tvBalanceOrders: TcxGridDBColumn
        Caption = 'Order2'
        DataBinding.FieldName = 'Orders'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceOrdersEditStylesGetContentStyle
        VisibleForCustomization = False
        Width = 30
      end
      object tvBalanceNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Field_NumOfCabs'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvBalanceContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvBalanceLeadTimeRank: TcxGridDBColumn
        Caption = 'Lead Time Rank'
        DataBinding.FieldName = 'LeadTimeRank'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvBalanceLeadWeeks: TcxGridDBColumn
        Caption = 'Lead Weeks'
        DataBinding.FieldName = 'LeadWeeks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;-,0 wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForRowLayout = bTrue
        Width = 45
      end
      object tvBalanceOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBalanceJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBalanceSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvBalanceLongLeadMaterial: TcxGridDBColumn
        Caption = 'Long Lead Time Material'
        DataBinding.FieldName = 'LongLeadMaterial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBalanceLongLeadComments: TcxGridDBColumn
        Caption = 'Long Lead Time Comments'
        DataBinding.FieldName = 'LongLeadComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taLeftJustify
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBalanceWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceWood_Type_FinalStylesGetContentStyle
        Width = 50
      end
      object tvBalanceFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceDoorVendor: TcxGridDBColumn
        Caption = 'Door Supplier'
        DataBinding.FieldName = 'Door_Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBalanceMfg_Days: TcxGridDBColumn
        Caption = 'Mfg Days'
        DataBinding.FieldName = 'Mfg_Days'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBalanceMfg_Complete: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Mfg_Complete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvBalancepd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage (PD)'
        DataBinding.FieldName = 'pd_SelectionsStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvBalanceConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceConstruction_TypeStylesGetContentStyle
        Width = 109
      end
      object tvBalanceCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvBalancepd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalanceWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from PO Complete to Committed Delivery'
        DataBinding.FieldName = 'WeeksFromPOCompleteCommittedDelivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceGreen_Folder_CompletedStylesGetContentStyle
        Width = 62
      end
      object tvBalanceWeeksFromGFCCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from GFC to Committed Delivery'
        DataBinding.FieldName = 'WeeksFromGFCCommittedDelivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvBalanceMfgStartvsDoorDel: TcxGridDBColumn
        Caption = 'Mfg Start vs Door Del'
        DataBinding.FieldName = 'MfgStartvsDoorDel'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;-0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceDoors_DueStylesGetContentStyle
        Width = 62
      end
      object tvBalanceDoors_Due: TcxGridDBColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceDoors_DueStylesGetContentStyle
        Width = 62
      end
      object tvBalanceDrawers_Due: TcxGridDBColumn
        Caption = 'Dovetails Due'
        DataBinding.FieldName = 'Drawers_Due'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceDrawers_DueStylesGetContentStyle
        Width = 62
      end
      object tvBalanceSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceSite_Ready_DateStylesGetContentStyle
        Width = 62
      end
      object tvBalanceCommitted_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvBalanceEng_Start: TcxGridDBColumn
        Caption = 'Eng Start'
        DataBinding.FieldName = 'Eng_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalanceDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days From Site To Commit'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalanceMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvBalanceMfg_StartStylesGetContentStyle
        Width = 62
      end
      object tvBalancepd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days From Start to Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object tvBalanceServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object tvBalanceStorageToCommitt: TcxGridDBColumn
        Caption = 'Storage To Committ'
        DataBinding.FieldName = 'StorageToCommit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBalanceSite_Inspect_Date: TcxGridDBColumn
        Caption = 'Site Approved'
        DataBinding.FieldName = 'Site_Inspect_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalanceSite_Inspect_Notes: TcxGridDBColumn
        Caption = 'Site Inspection Notes'
        DataBinding.FieldName = 'Site_Inspect_Notes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBalanceInspection_Results: TcxGridDBColumn
        Caption = 'Site Inspection Result'
        DataBinding.FieldName = 'Inspection_Results'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvBalanceEarliestMfgStart: TcxGridDBColumn
        Caption = 'Earliest Mfg Start Date'
        DataBinding.FieldName = 'EarliestMfgStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvBalanceJobSiteClosed: TcxGridDBColumn
        Caption = 'Job Shut-down'
        DataBinding.FieldName = 'JobSiteClosed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
          end
          item
            Description = 'No'
            Value = False
          end
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvBalanceShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalanceClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvBalancePlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalanceComments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvBalanceFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvBalanceLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized Sales LF'
        DataBinding.FieldName = 'LF_Size_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvBalanceRevenuePerShopHour: TcxGridDBColumn
        Caption = 'Revenue / Mfg Hours'
        DataBinding.FieldName = 'RevenuePerShopHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceRevenuePerFinalLF: TcxGridDBColumn
        Caption = 'Revenue / Final LF'
        DataBinding.FieldName = 'RevenuePerFinalLF'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceShopHourPerLF: TcxGridDBColumn
        Caption = 'Mfg Hours / LF'
        DataBinding.FieldName = 'ShopHourPerLF'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvBalanceMfg_Cost_Amount_Total: TcxGridDBColumn
        Caption = 'Mfg Cost Amount'
        DataBinding.FieldName = 'Mfg_Cost_Amount_Total'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvBalanceJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvBalanceCabinetMargin: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'CabinetMargin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvBalanceTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'CabinetCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceHoursPerJob: TcxGridDBColumn
        Caption = 'Shop Hours'
        DataBinding.FieldName = 'HoursPerJob'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvBalanceComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBalanceCalc_HoursPerJob: TcxGridDBColumn
        Caption = 'Calc Shop Hours'
        DataBinding.FieldName = 'Calc_HoursPerJob'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvBalanceJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;-,0.0'
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvBalanceJobOnHold: TcxGridDBColumn
        Caption = 'Hold Hours'
        DataBinding.FieldName = 'JobOnHold'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvBalanceFinalPost: TcxGridDBColumn
        Caption = 'Final Post'
        DataBinding.FieldName = 'FinalPost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 38
      end
      object tvBalanceManufHoursStage: TcxGridDBColumn
        Caption = 'Manuf Hours Stage'
        DataBinding.FieldName = 'ManufHoursStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBalanceMfgProcessed: TcxGridDBColumn
        Caption = 'MTO Processed'
        DataBinding.FieldName = 'MfgProcessed'
        DataBinding.IsNullValueType = True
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
        Styles.OnGetContentStyle = tvBalanceMfgProcessedStylesGetContentStyle
        Width = 60
      end
      object tvBalanceMTO: TcxGridDBColumn
        DataBinding.FieldName = 'MTO'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMTOStylesGetContentStyle
      end
      object tvBalanceLastExpectedDate: TcxGridDBColumn
        Caption = 'Last MTO Expected'
        DataBinding.FieldName = 'LastExpectedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBalancePercent_Complete_of_Job: TcxGridDBColumn
        Caption = '% Complete of Job'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBalanceMfg_Total_HoursRemaining: TcxGridDBColumn
        Caption = 'Mfg Hours Remaining'
        DataBinding.FieldName = 'Mfg_Total_HoursRemaining'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBalanceMfg_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Mfg % Complete'
        DataBinding.FieldName = 'Mfg_Total_PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBalanceMfg_Total_Hours_FirstHalf: TcxGridDBColumn
        Caption = 'Manufacturing Front End Hrs'
        DataBinding.FieldName = 'Mfg_Total_Hours_FirstHalf'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 100
      end
      object tvBalanceMfgShopHours: TcxGridDBColumn
        Caption = 'Mfg Shop Hours'
        DataBinding.FieldName = 'MfgShopHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.#;-,#.#'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBalanceEst_Mfg_BaselineTotal: TcxGridDBColumn
        Caption = 'Est Mfg Total Hours'
        DataBinding.FieldName = 'Est_Mfg_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceMfg_Total_Hours: TcxGridDBColumn
        Caption = 'Mfg Total Hours'
        DataBinding.FieldName = 'Field_Mfg_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceMfgEng_Baseline_Hours_Total: TcxGridDBColumn
        Caption = 'Mfg Eng Total Hours'
        DataBinding.FieldName = 'Field_MfgEng_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceMil_Total_Hours: TcxGridDBColumn
        Caption = 'Milling Total Hours'
        DataBinding.FieldName = 'Field_Mil_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceMillingRatio: TcxGridDBColumn
        Caption = 'Milling Total Hrs / Mfg Shop Hrs'
        DataBinding.FieldName = 'MillingRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceMillingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceMillingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceFF_Total_Hours: TcxGridDBColumn
        Caption = 'Face Frame Total Hours'
        DataBinding.FieldName = 'Field_FF_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceFaceFrameRatio: TcxGridDBColumn
        Caption = 'Face Frame Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'FaceFrameRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceFaceFrameRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceFaceFrameRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceNail_Total_Hours: TcxGridDBColumn
        Caption = 'Nailing Total Hours'
        DataBinding.FieldName = 'Field_Nail_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceNailingRatio: TcxGridDBColumn
        Caption = 'Nailing Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'NailingRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceNailingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceNailingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceField_Sanding_BaselineTotal: TcxGridDBColumn
        Caption = 'Sanding Total Hours'
        DataBinding.FieldName = 'Field_Sanding_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceSandingRatio: TcxGridDBColumn
        Caption = 'Sanding Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'SandingRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceSandingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceSandingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceCDR_Total_Hours: TcxGridDBColumn
        Caption = 'Doors Total Hours'
        DataBinding.FieldName = 'Field_CDR_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceDoorsRatio: TcxGridDBColumn
        Caption = 'Doors Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'DoorsRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceDoorsRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceDoorsRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceField_Custom_BaselineTotal: TcxGridDBColumn
        Caption = 'Custom Total Hours'
        DataBinding.FieldName = 'Field_Custom_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceFinish_Total_Hours: TcxGridDBColumn
        Caption = 'Finish Total Hrs'
        DataBinding.FieldName = 'Finish_Total_Hours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object tvBalanceCustomRatio: TcxGridDBColumn
        Caption = 'Custom Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'CustomRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceCustomRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceCustomRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceFinishing_Total_Baseline_Total: TcxGridDBColumn
        Caption = 'Finishing Total Hours'
        DataBinding.FieldName = 'Field_Finish_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceFinishingRatio: TcxGridDBColumn
        Caption = 'Finish Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'FinishingRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceFinishingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceFinishingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceFinal_Total_Hours: TcxGridDBColumn
        Caption = 'Final Assembly Total Hours'
        DataBinding.FieldName = 'Field_Final_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceFinalRatio: TcxGridDBColumn
        Caption = 'Final Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'FinalRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceFinalRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceFinalRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceField_Storage_BaselineTotal: TcxGridDBColumn
        Caption = 'Storage Total Hours'
        DataBinding.FieldName = 'Field_Storage_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceField_Molding_BaselineTotal: TcxGridDBColumn
        Caption = 'Molding Total Hours'
        DataBinding.FieldName = 'Field_Molding_BaselineTotal'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvBalanceWeekDays: TcxGridDBColumn
        Caption = 'Weekday'
        DataBinding.FieldName = 'WeekDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvBalanceOldJobEntryForm: TcxGridDBColumn
        Caption = 'Old Form'
        DataBinding.FieldName = 'OldJobEntryForm'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvBalanceStorageRatio: TcxGridDBColumn
        Caption = 'Storage Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'StorageRatio'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvBalanceMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = tvBalanceStorageRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = tvBalanceStorageRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object tvBalanceLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
    end
    object lvBalance: TcxGridLevel
      GridView = tvBalance
    end
  end
  object qryBalance: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'SELECT *'#13#10#9',CASE '#13#10#9#9'W' +
      'HEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeComple' +
      'teDate IS NULL THEN '#39'Changes Needed'#39#13#10#9#9'WHEN PD.LateChangeComple' +
      'teDate IS NOT NULL THEN '#39'Complete'#39#13#10#9#9'ELSE NULL'#13#10#9' END AS LateCh' +
      'angeStatus'#13#10'FROM vManufSchedulingView'#13#10#9'LEFt OUTER JOIN PCProduc' +
      'tionData PD ON PD.JobID = vManufSchedulingView.JobID'#13#10'WHERE CONV' +
      'ERT(VARCHAR(10),EarliestMfgStart,120) <= CONVERT(VARCHAR(10),@ST' +
      'ARTDATE,120)'#13#10#9'AND Mfg_Start > @STARTDATE'#13#10'ORDER BY Mfg_Start, O' +
      'rders'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 280
    Top = 152
  end
  object dsBalance: TDataSource
    DataSet = qryBalance
    Left = 312
    Top = 152
  end
  object popPeriods: TPopupMenu
    Left = 114
    Top = 390
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupThisColumnByYear1Click
    end
  end
  object updOrders: TADOCommand
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <>
    Left = 120
    Top = 280
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 124
    Top = 224
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdBalance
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
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Manufacturing Forecast')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45671.573351516210000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 116
    Top = 335
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 25559184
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
  object qryMfgRatios: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'Department'#13#10#9',UpperExtreme'#13#10#9',Upper'#13#10#9',Lower'#13#10#9',LowerE' +
      'xtreme'#13#10#9',IgnoreHoursBelow'#13#10'FROM MfgRatios'
    Parameters = <>
    Left = 280
    Top = 240
  end
  object mMfgRatios: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 272
    Top = 296
    object mMfgRatiosDepartment: TStringField
      FieldName = 'Department'
      Size = 50
    end
    object mMfgRatiosLower: TIntegerField
      FieldName = 'Lower'
    end
    object mMfgRatiosUpper: TIntegerField
      FieldName = 'Upper'
    end
    object mMfgRatiosLowerExtreme: TIntegerField
      FieldName = 'LowerExtreme'
    end
    object mMfgRatiosUpperExtreme: TIntegerField
      FieldName = 'UpperExtreme'
    end
    object mMfgRatiosIgnoreHoursBelow: TIntegerField
      FieldName = 'IgnoreHoursBelow'
    end
  end
  object qryBalanceDeliveryDate: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (CalDate DATETIME)'#13#10'INSERT INTO @TABLE'#13#10'SEL' +
      'ECT TOP 8 CalendarDays AS TheDate'#13#10'FROM Calendar'#13#10'WHERE OfficeWo' +
      'rkdays = '#39'Workday'#39' AND CalendarDays >= :Date'#13#10#13#10'SELECT TOP 1 * F' +
      'ROM @TABLE ORDER BY CalDate DESC'
    Parameters = <
      item
        Name = 'Date'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 416
    Top = 192
  end
  object dsBalanceDeliveryDate: TDataSource
    DataSet = qryBalanceDeliveryDate
    Left = 448
    Top = 192
  end
end
