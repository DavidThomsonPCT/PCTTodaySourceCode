inherited frmCustomFinishesMain: TfrmCustomFinishesMain
  Left = 2055
  Top = 108
  Caption = 'Custom Finishes / Material Manangement'
  ClientHeight = 746
  ClientWidth = 1541
  Menu = MainMenu1
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 727
    Width = 1541
    ExplicitTop = 657
    ExplicitWidth = 1075
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 686
    Width = 1541
    Height = 41
    Align = alBottom
    TabOrder = 1
    Visible = False
    ExplicitTop = 616
    ExplicitWidth = 1075
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.cxImageList1
      ParentColor = False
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
        Caption = 'Refresh'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFinishes
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFinishes
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrintGrid: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrintGrid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 141
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFinishes
      end
      object btnExpandAll: TPCTExpandAll
        Left = 180
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFinishes
      end
      object ToolButton4: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 227
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 5
        OnClick = btnAddNewClick
      end
      object ToolButton5: TToolButton
        Left = 266
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 18
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 274
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'Export to Excel'
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 0
    Width = 1541
    Height = 41
    Align = alTop
    ParentColor = True
    TabOrder = 2
    ExplicitWidth = 1075
    object btnReset: TSpeedButton
      Left = 87
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      Caption = 'Reset'
      ImageIndex = 1
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnResetClick
      ExplicitHeight = 40
    end
    object btnRefresh: TSpeedButton
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      Caption = 'Refresh'
      ImageIndex = 0
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnRefreshClick
      ExplicitHeight = 40
    end
    object btnExpand: TSpeedButton
      Left = 191
      Top = 1
      Width = 86
      Height = 39
      Caption = 'Expand'
      ImageIndex = 3
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnExpandClick
    end
    object btnContract: TSpeedButton
      Left = 283
      Top = 1
      Width = 86
      Height = 39
      Caption = 'Contract'
      ImageIndex = 2
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnContractClick
    end
    object btnPrint: TSpeedButton
      Left = 375
      Top = 1
      Width = 86
      Height = 39
      Caption = 'Print'
      ImageIndex = 4
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnPrintClick
    end
    object btnExcel: TSpeedButton
      Left = 520
      Top = 1
      Width = 86
      Height = 39
      Caption = 'Excel'
      ImageIndex = 7
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnExcelClick
    end
    object btnNew: TSpeedButton
      Left = 632
      Top = 1
      Width = 86
      Height = 39
      Caption = 'New'
      ImageIndex = 5
      Images = dmCustomFinishes.cxImageList1
      Transparent = False
      OnClick = btnNewClick
    end
  end
  object grdFinishes: TcxGrid [3]
    Left = 0
    Top = 41
    Width = 1541
    Height = 645
    Align = alClient
    TabOrder = 3
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdFinishesActiveTabChanged
    ExplicitWidth = 1075
    ExplicitHeight = 575
    object tvRequests: TcxGridDBTableView
      OnDblClick = tvRequestsDblClick
      OnEditing = tvRequestsEditing
      DataController.DataSource = dsRequests
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'CA_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvRequestsCustomFinishNumber
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRequestsCustomFinishNumber
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCustomFinishes.styOddRow
      OnCustomDrawColumnHeader = tvRequestsCustomDrawColumnHeader
      object tvRequestsCAID: TcxGridDBColumn
        Caption = 'CAID'
        DataBinding.FieldName = 'CA_ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsCCID: TcxGridDBColumn
        Caption = 'CCID'
        DataBinding.FieldName = 'CC_ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsCustomFinishNumber: TcxGridDBColumn
        Caption = 'Custom Finish Number'
        DataBinding.FieldName = 'CustomFinishNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestsDoorSampleNumber: TcxGridDBColumn
        Caption = 'Door Sample #'
        DataBinding.FieldName = 'DoorSampleNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvRequestsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvRequestsSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsFinishMaterialType: TcxGridDBColumn
        Caption = 'Finish Material Type'
        DataBinding.FieldName = 'FinishMaterialType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 149
      end
      object tvRequestsColorDescription: TcxGridDBColumn
        Caption = 'Color Description'
        DataBinding.FieldName = 'ColorDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 363
      end
      object tvRequestsWoodType: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'WoodType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 151
      end
      object tvRequestsDoorStyle: TcxGridDBColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 163
      end
      object tvRequestsSubmitted_By: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'Submitted_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvRequestsSubmitted_Date: TcxGridDBColumn
        Caption = 'Submitted Date'
        DataBinding.FieldName = 'Submitted_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvRequestsCustomer_Expected_Delivery: TcxGridDBColumn
        Caption = 'Target Delivery Date'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object tvRequestsSampleType: TcxGridDBColumn
        Caption = 'Sample Type'
        DataBinding.FieldName = 'SampleType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestsSampleJobID: TcxGridDBColumn
        Caption = 'Sample Job ID'
        DataBinding.FieldName = 'SampleJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsDueDate: TcxGridDBColumn
        Caption = 'Due Date'
        DataBinding.FieldName = 'DueDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object tvFormulas: TcxGridDBTableView
      OnDblClick = tvFormulasDblClick
      OnEditing = tvFormulasEditing
      DataController.DataSource = dsFormulas
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'CA_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFormulasCustomFinishNumber
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFormulasCustomFinishNumber
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCustomFinishes.styOddRow
      OnCustomDrawColumnHeader = tvRequestsCustomDrawColumnHeader
      object tvFormulasCAID: TcxGridDBColumn
        DataBinding.FieldName = 'CA_ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFormulasCCID: TcxGridDBColumn
        DataBinding.FieldName = 'CC_ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFormulasJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFormulasStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFormulasCustomFinishNumber: TcxGridDBColumn
        Caption = 'Custom Finish Number'
        DataBinding.FieldName = 'CustomFinishNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFormulasDoorSampleNumber: TcxGridDBColumn
        Caption = 'Door Sample #'
        DataBinding.FieldName = 'DoorSampleNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFormulasJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFormulasPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFormulasSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFormulasFinishMaterialType: TcxGridDBColumn
        Caption = 'Finish Material Type'
        DataBinding.FieldName = 'FinishMaterialType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvFormulasColorDescription: TcxGridDBColumn
        Caption = 'Color Description'
        DataBinding.FieldName = 'ColorDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 301
      end
      object tvFormulasWoodType: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'WoodType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFormulasDoorStyle: TcxGridDBColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFormulasSubmitted_By: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'Submitted_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFormulasSubmitted_Date: TcxGridDBColumn
        Caption = 'Submitted Date'
        DataBinding.FieldName = 'Submitted_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFormulasCustomer_Expected_Delivery: TcxGridDBColumn
        Caption = 'Target Delivery Date'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFormulasFormula_Link: TcxGridDBColumn
        Caption = 'Link to Formula'
        DataBinding.FieldName = 'Formula_Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFormulasFormulated_Date: TcxGridDBColumn
        Caption = 'Formula Link Date'
        DataBinding.FieldName = 'Formulated_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFormulasFormulaExpireDate: TcxGridDBColumn
        Caption = 'Formula Expire Date'
        DataBinding.FieldName = 'FormulaExpireDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFormulasSampleType: TcxGridDBColumn
        DataBinding.FieldName = 'SampleType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object tvDoors: TcxGridDBTableView
      OnDblClick = tvDoorsDblClick
      OnEditing = tvRequestsEditing
      DataController.DataSource = dsSampleDoors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDoorsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvDoorsMfgQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDoorsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvDoorsMfgQty
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCustomFinishes.styOddRow
      OnCustomDrawColumnHeader = tvRequestsCustomDrawColumnHeader
      object tvDoorsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDoorsJobNum: TcxGridDBColumn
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
      object tvDoorsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 45
      end
      object tvDoorsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 185
      end
      object tvDoorsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 291
      end
      object tvDoorsFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 102
      end
      object tvDoorsWood_Type: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 86
      end
      object tvDoorsTargetDeliveryDate: TcxGridDBColumn
        Caption = 'Target Delivery Date'
        DataBinding.FieldName = 'TargetDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsMfgQty: TcxGridDBColumn
        Caption = 'Mfg Qty'
        DataBinding.FieldName = 'MfgQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvDoorsSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg Date'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsSampleDoorStage: TcxGridDBColumn
        Caption = 'Sample Door Stage'
        DataBinding.FieldName = 'SampleDoorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 95
      end
      object tvDoorsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsLoggedIn: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'loggedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDoorsLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvRequests: TcxGridLevel
      Caption = 'CC Requests'
      GridView = tvRequests
    end
    object lvFormulas: TcxGridLevel
      Caption = 'Formulas to Process'
      GridView = tvFormulas
    end
    object lvDoors: TcxGridLevel
      Caption = 'Sample Doors'
      GridView = tvDoors
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1079
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1115
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1042
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 932
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1005
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdFinishes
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
        'Custom Finishes / Material Management')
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
  object SaveDialog1: TSaveDialog
    Filter = 'Excel|*.xls'
    Left = 1226
    Top = 6
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 1152
    Top = 6
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 1189
    Top = 6
  end
  object MainMenu1: TMainMenu
    Left = 968
    Top = 6
    object Modules1: TMenuItem
      Caption = 'Modules'
      object WoodTypes2: TMenuItem
        Caption = 'Cut Types'
        OnClick = WoodTypes2Click
      end
      object DoorConstructions1: TMenuItem
        Caption = 'Door Constructions'
        OnClick = DoorConstructions1Click
      end
      object DoorOutsideEdges1: TMenuItem
        Caption = 'Door Outside Edges'
        OnClick = DoorOutsideEdges1Click
      end
      object DoorInsideEdges1: TMenuItem
        Caption = 'Door Inside Edges'
        OnClick = DoorInsideEdges1Click
      end
      object DoorAppliedMoldings1: TMenuItem
        Caption = 'Door Applied Moldings'
        OnClick = DoorAppliedMoldings1Click
      end
      object DoorPanelDetails1: TMenuItem
        Caption = 'Door Panel Details'
        OnClick = DoorPanelDetails1Click
      end
      object DoorProfiles1: TMenuItem
        Caption = 'Door Profiles'
        OnClick = DoorProfiles1Click
      end
    end
  end
  object qryRequests: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FJV.CA_ID'
      #9',FJV.CC_ID'
      #9',FJV.JobID'
      #9',CASE'
      
        #9#9'WHEN FJV.Cancelled_Finish IS NOT NULL OR FJV.Cancelled_Approva' +
        'l IS NOT NULL THEN '#39'6 Cancelled'#39
      #9#9'WHEN FJV.Cust_Sample_Approved IS NOT NULL THEN '#39'5 Complete'#39
      
        #9#9'WHEN FJV.Cust_Sample_Sent IS NOT NULL THEN '#39'4 Customer Approva' +
        'l'#39
      
        #9#9'WHEN CAST(SD.Committed_Delivery_Date AS DATE) < CAST(GETDATE()' +
        ' AS DATE) OR CAST(FJV.PaintCommittedDeliveryDate AS DATE) < CAST' +
        '(GETDATE() AS DATE) THEN '#39'3 Samples Complete'#39
      
        #9#9'WHEN FJV.finishcategory = '#39'Paint'#39' AND FJV.PaintCommittedDelive' +
        'ryDate IS NOT NULL THEN '#39'2 Sample Ordered'#39
      #9#9'WHEN FJV.DoorQty IS NOT NULL THEN '#39'2 Sample Ordered'#39
      #9' ELSE '#39'1 Request'#39' '
      #9' END AS Stage'
      #9',FJV.PCT_CC_Num AS CustomFinishNumber'
      
        #9',CASE WHEN LEN(SD.Part) = 0 THEN CAST(SD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(SD.JobNum AS VARCHAR(10))+'#39'-'#39'+SD.Part END AS DoorSamp' +
        'leNumber'
      #9',FJV.JobNum'
      #9',FJV.Part'
      #9',FJV.Sales_Initial'
      #9',FJV.finishcategory AS FinishMaterialType'
      #9',FJV.Color_Description AS ColorDescription'
      #9',WT.Description AS WoodType'
      #9',OP.Terminology AS DoorStyle'
      #9',FJV.Submitted_By'
      #9',FJV.Submitted_Date'
      #9',FJV.Customer_Expected_Delivery'
      #9',FJV.Committed_Delivery_Date'
      #9',FJV.SampleType'
      ' '#9',FJV.SampleJobID'
      '  '#9',FJV.DueDate'
      'FROM CC_Finishes_Job_View FJV'
      
        #9'LEFT OUTER JOIN _MfgWoodType WT ON WT.WoodTypeID = FJV.WoodType' +
        'ID'
      
        #9'LEFT OUTER JOIN OptionsPricing OP ON OP.OPID = FJV.DoorStyleOPI' +
        'D'
      #9'LEFT OUTER JOIN PCJobData SD ON SD.ID = FJV.SampleJobID')
    Left = 112
    Top = 184
  end
  object dsRequests: TDataSource
    DataSet = qryRequests
    Left = 112
    Top = 232
  end
  object qryFormulas: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FJV.CA_ID'
      #9',FJV.CC_ID'
      #9',FJV.JobID'
      #9',CASE'
      #9#9'WHEN FJV.Cancelled_Finish IS NOT NULL THEN '#39'Cancelled'#39
      #9#9'WHEN FJV.Formula_Link IS NOT NULL THEN '#39'Complete'#39
      #9#9'WHEN FJV.Formula_Link IS NULL THEN '#39'Requested'#39
      #9'END AS Stage'
      #9',FJV.PCT_CC_Num AS CustomFinishNumber'
      #9',FJV.Sample_JobNum AS DoorSampleNumber'
      #9',FJV.JobNum'
      #9',FJV.Part'
      #9',FJV.Sales_Initial'
      #9',FJV.finishcategory AS FinishMaterialType'
      #9',FJV.Color_Description AS ColorDescription'
      #9',WT.Description AS WoodType'
      #9',OP.Terminology AS DoorStyle'
      #9',FJV.Submitted_By'
      #9',FJV.Submitted_Date'
      #9',FJV.Customer_Expected_Delivery'
      #9',FJV.Formula_Link'
      #9',FJV.Formulated_Date'
      #9',DATEADD(yy,1,FJV.Formulated_Date) AS FormulaExpireDate'
      #9',FJV.SampleType'
      'FROM CC_Finishes_Job_View FJV'
      
        #9'LEFT OUTER JOIN _MfgWoodType WT ON WT.WoodTypeID = FJV.WoodType' +
        'ID'
      
        #9'LEFT OUTER JOIN OptionsPricing OP ON OP.OPID = FJV.DoorStyleOPI' +
        'D')
    Left = 188
    Top = 184
  end
  object dsFormulas: TDataSource
    DataSet = qryFormulas
    Left = 188
    Top = 232
  end
  object qrySampleDoors: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.CalcPart AS Part'
      #9',JD.Job_Name'
      #9',CTL.loggedin'
      #9',CTL.LoggedInBy'
      #9',JD.Customer_Expected_Delivery AS TargetDeliveryDate'
      #9',JD.Finalized_Sales'
      #9',(SELECT SUM(PQ.TotalPartQty)'
      #9' FROM _MfgPartsQty AS PQ'
      
        #9#9'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID = CP.Part' +
        'ID'
      #9' WHERE (CP.PartTypeID = 7) AND (PQ.JobID = JD.ID)) AS MfgQty '
      #9',JD.Site_Ready_Date'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Shipped'
      #9',JD.Closed_by_Mfg'
      #9',CASE'#9
      #9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'3 - Complete'#39
      #9#9'WHEN JD.Mfg_Start IS NOT NULL THEN '#39'2 - Manufacturing'#39
      #9#9'WHEN CTL.loggedin IS NOT NULL THEN '#39'1 - Request'#39
      #9'ELSE '#39'No Stage'#39
      #9'END AS SampleDoorStage'
      #9',JD.Finish_Type'
      #9',JD.Wood_Type_Final'
      #9',JD.Comments'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.JobNum = 999')
    Left = 264
    Top = 184
  end
  object dsSampleDoors: TDataSource
    DataSet = qrySampleDoors
    Left = 264
    Top = 232
  end
end
