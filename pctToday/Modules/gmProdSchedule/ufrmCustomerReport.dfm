inherited frmCustomerReport: TfrmCustomerReport
  Left = 2062
  Top = 0
  Caption = 'Customer Report'
  ClientHeight = 1021
  ClientWidth = 1515
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1533
  ExplicitHeight = 1062
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 1002
    Width = 1515
    ExplicitTop = 971
    ExplicitWidth = 1434
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1515
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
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
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1515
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
    ClientRectRight = 1515
    ClientRectTop = 24
  end
  object grdRetailPDSales: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1515
    Height = 939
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
    ExplicitHeight = 943
    object gvCustomerReport: TcxGridDBTableView
      OnDblClick = gvCustomerReportDblClick
      FilterBox.Visible = fvAlways
      OnEditing = gvCustomerReportEditing
      DataController.DataSource = dmProdSchedule.dsRetailSales
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCustomerReportpd_ApplianceUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCustomerReportpd_CabinetUpgradeAmount
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvCustomerReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = gvCustomerReportpd_CabinetUpgradeAmount_AVG
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvCustomerReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvCustomerReportpd_ApplianceUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvCustomerReportpd_CabinetUpgradeAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = gvCustomerReportpd_CabinetUpgradeAmount_AVG
        end
        item
        end>
      DataController.OnCompare = gvCustomerReportDataControllerCompare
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
      OnCustomDrawColumnHeader = gvCustomerReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvCustomerReportCustomDrawGroupCell
      object gvCustomerReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportpd_pctDES: TcxGridDBColumn
        Caption = 'PCT Designer'
        DataBinding.FieldName = 'pd_pctDES'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportpd_Release: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportpd_Plan: TcxGridDBColumn
        Caption = 'Plan'
        DataBinding.FieldName = 'pd_Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomerReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvCustomerReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvCustomerReportOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvCustomerReportpd_CabinetUpgradeAmount_AVG: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Amount   (Avg)'
        DataBinding.FieldName = 'pd_CabinetUpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_CabinetUpgradeAmount: TcxGridDBColumn
        Caption = 'Cabinet Upgrade Amount  (Sum)'
        DataBinding.FieldName = 'pd_CabinetUpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_ApplianceUpgradeAmount: TcxGridDBColumn
        Caption = 'Appliance Upgrade Amount'
        DataBinding.FieldName = 'pd_ApplianceUpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_CustomerMeeting: TcxGridDBColumn
        Caption = 'Customer Meeting'
        DataBinding.FieldName = 'pd_CustomerMeeting'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomerReportDaysBetween_Meet_Prop: TcxGridDBColumn
        AlternateCaption = 'Between Meeting / Proposal'
        Caption = 'Between Meeting / Proposal'
        DataBinding.FieldName = 'DaysBetween_Prop_Sent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCustomerReportpd_ProposalSent: TcxGridDBColumn
        Caption = 'Proposal Sent'
        DataBinding.FieldName = 'pd_ProposalSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomerReportpd_SelectionsAuth: TcxGridDBColumn
        Caption = 'Selections Signed'
        DataBinding.FieldName = 'pd_SelectionsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomerReportpd_CheckReceived: TcxGridDBColumn
        Caption = 'Check Received'
        DataBinding.FieldName = 'pd_CheckReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomerReportpd_DrawingsAuth: TcxGridDBColumn
        Caption = 'Drawings Signed'
        DataBinding.FieldName = 'pd_DrawingsAuth'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomerReportDaysBetween_Prop_Sent: TcxGridDBColumn
        AlternateCaption = 'Between Proposal / Docs to Builder'
        Caption = 'Between Proposal / Docs to Builder'
        DataBinding.FieldName = 'DaysBetween_Meet_Prop'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCustomerReportpd_CustomerApproval: TcxGridDBColumn
        Caption = 'Docs Sent to Builder'
        DataBinding.FieldName = 'pd_CustomerApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomerReportpd_SurverySent1: TcxGridDBColumn
        Caption = 'Survey Sent'
        DataBinding.FieldName = 'pd_SurverySent1'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_SurveySent2: TcxGridDBColumn
        Caption = 'Survey ReSent'
        DataBinding.FieldName = 'pd_SurveySent2'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_ThirdSurvey: TcxGridDBColumn
        Caption = 'Third Survey Sent'
        DataBinding.FieldName = 'pd_ThirdSurvey'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_BouncedSurvey: TcxGridDBColumn
        Caption = 'Bounced Email'
        DataBinding.FieldName = 'pd_BouncedSurvey'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_OptOutSurvey: TcxGridDBColumn
        Caption = 'Opted Out'
        DataBinding.FieldName = 'pd_OptOutSurvey'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_SurveyReceived: TcxGridDBColumn
        Caption = 'Survey Received'
        DataBinding.FieldName = 'pd_SurveyReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportpd_owneremail: TcxGridDBColumn
        Caption = 'Homeowner eMail'
        DataBinding.FieldName = 'pd_owneremail'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvCustomerReportGreenFolderLink: TcxGridDBColumn
        Caption = 'Survey'
        DataBinding.FieldName = 'pd_SurveyLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        OnGetDisplayText = gvCustomerReportGreenFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomerReportCons_Avg: TcxGridDBColumn
        Caption = 'Consultant Avg'
        DataBinding.FieldName = 'Cons_Avg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvCustomerReportCompany_Avg: TcxGridDBColumn
        Caption = 'Company Avg'
        DataBinding.FieldName = 'Company_Avg'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object grdRetailPDSalesLevel1: TcxGridLevel
      GridView = gvCustomerReport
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
    Left = 732
    Top = 198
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
      ReportDocument.CreationDate = 44403.614388182870000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 860
    Top = 196
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdRetailPDSales
    PopupMenus = <>
    Left = 1216
    Top = 194
  end
end
