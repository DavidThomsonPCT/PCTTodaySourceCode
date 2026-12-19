inherited frmRetailPDSales: TfrmRetailPDSales
  Left = 2029
  Top = 0
  Caption = 'Production Retail Sales Report'
  ClientHeight = 930
  ClientWidth = 1509
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1527
  ExplicitHeight = 971
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 911
    Width = 1509
    ExplicitTop = 911
    ExplicitWidth = 1509
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1509
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnRefresh: TToolButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
    end
    object btnResetFilters: TToolButton
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default Settings'
      Caption = 'btnResetFilters'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnResetFiltersClick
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
      ImageIndex = 5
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
      GridLink = grdRetailPDSales
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdRetailPDSales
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
      Caption = 'btnExport'
      ImageIndex = 16
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object ToolButton3: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 0
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 0
      Height = 38
      Width = 117
      AnchorX = 450
      AnchorY = 19
    end
    object ToolButton8: TToolButton
      Left = 508
      Top = 0
      Width = 8
      Caption = 'ToolButton8'
      ImageIndex = 17
      Style = tbsSeparator
    end
    object btnSurvey: TToolButton
      Left = 516
      Top = 0
      Caption = 'btnSurvey'
      ImageIndex = 24
      Visible = False
      OnClick = btnSurveyClick
    end
    object ToolButton6: TToolButton
      Left = 555
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 25
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1509
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1509
    ClientRectTop = 24
  end
  object grdRetailPDSales: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1509
    Height = 848
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = ''
    object gvRetailPDSales: TcxGridDBTableView
      OnDblClick = gvRetailPDSalesDblClick
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = gvRetailPDSalesEditing
      DataController.DataSource = dmProdSchedule.dsRetailSales
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvRetailPDSalespd_ApplianceUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvRetailPDSalespd_CabinetUpgradeAmount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvRetailPDSalesJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = gvRetailPDSalespd_CabinetUpgradeAmount_AVG
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvRetailPDSalesFinalizedSalesAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvRetailPDSalesJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvRetailPDSalespd_ApplianceUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvRetailPDSalespd_CabinetUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = gvRetailPDSalespd_CabinetUpgradeAmount_AVG
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvRetailPDSalesFinalizedSalesAmount
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = gvRetailPDSalesDataControllerCompare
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
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = gvRetailPDSalesCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvRetailPDSalesCustomDrawGroupCell
      object gvRetailPDSalesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalespd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalespd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalespd_Plan: TcxGridDBColumn
        Caption = 'Plan'
        DataBinding.FieldName = 'pd_Plan'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalesLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvRetailPDSalesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvRetailPDSalesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvRetailPDSalesOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvRetailPDSalespd_JobContact: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'pd_JobContact'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvRetailPDSalespd_CabinetUpgradeAmount_AVG: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Amount   (Avg)'
        DataBinding.FieldName = 'pd_CabinetUpgradeAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_CabinetUpgradeAmount: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Amount  (Sum)'
        DataBinding.FieldName = 'pd_CabinetUpgradeAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_ApplianceUpgradeAmount: TcxGridDBColumn
        Caption = 'Appliance Upgrade Amount'
        DataBinding.FieldName = 'pd_ApplianceUpgradeAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvRetailPDSalesGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete Date'
        DataBinding.FieldName = 'Green_Folder_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalesFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalesShipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'Shipped'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvRetailPDSalesFinalizedSalesAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvRetailPDSalesFactor: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'Factor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvRetailPDSalesCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_CheckReceived: TcxGridDBColumn
        Caption = 'Check Received'
        DataBinding.FieldName = 'pd_CheckReceived'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvRetailPDSalesDaysBetween_Sel_Draw: TcxGridDBColumn
        Caption = 'Between Selections / Drawings'
        DataBinding.FieldName = 'DaysBetween_Sel_Draw'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvRetailPDSalespd_DrawingsAuth: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'pd_DrawingsAuth'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvRetailPDSalesDaysBetween_Prop_Sent: TcxGridDBColumn
        Caption = 'Between Meeting / Selections Signed'
        DataBinding.FieldName = 'DaysBetween_Meet_Prop'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvRetailPDSalespd_CustomerApproval: TcxGridDBColumn
        Caption = 'Docs Sent to Builder'
        DataBinding.FieldName = 'pd_CustomerApproval'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvRetailPDSalespd_SurverySent1: TcxGridDBColumn
        Caption = 'Survey Sent'
        DataBinding.FieldName = 'pd_SurverySent1'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_SurveySent2: TcxGridDBColumn
        Caption = 'Survey ReSent'
        DataBinding.FieldName = 'pd_SurveySent2'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_ThirdSurvey: TcxGridDBColumn
        Caption = 'Third Survey Sent'
        DataBinding.FieldName = 'pd_ThirdSurvey'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_BouncedSurvey: TcxGridDBColumn
        Caption = 'Bounced Email'
        DataBinding.FieldName = 'pd_BouncedSurvey'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_OptOutSurvey: TcxGridDBColumn
        Caption = 'Opted Out'
        DataBinding.FieldName = 'pd_OptOutSurvey'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_SurveyReceived: TcxGridDBColumn
        Caption = 'Survey Received'
        DataBinding.FieldName = 'pd_SurveyReceived'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalespd_owneremail: TcxGridDBColumn
        Caption = 'Homeowner eMail'
        DataBinding.FieldName = 'pd_owneremail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvRetailPDSalesGreenFolderLink: TcxGridDBColumn
        Caption = 'Survey'
        DataBinding.FieldName = 'pd_SurveyLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = gvRetailPDSalesGreenFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvRetailPDSalesCons_Avg: TcxGridDBColumn
        Caption = 'Consultant Avg'
        DataBinding.FieldName = 'Cons_Avg'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvRetailPDSalesCompany_Avg: TcxGridDBColumn
        Caption = 'Company Avg'
        DataBinding.FieldName = 'Company_Avg'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object grdRetailPDSalesLevel1: TcxGridLevel
      GridView = gvRetailPDSales
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 890
    Top = 16
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 922
    Top = 16
  end
  inherited tmrCheckUpdate: TTimer
    Left = 858
    Top = 16
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 84
    Top = 182
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdRetailPDSales
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45559.539719548610000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 122
    Top = 182
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdRetailPDSales
    PopupMenus = <>
    Left = 160
    Top = 182
  end
  object UpdateOwnerEmail: TADOCommand
    CommandText = 
      'UPDATE PCJobData SET pd_owneremail = LC.Email'#13#10'FROM PCJobData JD' +
      #13#10#9'INNER JOIN Prod_Schedule_View PSV ON PSV.ID = JD.ID'#13#10#9'INNER J' +
      'OIN (SELECT Job_Number, EMail FROM Leads_Contacts WHERE Title li' +
      'ke '#39'Homeowner'#39') LC ON LC.Job_Number = PSV.ID'#13#10'WHERE PSV.pd_Selec' +
      'tionsAuth IS NOT NULL '#13#10#9'AND PSV.pd_OwnerEmail IS NULL'#13#10#9'AND LC.' +
      'Email IS NOT NULL'#13#10#9'AND LEN(LC.Email) > 0'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <>
    Left = 80
    Top = 224
  end
end
