object frmImport: TfrmImport
  Left = 0
  Top = 0
  Caption = 'Import'
  ClientHeight = 779
  ClientWidth = 1118
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlMain: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1118
    Height = 738
    Align = alClient
    Buttons = []
    Caption = 'Copy & Paste to Import'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1114
    ExplicitHeight = 737
    object pnlImportText: TPanel
      Left = 1
      Top = 24
      Width = 1110
      Height = 265
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 1106
      object mImport: TMemo
        Left = 1
        Top = 1
        Width = 1108
        Height = 263
        Align = alClient
        Lines.Strings = (
          
            'Arizona Tile'#9'Arizona Tile'#9'Grey Blate Matte Slab'#9'3D GREY BLADE MA' +
            'TTE,12X22'#9'Grey'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99' +
            ' '#9' $               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000' +
            #9'22.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $           ' +
            ' 99.07 '#9#9#9#9#9#9#9'8/1/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'Grey Matte Slab'#9'3D GREY MATTE,12X22'#9'Gr' +
            'ey'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99 '#9' $        ' +
            '       3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000'#9'22.0000'#9#9'0.' +
            '5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $            99.07 '#9#9#9#9#9 +
            #9#9'8/2/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'Ribbon Matte Slab'#9'3D GREY RIBBON MATTE' +
            ',12X22'#9'Grey'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99 '#9' ' +
            '$               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000'#9'22' +
            '.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $            99' +
            '.07 '#9#9#9#9#9#9#9'8/3/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'Grey Twist Matte Slab'#9'3D GREY TWIST MA' +
            'TTE,12X22'#9'Grey'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99' +
            ' '#9' $               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000' +
            #9'22.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $           ' +
            ' 99.07 '#9#9#9#9#9#9#9'8/4/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'Grey Wave Matte Slab'#9'3D GREY WAVE MATT' +
            'E,12X22'#9'Grey'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99 '#9 +
            ' $               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000'#9'2' +
            '2.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $            9' +
            '9.07 '#9#9#9#9#9#9#9'8/5/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'White Blade Matte Slab'#9'3D WHITE BLADE ' +
            'MATTE,12X22'#9'White'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5' +
            '.99 '#9' $               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0' +
            '000'#9'22.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $        ' +
            '    99.07 '#9#9#9#9#9#9#9'8/6/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'White Matte Slab'#9'3D WHITE MATTE,12X22'#9 +
            'White'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99 '#9' $     ' +
            '          3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000'#9'22.0000'#9 +
            #9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $            99.07 '#9#9 +
            #9#9#9#9#9'8/7/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'White Ribbon Slab'#9'3D WHITE RIBBON MATT' +
            'E,12X22'#9'White'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5.99 ' +
            #9' $               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0000'#9 +
            '22.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $            ' +
            '99.07 '#9#9#9#9#9#9#9'8/8/2023'
          
            'Arizona Tile'#9'Arizona Tile'#9'White Twist matte Slab'#9'3D WHITE TWIST ' +
            'MATTE,12X22'#9'White'#9'Tile'#9'Stone Tile'#9'SF'#9'Material'#9' $               5' +
            '.99 '#9' $               3.99 '#9'Waste Add-on'#9'Rectangle'#9'20.0000%'#9'12.0' +
            '000'#9'22.0000'#9#9'0.5000'#9#9'Yes'#9'16.5402'#9' $            65.99 '#9' $        ' +
            '    99.07 '#9#9#9#9#9#9#9'8/9/2023'
          #9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9'8/10/2023')
        ScrollBars = ssBoth
        TabOrder = 0
        WordWrap = False
        ExplicitWidth = 1104
      end
    end
    object pnlButton: TPanel
      Left = 1
      Top = 289
      Width = 1110
      Height = 41
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 1106
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 1108
        Height = 39
        Align = alLeft
        ButtonHeight = 41
        ButtonWidth = 41
        Caption = 'ToolBar1'
        Images = dmMeasureSquareProducts.ButtonImageList
        TabOrder = 0
        ExplicitLeft = 2
        ExplicitTop = 2
        object btnSave: TToolButton
          Left = 0
          Top = 0
          Action = acSave
        end
        object ToolButton2: TToolButton
          Left = 41
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 1
          Style = tbsSeparator
        end
        object btnCancel: TToolButton
          Left = 49
          Top = 0
          Action = acCancel
        end
        object ToolButton1: TToolButton
          Left = 90
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 14
          Style = tbsSeparator
        end
      end
    end
    object pnlGrid: TPanel
      Left = 1
      Top = 330
      Width = 1110
      Height = 401
      Align = alClient
      TabOrder = 2
      ExplicitWidth = 1106
      ExplicitHeight = 400
      object grdImport: TcxGrid
        Left = 1
        Top = 1
        Width = 1108
        Height = 399
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 1104
        ExplicitHeight = 398
        object tvImport: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsmemImport
          DataController.KeyFieldNames = 'RecId'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvImportVendor
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsSelection.InvertSelect = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMeasureSquareProducts.styOddRow
          object tvImportRecId: TcxGridDBColumn
            DataBinding.FieldName = 'RecId'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportVendor: TcxGridDBColumn
            DataBinding.FieldName = 'Vendor'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportVendorStylesGetContentStyle
            Width = 100
          end
          object tvImportManufacturer: TcxGridDBColumn
            DataBinding.FieldName = 'Manufacturer'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportManufacturerStylesGetContentStyle
            Width = 100
          end
          object tvImportProductNameSku: TcxGridDBColumn
            Caption = 'Product Name/Sku'
            DataBinding.FieldName = 'ProductNameSku'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportProductNameSkuStylesGetContentStyle
            Width = 200
          end
          object tvImportDescription: TcxGridDBColumn
            DataBinding.FieldName = 'Description'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 200
          end
          object tvImportColor: TcxGridDBColumn
            DataBinding.FieldName = 'Color'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportMeasureSquareType: TcxGridDBColumn
            Caption = 'Measure Square Type'
            DataBinding.FieldName = 'MeasureSquareType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportMeasureSquareTypeStylesGetContentStyle
            Width = 55
          end
          object tvImportMaterialType: TcxGridDBColumn
            Caption = 'Material Type'
            DataBinding.FieldName = 'MaterialType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportMaterialTypeStylesGetContentStyle
            Width = 55
          end
          object tvImportUnitofMeasure: TcxGridDBColumn
            Caption = 'Unit of Measure'
            DataBinding.FieldName = 'UnitofMeasure'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportUnitofMeasureStylesGetContentStyle
            Width = 55
          end
          object tvImportTrade: TcxGridDBColumn
            DataBinding.FieldName = 'Trade'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportTradeStylesGetContentStyle
            Width = 55
          end
          object tvImportSalesPrice: TcxGridDBColumn
            Caption = 'Sales Price per Unit of Measure'
            DataBinding.FieldName = 'SalesPrice'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvImportCostPrice: TcxGridDBColumn
            Caption = 'Cost Price per Unit of Measure'
            DataBinding.FieldName = 'CostPrice'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvImportCalculationMethod: TcxGridDBColumn
            Caption = 'Calculation Method'
            DataBinding.FieldName = 'CalculationMethod'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportCalculationMethodStylesGetContentStyle
            Width = 78
          end
          object tvImportShape: TcxGridDBColumn
            DataBinding.FieldName = 'Shape'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvImportShapeStylesGetContentStyle
            Width = 55
          end
          object tvImportWasteAddon: TcxGridDBColumn
            Caption = 'Waste Add on %'
            DataBinding.FieldName = 'WasteAddon'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportLength: TcxGridDBColumn
            DataBinding.FieldName = 'Length'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportHeight: TcxGridDBColumn
            DataBinding.FieldName = 'Height'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportPieceLength: TcxGridDBColumn
            Caption = 'Piece Length'
            DataBinding.FieldName = 'PieceLength'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportSoldByBox: TcxGridDBColumn
            Caption = 'Sell By Box'
            DataBinding.FieldName = 'SellByBox'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportUnitsPerBox: TcxGridDBColumn
            Caption = 'Units per Box'
            DataBinding.FieldName = 'UnitsPerBox'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportBoxSalesPrice: TcxGridDBColumn
            Caption = 'Box Sales Price'
            DataBinding.FieldName = 'BoxSalesPrice'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvImportBoxCostPrice: TcxGridDBColumn
            Caption = 'Box Cost Price'
            DataBinding.FieldName = 'BoxCostPrice'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvImportMinPlankLength: TcxGridDBColumn
            Caption = 'Min Plank Length'
            DataBinding.FieldName = 'MinPlankLength'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportMaxPlankLength: TcxGridDBColumn
            Caption = 'Max Plank Length'
            DataBinding.FieldName = 'MaxPlankLength'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportHorizontalRepeat: TcxGridDBColumn
            Caption = 'Horizontal Repeat'
            DataBinding.FieldName = 'HorizontalRepeat'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportHorizontalDrop: TcxGridDBColumn
            Caption = 'Horizontal Drop'
            DataBinding.FieldName = 'HorizontalDrop'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportVerticalRepeat: TcxGridDBColumn
            Caption = 'Vertical Repeat'
            DataBinding.FieldName = 'VerticalRepeat'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportVerticalDrop: TcxGridDBColumn
            Caption = 'Vertical Drop'
            DataBinding.FieldName = 'VerticalDrop'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 76
          end
          object tvImportPriceExpirationDate: TcxGridDBColumn
            Caption = 'Price Expiration Date'
            DataBinding.FieldName = 'PriceExpirationDate'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvImportiTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'iTypeID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiMaterialTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'iMaterialTypeID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiTradeID: TcxGridDBColumn
            DataBinding.FieldName = 'iTradeID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiUOMID: TcxGridDBColumn
            DataBinding.FieldName = 'iUOMID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiCalcMethodID: TcxGridDBColumn
            DataBinding.FieldName = 'iCalcMethodID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiShapeID: TcxGridDBColumn
            DataBinding.FieldName = 'iShapeID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiVendorID: TcxGridDBColumn
            DataBinding.FieldName = 'iVendorID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiManufacturerID: TcxGridDBColumn
            DataBinding.FieldName = 'iManufacturerID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportiSKU: TcxGridDBColumn
            DataBinding.FieldName = 'iSKU'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportcSalesPrice: TcxGridDBColumn
            DataBinding.FieldName = 'cSalesPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportcCostPrice: TcxGridDBColumn
            DataBinding.FieldName = 'cCostPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportcBoxSalesPrice: TcxGridDBColumn
            DataBinding.FieldName = 'cBoxSalesPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportcBoxCostPrice: TcxGridDBColumn
            DataBinding.FieldName = 'cBoxCostPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvImportfWasteAddon: TcxGridDBColumn
            DataBinding.FieldName = 'fWasteAddon'
            Visible = False
            Width = 55
          end
          object tvImportfWidth: TcxGridDBColumn
            DataBinding.FieldName = 'fWidth'
            Visible = False
            Width = 55
          end
          object tvImportfLength: TcxGridDBColumn
            DataBinding.FieldName = 'fLength'
            Visible = False
            Width = 55
          end
          object tvImportfHeight: TcxGridDBColumn
            DataBinding.FieldName = 'fHeight'
            Visible = False
            Width = 55
          end
          object tvImportfPieceLength: TcxGridDBColumn
            DataBinding.FieldName = 'fPieceLength'
            Visible = False
            Width = 55
          end
          object tvImportbSellByBox: TcxGridDBColumn
            DataBinding.FieldName = 'bSellByBox'
            Visible = False
            Width = 55
          end
          object tvImportfThinkness: TcxGridDBColumn
            DataBinding.FieldName = 'fThinkness'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 55
          end
          object tvImportfUnitsPerBox: TcxGridDBColumn
            DataBinding.FieldName = 'fUnitsPerBox'
            Visible = False
            Width = 55
          end
          object tvImportfHorizontalRepeat: TcxGridDBColumn
            DataBinding.FieldName = 'fHorizontalRepeat'
            Visible = False
            Width = 55
          end
          object tvImportfHorizontalDrop: TcxGridDBColumn
            DataBinding.FieldName = 'fHorizontalDrop'
            Visible = False
            Width = 55
          end
          object tvImportfVerticalRepeat: TcxGridDBColumn
            DataBinding.FieldName = 'fVerticalRepeat'
            Visible = False
            Width = 55
          end
          object tvImportfVerticalDrop: TcxGridDBColumn
            DataBinding.FieldName = 'fVerticalDrop'
            Visible = False
            Width = 55
          end
          object tvImportfMinLength: TcxGridDBColumn
            DataBinding.FieldName = 'fMinLength'
            Visible = False
            Width = 55
          end
          object tvImportfMaxLength: TcxGridDBColumn
            DataBinding.FieldName = 'fMaxLength'
            Visible = False
            Width = 55
          end
        end
        object lvImport: TcxGridLevel
          GridView = tvImport
        end
      end
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1118
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1114
    object btnImport: TButton
      Left = 16
      Top = 10
      Width = 107
      Height = 25
      Action = acImport
      TabOrder = 0
    end
  end
  object memImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 288
    Top = 96
    object memImportVendor: TStringField
      FieldName = 'Vendor'
      Size = 250
    end
    object memImportManufacturer: TStringField
      FieldName = 'Manufacturer'
      Size = 250
    end
    object memImportProductNameSku: TStringField
      FieldName = 'ProductNameSku'
      Size = 250
    end
    object memImportDescription: TStringField
      FieldName = 'Description'
      Size = 250
    end
    object memImportColor: TStringField
      FieldName = 'Color'
      Size = 250
    end
    object memImportMeasureSquareType: TStringField
      FieldName = 'MeasureSquareType'
      Size = 250
    end
    object memImportMaterialType: TStringField
      FieldName = 'MaterialType'
      Size = 250
    end
    object memImportUnitofMeasure: TStringField
      FieldName = 'UnitofMeasure'
      Size = 250
    end
    object memImportTrade: TStringField
      FieldName = 'Trade'
      Size = 250
    end
    object memImportSalesPrice: TStringField
      FieldName = 'SalesPrice'
      Size = 250
    end
    object memImportCostPrice: TStringField
      FieldName = 'CostPrice'
      Size = 250
    end
    object memImportCalculationMethod: TStringField
      FieldName = 'CalculationMethod'
      Size = 250
    end
    object memImportShape: TStringField
      FieldName = 'Shape'
      Size = 250
    end
    object memImportWasteAddon: TStringField
      FieldName = 'WasteAddon'
      Size = 250
    end
    object memImportWidth: TStringField
      FieldName = 'Width'
      Size = 250
    end
    object memImportLength: TStringField
      FieldName = 'Length'
      Size = 250
    end
    object memImportHeight: TStringField
      FieldName = 'Height'
      Size = 250
    end
    object memImportThickness: TStringField
      FieldName = 'Thickness'
      Size = 250
    end
    object memImportPieceLength: TStringField
      FieldName = 'PieceLength'
      Size = 250
    end
    object memImportSellByBox: TStringField
      FieldName = 'SellByBox'
      Size = 250
    end
    object memImportUnitsPerBox: TStringField
      FieldName = 'UnitsPerBox'
      Size = 250
    end
    object memImportBoxSalesPrice: TStringField
      FieldName = 'BoxSalesPrice'
      Size = 250
    end
    object memImportBoxCostPrice: TStringField
      FieldName = 'BoxCostPrice'
      Size = 250
    end
    object memImportMinPlankLength: TStringField
      FieldName = 'MinPlankLength'
      Size = 250
    end
    object memImportMaxPlankLength: TStringField
      FieldName = 'MaxPlankLength'
      Size = 250
    end
    object memImportHorizontalRepeat: TStringField
      FieldName = 'HorizontalRepeat'
      Size = 250
    end
    object memImportHorizontalDrop: TStringField
      FieldName = 'HorizontalDrop'
      Size = 250
    end
    object memImportVerticalRepeat: TStringField
      FieldName = 'VerticalRepeat'
      Size = 250
    end
    object memImportVerticalDrop: TStringField
      FieldName = 'VerticalDrop'
      Size = 250
    end
    object memImportPriceExpirationDate: TStringField
      FieldName = 'PriceExpirationDate'
      Size = 250
    end
    object memImportiTypeID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iTypeID'
      LookupDataSet = qryType
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'MeasureSquareType'
      Lookup = True
    end
    object memImportiMaterialTypeID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iMaterialTypeID'
      LookupDataSet = qryMaterialType
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'MaterialType'
      Lookup = True
    end
    object memImportiTradeID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iTradeID'
      LookupDataSet = qryTrade
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'Trade'
      Lookup = True
    end
    object memImportiUOMID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iUOMID'
      LookupDataSet = qryUOM
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'UnitofMeasure'
      Lookup = True
    end
    object memImportiCalcMethodID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iCalcMethodID'
      LookupDataSet = qryCalcMethod
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'CalculationMethod'
      Lookup = True
    end
    object memImportiShapeID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iShapeID'
      LookupDataSet = qryShape
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'Shape'
      Lookup = True
    end
    object memImportiVendorID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iVendorID'
      LookupDataSet = qryVendor
      LookupKeyFields = 'CompanyName'
      LookupResultField = 'VEndorID'
      KeyFields = 'Vendor'
      Lookup = True
    end
    object memImportiManufacturerID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iManufacturerID'
      LookupDataSet = qryManufacturer
      LookupKeyFields = 'Description'
      LookupResultField = 'ID'
      KeyFields = 'Manufacturer'
      Lookup = True
    end
    object memImportiSKU: TIntegerField
      FieldKind = fkLookup
      FieldName = 'iSKU'
      LookupDataSet = qrySKU
      LookupKeyFields = 'SKU'
      LookupResultField = 'ID'
      KeyFields = 'ProductNameSku'
      Lookup = True
    end
    object memImportcSalesPrice: TCurrencyField
      FieldName = 'cSalesPrice'
    end
    object memImportcCostPrice: TCurrencyField
      FieldName = 'cCostPrice'
    end
    object memImportcBoxSalesPrice: TCurrencyField
      FieldName = 'cBoxSalesPrice'
    end
    object memImportcBoxCostPrice: TCurrencyField
      FieldName = 'cBoxCostPrice'
    end
    object memImportfWasteAddon: TFloatField
      FieldName = 'fWasteAddon'
    end
    object memImportfWidth: TFloatField
      FieldName = 'fWidth'
    end
    object memImportfLength: TFloatField
      FieldName = 'fLength'
    end
    object memImportfHeight: TFloatField
      FieldName = 'fHeight'
    end
    object memImportfPieceLength: TFloatField
      FieldName = 'fPieceLength'
    end
    object memImportbSellByBox: TBooleanField
      FieldName = 'bSellByBox'
    end
    object memImportfThickness: TFloatField
      FieldName = 'fThickness'
    end
    object memImportfUnitsPerBox: TFloatField
      FieldName = 'fUnitsPerBox'
    end
    object memImportfHorizontalRepeat: TFloatField
      FieldName = 'fHorizontalRepeat'
    end
    object memImportfHorizontalDrop: TFloatField
      FieldName = 'fHorizontalDrop'
    end
    object memImportfVerticalRepeat: TFloatField
      FieldName = 'fVerticalRepeat'
    end
    object memImportfVerticalDrop: TFloatField
      FieldName = 'fVerticalDrop'
    end
    object memImportfMinLength: TFloatField
      FieldName = 'fMinLength'
    end
    object memImportfMaxLength: TFloatField
      FieldName = 'fMaxLength'
    end
  end
  object dsmemImport: TDataSource
    DataSet = memImport
    Left = 288
    Top = 152
  end
  object alDB: TActionList
    Images = dmMeasureSquareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 336
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acImport: TAction
      Category = 'DBAction'
      Caption = 'Import'
      Hint = 'Import Product Info'
      OnExecute = acImportExecute
    end
  end
  object datProductItems: TFDQuery
    AfterPost = datProductItemsAfterPost
    Connection = dmMeasureSquareProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareProducts'
      'WHERE ID = :ID')
    Left = 129
    Top = 105
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMaterialType: TFDQuery
    Tag = 1
    MasterSource = dsType
    MasterFields = 'ID'
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareMaterialType'
      'WHERE MeasureSquareTypeID = :ID')
    Left = 561
    Top = 89
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object dsMaterialType: TDataSource
    DataSet = qryMaterialType
    Left = 561
    Top = 129
  end
  object qryTrade: TFDQuery
    Tag = 1
    MasterSource = dsType
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareTrade')
    Left = 657
    Top = 89
  end
  object dsTrade: TDataSource
    DataSet = qryTrade
    Left = 657
    Top = 129
  end
  object qryUOM: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareUOM')
    Left = 713
    Top = 89
  end
  object dsUOM: TDataSource
    DataSet = qryUOM
    Left = 713
    Top = 121
  end
  object qryCalcMethod: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareCalcMethod')
    Left = 753
    Top = 89
  end
  object dsCalcMethod: TDataSource
    DataSet = qryCalcMethod
    Left = 753
    Top = 121
  end
  object qryShape: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareShape')
    Left = 793
    Top = 89
  end
  object dsShape: TDataSource
    DataSet = qryShape
    Left = 793
    Top = 121
  end
  object qryVendor: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT VEndorID, CompanyName'
      'FROM Vendor')
    Left = 833
    Top = 89
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 833
    Top = 121
  end
  object qryManufacturer: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareManufacturer')
    Left = 873
    Top = 89
  end
  object dsManufacturer: TDataSource
    DataSet = qryManufacturer
    Left = 873
    Top = 121
  end
  object qryType: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareType')
    Left = 609
    Top = 89
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 609
    Top = 129
  end
  object qrySKU: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, SKU'
      'FROM MeasureSquareProducts')
    Left = 817
    Top = 193
  end
  object dsSKU: TDataSource
    DataSet = qrySKU
    Left = 817
    Top = 225
  end
  object datProductCost: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM MeasureSquareProductCost'
      'WHERE ProductID = :ProductID')
    Left = 129
    Top = 211
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
