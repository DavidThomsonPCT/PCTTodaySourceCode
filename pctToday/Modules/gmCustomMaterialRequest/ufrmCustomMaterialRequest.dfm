inherited frmCustomMaterialRequest: TfrmCustomMaterialRequest
  Left = 2104
  Top = 53
  Caption = 'Custom Material Requests'
  ClientHeight = 580
  ClientWidth = 1678
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1696
  ExplicitHeight = 621
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 561
    Width = 1678
    ExplicitTop = 561
    ExplicitWidth = 1678
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1678
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 296
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCustomMaterialRequest.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequest
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequest
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequest
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequest
      end
    end
  end
  object grdRequest: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1678
    Height = 520
    Align = alClient
    TabOrder = 2
    object tvRequest: TcxGridDBTableView
      OnDblClick = tvRequestDblClick
      OnEditing = tvRequestEditing
      DataController.DataSource = dsRequest
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'RequestTypeID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCustomMaterialRequest.styOddRow
      OnCustomDrawColumnHeader = tvRequestCustomDrawColumnHeader
      object tvRequestRequestID: TcxGridDBColumn
        Caption = 'Request#'
        DataBinding.FieldName = 'RequestID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvRequestContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestStreet_Num: TcxGridDBColumn
        Caption = 'Street#'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestRequestTypeID: TcxGridDBColumn
        DataBinding.FieldName = 'RequestTypeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestRequestType: TcxGridDBColumn
        Caption = 'Request Type'
        DataBinding.FieldName = 'RequestType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestProductLineID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestMaterialType: TcxGridDBColumn
        Caption = 'Material Type'
        DataBinding.FieldName = 'MaterialType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestMaterialDescription: TcxGridDBColumn
        Caption = 'Material Description'
        DataBinding.FieldName = 'MaterialDescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 325
      end
      object tvRequestSquareFoot: TcxGridDBColumn
        Caption = 'Sqft.'
        DataBinding.FieldName = 'SquareFoot'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvRequestComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvRequestPriceNeededDate: TcxGridDBColumn
        Caption = 'Price Needed Date'
        DataBinding.FieldName = 'PriceNeededDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestSampleNeededDate: TcxGridDBColumn
        Caption = 'Sample Needed Date'
        DataBinding.FieldName = 'SampleNeededDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRequestRequestIssuedBy: TcxGridDBColumn
        Caption = 'Request Issued By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestRequestIssuedDate: TcxGridDBColumn
        Caption = 'Request Issued Date'
        DataBinding.FieldName = 'LoggedIn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestSentToVendorBy: TcxGridDBColumn
        Caption = 'Sent To Vendor By'
        DataBinding.FieldName = 'SentToVendorBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestSentToVendorDate: TcxGridDBColumn
        Caption = 'Sent To Vendor Date'
        DataBinding.FieldName = 'SentToVendorDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestAckByVendorBy: TcxGridDBColumn
        Caption = 'Ack. By Vendor By'
        DataBinding.FieldName = 'AckByVendorBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestAckByVendorDate: TcxGridDBColumn
        Caption = 'Ack. By Vendor Date'
        DataBinding.FieldName = 'AckByVendorDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestReceivedBy: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'ReceivedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestDeliveryToCustomerBy: TcxGridDBColumn
        Caption = 'Delv. To Customer By'
        DataBinding.FieldName = 'DeliveryToCustomerBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestDeliveryToCustomerDate: TcxGridDBColumn
        Caption = 'Delv. To Customer Date'
        DataBinding.FieldName = 'DeliveryToCustomerDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvRequestCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvRequestWebURL: TcxGridDBColumn
        DataBinding.FieldName = 'WebURL'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvRequest: TcxGridLevel
      GridView = tvRequest
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 338
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 375
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 302
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 411
    Top = 4
  end
  object dsRequest: TDataSource
    DataSet = qryRequest
    Left = 128
    Top = 224
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdRequest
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
        'Custom Material Request')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44991.642426250000000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryRequest: TFDQuery
    Connection = dmCustomMaterialRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'R.ID AS RequestID'
      #9',R.JobID'
      #9',R.RequestTypeID'
      #9',T.RequestType'
      #9',R.LoggedBy'
      #9',R.LoggedIn'
      #9',R.ProductLineID'
      #9',R.VendorID'
      #9',R.MaterialType'
      #9',R.MaterialDescription'
      #9',R.SquareFoot'
      #9',R.Comments'
      #9',R.PriceNeededDate'
      #9',R.SampleNeededDate'
      #9',R.RequestIssuedBy'
      #9',R.RequestIssuedDate'
      #9',R.SentToVendorBy'
      #9',R.SentToVendorDate'
      #9',R.AckByVendorBy'
      #9',R.AckByVendorDate'
      #9',R.CompleteBy'
      #9',R.CompleteDate'
      #9',R.ReceivedBy'
      #9',R.ReceivedDate'
      #9',R.DeliveryToCustomerBy'
      #9',R.DeliveryToCustomerDate'
      #9',R.CancelledBy'
      #9',R.CancelledDate'
      #9',R.CancelledReason'
      #9',R.WebURL'
      #9',R.Stage'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Street_Num'
      #9',JD.Street_Name'
      #9',JD.Zip'
      'FROM CustomMaterialRequest R'
      
        #9'INNER JOIN CustomMaterialRequestType T ON T.ID = R.RequestTypeI' +
        'D'
      
        #9'INNER JOIN (SELECT JDI.ID, JDI.JobNum, JDI.Part, JDI.Contractor' +
        'ID, C.Name AS Contractor, JDI.Job_Name, JDI.Job_Location, CTL.St' +
        'reet_Num, CTL.Street_Name, CTL.Zip'
      #9'            FROM PCJobData JDI'
      #9#9#9#9' INNER JOIN customteamlog CTL ON CTL.jobnum = JDI.ID'
      
        #9#9#9#9' LEFT OUTER JOIN Contractor C ON C.ID = JDI.ContractorID) JD' +
        ' ON JD.ID = R.JobID')
    Left = 128
    Top = 168
  end
end
