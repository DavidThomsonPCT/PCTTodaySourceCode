object frmPickUpForm: TfrmPickUpForm
  Left = 0
  Top = 0
  Caption = 'Pick-Up Form'
  ClientHeight = 723
  ClientWidth = 1212
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlSearch: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1212
    Height = 465
    Align = alTop
    Buttons = []
    Caption = 'Jobs / POs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1208
    object Panel1: TPanel
      Left = 1
      Top = 26
      Width = 1204
      Height = 41
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 1200
      object Label1: TLabel
        Left = 16
        Top = 11
        Width = 51
        Height = 15
        Caption = 'Find Job#'
      end
      object Label2: TLabel
        Left = 257
        Top = 11
        Width = 49
        Height = 15
        Caption = 'Find PO#'
      end
      object edtJobNum: TcxCurrencyEdit
        Left = 73
        Top = 8
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 0
        OnKeyDown = edtJobNumKeyDown
        Width = 75
      end
      object edtPONum: TcxCurrencyEdit
        Left = 312
        Top = 8
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 1
        OnKeyDown = edtJobNumKeyDown
        Width = 75
      end
    end
    object grdSearch: TcxGrid
      Left = 1
      Top = 67
      Width = 1204
      Height = 391
      Align = alClient
      TabOrder = 1
      ExplicitWidth = 1200
      object tvSearch: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSearch
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceInventory.styOddRow
        object tvSearchID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSearchPO_Num: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSearchVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSearchPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSearchJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchRoom: TcxGridDBColumn
          DataBinding.FieldName = 'Room'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSearchBrand: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSearchModelNumber: TcxGridDBColumn
          Caption = 'Model Number'
          DataBinding.FieldName = 'ModelNumber'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvSearchOrderQuantity: TcxGridDBColumn
          Caption = 'Order Quantity'
          DataBinding.FieldName = 'OrderQuantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvSearchbtnAdd: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Add'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvSearchbtnAddPropertiesButtonClick
        end
      end
      object lvSearch: TcxGridLevel
        GridView = tvSearch
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 465
    Width = 1212
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1208
    object btnPrint: TButton
      Left = 20
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Import >>>'
      TabOrder = 0
      OnClick = btnPrintClick
    end
    object btnClear: TButton
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Clear'
      TabOrder = 1
      OnClick = btnClearClick
    end
  end
  object pnlPickUp: TJvCaptionPanel
    Left = 0
    Top = 506
    Width = 1212
    Height = 217
    Align = alClient
    Buttons = []
    Caption = 'Pick-Up Form'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1208
    ExplicitHeight = 216
    object grdPickUp: TcxGrid
      Left = 1
      Top = 24
      Width = 1204
      Height = 186
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1200
      ExplicitHeight = 185
      object tvPickUp: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPickUp
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceInventory.styOddRow
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn2: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_Num'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn3: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object cxGridDBColumn4: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn5: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object cxGridDBColumn6: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object cxGridDBColumn7: TcxGridDBColumn
          DataBinding.FieldName = 'Room'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn9: TcxGridDBColumn
          Caption = 'Model Number'
          DataBinding.FieldName = 'ModelNumber'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object cxGridDBColumn10: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object cxGridDBColumn11: TcxGridDBColumn
          Caption = 'Order Quantity'
          DataBinding.FieldName = 'OrderQuantity'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object cxGridDBColumn12: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Add'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvSearchbtnAddPropertiesButtonClick
        end
      end
      object lvPickUp: TcxGridLevel
        GridView = tvPickUp
      end
    end
  end
  object qrySearch: TFDQuery
    Connection = dmApplianceInventory.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM INT = :JobNum '
      'DECLARE @PONUM INT = :PONum'
      ''
      'SELECT'
      #9' D.ID'
      #9',D.PO_Num'
      #9',D.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',D.Room'
      #9',D.Brand'
      #9',D.ModelNumber'
      #9',D.PartDescription'
      #9',D.OrderQuantity'
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name FROM PCJobData) J' +
        'D ON JD.ID = H.JobID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = D.VendorID'
      'WHERE H.ProductLineID = 2'
      #9'AND (JD.JobNum = @JOBNUM OR D.PO_Num = @PONUM)')
    Left = 320
    Top = 160
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 320
    Top = 216
  end
  object mPickUp: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 168
    Top = 514
    object mPickUpID: TIntegerField
      FieldName = 'ID'
    end
    object mPickUpPO_Num: TIntegerField
      FieldName = 'PO_Num'
    end
    object mPickUpVendor: TStringField
      FieldName = 'Vendor'
      Size = 150
    end
    object mPickUpJobNum: TIntegerField
      FieldName = 'JobNum'
    end
    object mPickUpPart: TStringField
      FieldName = 'Part'
      Size = 10
    end
    object mPickUpJob_Name: TStringField
      FieldName = 'Job_Name'
      Size = 150
    end
    object mPickUpRoom: TStringField
      FieldName = 'Room'
      Size = 150
    end
    object mPickUpBrand: TStringField
      FieldName = 'Brand'
      Size = 150
    end
    object mPickUpModelNumber: TStringField
      FieldName = 'ModelNumber'
      Size = 150
    end
    object mPickUpPartDescription: TStringField
      FieldName = 'PartDescription'
      Size = 250
    end
    object mPickUpOrderQuantity: TIntegerField
      FieldName = 'OrderQuantity'
    end
  end
  object dsPickUp: TDataSource
    DataSet = mPickUp
    Left = 168
    Top = 560
  end
  object frxReport1: TfrxReport
    Version = '2022.2.7'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45063.285405798600000000
    ReportOptions.LastChange = 45138.626441157410000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 680
    Top = 506
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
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
        Height = 34.015770000000000000
        Top = 166.299320000000000000
        Width = 980.410082000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 20
        object frxDBDataset1Vendor: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 46.913420000000000000
          Top = 1.220470000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'Vendor'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Vendor"]')
          ParentFont = False
        end
        object frxDBDataset1JobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 1.220470000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataField = 'JobNum'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."JobNum"]')
          ParentFont = False
        end
        object frxDBDataset1Part: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 199.535560000000000000
          Top = 1.220470000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataField = 'Part'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Part"]')
          ParentFont = False
        end
        object frxDBDataset1Job_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 233.889920000000000000
          Top = 1.000000000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DataField = 'Job_Name'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Job_Name"]')
          ParentFont = False
        end
        object frxDBDataset1Room: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 369.630180000000000000
          Top = 1.440940000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'Room'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Room"]')
          ParentFont = False
        end
        object frxDBDataset1Brand: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 448.764070000000000000
          Top = 1.220470000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'Brand'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Brand"]')
          ParentFont = False
        end
        object frxDBDataset1ModelNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 547.031850000000000000
          Top = 1.220470000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          DataField = 'ModelNumber'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."ModelNumber"]')
          ParentFont = False
        end
        object frxDBDataset1PartDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 704.992580000000000000
          Top = 1.000000000000000000
          Width = 207.874150000000000000
          Height = 34.015770000000000000
          DataField = 'PartDescription'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."PartDescription"]')
          ParentFont = False
        end
        object frxDBDataset1OrderQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 925.984850000000000000
          Top = 1.220470000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'OrderQuantity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."OrderQuantity"]')
          ParentFont = False
        end
        object frxDBDataset1PO_Num: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1.338590000000000000
          Top = 1.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataField = 'PO_Num'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."PO_Num"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 87.385900000000000000
        Top = 18.897650000000000000
        Width = 980.410082000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 5.118120000000000000
          Top = 0.779530000000000000
          Width = 279.685220000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -37
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Delivery Order')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 737.008350000000000000
          Top = 1.000000000000000000
          Width = 211.653680000000000000
          Height = 52.913420000000000000
          Frame.Typ = []
          Picture.Data = {
            0954506E67496D61676589504E470D0A1A0A0000000D49484452000001CC0000
            00790806000000B4AB11F4000000017352474200AECE1CE90000000467414D41
            0000B18F0BFC6105000000097048597300000EC200000EC20115284A80000025
            B94944415478DAED9D097C55D59DC74F423F4D6A28043E40E0852589352EB471
            C084B10C4E41D169753A1569B5EDB45A0197028E5A27D495DC605D06EBB8B054
            5BC06AED8CB683D8566C3F8212A78C7584C2C7745009900025C1002250A9C48F
            E4CE39F7DD7BDF7D37F7BD77F67BDECBFF87CFBCE52E67BBFFEF59FFA7088140
            20100804CAA9A2B8030002814020503E08800902814020108500982010080402
            510880090281402010852281D9D8D878DEFAF5EBE7E808405757D71BDDDDDD07
            035F6D245FABBADFCC9933C7B7B7B72FD011B7E3C78FEF6A6B6B7B4757DC3CE9
            CC3F56D5D4D42C5EBD7AF5B6186E9DC0AF29E4CD8409132EE9ECECBCF8C08103
            C3582E3062C488439595952F6EDDBA75ADFB951165F5E4C993EFB7B6B62E5619
            1624987E24EDC68D1BF7A79E9E1E1CD4D6D7FA61FA659393B6151515C3C78C19
            337DEFDEBD534C2F9BB9E283CBC87D3407BA367285AEB0B2D87F9C965785BF8B
            04E6C48913B76DD9B2E52C1D11080B3F546F9D387162B90B51E9998E33F2499C
            1057C611375CA0F7949595AD7221AAAC40C7997FB984D3FFA9A882A848BE212A
            2D2D9DBB67CF1EA96982CBEA4BF89A2B91A2BC642CAB57E0D72F648701B96958
            555575F3EEDDBBCF9579617CCDD7F1351F42859D7E99E4A46B6D6DED19181AB3
            7005649CCC8B133B8ACB66338A079C97E3D7B3B4070F1E3C78D1D1A3471FD711
            4EC6325194F30B22530CEEA851A396EFDFBFFF1E243121E30466502A8DAD29F9
            17254DC0748C112E3F5FC0E567AEEA38A9324E311B7C270D71DC9A645734C222
            ADA3A2A2220B5792D7A0C249BF4CF2D275364ED78B54DF4C55DAE61013305D69
            49FF820626517979F907252525B7CACA705380E969ECD8B1CFECDDBBF7161971
            F36452FE85A50198090CCA3B7480322CB7127435929497311AFC042E970FE272
            F97515E99449B28DBB81C08CAD6C6A06273330DDDE8699AAC356F0C0F4240B2C
            A601938874D5767676927E75292D1413F3CF9342603A35776C1896B18EFFC814
            A9E01D3972643692909731187C6DADCA6C92D5556B10308D289B449AC0C4D3C2
            54D2A31856BF012691DBF57521D2F710E9D60DF8F59C48FC884CCD3F2245C08C
            ADE69E4932C6656230F85C864E9544D3D010601A57366556EA3248A41C296DE9
            F72B601289D6900C07269170813139FF140033812B524FE8180F629568AF8866
            839FC02DA037E36E018525928606003396AE6D5A299C6CC30D4C17E6A72B0893
            A37E074C228D0F9176C968459B9C7F92814960B92ECEEEC35C12E966D268F013
            B822BA5AF62C5859AAABAB7BA4B5B5F526D6F3E29E34657AD92452044DA19E0A
            D9730182EA97C074C555C04D072691685FBEC9F927119879619088788D922E83
            5F515131AFBBBB7B69CCC9945179084CA32B20612980A670D7BEAAD66FBF0526
            6F4B2C1F80E98AFB013639FF788D5F48D20C92B7E03BC2810601C9F0442231A9
            A3A3E3B223478E0C14BC15737E6A32F889F2F2F2ED3CF123DD67D5D5D5CF4538
            E8709C1B0C18306010CF22FCA0447A5C6202A6B46E5812F7A143876E0E3823F0
            E5954D1E071C51920C285963E1D2BBC9630526313638B3E6F1065EC28272D546
            884CC239C01B3F91C5DE22DDCE8CC0148A238744271A081B24526EB1B15FC2E0
            404278ED1CCFD88C0E83CFD3BA645C77CAED3C42743C2B8E59C6183CD761F02C
            E4BD40206D89A8D3973840C0697583203C65014A0A305DBE9C4D9106D48A1598
            F8B8B7F071E305E3E06438AEE52F66F576C153FBD43D910289195AAEFB330253
            B787132189741F4A588B26949FAC63331ACA6A023F77AFB13C7782C305AC0E25
            84CA663ECD3296E4FC22819F8F193D3D3DF7F3F418B8CBDB260BDC5F381DC292
            BD4EBD1080E989B7E5C054D0E3EAA6E1AC790230D3C5DD7D28F9C113694950A7
            B786B2CA64D824A661CE8A878C3579BA2BC7AC950F4F0AC6EBB8678E4B5A0B29
            757992CCF429246012F18C4DE503309DB8B1AEC7E29D2053A0C0E436028A2610
            10A37F197E2DA13998A7756B1A3039EF914D91150F59B324753EEB023D1F52D6
            5E47484BA52E8354ACE79552F60A0D98444C89CD0A95B8A79AB3AC75E3EDC32F
            5060F23E84AA0C12514E688A7403AB2EAB7575750FB7B6B6DE4873ACC2A9FE69
            DE85648E5BE95C96C3B9865565D974C2C5034D09792D1D98B2BA8B0B11984CAD
            CC8686860D9B366D3A5F5182498709474D94390C05084CDED6A56A83E4840D45
            405386EF4ED56595E5FAB8DCCEC77159263DF55272B684C2E1B98D37BD44E287
            F42FCBD1513689B40C7585A4C463948C2181420426117582B386216E60B2C48D
            370C05084CE60750E7964128D4DD2ECB27A649C094B41C48AB742DCB616D5D6A
            2E9B4E185987BA04E1A4CCC5A2667789004C0380C9FA80F57B60B2741D12E9DA
            F920247F836524C947A749C05431C55FB5343DEB4C7090E1C98B533AB7DC52ED
            9398DB660130F30F98CA815660C0E499196B7A9CA864123089546C45A7523A96
            E5A89EA428513C4EE095033391483CDFD5D57529CBC5452AC400CCFC0326B430
            D9C4545BD5B145902E19384B56E9C6E7B2655AFAC5D8BAE40A6F7D7DFDF39B37
            6F9EA1F83E732A2B2BEF625D8EC3FB9C0330F30F983086C920D6EE58D3E3C322
            D30C7E50AEC17A15190C4E03D32FEEB2C934794EC0D3124BBA5CE1FEE52987AA
            7B55F202984CB3BA1A1A1A36614D52946000CC78C5B418DC801ABC54E9E852E4
            7504E1894CF72F2B2B5BC5E066509B54A75F6D6DED421CEF669A63556F5BC520
            1D906705E6469EE52F1ADC4DE605300B7A1D26CB0E1BB00E33EF6AF052A5A3AC
            72B4E033CA73C61E70161E2B4055A75F7D7DFD9ACD9B37538DBF09746FCA9689
            C024D7E75A3AC63A9E5968C0E4593394379E7E586B51BC0F5901395F07601A36
            CB9345DE4E3071015471FA299F8BA0484C139538BD8DF100D3091B8F030896A5
            2685044C2DFE56E3F2258B18DCA879E25D2C6EF2F65E882D4DA91FBC7C5CF690
            4BBAD61172CC9EE412E9322F2929795657F7ADE2F4CBDBCA1C4B573267A59D17
            98ACE766BB4EA40A0198DC3B40E4C16E254EFC040C920EE7EBBA451D270D0FB6
            D1D2E9DA4DF766DCE4D93D71E2C472770F5225F004608A879DD3C68B0093CB5E
            D256984DD80F93B5561F5CE08D44F61844E66DCA9B1637B2471D4E9F469E4915
            22FE1C0B05982C79C5EBA8DE64E9DE6D83D31FAAB054CDB835059806F67E980C
            4C22AE0DE2696C66ACC024228561F4E8D1D46360FBF6ED1B21E3A1E42D84ACDE
            4DE2889B2B6E03D81F81C972DD7C511CBD21BA5B9A41C95E436B0A30152EBFE3
            1575D83967F78A0293F51ABE728D67C60ECC18C5652058BD9BC421518F2A86E7
            1F009352718DB7733AEB962277578A0548426B1380291E76D56993E5DA4AB627
            EB97C014018AE9C094B196D0F0FC0360522ACE19DDF83505C36B31CF86C83224
            C3413900533CECAAD326C7B5B92A6FD9B602EB77C014058AE9C044120C9FC9F9
            C7123F0066ECF14F545454CC282D2D9D1B4737ADE69D29009831A40DC5B5999C
            9778CAD4A8EA57C094D1FA321598EE58C16C24A12BCAD4FC73A50498F9B8FD94
            CCF823B51506A7C589D378323642B3453C037148D7CE1430E9475ED8650293F5
            7ABEA22A5CFD0698B2B66C321198B2B7A33231FF02A2364C2C5E686096ACB616
            B60FCFF7DE7BEF52D55DB6D9BAD772C91460725E5FA54C9F251B96B4F1CC7E01
            4C99B3E74C03A68ACD64FBA3A71F036BF1C232149841F9CBA870582FE9E8E8B8
            4C45EB93D7810700335A383DE7E1F45C4A736C4343C3864D9B369DCF780BD9C0
            24E2729D17EE952C6860AAD84AC80460AA76580DBE640B437900CCB01C806283
            3C7CCC9831D377EEDC395D0640752C2143FDC7359E8EF5CD2A8049C4B55638D8
            E02A3860AA86499CC0745B93DB54C42B28006661280F811996CCB14FD39C9490
            D6D72BB8F5358DE65883C6D89976A8E16CDDAB0226EBB5FBDC2776609256E0D0
            A143DFE58880AFE3C78FEF720149A414262C09962B6E870F1F1EC9D245A0ABDB
            B08080C954A314F18E64A20A00984139336E6DDBB6789C7BF0004775FAB18CB1
            C3F65ED2AECFE53ACF4B7F5C26EECB37D778B14AF243C49C79B2BD9944A98080
            C9D32360747C14C63D5FE2CD35818375DF5B22D840BA8F94EF06C5912E5CFBB8
            F2B8CE23932B4B4A4ABAB76FDFFE15CA538C74BEAE550A1E229E7E75A50F4E21
            0113311A25DE092226AA408149C4BC7B0F4FE5DC34601AD003C21A5EDE657CAA
            81C91C174F8944E2CDAEAEAEB3290F07602A7A887415442AF567601AD4F525AC
            020626114FD79A695BF9F1F8DE8D2B9F985BF602954F1DC014596A422B00A6A2
            8788B98B40654BA8C080C99CB6A2BE7879C389924B2CE29AD16D7A3E46496997
            A68EF46359A24114632B93A745A6A3F527B42D9D62BFC7004C850F91312DA102
            032611CFC34ED6973E87F41826BFB6EBF61E903D3C4D771EDE270EEE8488B532
            C24E7B4F954B3334A51F73D954B1F63A8798D7300A825D17309DB8F1B8CEA314
            0053E143C4DCC5A4AAB65980C0E4DD764A57DCFA1808D77BD34348003E9A3790
            0E1A545D950DA6250EAC71D4947EBC1BC46BF3CCC4D97529123E9DC064BD1F8B
            0098862D66E6B9474E15203089981F0AD563C5AEB2C25CC4F9862E831F655035
            B582947A72D258E130B66C22C6C95592C2A61B98AAC6330198AA1F22D6310D15
            4B730A14985CAD4C99FB2B8A8489079C7177292A5E02C5D44DC8E3A24D670B9D
            A795A9189A4AF693A4946E603AF1E5719D9743004C1D33E75827A9C8364C050A
            4C22EEAE17C92D2691FD224DDADE2C27F0155538985B3E263A2E08C789C76D9B
            5B619E8724A72F2F2C250D13C5014C27DE3C79904500CCB86BED0AEED547050C
            4CDEF12247927C13731B23D69D37540F1FB0CC3094E8D759DB989AEE59C6ACBD
            4B41B995E6579160D9C4AF29B8C27E33EBA27E22891311E30226EBBD730980A9
            6B5C8875BAB3CC2DBE0A1898445C5E3E82E230FEBE53715ED76EAE4C9AB4C265
            584837E28913279663301C64483F22270DF1F9B359BBCD0C75BE1E1947D1650E
            9CE0E44EDBA0242E758B13984295EA9000983AC7351867004A2BB02CC024C668
            F4E8D1DAB6F7BAE0820BAE7FE081077E2F7819295D2FA4465D5D5DFD9CBB9422
            A3786BEC41F17409AB9CD1CD5A36A344E089E3B5AEB5B5F5B56CC7D5D6D69ED1
            D3D37305C72C67EFFCA6B6B6B645ACE7C5B48E957746779A48DA9694943C1BF0
            B19D298E52B655933C2C14273089842BD5AE00983A1F22D62E1A595D22A66CCF
            1625891B3DAB9A4A2E5DBC8E144C59331CA74426C5C5E8F841F6589A522970F4
            1137308964540A0198BA2702B0D6366514DE7E024CAE29F3BA25929F2A5B981A
            DC8A499148AF4BCC9E92F2A252A2C82B9609C0141A537605C08CE121D23E01A8
            9F0093C819BBC1B5F96526D6E6458D91EA493FA643D3F0F4CB259199D45AA4D0
            85A411C044E263CA00CC382602B0AE0F629D4D19563F02A627596316D224C318
            E95856825F53CACBCB578A8E81C9968C497086F8E235AE6C12295E636B0A3089
            445CE70130637A88B4FA9BEC87C02432A6C5246BCD678CAEF16295AC968F21C0
            2492397353488AD67D8665123059C313140033AE99733AFD39F653601209AD43
            1395EC45FEBAC7DB2B2A2A66082E9B1196CC968F41C024F2967E3489CEA0E595
            C65D7C4C0326AFFD0560C639738EB56B80D7EB463F06A627EDC64985EFD5B82A
            77718053E62E2F9E0C03A627EDE92BD1E904AD4C0326114F2F0A0033DF66CEF1
            CC120460FA92B2A03B9348F7567979F91277AD9C746364C2A415D5950E15A0F4
            6428303D29EF0D715B946B903E507A32119844ACCB7DE880D9D8D878DEFAF5EB
            E7E4BADAF4E9D357485884AE553367CE1CDFDEDEBE20D771274F9E7CBFB5B575
            31925BD012B5B5B573CACACA4EA53DA1A6A666F1EAD5ABB7B1DC8436FFE2104F
            7C24C8DBDCD959E88D5BF917F3D6EE0924478E1CF97377B1BE5243147359959E
            769E04BC0531C990F4CB25DF8BD4983163A6EFDCB9733AEF04AC50D924D20D4A
            3F4E646F559A037185E636CD6164095B9F8A7D11CD89205081C98700110141B6
            83BBBABADE708D3B515C46C814A5A55D5D5DDDE40103060CC976C2F1E3C77785
            3CD6F4F734CC263F7D09441389C4A46C0787BC5441BA2A16001304028140200A
            01304120100804A210001304028140200A01304120100804A210001304028140
            200A01304120100804A210001304028140200A01304120100804A21000130402
            8140200A01304120100804A210001304028140200A01304120100804A2502430
            37FEE45B96F3535111FEAFC839A8C87D8F82EF03BF3BEF51FAF7E41AC5C9939D
            F7E4BB62EFF7E4955AC67FF5A116EFBEEF3CDF6815177BC7BAF721FF8A53D74B
            DE3B79CDE2E077C5DEFDC94FC5C9EF43E71507C31CB876F224E4861D1F5E8CFC
            6B222F6EC545A9D4F2AE5BE4BD47699FFDF817A1B46350F03B4FB6F7B2C97F08
            F5DAFE77367E5F3A768EE51DFAD79D8F4DC5DF4F25DF3BC7A1E4F1B6FBDEF6DE
            BBE7FAD7C5EF7BEDE4456DE773AFFB536FF233F9CDF9EB7D46DEF72D632EB45A
            10080402813201F3DB360A8132084B140453006C61807A408B046FF26FF35997
            FDBBE5DD77FBAF1AEDA230D0FC6303F72E4EFD967A79D74EC13218CEF47824C3
            E6BC2D2E4EC6AB381D703EE8FDE38AFC142B2A2E0E1DEB9D5B940E533FFA81DF
            A380D9EBC292FCAF37F99D03310CB6D271D7FA47FF75C763163EB62909B8F4F3
            1C58FAE793CF81EF3D50A6BD7A03A08C7EE11F9BC75CD86C21100804026500E6
            8A2B6D0DB02447A601B3EDD70B6C80650A96E47D69550A98C7B7FFC8C23F36E9
            80A5F3C2C01C77D1220B81402010281A98FF4380A918961E30CF9CF1A0E5DD77
            C76FBE6FEB87254AC1CC305812E07DAAE6BA1430DF5E4ED2AA490E2CD3BB6423
            6049FE3657FDC3DD16028140205034305F5B7995AD1E96CEF59ACFB8F4879677
            DF9D2FDC6A032C53B0241F4F3935044CA74B164980A59D1998C81B17C5C0FCE2
            0F2C04028140A06860FE61D5776CF5B04C02F3F4AF3C6079F7DDF5C26D36C032
            054B72DC29A75D9F02E6B66516FEBE49132C9D1666F597EEB11008040281A281
            F9FA13573BD32E15C3D299F453FB4F8B2DEFBEED6B6FB7019681D9B20498A77F
            D7BFC2077F5A4AD2AA49132C1D60D65C7CAF85402010089419981A60E900F3B4
            2FFF9BE5DDB7FDC53B6CADB02461F73F9B074BF25BD91973D380697BB3644560
            89522DD42CB0246F9B6B2E01603228815F5332FCB611BFBA205C051D7F95F7A9
            C6AF8BDDF72FE25787E6F375CAD8F21A09CCFFFDE92C5B032CC9771898F75BDE
            7D3B7E7B870DB04CC1927C5F76660A987F797389659359B2A2B0B443C08C80A5
            07CC53FFF13E0BC955A2A1A1E1E993274F56E43AB0B8B8B8EDD8B1635BDBDADA
            DE419C0FCAD2A54BBFBD6AD5AA5B79023A6BD6ACFBE7CF9FFF339A38D5D6D6CE
            3972E4C80D070E1C181675C0B871E3DE3A71E2C4F2EEEEEE3534F1686C6C3CEF
            E5975F7E8CBCDFB265CB851C71778C4E5D5DDDE4BD7BF7CEC6611B1875506565
            E59E8F3FFEF801DA7085C3D6D9D9491DA760D8BC32C090C63C929E2F99EE5351
            5131A3B4B474EE9E3D7BCE8A3AA0BCBCFC83EAEAEAE7B66EDDBA16B197E5EAE1
            C387FFF2E0C183E7B89FE7E3D7329600E27C7E14E7D50D34E707F33797060C18
            D08DCBD76AC1F473D210BFA6D4D7D77F63E7CE9DD33395D7AAAAAAD777EFDEFD
            10651A26264E9CB88E3740F8B91B1FFE2E033067DBAA61E95E33CD20EFFEDD9D
            36C032054B079867A580796CEBA316F2C730915258BA0E0CD22A349274397E3D
            CB7A12316CD81835234663831F986DB8E09F457B7CE8DCB7A21E9A809C871C1B
            C395991EF0B008A0B0E15A902B1E13264C78121BD72BDD8F57E0D72F2883ED84
            091B969BB161399736AEC4A0979494DC4A63F84261630D1F915F0628D29847CA
            F225EA3E23468C589609C851C265F9255C96AF66B8CF3CFC5A1AF8CC0CCCD34E
            3BEDF91D3B767C85E6FC88FCCD2996F2139586384D9A325536A2E48273668E7B
            71D99A808A727E41F4C693049802B0F4A0971D96CEA49F9A4B82C0BCCB0658A6
            7BFA19F8D97929606E79D45987A90796CE30765A97B924A515626C6C0E8D1E3D
            FA40F0807DFBF68DC86480468D1AB57CFFFEFDF720CA873208CCA87B651345EB
            A7CF03490C2FBECFABDEE7C3870FD7471902DC22998F8D0BADD1A2055262F0E0
            C1D71D3D7A7461F88770B870CB6050544D7EECD8B1CFE016C32D881EE64EBAE2
            FC3A9B364F907A602ACB179AB426C67CC890216DD9EE450083D37E36A203746C
            C0CCF4CC647A46719A2CC269F238459CB2A621A9200F1D3A74B3601AE6B435D9
            44DDC2DCF4D435B67A583A80499B54B2E7A58536C012055CDB61607E6E7E0A98
            7F7CC4C2EC6BD2014B0F98C1495992E417E22C86D61FC3C080FC0206E4DCE08F
            3446DD53A885C9DA12CAA6040EFF9B21A341BABC9E0B85CB890B360CE38386A1
            A1A16113D6A44C17E70066A4F1712B180414514625B2765F5757F7486B6BEB4D
            946163CE13A416984AF325535A075A580723D2DAB95754594674791B670B3353
            F89C38E10AC6F09E9E9EFB43152FEEF2EA02779BA434F4CB1947AB3E52D1C0FC
            D935B67A58265B98C1650B7B5F6AB20196295892EF3E5D77837FE5A39B1E715B
            981A6099BC46F3E997A696FD4812ABB1741E146C90676083FC75EF4B5A03AD10
            98E1564C9451EE130FAFFB4E410BB34F6D1ADF87185AAAB11E6C88EEF00C1186
            C6060C8DF329C3E68BA175A112984AF325EA1EEE7001CD3833B9D765F8B5C4FB
            82B2756E2230D3E2852B0CDB3D68E6AA7011E1749E87D3D98F13C3904B9F34AC
            ADAD6D6A6B6B5B1471AC9F4F384E4FE1385DC59266518A04E6E6A7AFB535C0D2
            99251B5C18FFE775969D119669E7F50F5892F783FEE65F52C07CE3E1E42C590D
            B0EC7597959C3923E5584292788D650243F2C1203411C5C3AC0A98F8215D881F
            52F280D38EA7F8F140C9D6B3CC31CC040EC36A6FCCD2EDAA3A9D323CFE35C8C4
            15FC3A0D1BBBC5B461ABACACFC7D6767E779819F99E02E1B98AAF3851C878DFB
            3AAF45EE8E7D4E6648EB3E069F6298C17460A60190A21290D60BC050E108A6E1
            145CB1BB3EC784233DC0FCE3D3D7D91A60498EC5C04CB95EDBB7BED90658A620
            47CE1F343105CC23AF3F64E15F9A34C1921C97E6BA5092448C2531564FE087EB
            22F281E6415305CCA05191F53066BA3E45B8C3AD2A992DE95C619B838DDFFD9E
            F1A304883260AACE172427ADA3BA23B35DC77860B2A44BB05223908634D204CC
            9F5F6F6B8025392FCDB977E7CB8B6C80650A96E4FB41E7A48079F80FC4517D18
            98CA60E9B43083CEF16517624E63C964B0540193B146CD2C06A395D6E2913556
            C31836223F4F28BACB95015371BEA4B5E405D33AAD9595A32BB8908099166FD6
            497C8CD203CC2DFFF15D5B032C9D6525632F4A6D1FD5F5CA221B6019381FBF1F
            DC706300980F3AEB3035C1929CD33CFEAB0F5948AE448D659AD1CA355EA26B0C
            D3359E2B91A485D50C464B6BEB3243D83606C74089728C676A1BC3949C2F52D3
            3AD8D2AAAFAF7F7EF3E6CD33321C5A48C0D4595EF500732B06A606583A639863
            2EB42CEFBEFB37DC6DE72B2C538044D26049BE1F3CE926FF6EEFBDF6C3003095
            C392BCC7C07CD8427225C358D2CCB445EE3D94CD920D82DB53C04013711B691E
            60728E5DCA0A5B547AE4349A2A66C92ACC17D9694D7B3DD3819936692C5BB77C
            B0078063EC923B7DD502F33FE7DA1A60E90073F4F426CBBBEFBB2DF7D800CBC0
            F7F86FF9B937FB773CB471B165135FB21A6069272FDEFCD9AF3D6221B9920A4C
            57191FEA1030C98C49EA7558887102485864D2C9871F7EF87486A50659C503CC
            1CAD1469CA12B6B4D992590CA272C7058AF2C50F37E5F213EAEB45A465502603
            9365D66ADAB56966D30A2ABCAC6425E3F97DE21D09CC379F99676B8025F9AA79
            F4054160DE6BF781254A42AE3FC292FC1B72EEF7FCBB1E24C0B47B9B34C1D219
            C3FCDCE58F5A48AEE2042693286BA58970776494583D15D11AAD60B75E8EF066
            F3CF1996C80CDEB4BCC9309EA91A984E7C15E48BEC164B78CDA889C0CC5AC90C
            AF8BCCD5F216F060C5233D9E7EDE7C66BEE5430B15F581A57362109051ADBFA2
            A8F3923B8304BC08B5549EBFB0C5BB6FF7ABF759BEC3843EB04CBFA70731E77D
            B21717C3B2C887653AF0BCE35200747EF23F1787C09B3A26232CFD714B1782BD
            1E2C3DD8B8F0F3A0EA42340845F2EAEDED7B7E106A433F7F8BE5DDF6C0EFEF77
            BA647960E9DC8B0196BDEE2CD9BACB975848AE6418CB892525257FE8E9E9F9A4
            FB394E6012F98BB8B3F91325AAA2F485496B58686785E2DAFCC3B8367F234DBC
            058D1ECDF21F1DC074C282E4E68BF42E3ECA2103E35DE30594158205094C9099
            EAFEEFFB1C5FB23A60E92D2B39FB0A674B31992AA42ED928F92D396C1C2EE9E8
            E8B82C833F53298625382694CD887318412A4867382EAD4B3402C0BA80991626
            249E2FB2BBBFD3BAB0511E0393B6A51EBC36831B425EE9E9920599A9EE57EFC5
            2D4C770C533D2C9D31CCB3BFBECC921C8D4299F4432BC7505756562EEEECEC1C
            E77D599563513DCF1866B6C9163367CE1CDFDEDEBE2053200F1F3E3CD25BDF9A
            EB9E94614BABD484E21B0730C3E2C917EA724729E3C730C3FE57C33E6473B85E
            ECA3604F87A275B291E9AB74D20FC84CBDDB724F7296AC1E5892CFCD13BEB1DC
            921C0D6163191CB7CBE5C6CD00607A62F25414C3B212DAF1346A5FA3E1C5F981
            35775350FCC0F4C3C9902FB29744D002B87AE0C0815B3FF8E083C1EEE73827FD
            247025E335AF92C1B1165576A583EA5E4A81F97FBFBCD1A699E0931AB34C8D19
            32ED67A96682CFB4B233E7B690377FDDF9D854FC6743F258F327F84479F01971
            DEAD7E48F66FB8DB9D25CB0A4BD4078814B074F6C39CF04DE380C9B2E0DB2460
            F6093B9203CCB46E3D916E2EDAB462095B06181199024C279C94F992060BC12E
            45A6F5C42CC08B50352E231B711949D09C4F91BF691507C61D4A0A6F1DE6B6FF
            BAC9CE535892DFA7959DE10273D7E353F19F0DF90A4BF2B7E2EF6FF343D3F5CA
            DD49D7785A60E9FCDA3CF19B3FB25415621ED7788C2EC54C0326F5B47A96C911
            C116B748AD5D013089D220E3868F6CE8BDC2BDA709C0A49E3C252BAD1123386A
            6A6A9E6C6F6F77C2376CD8B0570E1D3A3407BFEDA0BC1753972ECD1875C40C64
            EA2DE8429EA954AEC5D405CC9BED3C8525B9C6B4534EFF6E0BF9F861FBE353F1
            E70DF90A4B726CC51752C0EC7C7951BAA71FA5B074CE6F3EE79F1FB354156256
            E7EB28B4DE8B66C712958E0B109DB3EE34D14E7A10F125CBB8D516735A89EEA4
            1274D8AEC2710152982F48AC75E587B12ADDC51E0D3444C6316503D38943B022
            946B4C5E451AA2DCF9AC07986F3DF73D3B76587AC7B1AFB39C76CA69D7B790AF
            4E74FC782AFEBC2175ADFC8225F93B72EAED7EA8F6AD6F4E01533D2C9D493FE7
            7CEB714BB490652AC40CC692775B2455C0F46BD88C70A29D15C9DC8A63744DA7
            336CCEB5336D142C1998CAF345425A73EDBA8342D02B2B2BFBC9F1E3C7EF43B9
            5B9969E39FC3870FFFE3C18307BF96ED3CDEF173867448DB4441240D735436F4
            00F3ED35B7D8790ACB24303FE302730F06262ADA905FB044A973F1E751D3EEF4
            43F6E775566AD28F62587ACB4AEABFF5634BB490652AC414C65274E35D55C08C
            9A019A6B0D9FAA493FFEF5AB422EE15C68ACC9152E14D80F5251D89CFB848D24
            9164602ACF97405CD23C0951187CA17D5DB1AA870C19F2E0FBEFBFEF2F65C901
            CD6AFCBA78D8B061971D3A742838292E67CB94658C5AA46B36D84225A270C41E
            9986B1EF87F9F69A7FB5F31496E4F769A79C7A5D0BF9E9C4DE1553F19F0DF90A
            4B725C62DA5D7EE8F6BED4E48F616A80A5E3E9A7E1DB3FB1440B59A6421CD8E4
            B88FF04370464F4FCF1519169BE7DA14D897A27598514636BCD66B277E7DC6FB
            2DBC7C2197811580521F977081A9FF5E9C88A6B8616E0A1FAF286C4EF8422D39
            E92D4CD5F9922DAD4979C6B6C5725DEEA5DD2BAAD2C7D1751E9E2DEBB5189F08
            1F88617A3686E935C1EF68C73E45C6A819F7070D4FB672D2109791251880EF48
            48433DEB30DF79BED1CE535892FFA67DAAC605E69F5704C630917C587A505404
            4BF2BEF2FC857E08F7BCB4D0D9405A132C1D604EBA7285C558C87289DBFB06AD
            979CA0443CFDE430E691C6D9D3A04183FE72ECD8B14F47FD46632845A0942D5C
            C4207DF4D147A5518BF65D0703B373A5AFA0B796B4FC573186A9325FC2F7AA8A
            70F4AEE85E9EC2E39154629928243A46CDB86597CA34D4E3E967FBAF1AED7C84
            A53B1B765A69D5B52DE4909E7D2BDD314CA40096D1EEEE64C2929C337A7A931F
            CADDBFBBCB4281FD3015C3D219C39C74D54A4BA0C04929C43CA0F4A41098444E
            1751542B2D93685B308250620E178B91130D5BB01B4F95F375D6F8734E3C71EE
            55515131033F2F56A84B3B52AC3E8523E474B5E296E5D5B865790ECD090CE39D
            8E44772B61382F2D0D3FF1894F34065BFB12D2500F30DB7EBDC0CE5358268139
            EEDA1672584F670A98F9084BF277CC8556009877FA937E34C0D26961FEED7756
            5902052E4A2C4EC03D89EC65C8733FD6FB3AF720DDC8D8389D8ACB5ABDF7C380
            01038E7FFCF1C76F6303B496E79A82F1F7C3856BEA137A7B7B6B25844B46D864
            C48D29FE12F325EBBDEAEAEA26979494D49D3C79B2C2FBA1B8B8B80DB792B6BA
            DD8CB2E2EB8073E8D0A1C3705CBE1C84E7C081038F6280B5ECD8B1639DFBD58B
            887E098A1F17C674093F67DCE522AABC72A6A1C8B34F44D725BBE337DFB7F313
            96CEF1D34AC7CE692187F6ECC7C0246398790A4BF21A7B51B31FDA8EDFDE6125
            9DAFD3C1D27BCF094B0798E75EFD842550E04020907A39F00C7C660524885219
            8079AB9DA7B024D79A5632DA05E6BBABA61621B4215F6149FE8DBB68911FE2F6
            176FB7F00F4D9A60496E09C0048140205791C0DCF5C26D767EC2323986595239
            BB859CF251F7AAA90879EB3051DEC1927CAEFAE2DD7EA877ADBDCDEF92D5004B
            A785F9F9593FB5E22EA420100864822281D9BEF6769B0696E49862B360990466
            C205E68127A622949AF4E32B4F60492E5AF5C51FF821DFF9C2AD2E30910E583A
            C09C3CFB492BEE420A02814026281A982FDE6EE7292C93C01CE502F36000989E
            B2C232003C0360493E577FE91E3FF43B7EF37D0C4CD4A409960E30FF6ECE5356
            DC85140402814C5024303B7E7B874D03CB24288B4D82A533E9A764E4AC1672FA
            47875C607A32149644BDBDBD91EEEE6A2EBED7CFA3B65F2FB0F04F4D3A60D99B
            3CAE79CA9C9F59711752100804324191C0DCFDBB3B6DB361E9DC2493BBBB699F
            AC8800A6C9B074FDC74679F0A9B9E4BE14307FD568F5DAC9EDBD34C0D2598739
            E59AA7ADB80B2908040299A022F14B804020100854F802608240201008442100
            260804028140140260824020100844210026080402814014FA7FEF788B68BB21
            81E70000000049454E44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 57.149660000000000000
          Width = 978.898270000000000000
          Height = 30.236240000000000000
          Fill.BackColor = cl3DLight
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.338590000000000000
          Top = 61.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'PO#')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 46.913420000000000000
          Top = 61.929190000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vendor')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 61.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Job#')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 199.535560000000000000
          Top = 61.929190000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Part')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 233.889920000000000000
          Top = 61.929190000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Job Name')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 369.630180000000000000
          Top = 61.929190000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Room')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 448.764070000000000000
          Top = 61.929190000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Brand')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 547.031850000000000000
          Top = 61.929190000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Model Number')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 704.992580000000000000
          Top = 61.929190000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Part Description')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 918.425790000000000000
          Top = 56.929190000000000000
          Width = 56.692950000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Order Quantity')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 136.283550000000000000
        Top = 260.787570000000000000
        Width = 980.410082000000000000
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 34.015770000000000000
          Width = 566.929500000000000000
          Height = 34.015770000000000000
          Frame.Typ = []
        end
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Top = 67.811070000000000000
          Width = 566.929500000000000000
          Height = 34.015770000000000000
          Frame.Typ = []
        end
        object Shape4: TfrxShapeView
          AllowVectorExport = True
          Top = 102.047310000000000000
          Width = 566.929500000000000000
          Height = 34.015770000000000000
          Frame.Typ = []
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 2.118120000000000000
          Top = 117.385900000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Date:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 2.118120000000000000
          Top = 83.370130000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Company:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 2.118120000000000000
          Top = 49.354360000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Signature:')
          ParentFont = False
        end
        object Shape5: TfrxShapeView
          AllowVectorExport = True
          Width = 566.929500000000000000
          Height = 34.015770000000000000
          Frame.Typ = []
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 2.118120000000000000
          Top = 15.338590000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Name Print:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 572.488560000000000000
          Top = 35.795300000000000000
          Width = 294.803340000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Signature is confirmation that all above items have been recieve' +
              'd undamaged')
          ParentFont = False
        end
      end
    end
  end
  object FDQuery1: TFDQuery
    Connection = dmApplianceInventory.conMPCS
    SQL.Strings = (
      'SELECT TOP 30'
      #9' D.ID'
      #9',D.PO_Num'
      #9',D.VendorID'
      #9',D.ModelNumber'
      #9',D.POPrice'
      #9',D.OrderQuantity'
      #9',ISNULL(D.POPrice,0) * ISNULL(D.OrderQuantity,0) AS ExtPrice'
      #9',D.OrderDate'
      #9',D.OrderBy'
      #9',D.InstallPrice'
      #9',D.FreightPrice'
      #9',D.Brand'
      #9',D.Room'
      #9',D.LoginDate'
      #9',D.LoginBy'
      #9',D.PartDescription'
      #9',D.AvailableFromFactory'
      #9',D.ScheduledDelivery'
      #9',D.DeliveryDate'
      #9',D.ScanInBy'
      #9',D.ScanInDate'
      #9',D.LocationIn'
      #9',D.ScanOutBy'
      #9',D.ScanOutDate'
      #9',D.LocationOut'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',V.CompanyName AS Vendor'
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name FROM PCJobData) J' +
        'D ON JD.ID = H.JobID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = D.VendorID'
      'WHERE H.ProductLineID = 2'
      '')
    Left = 352
    Top = 522
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsPickUp
    BCDToCurrency = False
    DataSetOptions = []
    Left = 768
    Top = 506
  end
end
