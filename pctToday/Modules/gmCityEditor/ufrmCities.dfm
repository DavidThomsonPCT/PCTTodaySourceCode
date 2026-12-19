inherited frmCities: TfrmCities
  Left = 926
  Top = 233
  Caption = 'Cities'
  ClientHeight = 767
  ClientWidth = 1164
  Menu = MainMenu1
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1182
  ExplicitHeight = 828
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 748
    Width = 1164
    Panels = <
      item
        Text = 'UserID:'
        Width = 120
      end
      item
        Width = 120
      end
      item
        Text = 'gasBinder: '
        Width = 257
      end>
    ExplicitTop = 748
    ExplicitWidth = 1061
  end
  object pnlBackground: TPanel [1]
    Left = 0
    Top = 0
    Width = 1164
    Height = 748
    Align = alClient
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 1061
    object grdCities: TcxGrid
      Left = 0
      Top = 41
      Width = 1164
      Height = 707
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1061
      object tvCities: TcxGridDBTableView
        OnDblClick = tvCitiesDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvCitiesEditing
        DataController.DataSource = dsCities
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvCitiesCity
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCitiesCity
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCities.styOdd
        OnCustomDrawColumnHeader = tvCitiesCustomDrawColumnHeader
        object tvCitiesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 44
        end
        object tvCitiesCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 153
        end
        object tvCitiesCounty: TcxGridDBColumn
          DataBinding.FieldName = 'County'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 133
        end
        object tvCitiesRegion: TcxGridDBColumn
          DataBinding.FieldName = 'Region'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object tvCitiesPDSRegion: TcxGridDBColumn
          Caption = 'PDS Region'
          DataBinding.FieldName = 'PDSRegion'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object tvCitiesSub_Region: TcxGridDBColumn
          Caption = 'Sub Region'
          DataBinding.FieldName = 'Sub_Region'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 127
        end
        object tvCitiesMiles_From_Shop: TcxGridDBColumn
          Caption = 'Miles From Shop'
          DataBinding.FieldName = 'Miles_From_Shop'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvCitiesDelivery_Region: TcxGridDBColumn
          Caption = 'Delivery Region'
          DataBinding.FieldName = 'Delivery_Region'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvCitiesSalesTerritory: TcxGridDBColumn
          Caption = 'Sales Territory'
          DataBinding.FieldName = 'SalesTerritory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvCitiesNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Properties.ScrollBars = ssBoth
          Width = 400
        end
      end
      object lvCities: TcxGridLevel
        GridView = tvCities
      end
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 1164
      Height = 41
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 1061
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 383
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        Images = dmCities.ButtonImageList
        TabOrder = 0
        object btnRefreshGrid: TPCTRefreshButton
          Left = 0
          Top = 0
          Hint = 'Refresh Grid'
          Caption = 'Refresh Grid'
          ImageIndex = 3
          ParentShowHint = False
          ShowHint = True
          GridLink = grdCities
        end
        object btnResetGrid: TPCTResetGrid
          Left = 39
          Top = 0
          Hint = 'Reset Grid to Default View'
          Caption = 'Reset Grid'
          ImageIndex = 4
          ParentShowHint = False
          ShowHint = True
          GridLink = grdCities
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
          GridLink = grdCities
        end
        object btnExpandAll: TPCTExpandAll
          Left = 250
          Top = 0
          Hint = 'Expand All Groups'
          Caption = 'Expand All'
          ImageIndex = 5
          ParentShowHint = False
          ShowHint = True
          GridLink = grdCities
        end
        object ToolButton2: TToolButton
          Left = 289
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 6
          Style = tbsSeparator
        end
        object btnExcel: TToolButton
          Left = 297
          Top = 0
          Caption = 'Export to Excel'
          ImageIndex = 11
          OnClick = btnExcelClick
        end
        object ToolButton4: TToolButton
          Left = 336
          Top = 0
          Width = 8
          Caption = 'ToolButton4'
          ImageIndex = 12
          Style = tbsSeparator
        end
        object btnNew: TToolButton
          Left = 344
          Top = 0
          Caption = 'btnNew'
          ImageIndex = 2
          OnClick = btnNewClick
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 372
    Top = 228
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 372
    Top = 172
  end
  inherited tmrCheckUpdate: TTimer
    Left = 374
    Top = 118
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 172
    Top = 256
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 52
    Top = 207
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 176
    Top = 184
  end
  object alDB: TActionList
    Left = 176
    Top = 128
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
    object Action1: TAction
      Caption = 'Action1'
    end
  end
  object qryCities: TFDQuery
    Connection = dmCities.conMPSC
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.ID'
      #9',C.City'
      #9',C.County'
      #9',C.Region'
      #9',C.Sub_Region'
      #9',C.Miles_From_Shop'
      #9',C.Delivery_Region'
      #9',C.Notes'
      #9',C.PDSRegion'
      #9',C.SalesTerritoryID'
      #9',ST.SalesTerritory'
      'FROM Cities C'
      
        #9'LEFT OUTER JOIN SalesTerritories ST ON ST.ID = C.SalesTerritory' +
        'ID')
    Left = 48
    Top = 160
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 264
    Top = 160
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdCities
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
        'Cities')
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
  object MainMenu1: TMainMenu
    Left = 104
    Top = 120
    object Modules1: TMenuItem
      Caption = 'Modules'
      object SalesTerritories1: TMenuItem
        Caption = 'Sales Territories'
        OnClick = SalesTerritories1Click
      end
    end
  end
end
