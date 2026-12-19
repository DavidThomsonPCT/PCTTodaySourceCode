object frmWOForm: TfrmWOForm
  Left = 868
  Top = 54
  Caption = 'Customer Service Workorder Form'
  ClientHeight = 868
  ClientWidth = 697
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = mmWO
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 697
    Height = 39
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 695
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmWorkorder.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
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
        dxPrinter = prtPage
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 49
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = prtPage
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnBarCodes: TToolButton
        Left = 98
        Top = 0
        Caption = 'BarCodes'
        ImageIndex = 34
        OnClick = btnBarCodesClick
      end
      object ToolButton3: TToolButton
        Left = 139
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 35
        Style = tbsSeparator
      end
      object btnScanningFiles: TToolButton
        Left = 147
        Top = 0
        Caption = 'Create Scanning Files'
        ImageIndex = 35
        Visible = False
        OnClick = btnScanningFilesClick
      end
    end
  end
  object pnlHeader: TPanel
    Left = 0
    Top = 39
    Width = 697
    Height = 173
    Align = alTop
    TabOrder = 1
    object Label8: TLabel
      Left = 167
      Top = 1
      Width = 348
      Height = 25
      Alignment = taCenter
      Caption = 'Customer Service Work Order'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 25
      Top = 31
      Width = 29
      Height = 13
      Caption = 'WO #'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 26
      Top = 56
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label5: TLabel
      Left = 13
      Top = 81
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object Label3: TLabel
      Left = 184
      Top = 56
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label6: TLabel
      Left = 176
      Top = 81
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object Label4: TLabel
      Left = 464
      Top = 56
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object Label7: TLabel
      Left = 492
      Top = 81
      Width = 19
      Height = 13
      Caption = 'City'
    end
    object Label11: TLabel
      Left = 486
      Top = 31
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Class'
    end
    object cxLabel10: TcxLabel
      Left = 50
      Top = 125
      AutoSize = False
      Caption = 'Main:'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 7
      Transparent = True
      Height = 17
      Width = 39
      AnchorX = 89
    end
    object cxGrid7: TcxGrid
      Left = 98
      Top = 106
      Width = 515
      Height = 40
      TabOrder = 8
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvCustomerService: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsCS
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.FocusRect = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        Preview.AutoHeight = False
        object cxGridDBColumn7: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn8: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn10: TcxGridDBColumn
          Caption = 'Office #'
          DataBinding.FieldName = 'Phone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn11: TcxGridDBColumn
          Caption = 'Cell #'
          DataBinding.FieldName = 'Cell'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvCustomerServiceHomePhone: TcxGridDBColumn
          Caption = 'Home #'
          DataBinding.FieldName = 'HomePhone'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object cxGridLevel6: TcxGridLevel
        GridView = gvCustomerService
      end
    end
    object edPartsNeededHeader: TcxDBTextEdit
      Left = 5
      Top = 149
      DataBinding.DataField = 'woPartsNeededHeader'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.TextColor = clRed
      StyleHot.TextColor = clRed
      TabOrder = 9
      Width = 681
    end
    object edWoNum: TcxDBTextEdit
      Left = 60
      Top = 29
      DataBinding.DataField = 'wonum'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 75
    end
    object edJobNum: TcxDBTextEdit
      Left = 60
      Top = 54
      DataBinding.DataField = 'jobnum'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 75
    end
    object edStreetNum: TcxDBTextEdit
      Left = 60
      Top = 79
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object edContractor: TcxDBTextEdit
      Left = 242
      Top = 54
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 208
    end
    object edStreetName: TcxDBTextEdit
      Left = 242
      Top = 79
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 208
    end
    object edJobName: TcxDBTextEdit
      Left = 517
      Top = 54
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 169
    end
    object edJobLocation: TcxDBTextEdit
      Left = 517
      Top = 79
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 169
    end
    object edtwoclass: TcxDBTextEdit
      Left = 517
      Top = 29
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 169
    end
  end
  object pnlDetail: TPanel
    Left = 0
    Top = 236
    Width = 697
    Height = 304
    Align = alTop
    TabOrder = 2
    DesignSize = (
      697
      304)
    object cxGrid2: TcxGrid
      Left = 5
      Top = 1
      Width = 677
      Height = 299
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvPartsNeeded: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmWorkorder.dsPartsNeeded
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        object gvPartsNeededCheckbox: TcxGridDBColumn
          DataBinding.FieldName = 'Checkbox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 20
          IsCaptionAssigned = True
        end
        object gvPartsNeededQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsNeededCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object gvPartsNeededwoPartsNeeded: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 295
        end
        object gvPartsNeededLocationCode: TcxGridDBColumn
          Caption = 'Bin#'
          DataBinding.FieldName = 'LocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsNeededWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object gvPartsNeededFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvPartsNeeded
      end
    end
  end
  object pnlTrailer: TPanel
    Left = 0
    Top = 540
    Width = 697
    Height = 328
    Align = alClient
    TabOrder = 4
    DesignSize = (
      697
      328)
    object cxGrid1: TcxGrid
      Left = 5
      Top = 3
      Width = 677
      Height = 302
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvRepairInstructions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmWorkorder.dsInstructions
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        object gvRepairInstructionsCheckbox: TcxGridDBColumn
          DataBinding.FieldName = 'Checkbox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 20
          IsCaptionAssigned = True
        end
        object gvRepairInstructionsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 636
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = gvRepairInstructions
      end
    end
  end
  object pnlWritten: TPanel
    Left = 0
    Top = 212
    Width = 697
    Height = 24
    Align = alTop
    TabOrder = 3
    object Label9: TLabel
      Left = 79
      Top = 4
      Width = 51
      Height = 13
      Caption = 'Written By'
    end
    object Label10: TLabel
      Left = 368
      Top = 4
      Width = 68
      Height = 13
      Caption = 'Manager Auth'
    end
    object edWrittenBy2: TcxDBTextEdit
      Left = 136
      Top = 1
      DataBinding.DataField = 'WorkOrder_Written_By'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edManagerAuth: TcxDBTextEdit
      Left = 442
      Top = 1
      DataBinding.DataField = 'woManagerAuth'
      DataBinding.DataSource = dmWorkorder.dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
  end
  object PrinterLink: TdxComponentPrinter
    CurrentLink = PrinterLinkLink1
    Version = 0
    Left = 568
    Top = 10
    PixelsPerInch = 96
    object PrinterLinkLink1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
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
      ReportDocument.CreationDate = 45692.305256041670000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object frxWOLabels: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43486.629033159700000000
    ReportOptions.LastChange = 43622.472229016200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 192
    Top = 320
    Datasets = <
      item
        DataSet = frxDBWOBarCode
        DataSetName = 'frxDBWOBarCode'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 114.300000000000000000
      PaperHeight = 20.320000000000000000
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
        Height = 110.400000000000000000
        Top = 16.000000000000000000
        Width = 422.400272800000000000
        DataSet = frxDBWOBarCode
        DataSetName = 'frxDBWOBarCode'
        RowCount = 0
        object bcID: TfrxBarCodeView
          AllowVectorExport = True
          Left = 269.400000000000000000
          Top = -1.000000000000000000
          Width = 99.600000000000000000
          Height = 38.400000000000000000
          AutoSize = False
          BarType = bcCode39
          Expression = '<frxDBWOBarCode."ID">'
          Frame.Typ = []
          Rotation = 0
          TestLine = False
          Text = '12345'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.106666666666667000
          ColorBar = clBlack
          BarcodeText.TextSettings.BarTextPos = btpBottom
          BarcodeText.SupSettings.BarTextPos = btpTop
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = -4.000000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Job#:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = 14.400000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'WO#:')
          ParentFont = False
        end
        object frxJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 38.600000000000000000
          Top = -4.000000000000000000
          Width = 67.200000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."JobNumPart"]')
          ParentFont = False
        end
        object frxWoNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 38.600000000000000000
          Top = 14.400000000000000000
          Width = 57.600000000000000000
          Height = 19.200000000000000000
          DataField = 'wonum'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."wonum"]')
          ParentFont = False
        end
        object frxJob_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 96.400000000000000000
          Top = -4.000000000000000000
          Width = 201.600000000000000000
          Height = 19.200000000000000000
          DataField = 'Job_Name'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Job_Name"]')
          ParentFont = False
        end
        object frxParts: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = 33.600000000000000000
          Width = 364.800000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Parts"]')
          ParentFont = False
          WordWrap = False
        end
        object frxDBWOBarCodeQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 153.600000000000000000
          Top = 14.400000000000000000
          Width = 48.000000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Quantity"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 123.600000000000000000
          Top = 14.400000000000000000
          Width = 28.800000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qty:')
          ParentFont = False
        end
      end
    end
  end
  object frxDBWOBarCode: TfrxDBDataset
    UserName = 'frxDBWOBarCode'
    CloseDataSource = False
    FieldAliases.Strings = (
      'wonum=wonum'
      'ID=ID'
      'Quantity=Quantity'
      'Parts=Parts'
      'JobNum=JobNum'
      'Part=Part'
      'JobNumPart=JobNumPart'
      'Job_Name=Job_Name')
    DataSource = dmWorkorder.dsWOBarCode
    BCDToCurrency = False
    DataSetOptions = []
    Left = 192
    Top = 368
  end
  object qryCompleted: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' WI.ID'#13#10#9',WI.wonum'#13#10#9',WI.JobNum, WI.Part'#13#10#9',CASE WHEN ' +
      'LEN(WI.Part) = 0 THEN CAST(WI.JobNum AS VARCHAR(10)) ELSE CAST(W' +
      'I.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(WI.Part AS VARCHAR(10)) EN' +
      'D AS JobNumPart'#13#10#9',WI.Parts'#13#10#9',WI.Quantity'#13#10#9',WO.stage'#13#10#9',WC.Com' +
      'pletedDate'#13#10#9',WC.CompletedBy'#13#10#9',WC.CompletedQty'#13#10#9',WC.LocationCo' +
      'de'#13#10#9',WO.woJobID AS JobID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',S' +
      'C.WOScannedComment'#13#10#9',WD.ShippedDate'#13#10#9',WD.ShippedBy'#13#10#9',WD.Shipp' +
      'edQty'#13#10'FROM workorder WO'#13#10#9'INNER JOIN workorder_instructions WI ' +
      'ON WI.wonum = WO.wonum'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = wo.w' +
      'oJobID'#13#10#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = WI.' +
      'ID'#13#10#9'LEFT OUTER JOIN Workorder_Ship  WD ON WD.WOID = WI.ID'#13#10#9'LEF' +
      'T OUTER JOIN Workorder_Scanned_Comment SC ON SC.WOID = WI.ID'#13#10'WH' +
      'ERE WO.Stage IN ('#39'1 - Customer Requests'#39','#39'2 - Processing'#39','#39'3 - M' +
      'anufacturing'#39')'#13#10#9'AND ISNULL(WI.Quantity,0) <> 0 AND LEN(Parts) >' +
      ' 0'#13#10#9'AND ISNULL(WD.ShippedQty,0) < WI.Quantity'
    Parameters = <>
    Left = 312
    Top = 273
  end
  object dspCompleted: TDataSetProvider
    DataSet = qryCompleted
    Left = 312
    Top = 321
  end
  object cdsCompleted: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCompleted'
    Left = 312
    Top = 377
  end
  object dsCompleted: TDataSource
    DataSet = cdsCompleted
    Left = 312
    Top = 433
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel|*.xlsx|All Files|*.*'
    Left = 520
    Top = 312
  end
  object mmWO: TMainMenu
    Left = 192
    Top = 432
    object File1: TMenuItem
      Caption = 'File'
      object IniFile1: TMenuItem
        Caption = 'IniFile'
        OnClick = IniFile1Click
      end
    end
  end
  object prtPage: TdxComponentPrinter
    CurrentLink = prtPageLink1
    Version = 0
    Left = 632
    Top = 9
    PixelsPerInch = 96
    object prtPageLink1: TdxCompositionReportLink
      Active = True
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
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45692.305256041670000000
      ReportDocument.IsCaptionAssigned = True
      Items = <
        item
          ReportLink = prtHeaderLink
          BuiltInCompositionItem = True
        end
        item
          ReportLink = prtWrittenBy
          BuiltInCompositionItem = True
        end
        item
          ReportLink = prtDetailLink
          BuiltInCompositionItem = True
        end
        item
          ReportLink = prtTrailer
          BuiltInCompositionItem = True
        end>
      StartEachItemFromNewPage = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object prtHeaderLink: TdxCustomContainerReportLink
      Active = True
      Component = pnlHeader
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45692.305256041670000000
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object prtWrittenBy: TdxCustomContainerReportLink
      Active = True
      Component = pnlWritten
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45692.305256041670000000
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object prtDetailLink: TdxGridReportLink
      Active = True
      Component = cxGrid2
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45692.305256041670000000
      OptionsOnEveryPage.Footers = False
      OptionsOnEveryPage.Caption = False
      OptionsOnEveryPage.FilterBar = False
      OptionsView.Footers = False
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object prtTrailer: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45692.305256041670000000
      TimeFormat = 0
      OptionsOnEveryPage.Footers = False
      OptionsOnEveryPage.Caption = False
      OptionsOnEveryPage.FilterBar = False
      OptionsView.Footers = False
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryCS: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT LC.*'#13#10'FROM Leads_Contacts LC'#13#10#9'INNER JOIN (SELECT ID, Rol' +
      'e_CustomerService FROM PCJobData) JD ON JD.Role_CustomerService ' +
      '= LC.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 80
    Top = 288
  end
  object dsCS: TDataSource
    DataSet = qryCS
    Left = 80
    Top = 344
  end
end
