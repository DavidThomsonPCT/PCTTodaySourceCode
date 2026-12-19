object frmProductPage: TfrmProductPage
  Left = 1972
  Top = 126
  Caption = 'Product Page'
  ClientHeight = 804
  ClientWidth = 1092
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 39
    Width = 1092
    Height = 765
    Align = alClient
    Color = clCream
    ParentBackground = False
    TabOrder = 0
    object pnlLeft: TPanel
      Left = 1
      Top = 1
      Width = 510
      Height = 763
      Align = alLeft
      Caption = 'pnlLeft'
      TabOrder = 0
      object pnlImage: TJvCaptionPanel
        Left = 1
        Top = 208
        Width = 508
        Height = 554
        Align = alClient
        Buttons = []
        Caption = ''
        CaptionColor = clWhite
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clCream
        Locked = True
        OutlookLook = False
        Resizable = False
        TabOrder = 0
        object imgProduct: TcxImage
          Left = 1
          Top = 26
          TabStop = False
          Align = alClient
          Properties.FitMode = ifmProportionalStretch
          Properties.GraphicClassName = 'TdxSmartImage'
          TabOrder = 0
          Height = 521
          Width = 500
        end
      end
      object pnlBasicInfo: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 508
        Height = 207
        Align = alTop
        Buttons = []
        Caption = ''
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clCream
        Locked = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clDefault
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        OutlookLook = False
        ParentFont = False
        Resizable = False
        TabOrder = 1
        object Label6: TLabel
          Left = 11
          Top = 5
          Width = 113
          Height = 16
          Caption = 'Basic Information'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cxGrid12: TcxGrid
          Left = 1
          Top = 26
          Width = 500
          Height = 174
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clDefault
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          LookAndFeel.Kind = lfUltraFlat
          LookAndFeel.NativeStyle = False
          LookAndFeel.SkinName = 'Office2007Blue'
          object cxGridDBCardView1: TcxGridDBCardView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellDblClick = cxGridDBCardView1CellDblClick
            DataController.DataSource = dmProductCatalog.dsProduct
            DataController.KeyFieldNames = 'OPID'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.CardSizing = False
            OptionsCustomize.RowExpanding = False
            OptionsCustomize.RowFiltering = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.CardBorderSelection = False
            OptionsView.CardIndent = 7
            OptionsView.CardWidth = 479
            OptionsView.CellAutoHeight = True
            object cxGridDBCardViewRow8: TcxGridDBCardViewRow
              Caption = 'Product ID#'
              DataBinding.FieldName = 'OPID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow9: TcxGridDBCardViewRow
              DataBinding.FieldName = 'Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow10: TcxGridDBCardViewRow
              DataBinding.FieldName = 'Category'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow11: TcxGridDBCardViewRow
              DataBinding.FieldName = 'Description'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow12: TcxGridDBCardViewRow
              Caption = 'CabWare Term'
              DataBinding.FieldName = 'Terminology'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
          end
          object cxGridLevel12: TcxGridLevel
            GridView = cxGridDBCardView1
          end
        end
      end
    end
    object pnlDepartment: TJvCaptionPanel
      Left = 511
      Top = 1
      Width = 580
      Height = 763
      Align = alClient
      Buttons = []
      Caption = ''
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Color = clCream
      OutlookLook = False
      Resizable = False
      TabOrder = 1
      object lbDept: TLabel
        Left = 12
        Top = 6
        Width = 78
        Height = 16
        Caption = 'Department'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pnlPurchasing: TJvCaptionPanel
        Left = 1
        Top = 614
        Width = 572
        Height = 142
        Align = alBottom
        Buttons = []
        Caption = ''
        CaptionColor = clCream
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clCream
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        object Label4: TLabel
          Left = 6
          Top = 3
          Width = 76
          Height = 16
          Caption = 'Purchasing:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cxGrid2: TcxGrid
          Left = 1
          Top = 24
          Width = 376
          Height = 111
          Align = alLeft
          TabOrder = 0
          LookAndFeel.SkinName = 'Office2007Blue'
          object gvVendor: TcxGridDBCardView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dmProductCatalog.dsProduct
            DataController.KeyFieldNames = 'OPID'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.CardSizing = False
            OptionsCustomize.RowExpanding = False
            OptionsCustomize.RowFiltering = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.CardBorderSelection = False
            OptionsView.CardIndent = 7
            OptionsView.CardWidth = 334
            object gvVendorVendor: TcxGridDBCardViewRow
              Caption = 'Manufacturer'
              DataBinding.FieldName = 'Vendor'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object gvVendorVendorDescription: TcxGridDBCardViewRow
              Caption = 'Item Description'
              DataBinding.FieldName = 'VendorDescription'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object gvVendorVendorPartNum: TcxGridDBCardViewRow
              Caption = 'Mfg Part #'
              DataBinding.FieldName = 'VendorPartNum'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object gvVendorDist_LeadTime: TcxGridDBCardViewRow
              Caption = 'Distributor Lead Time'
              DataBinding.FieldName = 'Dist_LeadTime'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = gvVendor
          end
        end
        object cxGrid6: TcxGrid
          Left = 377
          Top = 24
          Width = 184
          Height = 111
          Align = alLeft
          TabOrder = 1
          LookAndFeel.SkinName = 'Office2007Blue'
          object gvPurchasing: TcxGridDBCardView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dmProductCatalog.dsProduct
            DataController.KeyFieldNames = 'OPID'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.CardSizing = False
            OptionsCustomize.RowExpanding = False
            OptionsCustomize.RowFiltering = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.CardBorderSelection = False
            OptionsView.CardIndent = 7
            OptionsView.CardWidth = 336
            object gvPurchasingStockItem: TcxGridDBCardViewRow
              Caption = 'PCT Stock Item'
              DataBinding.FieldName = 'StockItem'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow1: TcxGridDBCardViewRow
              Caption = 'PCT Retail Price (1)'
              DataBinding.FieldName = 'ListPrice'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow3: TcxGridDBCardViewRow
              Caption = 'UoM (1)'
              DataBinding.FieldName = 'UnitOfMeasure'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow2: TcxGridDBCardViewRow
              Caption = 'PCT Retail Price (2)'
              DataBinding.FieldName = 'ListPrice2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
            object cxGridDBCardViewRow4: TcxGridDBCardViewRow
              Caption = 'UoM (2)'
              DataBinding.FieldName = 'UnitOfMeasure2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Position.BeginsLayer = True
            end
          end
          object cxGridLevel5: TcxGridLevel
            GridView = gvPurchasing
          end
        end
      end
      object pnlTipsTricks: TJvCaptionPanel
        Left = 1
        Top = 456
        Width = 572
        Height = 158
        Align = alBottom
        Buttons = []
        Caption = ''
        CaptionColor = clCream
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clCream
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object Label3: TLabel
          Left = 6
          Top = 3
          Width = 86
          Height = 16
          Caption = 'Tips && Tricks:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object memTips: TcxDBRichEdit
          Left = 1
          Top = 24
          Align = alClient
          DataBinding.DataField = 'Tips'
          DataBinding.DataSource = dmProductCatalog.dsProduct
          ParentShowHint = False
          Properties.ReadOnly = True
          ShowHint = False
          TabOrder = 0
          Height = 127
          Width = 564
        end
      end
      object pnlRequirements: TJvCaptionPanel
        Left = 1
        Top = 266
        Width = 572
        Height = 190
        Align = alClient
        Buttons = []
        Caption = ''
        CaptionColor = clCream
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clCream
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object Label2: TLabel
          Left = 6
          Top = 4
          Width = 95
          Height = 16
          Caption = 'Requirements:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object memRequirements: TcxDBRichEdit
          Left = 1
          Top = 24
          Align = alClient
          DataBinding.DataField = 'Requirements'
          DataBinding.DataSource = dmProductCatalog.dsProduct
          ParentShowHint = False
          Properties.ReadOnly = True
          ShowHint = False
          TabOrder = 0
          Height = 159
          Width = 564
        end
      end
      object pnlProductDetails: TJvCaptionPanel
        Left = 1
        Top = 26
        Width = 572
        Height = 240
        Align = alTop
        Buttons = []
        Caption = ''
        CaptionColor = clCream
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Color = clCream
        OutlookLook = False
        Resizable = False
        TabOrder = 0
        object lblSpecSheet: TLabel
          Left = 435
          Top = 196
          Width = 112
          Height = 16
          Caption = 'Product Spec Sheet'
          Color = clCream
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsUnderline]
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          PopupMenu = pmOpenPDF
          ShowHint = True
          OnClick = lblSpecSheetClick
          OnMouseEnter = lblSpecSheetMouseEnter
          OnMouseLeave = lblSpecSheetMouseLeave
        end
        object Label1: TLabel
          Left = 6
          Top = 4
          Width = 104
          Height = 16
          Caption = 'Product Details:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object gbMaterial: TGroupBox
          Left = 9
          Top = 20
          Width = 125
          Height = 200
          Caption = 'Wood Species:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGrid3: TcxGrid
            Left = 2
            Top = 15
            Width = 121
            Height = 183
            Align = alClient
            TabOrder = 0
            LookAndFeel.NativeStyle = False
            LookAndFeel.SkinName = 'Coffee'
            object gvMaterial: TcxGridDBCardView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dmProductCatalog.dsWood
              DataController.KeyFieldNames = 'OptionsID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.CardSizing = False
              OptionsCustomize.RowExpanding = False
              OptionsCustomize.RowFiltering = False
              OptionsData.Deleting = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.CardBorderSelection = False
              OptionsView.CardIndent = 7
              OptionsView.CardWidth = 217
              OptionsView.EmptyRows = False
              object gvMaterialID: TcxGridDBCardViewRow
                DataBinding.FieldName = 'ID'
                DataBinding.IsNullValueType = True
                Visible = False
                Position.BeginsLayer = True
              end
              object gvMaterialOptionsID: TcxGridDBCardViewRow
                DataBinding.FieldName = 'OptionsID'
                DataBinding.IsNullValueType = True
                Visible = False
                Position.BeginsLayer = True
              end
              object gvMaterialWood: TcxGridDBCardViewRow
                DataBinding.FieldName = 'Wood'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxTextEditProperties'
                Position.BeginsLayer = True
                IsCaptionAssigned = True
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = gvMaterial
            end
          end
        end
        object gbFinish: TGroupBox
          Left = 152
          Top = 20
          Width = 125
          Height = 200
          Caption = 'Finish:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGrid5: TcxGrid
            Left = 2
            Top = 15
            Width = 121
            Height = 183
            Align = alClient
            TabOrder = 0
            LookAndFeel.SkinName = 'Coffee'
            object gvFinish: TcxGridDBCardView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dmProductCatalog.dsFinish
              DataController.KeyFieldNames = 'OptionsID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.CardSizing = False
              OptionsCustomize.RowExpanding = False
              OptionsCustomize.RowFiltering = False
              OptionsData.Deleting = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.CardBorderSelection = False
              OptionsView.CardIndent = 7
              OptionsView.CardWidth = 217
              OptionsView.EmptyRows = False
              object gvFinishID: TcxGridDBCardViewRow
                DataBinding.FieldName = 'ID'
                DataBinding.IsNullValueType = True
                Visible = False
                Position.BeginsLayer = True
              end
              object gvFinishOptionsID: TcxGridDBCardViewRow
                DataBinding.FieldName = 'OptionsID'
                DataBinding.IsNullValueType = True
                Visible = False
                Position.BeginsLayer = True
              end
              object gvFinishFinish: TcxGridDBCardViewRow
                DataBinding.FieldName = 'Finish'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxTextEditProperties'
                Position.BeginsLayer = True
                IsCaptionAssigned = True
              end
            end
            object cxGridLevel4: TcxGridLevel
              GridView = gvFinish
            end
          end
        end
        object gbMeasurements: TGroupBox
          Left = 295
          Top = 20
          Width = 257
          Height = 93
          Caption = 'Dimensions:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object cxGrid4: TcxGrid
            Left = 2
            Top = 15
            Width = 253
            Height = 76
            Align = alClient
            TabOrder = 0
            LookAndFeel.SkinName = 'Coffee'
            object gvMeasurements: TcxGridDBCardView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dmProductCatalog.dsProduct
              DataController.KeyFieldNames = 'OPID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.CardSizing = False
              OptionsCustomize.RowExpanding = False
              OptionsCustomize.RowFiltering = False
              OptionsData.Deleting = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.CardBorderSelection = False
              OptionsView.CardIndent = 7
              OptionsView.CardWidth = 215
              OptionsView.EmptyRows = False
              object gvMeasurementsHeight: TcxGridDBCardViewRow
                DataBinding.FieldName = 'Height'
                DataBinding.IsNullValueType = True
                Position.BeginsLayer = True
              end
              object gvMeasurementsWidth: TcxGridDBCardViewRow
                DataBinding.FieldName = 'Width'
                DataBinding.IsNullValueType = True
                Position.BeginsLayer = True
              end
              object gvMeasurementsDepth: TcxGridDBCardViewRow
                DataBinding.FieldName = 'Depth'
                DataBinding.IsNullValueType = True
                Position.BeginsLayer = True
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = gvMeasurements
            end
          end
        end
        object edhyperlink: TcxDBHyperLinkEdit
          Left = 379
          Top = 169
          DataBinding.DataField = 'Hyperlink'
          DataBinding.DataSource = dmProductCatalog.dsProduct
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.Prefix = ''
          TabOrder = 3
          OnEditing = edhyperlinkEditing
          Width = 165
        end
      end
    end
  end
  object pnlPageControl: TPanel
    Left = 0
    Top = 0
    Width = 1092
    Height = 39
    Align = alTop
    TabOrder = 1
    object TabControl1: TTabControl
      Left = 1
      Top = 1
      Width = 192
      Height = 37
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      HotTrack = True
      Images = dmProductCatalog.imgLst2
      MultiLine = True
      ParentFont = False
      TabOrder = 0
      Tabs.Strings = (
        'Sales'
        'Engineering')
      TabIndex = 0
      OnChange = TabControl1Change
    end
    object ToolBar1: TToolBar
      Left = 193
      Top = 1
      Width = 1090
      Height = 37
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductCatalog.imgList
      TabOrder = 1
      Transparent = True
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
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 47
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 370
    Top = 324
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Panel1
      PageNumberFormat = pnfNumeral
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Product Page')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44799.465535069440000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object pmOpenPDF: TPopupMenu
    Left = 944
    Top = 328
    object open1: TMenuItem
      Caption = 'Open'
      OnClick = open1Click
    end
  end
end
