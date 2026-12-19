object frmAppliancePOItems: TfrmAppliancePOItems
  Left = 0
  Top = 0
  Caption = 'PO Items'
  ClientHeight = 641
  ClientWidth = 1595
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1595
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1595
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 196
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 43
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmApplianceTracking.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 94
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnNewItem: TToolButton
        Left = 102
        Top = 0
        Action = acNewItem
      end
      object ToolButton2: TToolButton
        Left = 145
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnBarCodes: TToolButton
        Left = 153
        Top = 0
        Caption = 'Barcodes'
        ImageIndex = 37
        OnClick = btnBarCodesClick
      end
    end
    object btnJobFolderLink: TButton
      Left = 1479
      Top = 7
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 1
      OnClick = btnJobFolderLinkClick
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1595
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'PO Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label3: TLabel
      Left = 46
      Top = 27
      Width = 25
      Height = 13
      Caption = 'PO #'
    end
    object Label4: TLabel
      Left = 249
      Top = 27
      Width = 34
      Height = 13
      Caption = 'Vendor'
    end
    object Label1: TLabel
      Left = 214
      Top = 54
      Width = 69
      Height = 13
      Caption = 'Vendor Ref. #'
    end
    object Label2: TLabel
      Left = 478
      Top = 54
      Width = 37
      Height = 13
      Caption = 'Amount'
    end
    object Label5: TLabel
      Left = 713
      Top = 27
      Width = 62
      Height = 13
      Caption = 'PO Comment'
    end
    object Label6: TLabel
      Left = 474
      Top = 27
      Width = 41
      Height = 13
      Caption = 'PO Type'
    end
    object Label7: TLabel
      Left = 45
      Top = 54
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object edtPONum: TcxDBTextEdit
      Left = 77
      Top = 24
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 88
    end
    object edtOrderRef: TcxDBTextEdit
      Left = 289
      Top = 51
      DataBinding.DataField = 'OrderReference'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 125
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 521
      Top = 51
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 125
    end
    object mDescription: TcxDBMemo
      Left = 781
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPO
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 48
      Width = 342
    end
    object edtJobNum: TcxDBTextEdit
      Left = 77
      Top = 51
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 88
    end
    object edtInstallPO: TcxDBImageComboBox
      Left = 521
      Top = 24
      DataBinding.DataField = 'InstallPO'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Labor'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'Material'
          Value = False
        end>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 125
    end
    object edtVendor: TcxDBLookupComboBox
      Left = 289
      Top = 24
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'VendorName'
      Properties.ListColumns = <
        item
          FieldName = 'VendorName'
        end>
      Properties.ListSource = dsVendors
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 125
    end
  end
  object pnlPOItems: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 1595
    Height = 512
    Align = alClient
    Buttons = []
    Caption = 'PO Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdItems: TcxGrid
      Left = 1
      Top = 24
      Width = 1587
      Height = 481
      Align = alClient
      TabOrder = 0
      object tvItems: TcxGridDBTableView
        PopupMenu = pmDelete
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPOItems
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvItemsModelNumber
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvItemsOrderQuantity
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvItemsPOPrice
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvItemsFreightPrice
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvItemsInstallPrice
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvItemsExtPrice
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new PO Item'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceTracking.styOddRow
        object tvItemsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 36
        end
        object tvItemsPO_Num: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvItemsVendorID: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'VendorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'VendorID'
          Properties.ListColumns = <
            item
              FieldName = 'VendorName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendors
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsRoom: TcxGridDBColumn
          DataBinding.FieldName = 'Room'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvItemsBrand: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvItemsModelNumber: TcxGridDBColumn
          Caption = 'Model Number'
          DataBinding.FieldName = 'ModelNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvItemsPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvItemsPOPrice: TcxGridDBColumn
          Caption = 'PO Price $'
          DataBinding.FieldName = 'POPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvItemsOrderQuantity: TcxGridDBColumn
          Caption = 'Order Quantity'
          DataBinding.FieldName = 'OrderQuantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsExtPrice: TcxGridDBColumn
          Caption = 'Ext. Price $'
          DataBinding.FieldName = 'ExtPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvItemsOrderDate: TcxGridDBColumn
          DataBinding.FieldName = 'OrderDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvItemsOrderBy: TcxGridDBColumn
          Caption = 'Order By'
          DataBinding.FieldName = 'OrderBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object tvItemsInstallPrice: TcxGridDBColumn
          Caption = 'Install $'
          DataBinding.FieldName = 'InstallPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvItemsFreightPrice: TcxGridDBColumn
          Caption = 'Freight $'
          DataBinding.FieldName = 'FreightPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvItemsLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsAvailableFromFactory: TcxGridDBColumn
          Caption = 'Available From Factory'
          DataBinding.FieldName = 'AvailableFromFactory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvItemsScheduledDelivery: TcxGridDBColumn
          Caption = 'Scheduled Delivery'
          DataBinding.FieldName = 'ScheduledDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvItemsDeliveryDate: TcxGridDBColumn
          Caption = 'Delivery Date'
          DataBinding.FieldName = 'DeliveryDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvItemsScanInBy: TcxGridDBColumn
          Caption = 'Scan In By'
          DataBinding.FieldName = 'ScanInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsScanInDate: TcxGridDBColumn
          Caption = 'Scan In Date'
          DataBinding.FieldName = 'ScanInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvItemsLocationIn: TcxGridDBColumn
          Caption = 'Location In'
          DataBinding.FieldName = 'LocationIn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsScanOutBy: TcxGridDBColumn
          Caption = 'Scan Out By'
          DataBinding.FieldName = 'ScanOutBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsScanOutDate: TcxGridDBColumn
          Caption = 'Scan Out Date'
          DataBinding.FieldName = 'ScanOutDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvItemsLocationOut: TcxGridDBColumn
          Caption = 'Location Out'
          DataBinding.FieldName = 'LocationOut'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvItems: TcxGridLevel
        GridView = tvItems
      end
    end
  end
  object dsPOItems: TDataSource
    DataSet = datPOItems
    Left = 488
    Top = 360
  end
  object alDB: TActionList
    Images = dmApplianceTracking.imgList
    OnUpdate = alDBUpdate
    Left = 536
    Top = 208
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel'
      ImageIndex = 13
      OnExecute = acCancelExecute
    end
    object acNewItem: TAction
      Category = 'DBAction'
      Caption = '&NewItem'
      Hint = 'Add New Item'
      ImageIndex = 1
      ShortCut = 16462
      OnExecute = acNewItemExecute
    end
  end
  object dsPO: TDataSource
    DataSet = datPO
    Left = 144
    Top = 400
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 216
    Top = 256
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 280
    Top = 392
  end
  object frxApplianceLabels: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43486.629033159700000000
    ReportOptions.LastChange = 44986.462448333330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 680
    Top = 297
    Datasets = <
      item
        DataSet = frxDBPOItems
        DataSetName = 'POItems'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 114.300000000000000000
      PaperHeight = 20.300000000000000000
      PaperSize = 256
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      BottomMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 110.362204720000000000
        Top = 18.897650000000000000
        Width = 422.400272800000000000
        DataSet = frxDBPOItems
        DataSetName = 'POItems'
        RowCount = 0
        object MTOOrdersPONum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 267.312270000000000000
          Top = -3.661410000000000000
          Width = 82.318120000000000000
          Height = 19.200000000000000000
          DataSet = frxDBPOItems
          DataSetName = 'POItems'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' [POItems."PO_Num"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 169.696500000000000000
          Top = -3.661410000000000000
          Width = 69.845640000000000000
          Height = 19.200000000000000000
          DataSet = frxDBPOItems
          DataSetName = 'POItems'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[POItems."JobNumPart"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersQtyOf: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 360.940260000000000000
          Top = -3.661410000000000000
          Width = 53.518120000000000000
          Height = 19.200000000000000000
          DataField = 'OrderQuantity'
          DataSet = frxDBPOItems
          DataSetName = 'POItems'
          Frame.Typ = []
          Memo.UTF8W = (
            '[POItems."OrderQuantity"]')
        end
        object POItemsBrand: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 169.756030000000000000
          Top = 15.015770000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          DataField = 'Brand'
          DataSet = frxDBPOItems
          DataSetName = 'POItems'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[POItems."Brand"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 335.760730000000000000
          Top = -3.661410000000000000
          Width = 25.920000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qty:')
          ParentFont = False
        end
        object POItemsModelNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 170.094620000000000000
          Top = 33.692950000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          DataField = 'ModelNumber'
          DataSet = frxDBPOItems
          DataSetName = 'POItems'
          Frame.Typ = []
          Memo.UTF8W = (
            '[POItems."ModelNumber"]')
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 247.362400000000000000
          Top = -3.661410000000000000
          Width = 25.920000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PO.')
          ParentFont = False
        end
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 11.677180000000000000
          Top = 1.000000000000000000
          Width = 139.133890000000000000
          Height = 61.077180000000000000
          AutoSize = False
          BarType = bcCode39
          Expression = '<POItems."ID">'
          Frame.Typ = []
          Rotation = 0
          TestLine = False
          Text = '12345'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.545932111111111000
          ColorBar = clBlack
          BarcodeText.TextSettings.BarTextPos = btpBottom
          BarcodeText.SupSettings.BarTextPos = btpTop
        end
      end
    end
  end
  object frxDBPOItems: TfrxDBDataset
    UserName = 'POItems'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ID=ID'
      'JobnumPart=JobnumPart'
      'PO_Num=PO_Num'
      'Brand=Brand'
      'OrderQuantity=OrderQuantity'
      'ModelNumber=ModelNumber'
      'PartDescription=PartDescription')
    DataSource = dsLabels
    BCDToCurrency = False
    DataSetOptions = []
    Left = 680
    Top = 345
  end
  object frxBarCodeObject1: TfrxBarCodeObject
    Left = 832
    Top = 409
  end
  object dsLabels: TDataSource
    DataSet = qryLabels
    Left = 680
    Top = 441
  end
  object frxApplianceSheet: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 44974.449276111100000000
    ReportOptions.LastChange = 44986.425687372680000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 600
    Top = 297
    Datasets = <
      item
        DataSet = frxDBSheet
        DataSetName = 'POSheet'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.677180000000000000
        Top = 147.401670000000000000
        Width = 1018.205382000000000000
        DataSet = frxDBSheet
        DataSetName = 'POSheet'
        RowCount = 0
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Width = 1016.693570000000000000
          Height = 24.566929130000000000
          Frame.Typ = []
        end
        object POSheetBrand: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 58.370130000000000000
          Top = 2.000000000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          DataField = 'Brand'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."Brand"]')
          ParentFont = False
        end
        object POSheetID: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'ID'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."ID"]')
          ParentFont = False
        end
        object POSheetOrderQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 254.716760000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataField = 'OrderQuantity'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."OrderQuantity"]')
          ParentFont = False
        end
        object POSheetModelNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 323.409710000000000000
          Top = 2.000000000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          DataField = 'ModelNumber'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."ModelNumber"]')
          ParentFont = False
        end
        object POSheetLocation: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 715.890230000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."LocationIn"]')
          ParentFont = False
        end
        object POSheetOrderQuantity1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 660.535870000000000000
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'OrderQuantity'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."OrderQuantity"]')
          ParentFont = False
        end
        object POSheetScanInDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 798.260360000000000000
          Top = -1.000000000000000000
          Width = 68.031540000000000000
          Height = 26.456710000000000000
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."ScanInDate"]')
          ParentFont = False
        end
        object POSheetScanOutDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 944.882500000000000000
          Top = -1.000000000000000000
          Width = 68.031540000000000000
          Height = 26.456710000000000000
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."ScanOutDate"]')
          ParentFont = False
        end
        object POSheetLocationOut: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 872.071430000000000000
          Top = 2.000000000000000000
          Width = 68.031515590000000000
          Height = 18.897650000000000000
          DataField = 'LocationOut'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[POSheet."LocationOut"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 54.252010000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 250.937230000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 318.630180000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 593.386210000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 712.890230000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 791.701300000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 868.732840000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 943.102970000000000000
          Top = 0.015770000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 657.638220000000000000
          Top = -0.779530000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 67.811070000000000000
        Top = 18.897650000000000000
        Width = 1018.205382000000000000
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = -2.220470000000000000
          Width = 1016.693570000000000000
          Height = 69.921259840000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Width = 1016.693570000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = cl3DLight
          HAlign = haCenter
          Memo.UTF8W = (
            'Appliances')
          ParentFont = False
        end
        object POSheetJobnumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 64.252010000000000000
          Top = 4.779530000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'JobnumPart'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[POSheet."JobnumPart"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 4.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job#')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 1.889763780000000000
          Top = 40.354360000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Scan#')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 58.370130000000000000
          Top = 40.354360000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Brand')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 254.716760000000000000
          Top = 40.354360000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 323.409710000000000000
          Top = 40.354360000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Model')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 597.165740000000000000
          Top = 40.354360000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 660.535870000000000000
          Top = 33.133890000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty Rec.')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 715.890230000000000000
          Top = 40.354360000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Loc. In')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 798.260360000000000000
          Top = 40.354360000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Scan In')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 944.882500000000000000
          Top = 40.354360000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Scan Out')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 873.071430000000000000
          Top = 40.354360000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Loc. Out')
          ParentFont = False
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = -3.779530000000000000
          Top = 249.448980000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 1030.032160000000000000
          Top = 260.787570000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 1158.536180000000000000
          Top = 260.787570000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 1230.347250000000000000
          Top = 260.787570000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Left = 1298.378790000000000000
          Top = 260.787570000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 1377.748920000000000000
          Top = 260.787570000000000000
          Height = 24.566929130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 54.252010000000000000
          Top = 35.354360000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line23: TfrxLineView
          AllowVectorExport = True
          Top = 34.015770000000000000
          Width = 1016.692913385830000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line26: TfrxLineView
          AllowVectorExport = True
          Left = 250.937230000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line27: TfrxLineView
          AllowVectorExport = True
          Left = 318.630180000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line28: TfrxLineView
          AllowVectorExport = True
          Left = 593.386210000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line29: TfrxLineView
          AllowVectorExport = True
          Left = 657.638220000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line30: TfrxLineView
          AllowVectorExport = True
          Left = 712.890230000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line31: TfrxLineView
          AllowVectorExport = True
          Left = 791.701300000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line32: TfrxLineView
          AllowVectorExport = True
          Left = 868.732840000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line34: TfrxLineView
          AllowVectorExport = True
          Left = -56.692950000000000000
          Top = 158.740260000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line35: TfrxLineView
          AllowVectorExport = True
          Left = 943.102970000000000000
          Top = 34.015770000000000000
          Height = 32.125989130000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 164.771800000000000000
          Top = 5.559060000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'PO#')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 206.346630000000000000
          Top = 5.559060000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DataField = 'PO_Num'
          DataSet = frxDBSheet
          DataSetName = 'POSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[POSheet."PO_Num"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBSheet: TfrxDBDataset
    UserName = 'POSheet'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ID=ID'
      'JobnumPart=JobnumPart'
      'PO_Num=PO_Num'
      'Brand=Brand'
      'OrderQuantity=OrderQuantity'
      'ModelNumber=ModelNumber'
      'PartDescription=PartDescription'
      'LocationIn=LocationIn'
      'ScanInDate=ScanInDate'
      'LocationOut=LocationOut'
      'ScanOutDate=ScanOutDate')
    DataSource = dsSheet
    BCDToCurrency = False
    DataSetOptions = []
    Left = 600
    Top = 345
  end
  object dsSheet: TDataSource
    DataSet = qrySheet
    Left = 600
    Top = 441
  end
  object pmDelete: TPopupMenu
    Left = 960
    Top = 377
    object Delete1: TMenuItem
      Caption = 'Delete'
      OnClick = Delete1Click
    end
  end
  object datPO: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' PO.PO_Num'
      #9',PO.Date_Issued'
      #9',PO.Issued_By'
      #9',PO.JobID'
      #9',PO.Department'
      #9',PO.Vendor'
      #9',PO.VendorID'
      #9',PO.Description'
      #9',PO.ProductLine'
      #9',PO.Amount'
      #9',PO.OrderReference'
      #9',PO.ShippedDate'
      #9',PO.CostDate'
      #9',PO.CostBy'
      #9',PO.InstallPO'
      #9',PO.ApprovedDate'
      #9',PO.ApprovedBy'
      #9',PO.CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.CompleteDate'
      #9',PO.CompleteBy'
      'FROM _vMTO_PurchaseOrders PO'
      'WHERE PO.PO_Num = :PONum')
    Left = 144
    Top = 345
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryVendors: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT V.VendorID, CompanyName AS VendorName'
      'FROM Vendor V'
      
        #9'INNER JOIN VendorProductLines VP ON VP.VendorID = V.VendorID AN' +
        'D VP.ProductLineID = 1'
      'ORDER BY CompanyName'
      '')
    Left = 184
    Top = 257
  end
  object qryJobInfo: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID '
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumP' +
        'art'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',JD.Sales_Initial'
      #9',JD.JobFolderLink'
      'FROM  PCJobData JD '
      'WHERE JD.ID = :JobID')
    Left = 280
    Top = 353
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySheet: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'D.ID'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobnumPa' +
        'rt'
      #9',H.PO_Num'
      #9',D.Brand'
      #9',D.OrderQuantity'
      #9',D.ModelNumber'
      #9',D.PartDescription'
      #9',D.LocationIn'
      
        #9',CONVERT(VARCHAR(8),D.ScanInDate,1)+'#39' '#39'+CONVERT(VARCHAR(8),D.Sc' +
        'anInDate,108) AS ScanInDate'
      #9',D.LocationOut'
      
        #9',CONVERT(VARCHAR(8),D.ScanOutDate,1)+'#39' '#39'+CONVERT(VARCHAR(8),D.S' +
        'canOutDate,108) AS ScanOutDate'
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      'WHERE D.PO_Num = :PONum')
    Left = 600
    Top = 401
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLabels: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'D.ID'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobnumPa' +
        'rt'
      #9',H.PO_Num'
      #9',D.Brand'
      #9',D.OrderQuantity'
      #9',D.ModelNumber'
      #9',D.PartDescription'
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      'WHERE D.PO_Num = :PONum')
    Left = 680
    Top = 401
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPOItems: TFDQuery
    OnNewRecord = datPOItemsNewRecord
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',PO_Num'
      #9',VendorID'
      #9',ModelNumber'
      #9',POPrice'
      #9',OrderQuantity'
      #9',OrderDate'
      #9',OrderBy'
      #9',InstallPrice'
      #9',FreightPrice'
      #9',Brand'
      #9',Room'
      #9',LoginDate'
      #9',LoginBy'
      #9',PartDescription'
      #9',AvailableFromFactory'
      #9',ScheduledDelivery'
      #9',DeliveryDate'
      #9',ScanInBy'
      #9',ScanInDate'
      #9',LocationIn'
      #9',ScanOutBy'
      #9',ScanOutDate'
      #9',LocationOut'
      'FROM _MTO_PurchaseOrders_Items'
      'WHERE PO_Num = :PONum')
    Left = 488
    Top = 305
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdDeleteItem: TFDCommand
    Connection = dmApplianceTracking.conMPCS
    CommandText.Strings = (
      'DELETE FROM _MTO_PurchaseOrders_Items WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 208
    Top = 473
  end
end
