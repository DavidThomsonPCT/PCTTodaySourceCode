inherited frmFaceFrameFormNew: TfrmFaceFrameFormNew
  Left = 2071
  Top = 135
  Caption = 'Face Frame Data Entry Grid'
  ClientHeight = 730
  ClientWidth = 1205
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1223
  ExplicitHeight = 771
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 711
    Width = 1205
    ExplicitTop = 711
    ExplicitWidth = 1205
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1205
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmManufQuantities.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'btnSeparator1'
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
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'btnSeparator2'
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
      Caption = 'btnSeparator3'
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
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton4: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'btnSeparator4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnLoadAll: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnLoadAll'
      ImageIndex = 2
      OnClick = btnLoadAllClick
    end
    object btnExport: TToolButton
      Left = 344
      Top = 0
      Hint = 'Export To Excel'
      Caption = 'Export'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportClick
    end
    object ToolButton5: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'btnSeparator5'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object GroupBox1: TGroupBox
      Left = 391
      Top = 0
      Width = 209
      Height = 38
      Color = clGradientInactiveCaption
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object btnAllTypes: TRadioButton
        Left = 6
        Top = 14
        Width = 63
        Height = 17
        Caption = 'All Types'
        TabOrder = 0
        OnClick = btnAllTypesClick
      end
      object btnFrameless: TRadioButton
        Left = 75
        Top = 14
        Width = 66
        Height = 17
        Caption = 'Frameless'
        TabOrder = 1
        OnClick = btnFramelessClick
      end
      object btnFramed: TRadioButton
        Left = 147
        Top = 14
        Width = 56
        Height = 17
        Caption = 'Framed'
        TabOrder = 2
        OnClick = btnFramedClick
      end
    end
    object lblDate: TcxLabel
      Left = 600
      Top = 0
      AutoSize = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 92
      AnchorX = 646
      AnchorY = 19
    end
    object btnFormClose: TToolButton
      Left = 692
      Top = 0
      Caption = 'btnFormClose'
      ImageIndex = 12
      OnClick = btnFormCloseClick
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1205
    Height = 672
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvFaceFrameFormNEW: TcxGridDBBandedTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = gvFaceFrameFormNEWEditing
      OnEditKeyDown = gvFaceFrameFormNEWEditKeyDown
      DataController.DataSource = dmManufQuantities.dsFaceFrameFormNew
      DataController.KeyFieldNames = 'ManufID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvFaceFrameFormNEWJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvFaceFrameFormNEWJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmManufQuantities.cxStyle1
      Styles.BandHeader = dmManufQuantities.cxStyle2
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
        end
        item
        end>
      object gvFaceFrameFormNEWManufID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ManufID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWTask_ID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Task_ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFormNEWConstruction_TypeStylesGetContentStyle
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWMfg_Stage: TcxGridDBBandedColumn
        Caption = 'Mfg Stage'
        DataBinding.FieldName = 'Mfg_Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFaceFrameFormNEWOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWFF_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Face Frame Dept % Complete'
        DataBinding.FieldName = 'FF_Total_PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFormNEWFF_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 57
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWDepartment: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWTask_Group: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Task_Group'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWFF_Task_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'FF_Task_Hours_Total'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWTotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFormNEWTotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFormNEWTotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWCompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFaceFrameFormNEWCompletedQtyPropertiesValidate
        Visible = False
        OnGetDisplayText = gvFaceFrameFormNEWTotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFormNEWCompletedQtyStylesGetContentStyle
        Styles.Header = dmManufQuantities.cxStyle3
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWRemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFormNEWTotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWPercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFaceFrameFormNEWPercentCompletePropertiesValidate
        OnGetDisplayText = gvFaceFrameFormNEWFF_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFormNEWCompletedQtyStylesGetContentStyle
        Styles.Header = dmManufQuantities.cxStyle3
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWWeekDays: TcxGridDBBandedColumn
        Caption = 'Week Day'
        DataBinding.FieldName = 'WeekDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFormNEWPlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWFF_Comments: TcxGridDBBandedColumn
        Caption = 'Face Frame Comments'
        DataBinding.FieldName = 'FF_Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWOldValue: TcxGridDBBandedColumn
        DataBinding.FieldName = 'OldValue'
        DataBinding.IsNullValueType = True
        Visible = False
        OnGetDisplayText = gvFaceFrameFormNEWFF_Total_PercentCompleteGetDisplayText
        Position.BandIndex = 0
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object gvFaceFrameFormNEWMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvFaceFrameFormNEW
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 226
    Top = 38
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 258
    Top = 38
  end
  inherited tmrCheckUpdate: TTimer
    Left = 194
    Top = 38
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 911
    Top = 12
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 400
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45404.302357974540000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 1029
    Top = 12
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 1600
    Top = 273
  end
end
