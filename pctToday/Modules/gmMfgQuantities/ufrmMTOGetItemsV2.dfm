object frmMTOGetItemsV2: TfrmMTOGetItemsV2
  Left = 0
  Top = 0
  Caption = 'MTO'
  ClientHeight = 665
  ClientWidth = 1787
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1787
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 176
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 8
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 55
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
    end
  end
  object pnlPrintThis: TPanel
    Left = 0
    Top = 41
    Width = 1787
    Height = 624
    Align = alClient
    TabOrder = 1
    object pnlHeader: TPanel
      Left = 1
      Top = 1
      Width = 1785
      Height = 32
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 107
        Top = 4
        Width = 46
        Height = 23
        Caption = '-MTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 333
        Top = 4
        Width = 31
        Height = 23
        Caption = 'CD:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 917
        Top = 6
        Width = 344
        Height = 19
        Caption = 'Send Remaining Items to Supervisor [Y/N] ---->'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object cxDBLabel1: TcxDBLabel
        Left = 16
        Top = 2
        DataBinding.DataField = 'JobNumPart'
        DataBinding.DataSource = dsMTOReportJob
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 27
        Width = 89
        AnchorX = 105
      end
      object cxDBLabel2: TcxDBLabel
        Left = 372
        Top = 2
        AutoSize = True
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsMTOReportJob
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
      end
      object cxLabel1: TcxLabel
        Left = 1617
        Top = 1
        Align = alRight
        AutoSize = False
        Caption = 'Y'
        ParentColor = False
        ParentFont = False
        Style.Color = clHighlight
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Height = 30
        Width = 167
        AnchorX = 1701
      end
    end
    object grdMTO: TcxGrid
      Left = 1
      Top = 33
      Width = 1785
      Height = 590
      Align = alClient
      TabOrder = 1
      object tvMTO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMTOEditing
        DataController.DataSource = dsMTOReportJob
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMfgQuantities.styOdder
        Styles.Header = dmMfgQuantities.styBold
        OnCustomDrawColumnHeader = tvMTOCustomDrawColumnHeader
        object tvMTOID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvMTOBarCode: TcxGridDBColumn
          Caption = 'Bar Code'
          DataBinding.FieldName = 'BarCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMTOJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 55
        end
        object tvMTOPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvMTOMTONum: TcxGridDBColumn
          Caption = 'MTO #'
          DataBinding.FieldName = 'MTONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 55
        end
        object tvMTOPartNum: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvMTOPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvMTOMaterialClass: TcxGridDBColumn
          Caption = 'Mat. Class'
          DataBinding.FieldName = 'MaterialClass'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMTOQty: TcxGridDBColumn
          Caption = 'Order Qty'
          DataBinding.FieldName = 'Qty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvMTOManuf: TcxGridDBColumn
          DataBinding.FieldName = 'Manuf'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMTOPONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTOFASTotalPercentComplete: TcxGridDBColumn
          Caption = 'Final Assembly'
          DataBinding.FieldName = 'FAS_Total_PercentComplete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0%;(,0%)'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMTOFASTotalPercentCompleteStylesGetContentStyle
          Width = 95
        end
        object tvMTOCommittedDeliveryDate: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Styles.OnGetContentStyle = tvMTOCommitted_Delivery_DateStylesGetContentStyle
          Width = 95
        end
        object tvMTOReceivedDate: TcxGridDBColumn
          Caption = 'MTO Received Date'
          DataBinding.FieldName = 'Received_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvMTOComments: TcxGridDBColumn
          Caption = 'Comment'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvMTORoomCabNo: TcxGridDBColumn
          Caption = 'Room/Cab#'
          DataBinding.FieldName = 'RoomCabNo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvMTOQuantityReceiced: TcxGridDBColumn
          Caption = 'Qty Rec.'
          DataBinding.FieldName = 'QuantityReceiced'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvMTOWhatEverThisIs: TcxGridDBColumn
          Caption = '0'
          DataBinding.FieldName = 'WhatEverThisIs'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 63
        end
        object tvMTOPercComplete: TcxGridDBColumn
          Caption = '100%'
          DataBinding.FieldName = 'PercComplete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvMTOLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvMTOReceivedLocationCode: TcxGridDBColumn
          Caption = 'Scan In Location'
          DataBinding.FieldName = 'ReceivedLocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMTOReceivedDateTime: TcxGridDBColumn
          Caption = 'Scan In Date/Time'
          DataBinding.FieldName = 'ReceivedDateTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvMTOReceivedQty: TcxGridDBColumn
          Caption = 'Scan In Qty'
          DataBinding.FieldName = 'ReceivedQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOGetLocationCode: TcxGridDBColumn
          Caption = 'Scan Out Location'
          DataBinding.FieldName = 'GetLocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMTOGetDateTime: TcxGridDBColumn
          Caption = 'Scan Out Date/Time'
          DataBinding.FieldName = 'GetDateTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvMTOGetQty: TcxGridDBColumn
          Caption = 'Scan Out Qty'
          DataBinding.FieldName = 'GetQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOWONum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WONum'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTOFASHighlight: TcxGridDBColumn
          Caption = 'FAS Highlight'
          DataBinding.FieldName = 'FAS_HighLight'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvMTO: TcxGridLevel
        GridView = tvMTO
      end
    end
  end
  object dsMTOReportJob: TDataSource
    DataSet = qryMTOReportJob
    Left = 288
    Top = 244
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 161
    Top = 185
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = pnlPrintThis
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45684.347521689820000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 400
    Top = 376
  end
  object qryByJobID: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.Manuf_Job' +
      '_Quantities AS MJQ ON MJQ.JobID = JD.ID'#13#10'INNER JOIN ('#13#10#9'SELECT M' +
      'TQ.JobID'#13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.' +
      'CompletedQty END) AS FAS_Job_CompletedQty'#13#10#9#9',SUM(CASE WHEN MRL.' +
      'Master_Schedule_ID = 12 THEN MTQ.TotalQty END) AS FAS_Job_TotalQ' +
      'ty'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Sc' +
      'hedule_Start_Range END) AS FAS_Start'#13#10#9#9',MAX(CASE WHEN MRL.Maste' +
      'r_Schedule_ID = 12 THEN MSC.Adj_Schedule_End_Range END) AS FAS_E' +
      'nd'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Runnin' +
      'g_Late END) AS FAS_Late'#13#10#9'FROM dbo.Manuf_Task_Quantities AS MTQ'#13 +
      #10#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborI' +
      'D = MTQ.Task_ID'#13#10#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_V' +
      'iew AS MSC ON MSC.Master_Schedule_ID = MRL.Master_Schedule_ID'#13#10#9 +
      'WHERE (MRL.Master_Schedule_ID IS NOT NULL)'#13#10#9'GROUP BY MTQ.JobID'#13 +
      #10#9') AS MS ON MS.JobID = MJQ.JobID'#13#10'WHERE (JD.Mfg_Start IS NOT NU' +
      'LL)'#13#10#9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'#13#10#9'AND (JD.JobSchedule IS ' +
      'NOT NULL)'#13#10#9'AND (CASE '#13#10#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9'OR FAS_J' +
      'ob_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQ' +
      'ty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE '#13#10#9#9#9#9'WHEN JobSchedule BETWEEN' +
      ' MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9'WHEN JobSchedule ' +
      '>= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Yellow'#39#13#10#9#9 +
      #9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9#9'END) = '#39 +
      'Green'#39
    Parameters = <>
    Left = 664
    Top = 201
  end
  object ADODataSet2: TADODataSet
    Parameters = <>
    Left = 432
    Top = 193
  end
  object qryMTOReportJob: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) =' +
      ' 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VA' +
      'RCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Mfg_Start'#13#10#9',JD.C' +
      'ommitted_Delivery_Date'#13#10#9',M.ID AS MTONum'#13#10#9',M.wonum AS WONum'#13#10#9',' +
      'MI.ID AS BarCode'#13#10#9',MI.PartNum'#13#10#9',MI.PartDescription'#13#10#9',MI.Qty'#13#10 +
      #9',MI.UOM'#13#10#9',MI.Received_Date'#13#10#9',MC.Description AS MaterialClass'#13 +
      #10#9',L.LocationCode'#13#10#9',PT.LocationCode AS ReceivedLocationCode'#13#10#9',' +
      'PT.Qty AS ReceivedQty'#13#10#9',PT.LoggedDate AS ReceivedDateTime'#13#10#9',GT' +
      '.LocationCode AS GetLocationCode'#13#10#9',GT.Qty AS GetQty'#13#10#9',GT.Logge' +
      'dDate AS GetDateTime'#13#10#9',L.Comments'#13#10#9',MS.FAS_Total_PercentComple' +
      'te * 100.00 As FAS_Total_PercentComplete'#13#10' '#9',CASE '#13#10#9#9'WHEN MS.FA' +
      'S_Job_TotalQty = 0'#13#10#9#9#9'OR FAS_Job_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Jo' +
      'b_CompletedQty / FAS_Job_TotalQty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE' +
      ' '#13#10#9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start'#13#10#9#9#9#9#9#9'AND MS.FAS_E' +
      'ND'#13#10#9#9#9#9#9'THEN '#39'Green'#39#13#10#9#9#9#9'WHEN JobSchedule >= MS.FAS_Late'#13#10#9#9#9#9 +
      #9'AND JobSchedule <= MS.FAS_Start'#13#10#9#9#9#9#9'THEN '#39'Yellow'#39#13#10#9#9#9#9'WHEN J' +
      'obSchedule < MS.FAS_Late'#13#10#9#9#9#9#9'THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9#9'END AS FAS' +
      '_HighLight'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN MTO M ON M.JobID = JD' +
      '.ID'#13#10#9'INNER JOIN MTO_Orders MI ON MI.MTO_ID = M.ID AND MI.Parts_' +
      'CancelledDate IS NULL'#13#10#9'LEFT OUTER JOIN MTO_Material_Class MC ON' +
      ' MC.ID = MI.MaterialClassID'#13#10#9'LEFT OUTER JOIN MTO_Location L ON ' +
      'L.ItemID = MI.ID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT ItemID'#13#10#9#9#9',Locat' +
      'ionCode'#13#10#9#9#9',SUM(Qty) AS Qty'#13#10#9#9#9',MAX(LoggedDate) AS LoggedDate'#13 +
      #10#9#9'FROM MTO_Location_Audit'#13#10#9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move I' +
      'n'#39')'#13#10#9#9'GROUP BY ItemID'#13#10#9#9#9',LocationCode) PT ON PT.ItemID = MI.I' +
      'D AND PT.LocationCode = L.LocationCode'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SEL' +
      'ECT ItemID'#13#10#9#9#9',LocationCode'#13#10#9#9#9',SUM(Qty) AS Qty'#13#10#9#9#9',MAX(Logge' +
      'dDate) AS LoggedDate'#13#10#9#9'FROM MTO_Location_Audit'#13#10#9#9'WHERE PutGetM' +
      'ove IN  ('#39'Get'#39','#39'Move Out'#39')'#13#10#9#9'GROUP BY ItemID'#13#10#9#9#9',LocationCode)' +
      ' GT ON GT.ItemID = MI.ID AND GT.LocationCode = L.LocationCode'#13#10#9 +
      'LEFT OUTER JOIN'#13#10#13#10#9#9'(SELECT MTQ.JobID'#13#10#9#9#9',SUM(MTQ.TotalQty) AS' +
      ' FAS_Job_TotalQty'#13#10#9#9#9',SUM(MTQ.CompletedQty) AS FAS_Job_Complete' +
      'dQty'#13#10#9#9#9',MAX(MSC.Adj_Schedule_Start_Range) AS FAS_Start'#13#10#9#9#9',MA' +
      'X(MSC.Adj_Schedule_End_Range) AS FAS_End'#13#10#9#9#9',MAX(MSC.Running_La' +
      'te) AS FAS_Late'#13#10#9#9#9',CASE '#13#10#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Sc' +
      'hedule_ID = 12 THEN MTQ.TotalQty / MRL.Baseline_UnitsPerHour END' +
      ') = 0'#13#10#9#9#9#9#9'THEN 0'#13#10#9#9#9#9'ELSE CASE '#13#10#9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL' +
      '.Master_Schedule_ID = 12 THEN MTQ.TotalQty END) = 0'#13#10#9#9#9#9#9#9#9'OR S' +
      'UM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.TotalQty END) ' +
      'IS NULL'#13#10#9#9#9#9#9#9#9'THEN NULL'#13#10#9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_S' +
      'chedule_ID = 12 THEN MTQ.TotalQty END) <> 0'#13#10#9#9#9#9#9#9#9'AND SUM(CASE' +
      ' WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.CompletedQty END) IS ' +
      'NULL'#13#10#9#9#9#9#9#9#9'THEN 0'#13#10#9#9#9#9#9#9'ELSE ROUND((SUM(CASE WHEN MRL.Master_' +
      'Schedule_ID = 12 THEN MTQ.CompletedQty / MRL.Baseline_UnitsPerHo' +
      'ur END) / SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tot' +
      'alQty / MRL.Baseline_UnitsPerHour END)), 2, 2)'#13#10#9#9#9#9#9#9'END'#13#10#9#9#9#9'E' +
      'ND AS FAS_Total_PercentComplete'#13#10#9#9'FROM dbo.Manuf_Task_Quantitie' +
      's AS MTQ'#13#10#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.' +
      'LaborID = MTQ.Task_ID'#13#10#9#9#9'INNER JOIN dbo.Manuf_Master_Schedule_C' +
      'olumns_View AS MSC ON MSC.Master_Schedule_ID = MRL.Master_Schedu' +
      'le_ID'#13#10#9#9'WHERE MRL.Master_Schedule_ID IS NOT NULL AND MRL.Master' +
      '_Schedule_ID = 12'#13#10#9#9'GROUP BY MTQ.JobID'#13#10#9#9#9') AS MS ON MS.JobID ' +
      '= JD.ID'#13#10'WHERE JD.ID = :JobID'#13#10#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 288
    Top = 193
  end
  object qryCalendar: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP(5) CalendarDays '#13#10'FROM CALENDAR '#13#10'WHERE ((CalendarDay' +
      's >= GETDATE()) '#13#10#9'AND (OfficeWorkdays = '#39'Workday'#39'))'
    Parameters = <>
    Left = 168
    Top = 265
  end
  object qryMTOList: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.Manuf_Job' +
      '_Quantities AS MJQ ON MJQ.JobID = JD.ID'#13#10'INNER JOIN ('#13#10#9'SELECT M' +
      'TQ.JobID'#13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.' +
      'CompletedQty END) AS FAS_Job_CompletedQty'#13#10#9#9',SUM(CASE WHEN MRL.' +
      'Master_Schedule_ID = 12 THEN MTQ.TotalQty END) AS FAS_Job_TotalQ' +
      'ty'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Sc' +
      'hedule_Start_Range END) AS FAS_Start'#13#10#9#9',MAX(CASE WHEN MRL.Maste' +
      'r_Schedule_ID = 12 THEN MSC.Adj_Schedule_End_Range END) AS FAS_E' +
      'nd'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Runnin' +
      'g_Late END) AS FAS_Late'#13#10#9'FROM dbo.Manuf_Task_Quantities AS MTQ'#13 +
      #10#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborI' +
      'D = MTQ.Task_ID'#13#10#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_V' +
      'iew AS MSC ON MSC.Master_Schedule_ID = MRL.Master_Schedule_ID'#13#10#9 +
      'WHERE (MRL.Master_Schedule_ID IS NOT NULL)'#13#10#9'GROUP BY MTQ.JobID'#13 +
      #10#9') AS MS ON MS.JobID = MJQ.JobID'#13#10'WHERE (JD.Mfg_Start IS NOT NU' +
      'LL)'#13#10#9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'#13#10#9'AND (JD.JobSchedule IS ' +
      'NOT NULL)'#13#10#9'AND (CASE '#13#10#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9'OR FAS_J' +
      'ob_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQ' +
      'ty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE '#13#10#9#9#9#9'WHEN JobSchedule BETWEEN' +
      ' MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9'WHEN JobSchedule ' +
      '>= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Yellow'#39#13#10#9#9 +
      #9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9#9'END) = '#39 +
      'Green'#39#13#10'ORDER BY JD.JobNum, JD.Part'
    Parameters = <>
    Left = 664
    Top = 256
  end
end
