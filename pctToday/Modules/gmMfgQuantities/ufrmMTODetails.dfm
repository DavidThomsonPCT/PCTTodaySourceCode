object frmMTODetailForm: TfrmMTODetailForm
  Left = 1990
  Top = 290
  Caption = 'MTO Details'
  ClientHeight = 603
  ClientWidth = 1874
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object grdMTO: TcxGrid
    Left = 0
    Top = 77
    Width = 1874
    Height = 526
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvMTO: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvMTOEditing
      DataController.DataSource = dsMTODetails
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMTOManuf
        end
        item
          Format = ',0;-,0'
          Kind = skSum
          Column = tvMTOQty
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
      Styles.OnGetContentStyle = tvMTOStylesGetContentStyle
      Styles.Header = dmPartsQtyDataEntry.styBold
      OnCustomDrawColumnHeader = tvMTOCustomDrawColumnHeader
      object tvMTOJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMTOJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOBarcode: TcxGridDBColumn
        Caption = 'Bar code'
        DataBinding.FieldName = 'Barcode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvMTOJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMTOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 42
      end
      object tvMTOPartNum: TcxGridDBColumn
        Caption = 'Part#/SKU/Model#'
        DataBinding.FieldName = 'PartNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 128
      end
      object tvMTOPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 196
      end
      object tvMTOQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMTOUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvMTOManuf: TcxGridDBColumn
        DataBinding.FieldName = 'Manuf'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 103
      end
      object tvMTODist: TcxGridDBColumn
        DataBinding.FieldName = 'Dist'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 108
      end
      object tvMTOPONum: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvMTOWONum: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WONum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTORoom_Cabinets: TcxGridDBColumn
        Caption = 'Room /Cab #'
        DataBinding.FieldName = 'Room_Cabinets'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvMTOMaterial: TcxGridDBColumn
        DataBinding.FieldName = 'Material'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 101
      end
      object tvMTOOrder_Date: TcxGridDBColumn
        Caption = 'Order Date'
        DataBinding.FieldName = 'Order_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvMTOOrder_By: TcxGridDBColumn
        Caption = 'Order By'
        DataBinding.FieldName = 'Order_By'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOAcctNotes: TcxGridDBColumn
        Caption = 'Purchasing Notes'
        DataBinding.FieldName = 'Acct_Notes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvMTOExpected_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Expected_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvMTOReceived_Date: TcxGridDBColumn
        Caption = 'MTO Recv'#39'd Date'
        DataBinding.FieldName = 'Received_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvMTOReceived_By: TcxGridDBColumn
        Caption = 'MTO Recv'#39'd By'
        DataBinding.FieldName = 'Received_By'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOItemSourceID: TcxGridDBColumn
        Caption = 'Pre-Order Item'
        DataBinding.FieldName = 'ItemSourceID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOLocationCode: TcxGridDBColumn
        Caption = 'Location'
        DataBinding.FieldName = 'LocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvMTOReceivedDateTime: TcxGridDBColumn
        Caption = 'Scan In Date/Time'
        DataBinding.FieldName = 'ReceivedDateTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMTOReceivedQty: TcxGridDBColumn
        Caption = 'Scan In Qty'
        DataBinding.FieldName = 'ReceivedQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMTOReceivedLocationCode: TcxGridDBColumn
        Caption = 'Scan In Location'
        DataBinding.FieldName = 'ReceivedLocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOGetDateTime: TcxGridDBColumn
        Caption = 'Scan Out Date/Time'
        DataBinding.FieldName = 'GetDateTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvMTOGetQty: TcxGridDBColumn
        Caption = 'Scan Out Qty'
        DataBinding.FieldName = 'GetQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMTOGetLocationCode: TcxGridDBColumn
        Caption = 'Scan Out Location'
        DataBinding.FieldName = 'GetLocationCode'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOPONotes: TcxGridDBColumn
        Caption = 'PO/Receiver Notes'
        DataBinding.FieldName = 'PONotes'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 128
      end
    end
    object lvMTO: TcxGridLevel
      GridView = tvMTO
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1874
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 8
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMTO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMTO
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 94
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 15
        OnClick = btnExportToExcelClick
      end
      object PCTPrint1: TPCTPrint
        Left = 133
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = prtMtoDetails
      end
      object ToolButton3: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object prtpMTODetails: TPCTPrintPreview
        Left = 180
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print MTO Details'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = prtMtoDetails
      end
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 344
      Top = 12
      Caption = 'Processed'
      DataBinding.DataField = 'MfgProcessed'
      DataBinding.DataSource = dsMTO
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 1
      Visible = False
    end
    object Button1: TButton
      Left = 520
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Print Get List'
      TabOrder = 2
      OnClick = Button1Click
    end
  end
  object pnlJobInfo: TPanel
    Left = 0
    Top = 41
    Width = 1874
    Height = 36
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 205
      Top = 9
      Width = 71
      Height = 13
      Caption = 'Mfg Start Date'
    end
    object lblJobnum: TcxLabel
      Left = 11
      Top = 7
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object edJobNum: TcxDBTextEdit
      Left = 49
      Top = 6
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 42
    end
    object cxLabel1: TcxLabel
      Left = 103
      Top = 7
      Caption = 'Part'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 867
      Top = 7
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 925
      Top = 6
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 155
    end
    object lblJobName: TcxLabel
      Left = 384
      Top = 7
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 441
      Top = 6
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 155
    end
    object lblJobLocation: TcxLabel
      Left = 616
      Top = 7
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 7
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 689
      Top = 6
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 155
    end
    object edMfgStartDate: TcxDBTextEdit
      Left = 282
      Top = 6
      TabStop = False
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 84
    end
    object edPart: TcxDBTextEdit
      Left = 133
      Top = 6
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 41
    end
  end
  object qryMTODetails: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'M.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Pa' +
      'rt) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum ' +
      'AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',O.ID AS Barcode' +
      #13#10#9',O.Manuf'#13#10#9',O.Dist'#13#10#9',O.Material'#13#10#9',O.PartNum'#13#10#9',O.PartDescri' +
      'ption'#13#10#9',O.UOM'#13#10#9',O.Qty'#13#10#9',O.Order_Date'#13#10#9',O.Order_By'#13#10#9',O.Expec' +
      'ted_Date'#13#10#9',O.Received_Date'#13#10#9',O.Received_By'#13#10#9',O.PONum'#13#10#9',M.WON' +
      'um'#13#10#9',O.ItemSourceID'#13#10#9',O.Room_Cabinets'#13#10#9',M.ID'#13#10#9',O.PONotes'#13#10#9',' +
      'L.LocationCode'#13#10#9',PT.LocationCode AS ReceivedLocationCode'#13#10#9',PT.' +
      'Qty AS ReceivedQty'#13#10#9',PT.LoggedDate AS ReceivedDateTime'#13#10#9',GT.Lo' +
      'cationCode AS GetLocationCode'#13#10#9',GT.Qty AS GetQty'#13#10#9',GT.LoggedDa' +
      'te AS GetDateTime'#13#10#9',O.Acct_Notes'#13#10'FROM MTO M'#13#10#9'INNER JOIN MTO_O' +
      'rders O ON O.MTO_ID = M.ID'#13#10#9'INNER JOIN (SELECT ID, JobNum, Part' +
      ' FROM PCJobData) JD ON JD.ID = M.JobID'#13#10#9'LEFT OUTER JOIN MTO_Loc' +
      'ation L ON L.ItemID = O.ID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT ItemID'#13 +
      #10#9#9#9',LocationCode'#13#10#9#9#9',SUM(Qty) AS Qty'#13#10#9#9#9',MAX(LoggedDate) AS L' +
      'oggedDate'#13#10#9#9'FROM MTO_Location_Audit'#13#10#9#9'WHERE PutGetMove = '#39'Put'#39 +
      #13#10#9#9'GROUP BY ItemID'#13#10#9#9#9',LocationCode) PT ON PT.ItemID = O.ID AN' +
      'D PT.LocationCode = L.LocationCode'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT ' +
      'ItemID'#13#10#9#9#9',LocationCode'#13#10#9#9#9',SUM(Qty) AS Qty'#13#10#9#9#9',MAX(LoggedDat' +
      'e) AS LoggedDate'#13#10#9#9'FROM MTO_Location_Audit'#13#10#9#9'WHERE PutGetMove ' +
      '= '#39'Get'#39#13#10#9#9'GROUP BY ItemID'#13#10#9#9#9',LocationCode) GT ON GT.ItemID = ' +
      'O.ID AND GT.LocationCode = L.LocationCode'#13#10'WHERE M.JobID = :JobI' +
      'D '#13#10#9'AND Parts_CancelledDate IS NULL'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '403608'
      end>
    Left = 280
    Top = 408
  end
  object dsMTODetails: TDataSource
    DataSet = qryMTODetails
    Left = 280
    Top = 472
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 484
    Top = 194
  end
  object qryJobData: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Job_Name'#13#10#9',LongLeadMaterial'#13#10 +
      #9',LongLeadComments'#13#10#9',LF_Size_Final'#13#10#9',Construction_Type'#13#10#9',Cont' +
      'ractor'#13#10#9',Job_Location '#13#10#9',Closed_by_Mfg'#13#10#9',Mfg_Start'#13#10#9',Sales_I' +
      'nitial'#13#10#9',Finalized_Sales'#13#10#9',Finalized_Sales_Amount'#13#10#9',Finish_Ty' +
      'pe'#13#10#9',Wood_Type_Final'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3881360000c
      end>
    Left = 184
    Top = 400
  end
  object dsJobData: TDataSource
    DataSet = qryJobData
    Left = 184
    Top = 472
  end
  object prtMtoDetails: TdxComponentPrinter
    CurrentLink = prtMtoDetailsLink1
    Version = 0
    Left = 40
    Top = 416
    PixelsPerInch = 96
    object prtMtoDetailsLink1: TdxGridReportLink
      Active = True
      Component = grdMTO
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 1000
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -11
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageHeader.LeftTitle.Strings = (
        '  Job#: 123456   Part: AA')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45677.289885625000000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object datMTO: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CommandText = 'SELECT ID, MfgProcessed'#13#10'FROM MTO'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 856
    Top = 400
  end
  object dsMTO: TDataSource
    DataSet = datMTO
    Left = 856
    Top = 456
  end
end
