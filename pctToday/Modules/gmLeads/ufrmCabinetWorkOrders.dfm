object frmCabinetWorkOrders: TfrmCabinetWorkOrders
  Left = 0
  Top = 0
  Caption = 'Cabinets Work Order Summary'
  ClientHeight = 658
  ClientWidth = 1461
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1461
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1067
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refreash Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Page Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object Separator2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'Separator2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 38
        Style = tbsSeparator
      end
    end
  end
  object grdWorkOrders: TcxGrid
    Left = 0
    Top = 41
    Width = 1461
    Height = 617
    Align = alClient
    TabOrder = 1
    ExplicitTop = 46
    ExplicitWidth = 1067
    object tvWorkOrders: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvWorkOrdersEditing
      DataController.DataSource = dsWorkOrders
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWorkOrderswonum
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductLines.styOdd
      OnCustomDrawColumnHeader = tvWorkOrdersCustomDrawColumnHeader
      object tvWorkOrdersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWorkOrdersStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 127
      end
      object tvWorkOrderswoJobID: TcxGridDBColumn
        DataBinding.FieldName = 'woJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWorkOrderswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWorkOrderswoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkOrdersWorkOrderCategory: TcxGridDBColumn
        Caption = 'Work Order Category'
        DataBinding.FieldName = 'WorkOrderCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWorkOrdersBillable: TcxGridDBColumn
        DataBinding.FieldName = 'Billable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWorkOrdersInitialRequestDate: TcxGridDBColumn
        Caption = 'Initial Request Date'
        DataBinding.FieldName = 'InitialRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkOrdersRequestLogistics: TcxGridDBColumn
        Caption = 'Request Logistics'
        DataBinding.FieldName = 'RequestLogistics'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWorkOrdersRequestPaperWorkComplete: TcxGridDBColumn
        Caption = 'Request Paper Work Complete'
        DataBinding.FieldName = 'RequestPaperWorkComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkOrdersTargetShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'TargetShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkOrdersShopCompleteDate: TcxGridDBColumn
        Caption = 'Shop Complete Date'
        DataBinding.FieldName = 'ShopCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkOrdersComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvWorkOrdersCSTechnician: TcxGridDBColumn
        Caption = 'CS Technician'
        DataBinding.FieldName = 'CSTechnician'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvWorkOrdersAppointmentDate: TcxGridDBColumn
        Caption = 'Appt. Date'
        DataBinding.FieldName = 'AppointmentDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkOrdersAppointmentTime: TcxGridDBColumn
        Caption = 'Appt. Time'
        DataBinding.FieldName = 'AppointmentTime'
        PropertiesClassName = 'TcxTimeEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvWorkOrdersWOCompleteDate: TcxGridDBColumn
        Caption = 'WO Complete Date'
        DataBinding.FieldName = 'WOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvWorkOrders: TcxGridLevel
      GridView = tvWorkOrders
    end
  end
  object qryWorkOrders: TADODataSet
    Active = True
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'WO.ID'#13#10#9',WO.Stage'#13#10#9',WO.woJobID'#13#10#9',WO.wonum'#13#10#9',WO.wocl' +
      'ass'#13#10#9',CAT.Description AS WorkOrderCategory'#13#10#9',WO.Cust_Request_B' +
      'illable AS Billable'#13#10#9',WO.Problem_Arrises AS InitialRequestDate'#13 +
      #10#9',WO.Cust_Request_Logistics AS RequestLogistics'#13#10#9',WO.Stage_1_C' +
      'omplete_DT As RequestPaperWorkComplete'#13#10#9',WO.woTargetedShopCompl' +
      'ete AS TargetShopComplete'#13#10#9',WO.Stage_2_Complete_DT As ShopCompl' +
      'eteDate'#13#10#9',WO.wocomments AS Comments'#13#10#9',WO.woby As CSTechnician'#13 +
      #10#9',WO.woapptdate AS AppointmentDate'#13#10#9',WO.woApptTime AS Appointm' +
      'entTime'#13#10#9',WO.woappt_completedate AS WOCompleteDate'#13#10'FROM WorkOr' +
      'der WO'#13#10#9'LEFT OUTER JOIN WorkOrderClasses CLS ON CLS.Description' +
      ' = WO.woclass'#13#10#9'LEFT OUTER JOIN WorkOrderCategories CAT ON CAT.I' +
      'D = CLS.WorkOrderCategoryID'#13#10'WHERE WO.woJobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 4111660000c
      end>
    Left = 152
    Top = 176
  end
  object dsWorkOrders: TDataSource
    DataSet = qryWorkOrders
    Left = 160
    Top = 232
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 224
    Top = 95
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 300
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 400
      PrinterPage.Margins.Top = 300
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45666.598107997680000000
      OptionsSize.AutoWidth = True
      OptionsView.FilterBar = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
