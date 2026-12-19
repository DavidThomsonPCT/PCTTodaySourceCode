object frmHardwareSKUs: TfrmHardwareSKUs
  Left = 0
  Top = 0
  Caption = 'Hardware SKUs'
  ClientHeight = 759
  ClientWidth = 1817
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1817
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmOptionChoices.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardwareSKUs
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardwareSKUs
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardwareSKUs
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardwareSKUs
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 172
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 219
        Top = 0
        Caption = 'ToolButton2'
        ImageIndex = 2
        OnClick = ToolButton2Click
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1817
    Height = 718
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdHardwareSKUs: TcxGrid
      Left = 1
      Top = 1
      Width = 1815
      Height = 716
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object btvHardwareSKUs: TcxGridDBBandedTableView
        OnDblClick = btvHardwareSKUsDblClick
        OnEditing = btvHardwareSKUsEditing
        DataController.DataSource = dsSKUs
        DataController.KeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add a new Hardware Style'
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = btvHardwareSKUsCustomDrawColumnHeader
        Bands = <
          item
            Caption = 'PCT Selector'
          end
          item
            Caption = 'Vendor Info'
          end>
        object btvHardwareSKUsID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvHardwareSKUsHardwareChoiceID: TcxGridDBBandedColumn
          Caption = 'Hardware Choice ID'
          DataBinding.FieldName = 'HardwareChoiceID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvHardwareSKUsHardwareFinishID: TcxGridDBBandedColumn
          Caption = 'Hardware Finish ID'
          DataBinding.FieldName = 'HardwareFinishID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvHardwareSKUsStyle: TcxGridDBBandedColumn
          Caption = 'Collection'
          DataBinding.FieldName = 'Style'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvHardwareSKUsSmallLarge: TcxGridDBBandedColumn
          Caption = 'Small / Large'
          DataBinding.FieldName = 'SmallLarge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvHardwareSKUsHardwareApplication: TcxGridDBBandedColumn
          Caption = 'Knob/Pull'
          DataBinding.FieldName = 'HardwareApplication'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 0
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvHardwareSKUsGroupFinish: TcxGridDBBandedColumn
          Caption = 'Finish Type (PCT)'
          DataBinding.FieldName = 'GroupFinish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
          Position.BandIndex = 0
          Position.ColIndex = 6
          Position.RowIndex = 0
        end
        object btvHardwareSKUsFinish: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Finish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
          Position.BandIndex = 0
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object btvHardwareSKUsSKU: TcxGridDBBandedColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'SKU'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 0
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object btvHardwareSKUsSize: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Size'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
          Position.BandIndex = 0
          Position.ColIndex = 9
          Position.RowIndex = 0
        end
        object btvHardwareSKUsCentertoCenter: TcxGridDBBandedColumn
          Caption = 'Center to Center'
          DataBinding.FieldName = 'CentertoCenter'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
          Position.BandIndex = 0
          Position.ColIndex = 10
          Position.RowIndex = 0
        end
        object btvHardwareSKUsStandardCustom: TcxGridDBBandedColumn
          Caption = 'Standard / Custom'
          DataBinding.FieldName = 'StandardCustom'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 11
          Position.RowIndex = 0
        end
        object btvHardwareSKUsCenterID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'CenterID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 12
          Position.RowIndex = 0
        end
        object btvHardwareSKUsStyleID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'StyleID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 13
          Position.RowIndex = 0
        end
        object btvHardwareSKUsSizeID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'SizeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 14
          Position.RowIndex = 0
        end
        object btvHardwareSKUs1stPartNumber: TcxGridDBBandedColumn
          Caption = '1st Part #'
          DataBinding.FieldName = '1stPartNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
          Position.BandIndex = 0
          Position.ColIndex = 15
          Position.RowIndex = 0
        end
        object btvHardwareSKUs2ndPartNumber: TcxGridDBBandedColumn
          Caption = '2nd Part #'
          DataBinding.FieldName = '2ndPartNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
          Position.BandIndex = 0
          Position.ColIndex = 16
          Position.RowIndex = 0
        end
        object btvHardwareSKUsVendor: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Vendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvHardwareSKUsVendorProductName: TcxGridDBBandedColumn
          Caption = 'Vendor Product Name'
          DataBinding.FieldName = 'VendorProductName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvHardwareSKUsVendorHardwareFinish: TcxGridDBBandedColumn
          Caption = 'Vendor Finish'
          DataBinding.FieldName = 'VendorHardwareFinish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
          Position.BandIndex = 1
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvHardwareSKUsVendorCenterToCenter: TcxGridDBBandedColumn
          Caption = 'Vendor Center To Center'
          DataBinding.FieldName = 'VendorCenterToCenter'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000;(,0.0000)'
          HeaderAlignmentHorz = taCenter
          Width = 75
          Position.BandIndex = 1
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvHardwareSKUsVendorOverall: TcxGridDBBandedColumn
          Caption = 'Vendor Overall'
          DataBinding.FieldName = 'VendorOverall'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000;(,0.0000)'
          HeaderAlignmentHorz = taCenter
          Width = 75
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvHardwareSKUsCost: TcxGridDBBandedColumn
          Caption = 'Vendor Cost'
          DataBinding.FieldName = 'Cost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
          Position.BandIndex = 1
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
      end
      object lvHardwareSKUs: TcxGridLevel
        GridView = btvHardwareSKUs
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 296
    Top = 9
    object Modules1: TMenuItem
      Caption = 'Modules'
      object HardwareFinishes1: TMenuItem
        Caption = 'Hardware Finishes'
        OnClick = HardwareFinishes1Click
      end
      object HardwareFinishesGroup1: TMenuItem
        Caption = 'Hardware Finishes Group'
        OnClick = HardwareFinishesGroup1Click
      end
      object HardwareStyle1: TMenuItem
        Caption = 'Hardware Style / Collection'
        OnClick = HardwareStyle1Click
      end
      object HardwareSize1: TMenuItem
        Caption = 'Hardware Size'
        OnClick = HardwareSize1Click
      end
      object HardwareCentretoCentre1: TMenuItem
        Caption = 'Hardware Center to Center'
        OnClick = HardwareCentretoCentre1Click
      end
      object HardwareStyleSizesCenter1: TMenuItem
        Caption = 'Hardware Style/Sizes/Center'
        OnClick = HardwareStyleSizesCenter1Click
      end
      object HardwareApplications1: TMenuItem
        Caption = 'Hardware Applications'
        OnClick = HardwareApplications1Click
      end
    end
  end
  object qrySKUs: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.HardwareChoiceID'
      #9',S.HardwareFinishID'
      #9',S.SKU'
      #9',S.StandardCustom'
      #9',C1.Style'
      #9',C1.Size'
      #9',C1.CentertoCenter'
      #9',F.Description AS Finish'
      #9',A.Description AS HardwareApplication'
      #9',G.Description AS GroupFinish'
      #9',C1.SmallLarge'
      #9',C1.CenterID'
      #9',C1.StyleID'
      #9',C1.SizeID '
      #9',S1.PartNumber AS [1stPartNumber]'
      #9',S2.PartNumber AS [2ndPartNumber]'
      #9',HP.ProductName'
      #9',HP.ProductDescription'
      #9',PC.CenterToCenter AS VendorCenterToCenter'
      #9',PC.Overall AS VendorOverall'
      #9',HF.Description AS VendorHardwareFinish'
      #9',V.CompanyName AS Vendor'
      #9',C.Cost'
      'FROM mpcs.dbo.ChoiceHardwareSKUs S'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT SSC.ID'
      #9#9',SSC.StyleID'
      #9#9',SSC.SizeID'
      #9#9',SSC.CenterID'
      #9#9',ST.HardwareApplicationID'
      #9#9',SZ.SmallLarge'
      #9#9',ISNULL(ST.Description,'#39'No Style'#39') AS Style'
      #9#9',ISNULL(SZ.Description,'#39'No Size'#39') AS Size'
      #9#9',ISNULL(CT.Description,'#39'No Center'#39') AS CentertoCenter'
      #9'FROM mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareStyles ST ON ST.ID = SSC.Sty' +
        'leID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareSizes SZ ON SZ.ID = SSC.Size' +
        'ID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareCenters CT ON CT.ID = SSC.Ce' +
        'nterID) C1 ON C1.ID = S.HardwareChoiceID'
      
        #9'LEFT OUTER JOIN ChoiceHardwareFinishes F ON F.ID = S.HardwareFi' +
        'nishID'
      
        #9'LEFT OUTER JOIN ChoiceHardwareApplications A ON A.ID = C1.Hardw' +
        'areApplicationID'
      
        #9'LEFT OUTER JOIN ChoiceHardwareFinishesGroup G ON G.ID = F.Group' +
        'ID'
      #9'LEFT OUTER JOIN Hardware.dbo.SKUs S1 ON S1.ID = S.HardwareID1'
      #9'LEFT OUTER JOIN Hardware.dbo.SKUs S2 ON S2.ID = S.HardwareID2'
      
        #9'LEFT OUTER JOIN Hardware.dbo.Products HP ON HP.ID = S1.ProductI' +
        'D'
      
        #9'LEFT OUTER JOIN Hardware.dbo.ProductChoices PC ON PC.ProductID ' +
        '= S1.ProductID AND PC.ID = S1.ProductChoiceID'
      
        #9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF ON HF.ID = S1.' +
        'ProductFinishID'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = S1.VendorID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM Hardware.dbo.SKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM Hardware.dbo.SKUCosts CL2 '
      '         WHERE (CL1.SKUID = SKUID)'
      '        ))) C ON C.SKUID = S1.ID'
      ''
      ''
      '')
    Left = 112
    Top = 321
  end
  object dsSKUs: TDataSource
    DataSet = qrySKUs
    Left = 144
    Top = 321
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 328
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdHardwareSKUs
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
        'Hardware')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdHardwareSKUs
    PopupMenus = <>
    Left = 136
    Top = 217
  end
end
