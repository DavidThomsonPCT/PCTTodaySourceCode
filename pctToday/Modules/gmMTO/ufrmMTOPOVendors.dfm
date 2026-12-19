object frmMTOPOVendors: TfrmMTOPOVendors
  Left = 2156
  Top = 40
  Caption = 'PO Vendors'
  ClientHeight = 795
  ClientWidth = 853
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 853
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmMTO.imgList
    ParentColor = False
    TabOrder = 0
    ExplicitWidth = 1373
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
      GridLink = grdPOVendors
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdPOVendors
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
      GridLink = grdPOVendors
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdPOVendors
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
      ImageIndex = 20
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
    object ToolButton7: TToolButton
      Left = 508
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 17
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl
    Left = 0
    Top = 39
    Width = 853
    Height = 24
    Align = alTop
    TabOrder = 1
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
    ExplicitWidth = 1373
    ClientRectBottom = 24
    ClientRectRight = 853
    ClientRectTop = 24
  end
  object grdPOVendors: TcxGrid
    Left = 0
    Top = 63
    Width = 853
    Height = 732
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    ExplicitLeft = 8
    ExplicitTop = 55
    ExplicitWidth = 1373
    ExplicitHeight = 834
    object tvPOVendors: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.Images = dmMTO.imgList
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
      DataController.DataSource = dsPOVendors
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvPOVendorsPO_Num
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPOVendorsPO_Num
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = gvMTOPartsDataControllerCompare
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
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      OnCustomDrawColumnHeader = tvPOVendorsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPOVendorsCustomDrawGroupCell
      object tvPOVendorsPO_Num: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PO_Num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPOVendorsIssuedVendor: TcxGridDBColumn
        Caption = 'Issued Vendor'
        DataBinding.FieldName = 'IssuedVendor'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
      end
      object tvPOVendorsSageVendor: TcxGridDBColumn
        Caption = 'Sage Vendor'
        DataBinding.FieldName = 'SageVendor'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 204
      end
      object tvPOVendorsMTOVendor: TcxGridDBColumn
        Caption = 'MTO Vendor'
        DataBinding.FieldName = 'MTOVendor'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 222
      end
      object tvPOVendorsPOIssusedDate: TcxGridDBColumn
        Caption = 'PO Issused Date'
        DataBinding.FieldName = 'POIssusedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPOVendorsSageOrderDate: TcxGridDBColumn
        Caption = 'Sage Order Date'
        DataBinding.FieldName = 'SageOrderDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPOVendorsMTOOrderDate: TcxGridDBColumn
        Caption = 'MTO Order Date'
        DataBinding.FieldName = 'MTOOrderDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPOVendorsHasSagePO: TcxGridDBColumn
        Caption = 'Has Sage PO'
        DataBinding.FieldName = 'HasSagePO'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvPOVendorsHasMTOPO: TcxGridDBColumn
        Caption = 'Has MTO PO'
        DataBinding.FieldName = 'HasMTOPO'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvPOVendors: TcxGridLevel
      GridView = tvPOVendors
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 588
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPOVendors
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
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45558.296371446760000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 620
    Top = 2
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = grdPOVendors
    PopupMenus = <>
    Left = 551
    Top = 2
  end
  object dsPOVendors: TDataSource
    DataSet = qryPOVendors
    Left = 80
    Top = 264
  end
  object qryPOVendors: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT  DISTINCT'
      #9'MPO.PO_Num '
      
        #9',CASE WHEN SPO.PurchaseOrderNo IS NULL THEN 0 ELSE 1 END AS Has' +
        'SagePO '
      #9',CASE WHEN MMO.PONum IS NULL THEN 0 ELSE 1 END AS HasMTOPO '
      #9',MPO.Vendor AS IssuedVendor'
      #9',SV.VendorName AS SageVendor '
      #9',MMO.Dist AS MTOVendor '
      
        #9',CAST(CONVERT(VARCHAR(10),Date_Issued,120) AS DATETIME) AS POIs' +
        'susedDate '
      
        #9',CAST(CONVERT(VARCHAR(10),SPO.PurchaseOrderDate,120) AS DATETIM' +
        'E)  AS SageOrderDate '
      
        #9',CAST(CONVERT(VARCHAR(10),MMO.Order_Date,120) AS DATETIME)  AS ' +
        'MTOOrderDate '
      'FROM _MTO_PurchaseOrders MPO '
      
        #9'LEFT OUTER JOIN _MTO_Sage_POHeader SPO ON PurchaseOrderNo = FOR' +
        'MAT(PO_Num,'#39'0000000'#39') '
      
        #9'LEFT OUTER JOIN MTO_Orders MMO ON PONum = PO_Num AND ISNUMERIC(' +
        'MMO.PONum) = 1 AND CHARINDEX('#39','#39',MMO.PONum) = 0'
      
        #9'LEFT OUTER JOIN _MTO_Sage_Vendor SV ON SV.VendorNo = SPO.Vendor' +
        'No '
      
        'WHERE CONVERT(VARCHAR(10),Date_Issued,120) BETWEEN CONVERT(VARCH' +
        'AR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)')
    Left = 80
    Top = 208
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
