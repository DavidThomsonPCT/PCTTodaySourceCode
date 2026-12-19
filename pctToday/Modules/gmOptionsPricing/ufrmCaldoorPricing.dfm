object frmCalDoorPricing: TfrmCalDoorPricing
  Left = 0
  Top = 0
  Caption = 'Caldoor Price Module'
  ClientHeight = 733
  ClientWidth = 1429
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdPricing: TcxGrid
    Left = 0
    Top = 41
    Width = 1429
    Height = 692
    Align = alClient
    TabOrder = 0
    object btvPricing: TcxGridDBBandedTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsPricing
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PricingSheetID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionsPricing.styOddRow
      Bands = <
        item
          Caption = 'Attributes'
          Width = 460
        end
        item
          Caption = 'Prices'
          Width = 600
        end
        item
          Caption = 'Notes'
          Width = 250
        end>
    end
    object lvPricing: TcxGridLevel
      GridView = btvPricing
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1429
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 266
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptionsPricing.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object Separator1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExportExcel: TToolButton
        Left = 141
        Top = 0
        Caption = 'btnExportExcel'
        ImageIndex = 19
      end
      object ToolButton3: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 188
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object btnExpandAll: TPCTExpandAll
        Left = 227
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Design Engineer Schedule'
    Version = 0
    Left = 328
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Options Pricing')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process Report'
      ReportDocument.CreationDate = 45737.566566215280000000
      ReportDocument.Creator = 'PCT'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsPricing: TDataSource
    DataSet = datPricing
    Left = 88
    Top = 352
  end
  object qryWoodTypes: TFDQuery
    Connection = dmOptionsPricing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorWoodTypes')
    Left = 288
    Top = 336
  end
  object alDB: TActionList
    Images = dmOptionsPricing.imgList
    OnUpdate = alDBUpdate
    Left = 592
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object cxEditRepository1: TcxEditRepository
    Left = 592
    Top = 336
    PixelsPerInch = 96
    object cbPanel: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPanels
    end
    object cbConstruction: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsConstructions
    end
    object cbAppliedMoldings: TcxEditRepositoryImageComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end>
    end
    object edtEffectiveDate: TcxEditRepositoryDateItem
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
    end
    object cbStyles: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStyles
    end
    object cbRails: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRails
    end
  end
  object qryPanels: TFDQuery
    Connection = dmOptionsPricing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorPanels'
      'ORDER BY Description')
    Left = 944
    Top = 424
  end
  object dsPanels: TDataSource
    DataSet = qryPanels
    Left = 944
    Top = 488
  end
  object qryConstructions: TFDQuery
    Connection = dmOptionsPricing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorConstructions'
      'ORDER BY Description')
    Left = 912
    Top = 424
  end
  object dsConstructions: TDataSource
    DataSet = qryConstructions
    Left = 912
    Top = 488
  end
  object qryStyles: TFDQuery
    Connection = dmOptionsPricing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorStyleSizes'
      'ORDER BY Description')
    Left = 976
    Top = 424
  end
  object dsStyles: TDataSource
    DataSet = qryStyles
    Left = 976
    Top = 488
  end
  object qryRails: TFDQuery
    Connection = dmOptionsPricing.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorRailSizes'
      'ORDER BY Description')
    Left = 1008
    Top = 424
  end
  object dsRails: TDataSource
    DataSet = qryRails
    Left = 1008
    Top = 488
  end
  object cmdSave: TFDCommand
    Connection = dmOptionsPricing.conMPCS
    CommandText.Strings = (
      'DECLARE @PRICINGSHEETIDID INT = :PricingSheetID'
      'DECLARE @CALDOORCONSTRUCTIONID INT = :CalDoorConstructionID'
      'DECLARE @CALDOORPANELID INT = :CalDoorPanelID'
      'DECLARE @CALDOORRAILSIZESID INT = :CalDoorRailSizesID'
      'DECLARE @CALDOORSTYLESIZESID INT = :CalDoorStyleSizesID'
      'DECLARE @CALDOORAPPLIEDMOLDINGS BIT = :CalDoorAppliedMoldings'
      'DECLARE @WOODTYPEID INT = :WoodTypeID'
      'DECLARE @EFFECTIVEDATE DATETIME = :EffectiveDate'
      'DECLARE @NOTES VARCHAR(2000) = :Notes'
      'DECLARE @PRICE MONEY = :Price'
      ''
      'DECLARE @NEWID INT = 0'
      ''
      ';WITH periodsales AS (SELECT'
      #9'@PRICINGSHEETIDID AS PricingSheetID'
      #9',@CALDOORCONSTRUCTIONID AS CalDoorConstructionID'
      #9',@CALDOORPANELID AS CalDoorPanelID'
      #9',@CALDOORRAILSIZESID AS CalDoorRailSizesID'
      #9',@CALDOORSTYLESIZESID AS CalDoorStyleSizesID'
      #9',@CALDOORAPPLIEDMOLDINGS AS CalDoorAppliedMoldings'
      #9',@WOODTYPEID AS WoodTypeID'
      #9',@EFFECTIVEDATE AS EffectiveDate'
      #9',@NOTES AS Notes)'
      ''
      ' MERGE CalDoorPricingSheets su'
      ' USING periodsales sa'
      #9'ON su.ID = sa.PricingSheetID '
      #9#9'AND su.CalDoorConstructionID = sa.CalDoorConstructionID '
      #9#9'AND su.CalDoorPanelID = sa.CalDoorPanelID '
      #9#9'AND su.CalDoorRailSizesID = sa.CalDoorRailSizesID'
      #9#9'AND su.CalDoorStyleSizesID = sa.CalDoorStyleSizesID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.CalDoorAppliedMoldings = sa.CalDoorAppliedMoldings'
      #9#9'   ,su.EffectiveDate = sa.EffectiveDate'
      #9#9'   ,su.Notes = sa.Notes'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (CalDoorConstructionID, CalDoorPanelID, CalDoorRailSizes' +
        'ID, CalDoorStyleSizesID, CalDoorAppliedMoldings, EffectiveDate, ' +
        'Notes)'
      
        #9'VALUES (sa.CalDoorConstructionID, sa.CalDoorPanelID, sa.CalDoor' +
        'RailSizesID, sa.CalDoorStyleSizesID, sa.CalDoorAppliedMoldings, ' +
        'sa.EffectiveDate, sa.Notes)'
      ';'
      ''
      'SET @NEWID = @@IDENTITY'
      
        'SET @PRICINGSHEETIDID = CASE WHEN @PRICINGSHEETIDID < 0 THEN @NE' +
        'WID ELSE @PRICINGSHEETIDID END'
      ''
      ';WITH periodsales AS (SELECT'
      #9'@PRICINGSHEETIDID AS PricingSheetID'
      #9',@WOODTYPEID AS WoodTypeID'
      #9',@PRICE AS Price)'
      ''
      ' MERGE CalDoorPrices su'
      ' USING periodsales sa'
      #9'ON su.PricingSheetID = sa.PricingSheetID '
      #9#9'AND su.WoodTypeID = sa.WoodTypeID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.Price = sa.Price'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (PricingSheetID, WoodTypeID, Price)'
      #9'VALUES (sa.PricingSheetID, sa.WoodTypeID, sa.Price)'
      ';')
    ParamData = <
      item
        Name = 'PRICINGSHEETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORCONSTRUCTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORPANELID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORRAILSIZESID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORSTYLESIZESID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORAPPLIEDMOLDINGS'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WOODTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EFFECTIVEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTES'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRICE'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end>
    Left = 88
    Top = 464
  end
  object savePricingSheet: TFDQuery
    Connection = dmOptionsPricing.conMPCS
    SQL.Strings = (
      'DECLARE @PRICINGSHEETIDID INT = :PricingSheetID'
      'DECLARE @CALDOORCONSTRUCTIONID INT = :CalDoorConstructionID'
      'DECLARE @CALDOORPANELID INT = :CalDoorPanelID'
      'DECLARE @CALDOORRAILSIZESID INT = :CalDoorRailSizesID'
      'DECLARE @CALDOORSTYLESIZESID INT = :CalDoorStyleSizesID'
      'DECLARE @CALDOORAPPLIEDMOLDINGS BIT = :CalDoorAppliedMoldings'
      'DECLARE @EFFECTIVEDATE DATETIME = :EffectiveDate'
      'DECLARE @NOTES VARCHAR(2000) = :Notes'
      ''
      'DECLARE @NEWID INT = 0'
      ''
      ';WITH periodsales AS (SELECT'
      #9'@PRICINGSHEETIDID AS PricingSheetID'
      #9',@CALDOORCONSTRUCTIONID AS CalDoorConstructionID'
      #9',@CALDOORPANELID AS CalDoorPanelID'
      #9',@CALDOORRAILSIZESID AS CalDoorRailSizesID'
      #9',@CALDOORSTYLESIZESID AS CalDoorStyleSizesID'
      #9',@CALDOORAPPLIEDMOLDINGS AS CalDoorAppliedMoldings'
      #9',@EFFECTIVEDATE AS EffectiveDate'
      #9',@NOTES AS Notes)'
      ''
      ' MERGE CalDoorPricingSheets su'
      ' USING periodsales sa'
      #9'ON su.ID = sa.PricingSheetID '
      ''
      ' WHEN MATCHED '
      #9'THEN UPDATE'
      #9#9'SET su.CalDoorAppliedMoldings = sa.CalDoorAppliedMoldings'
      #9#9#9',su.CalDoorConstructionID = sa.CalDoorConstructionID '
      #9#9#9',su.CalDoorPanelID = sa.CalDoorPanelID '
      #9#9#9',su.CalDoorRailSizesID = sa.CalDoorRailSizesID'
      #9#9#9',su.CalDoorStyleSizesID = sa.CalDoorStyleSizesID'
      #9#9#9',su.EffectiveDate = sa.EffectiveDate'
      #9#9#9',su.Notes = sa.Notes'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (CalDoorConstructionID, CalDoorPanelID, CalDoorRailSizes' +
        'ID, CalDoorStyleSizesID, CalDoorAppliedMoldings, EffectiveDate, ' +
        'Notes)'
      
        #9'VALUES (sa.CalDoorConstructionID, sa.CalDoorPanelID, sa.CalDoor' +
        'RailSizesID, sa.CalDoorStyleSizesID, sa.CalDoorAppliedMoldings, ' +
        'sa.EffectiveDate, sa.Notes)'
      ';'
      ''
      'SET @NEWID = @@IDENTITY'
      
        'SET @PRICINGSHEETIDID = CASE WHEN @PRICINGSHEETIDID < 0 THEN @NE' +
        'WID ELSE @PRICINGSHEETIDID END'
      'SELECT @PRICINGSHEETIDID AS PricingSheetID')
    Left = 184
    Top = 464
    ParamData = <
      item
        Name = 'PRICINGSHEETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORCONSTRUCTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORPANELID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORRAILSIZESID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORSTYLESIZESID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CALDOORAPPLIEDMOLDINGS'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EFFECTIVEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTES'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object savePrice: TFDCommand
    Connection = dmOptionsPricing.conMPCS
    CommandText.Strings = (
      'DECLARE @PRICINGSHEETIDID INT = :PricingSheetID'
      'DECLARE @WOODTYPEID INT = :WoodTypeID'
      'DECLARE @PRICE MONEY = :Price'
      ''
      ';WITH periodsales AS (SELECT'
      #9'@PRICINGSHEETIDID AS PricingSheetID'
      #9',@WOODTYPEID AS WoodTypeID'
      #9',@PRICE AS Price)'
      ''
      ' MERGE CalDoorPrices su'
      ' USING periodsales sa'
      #9'ON su.PricingSheetID = sa.PricingSheetID '
      #9#9'AND su.WoodTypeID = sa.WoodTypeID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.Price = sa.Price'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (PricingSheetID, WoodTypeID, Price)'
      #9'VALUES (sa.PricingSheetID, sa.WoodTypeID, sa.Price)'
      ';')
    ParamData = <
      item
        Name = 'PRICINGSHEETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WOODTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRICE'
        DataType = ftBCD
        ParamType = ptInput
        Value = Null
      end>
    Left = 288
    Top = 464
  end
  object MainMenu1: TMainMenu
    Left = 160
    Top = 168
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Construction1: TMenuItem
        Caption = 'Construction'
        OnClick = Construction1Click
      end
      object Panels1: TMenuItem
        Caption = 'Panels'
        OnClick = Panels1Click
      end
      object RailSizes1: TMenuItem
        Caption = 'Rail Sizes'
        OnClick = RailSizes1Click
      end
      object StyleSizes1: TMenuItem
        Caption = 'Style Sizes'
        OnClick = StyleSizes1Click
      end
      object WoodTypes1: TMenuItem
        Caption = 'Wood Types'
        OnClick = WoodTypes1Click
      end
    end
  end
  object datPricing: TFDQuery
    CachedUpdates = True
    Connection = dmOptionsPricing.conMPCS
    SQL.Strings = (
      ''
      'DECLARE @WOODTYPESCOUNT INT'
      'SET @WOODTYPESCOUNT = (SELECT COUNT(*) FROM CalDoorWoodTypes)'
      ''
      'IF @WOODTYPESCOUNT = 0'
      'BEGIN'
      
        #9'SELECT P.PricingSheetID,P.EffectiveDate,P.CalDoorPanelID,P.CalD' +
        'oorStyleSizesID,P.CalDoorRailSizesID,P.CalDoorConstructionID'
      #9#9#9',P.CalDoorAppliedMoldings,P.Notes'
      #9#9'FROM '
      #9#9#9'(SELECT OC. ID AS PricingSheetID'
      #9#9#9#9',OC.Notes'
      #9#9#9#9',OC.CalDoorConstructionID'
      #9#9#9#9',OC.CalDoorPanelID'
      #9#9#9#9',P.WoodTypeID'
      #9#9#9#9',P.Price'
      #9#9#9#9',OC.EffectiveDate'
      #9#9#9#9',OC.CalDoorStyleSizesID'
      #9#9#9#9',OC.CalDoorRailSizesID'
      #9#9#9#9',OC.CalDoorAppliedMoldings'
      #9#9#9'FROM CalDoorPrices P'
      
        #9#9#9#9'INNER JOIN CalDoorPricingSheets OC ON OC.ID = P.PricingSheet' +
        'ID) P'
      
        #9#9'GROUP BY P.PricingSheetID,P.Notes,P.CalDoorConstructionID,P.Ca' +
        'lDoorPanelID,P.EffectiveDate,P.CalDoorStyleSizesID,P.CalDoorRail' +
        'SizesID,P.CalDoorAppliedMoldings'
      'END'
      'ELSE'
      'BEGIN'
      ''
      #9'DECLARE @LIST AS NVARCHAR(MAX) ='
      #9'STUFF('
      #9'('
      
        #9#9'SELECT DISTINCT '#39',MIN(CASE WHEN WoodTypeID = '#39'+CAST(PL.ID AS V' +
        'ARCHAR(10))+'#39' THEN Price END) AS ['#39'+CAST(PL.ID AS VARCHAR(10))+'#39 +
        ']'#39' '
      #9#9'FROM CalDoorWoodTypes PL '
      #9#9'FOR XML PATH('#39#39')'
      #9'),1,1,'#39#39');'
      ''
      ''
      #9'SET @LIST = '
      
        #9#9#39'SELECT P.PricingSheetID,P.EffectiveDate,P.CalDoorPanelID,P.Ca' +
        'lDoorStyleSizesID,P.CalDoorRailSizesID,P.CalDoorConstructionID'
      #9#9#9',P.CalDoorAppliedMoldings, '#39'+ISNULL(@LIST,'#39#39')+ '#39',P.Notes'
      #9#9'FROM '
      #9#9#9'(SELECT OC. ID AS PricingSheetID'
      #9#9#9#9',OC.Notes'
      #9#9#9#9',OC.CalDoorConstructionID'
      #9#9#9#9',OC.CalDoorPanelID'
      #9#9#9#9',P.WoodTypeID'
      #9#9#9#9',P.Price'
      #9#9#9#9',OC.EffectiveDate'
      #9#9#9#9',OC.CalDoorStyleSizesID'
      #9#9#9#9',OC.CalDoorRailSizesID'
      #9#9#9#9',OC.CalDoorAppliedMoldings'
      #9#9#9'FROM CalDoorPrices P'
      
        #9#9#9#9'INNER JOIN CalDoorPricingSheets OC ON OC.ID = P.PricingSheet' +
        'ID) P'
      
        #9#9'GROUP BY P.PricingSheetID,P.Notes,P.CalDoorConstructionID,P.Ca' +
        'lDoorPanelID,P.EffectiveDate,P.CalDoorStyleSizesID,P.CalDoorRail' +
        'SizesID,P.CalDoorAppliedMoldings'#39' '
      ''
      #9'--PRINT @LIST'
      #9'EXEC (@LIST)'
      'END'
      '')
    Left = 88
    Top = 296
  end
end
