inherited frmSalesReps: TfrmSalesReps
  Left = 2104
  Top = 53
  Caption = 'Sales Reps'
  ClientHeight = 741
  ClientWidth = 1258
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 722
    Width = 1258
    ExplicitWidth = 1187
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1258
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1187
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmSalesReps.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesReps
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesReps
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPrintSetup'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesReps
      end
      object btnExpand: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesReps
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnNew'
        ImageIndex = 7
        OnClick = btnNewClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object Button1: TButton
      Left = 368
      Top = 9
      Width = 137
      Height = 25
      Caption = 'Product Sales Rep'
      TabOrder = 1
      OnClick = Button1Click
    end
  end
  object grdSalesReps: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1258
    Height = 681
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1187
    object tvSalesReps: TcxGridDBTableView
      OnDblClick = tvSalesRepsDblClick
      OnEditing = tvSalesRepsEditing
      DataController.DataSource = dsSalesReps
      DataController.KeyFieldNames = 'SalesRep'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSalesRepsSalesRep
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSalesRepsSalesRep
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSalesReps.styOddRow
      OnCustomDrawColumnHeader = tvSalesRepsCustomDrawColumnHeader
      object tvSalesRepsSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep Initials'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 55
      end
      object tvSalesRepsName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSalesRepsActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvSalesRepsLastJob: TcxGridDBColumn
        Caption = 'Last Job #'
        DataBinding.FieldName = 'LastJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesRepsTeam: TcxGridDBColumn
        DataBinding.FieldName = 'Team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvSalesRepsUserID: TcxGridDBColumn
        DataBinding.FieldName = 'UserID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsUsers
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesRepsRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'RegionID'
        Properties.ListColumns = <
          item
            FieldName = 'Desc'
          end>
        Properties.ListSource = dsRegion
        HeaderAlignmentHorz = taCenter
      end
      object tvSalesRepsDesignEng: TcxGridDBColumn
        Caption = 'Design Eng.'
        DataBinding.FieldName = 'DesignEng'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesRepsCustomerRep: TcxGridDBColumn
        Caption = 'Customer Rep'
        DataBinding.FieldName = 'CustomerRep'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListSource = dsCustomerRep
        HeaderAlignmentHorz = taCenter
        Width = 91
      end
      object tvSalesRepsIsSalesPerson: TcxGridDBColumn
        Caption = 'Is Sales Person'
        DataBinding.FieldName = 'IsSalesPerson'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesRepsIsPDS: TcxGridDBColumn
        Caption = 'Is PDS'
        DataBinding.FieldName = 'IsPDS'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesRepsIsCab: TcxGridDBColumn
        Caption = 'Cabinets'
        DataBinding.FieldName = 'IsCab'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styCabinets
        Width = 65
      end
      object tvSalesRepsIsApp: TcxGridDBColumn
        Caption = 'Appliances'
        DataBinding.FieldName = 'IsApp'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styAppliances
        Width = 65
      end
      object tvSalesRepsIsCF: TcxGridDBColumn
        Caption = 'Countertop/ Flooring'
        DataBinding.FieldName = 'IsCF'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styFlooring
        Width = 65
      end
      object tvSalesRepsIsDS: TcxGridDBColumn
        Caption = 'Design Services'
        DataBinding.FieldName = 'IsDS'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styDesignService
        Width = 65
      end
      object tvSalesRepsIsWC: TcxGridDBColumn
        Caption = 'Window Covering'
        DataBinding.FieldName = 'IsWC'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styWindow
        Width = 65
      end
      object tvSalesRepsApplianceCount: TcxGridDBColumn
        Caption = '# of Appliances'
        DataBinding.FieldName = 'ApplianceCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styAppliances
        Width = 65
      end
      object tvSalesRepsSolidSurfaceCount: TcxGridDBColumn
        Caption = '# of Countertops'
        DataBinding.FieldName = 'SolidSurfaceCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.stySolidSurface
        Width = 65
      end
      object tvSalesRepsTileCount: TcxGridDBColumn
        Caption = '# of Tile'
        DataBinding.FieldName = 'TileCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styTile
        Width = 65
      end
      object tvSalesRepsWoodCount: TcxGridDBColumn
        Caption = '# of Wood'
        DataBinding.FieldName = 'WoodCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styWood
        Width = 65
      end
      object tvSalesRepsCarpetCount: TcxGridDBColumn
        Caption = '# of Carpet'
        DataBinding.FieldName = 'CarpetCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styCarpet
        Width = 65
      end
      object tvSalesRepsDesignCount: TcxGridDBColumn
        Caption = '# of Design'
        DataBinding.FieldName = 'DesignCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styDesignService
        Width = 65
      end
      object tvSalesRepsWindowCount: TcxGridDBColumn
        Caption = '# of Window'
        DataBinding.FieldName = 'WindowCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styWindow
        Width = 65
      end
      object tvSalesRepsIsSS: TcxGridDBColumn
        DataBinding.FieldName = 'IsSS'
        Visible = False
      end
      object tvSalesRepsIsFL: TcxGridDBColumn
        DataBinding.FieldName = 'IsFL'
        Visible = False
      end
      object tvSalesRepsApplianceRep: TcxGridDBColumn
        Caption = 'App. Rep'
        DataBinding.FieldName = 'ApplianceRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styAppliances
        Width = 60
      end
      object tvSalesRepsCounterTopRep: TcxGridDBColumn
        Caption = 'SS. Rep'
        DataBinding.FieldName = 'CounterTopRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.stySolidSurface
        Width = 60
      end
      object tvSalesRepsFloorRep: TcxGridDBColumn
        Caption = 'CF Rep'
        DataBinding.FieldName = 'FloorRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styFlooring
        Width = 60
      end
      object tvSalesRepsTileRep: TcxGridDBColumn
        Caption = 'TL. Rep'
        DataBinding.FieldName = 'TileRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styTile
        Width = 60
      end
      object tvSalesRepsWoodRep: TcxGridDBColumn
        Caption = 'WD. Rep'
        DataBinding.FieldName = 'WoodRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styWood
        Width = 60
      end
      object tvSalesRepsCarpetRep: TcxGridDBColumn
        Caption = 'CP. Rep'
        DataBinding.FieldName = 'CarpetRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styCarpet
        Width = 60
      end
      object tvSalesRepsWindowRep: TcxGridDBColumn
        Caption = 'WC. Rep'
        DataBinding.FieldName = 'WindowRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styWindow
        Width = 60
      end
      object tvSalesRepsDesignRep: TcxGridDBColumn
        Caption = 'DS. Rep'
        DataBinding.FieldName = 'DesignRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesReps.styDesignService
        Width = 60
      end
    end
    object lvSalesReps: TcxGridLevel
      GridView = tvSalesReps
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 334
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 478
    Top = 38
  end
  inherited tmrCheckUpdate: TTimer
    Left = 406
    Top = 28
  end
  object qrySalesReps: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' SR.SalesRep'#13#10#9',SR.Name'#13#10#9',SR.Active'#13#10#9',SR.LastJob'#13#10#9',' +
      'SR.Team'#13#10#9',SR.UserID'#13#10#9',SR.Region'#13#10#9',SR.DesignEng'#13#10#9',SR.Customer' +
      'Rep'#13#10#9',SR.IsSalesPerson'#13#10#9',SR.IsPDS'#13#10#9',SR.IsCab'#13#10#9',SR.IsApp'#13#10#9',S' +
      'R.IsSS'#13#10#9',SR.IsFL'#13#10#9',SR.IsDS'#13#10#9',SR.IsWC'#13#10#9',SR.IsCF'#13#10#9',(SELECT CO' +
      'UNT(*) FROM Appliance_Jobs AJ WHERE AJ.SalesRep = SR.SalesRep) A' +
      'S ApplianceCount'#13#10#9',(SELECT COUNT(*) FROM CounterTop_Jobs CJ WHE' +
      'RE CJ.SalesRep = SR.SalesRep) AS SolidSurfaceCount'#13#10#9',(SELECT CO' +
      'UNT(*) FROM Tile_Jobs FJ WHERE FJ.SalesRep = SR.SalesRep) AS Til' +
      'eCount'#13#10#9',(SELECT COUNT(*) FROM Wood_Jobs FJ WHERE FJ.SalesRep =' +
      ' SR.SalesRep) AS WoodCount'#13#10#9',(SELECT COUNT(*) FROM Carpet_Jobs ' +
      'FJ WHERE FJ.SalesRep = SR.SalesRep) AS CarpetCount'#13#10#9',(SELECT CO' +
      'UNT(*) FROM Design_Jobs DJ WHERE DJ.SalesRep = SR.SalesRep) AS D' +
      'esignCount'#13#10#9',(SELECT COUNT(*) FROM Window_Jobs WJ WHERE WJ.Sale' +
      'sRep = SR.SalesRep) AS WindowCount'#13#10#9',PR.ApplianceRep'#13#10#9',PR.Coun' +
      'terTopRep'#13#10#9',PR.FloorRep'#13#10#9',PR.TileRep'#13#10#9',PR.WoodRep'#13#10#9',PR.Carpe' +
      'tRep'#13#10#9',PR.WindowRep'#13#10#9',PR.DesignRep'#13#10'FROM SalesReps SR'#13#10#9'LEFT O' +
      'UTER JOIN AssignedProductReps PR ON PR.SalesRep = SR.SalesRep'
    Parameters = <>
    Left = 136
    Top = 240
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 136
    Top = 288
  end
  object qryUsers: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT UserID'#13#10'FROM gasBinder.dbo.Users'
    Parameters = <>
    Left = 328
    Top = 176
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 336
    Top = 232
  end
  object qryRegion: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Regions'
    Parameters = <>
    Left = 496
    Top = 288
  end
  object dsRegion: TDataSource
    DataSet = qryRegion
    Left = 496
    Top = 344
  end
  object qryCustomerRep: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT UserID'#13#10#9',FullName'#13#10'FROM gasBinder.dbo.Users'
    Parameters = <>
    Left = 424
    Top = 184
  end
  object dsCustomerRep: TDataSource
    DataSet = qryCustomerRep
    Left = 432
    Top = 240
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 558
    Top = 112
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSalesReps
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
        'Sales Reps')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45218.350424120370000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 704
    Top = 344
  end
end
