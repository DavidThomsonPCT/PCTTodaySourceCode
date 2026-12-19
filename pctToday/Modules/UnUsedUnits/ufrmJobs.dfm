inherited frmJobs: TfrmJobs
  Left = 600
  Top = 208
  Caption = 'Jobs'
  ClientHeight = 739
  ClientWidth = 1281
  ExplicitLeft = 600
  ExplicitTop = 208
  ExplicitWidth = 1291
  ExplicitHeight = 775
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Width = 1281
    Height = 720
    ExplicitWidth = 1281
    ExplicitHeight = 720
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 720
    Width = 1281
    ExplicitTop = 720
    ExplicitWidth = 1281
  end
  object grd: TcxGrid [2]
    Left = 0
    Top = 0
    Width = 1281
    Height = 720
    Align = alClient
    TabOrder = 1
    object tv: TcxGridDBTableView
      OnDblClick = tvDblClick
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMfgQuantities
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.YearFormat = 'yy'
      DateTimeHandling.DateFormat = 'mm dd yy'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object tvJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 50
      end
      object tvJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 40
      end
      object tvPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 30
      end
      object tvSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvOrders: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvOrdersStylesGetContentStyle
        Width = 56
      end
      object tvNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 38
      end
      object tvConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = tvConstruction_TypeStylesGetContentStyle
        Width = 140
      end
      object tvContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 120
      end
      object tvJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
      end
      object tvBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object tvMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object tvPercent_Complete_of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object tvCustom_LF: TcxGridDBColumn
        Caption = 'Custom Job LF'
        DataBinding.FieldName = 'Custom_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvProduction_LF: TcxGridDBColumn
        Caption = 'Prod. Job LF'
        DataBinding.FieldName = 'Production_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvTotal_LF: TcxGridDBColumn
        Caption = 'Total Job LF'
        DataBinding.FieldName = 'Total_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvRaisedPanels: TcxGridDBColumn
        Caption = 'Raised Panels'
        DataBinding.FieldName = 'RaisedPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvSheetCount: TcxGridDBColumn
        Caption = 'Sheet Count Grey'
        DataBinding.FieldName = 'SheetCountGrey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvSheetCount2: TcxGridDBColumn
        Caption = 'Sheet Count Yellow'
        DataBinding.FieldName = 'SheetCountYellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvPullOutShelves: TcxGridDBColumn
        Caption = 'Pull Out Shelves'
        DataBinding.FieldName = 'PullOutShelves'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvDrawerBoxes: TcxGridDBColumn
        Caption = 'Drawer Boxes'
        DataBinding.FieldName = 'DrawerBoxes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvDadoDrawerBoxes: TcxGridDBColumn
        Caption = 'Dado Drawers'
        DataBinding.FieldName = 'DadoDrawerBoxes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvDovetailDrawers: TcxGridDBColumn
        Caption = 'Dovetail Drawers'
        DataBinding.FieldName = 'DovetailDrawers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvNonDovetailDrawers: TcxGridDBColumn
        Caption = 'Non - Dovetail Drawers'
        DataBinding.FieldName = 'NonDovetailDrawers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvFaceFrames: TcxGridDBColumn
        Caption = 'Face Frames'
        DataBinding.FieldName = 'FaceFrames'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvBeadedOpenings: TcxGridDBColumn
        Caption = 'Beaded Opening'
        DataBinding.FieldName = 'BeadedOpenings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvFluting: TcxGridDBColumn
        DataBinding.FieldName = 'Fluting'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvQuarterPanels: TcxGridDBColumn
        Caption = '1/4" Panels'
        DataBinding.FieldName = 'QuarterPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvShakerPanel: TcxGridDBColumn
        Caption = 'Shaker Panels'
        DataBinding.FieldName = 'ShakerPanel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvAppliedPanels: TcxGridDBColumn
        Caption = 'Applied Panels'
        DataBinding.FieldName = 'AppliedPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvCorbels: TcxGridDBColumn
        DataBinding.FieldName = 'Corbels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvDoors: TcxGridDBColumn
        DataBinding.FieldName = 'Doors'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvDrawerFaces: TcxGridDBColumn
        Caption = 'Drawer Faces'
        DataBinding.FieldName = 'DrawerFaces'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvDoorAndDrawerFaces: TcxGridDBColumn
        Caption = 'Doors, Drawer Faces, Pull-Outs & Corbels'
        DataBinding.FieldName = 'DoorAndDrawerFaces'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 90
      end
      object tvDoors_InHouse: TcxGridDBColumn
        Caption = 'Doors - In House'
        DataBinding.FieldName = 'Doors_InHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvDrawerFaces_InHouse: TcxGridDBColumn
        Caption = 'Drawer Faces - In House'
        DataBinding.FieldName = 'DrawerFaces_InHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvDoorAndDrawerFaces_InHouse: TcxGridDBColumn
        Caption = 'Doors, Drawer Faces, Pull-Outs & Corbels'
        DataBinding.FieldName = 'DoorAndDrawerFaces_InHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 85
      end
      object tvDoorDrawerSlabBPNFFB: TcxGridDBColumn
        Caption = 'Doors, Drawer Faces, Applied Slabs, BPNs & FFBs'
        DataBinding.FieldName = 'DoorDrawerSlabBPNFFB'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 90
      end
      object tvDoorDrawerSlabBPNFFBCorbels: TcxGridDBColumn
        Caption = 
          'Doors, Drawer Faces, Applied Slabs, BPNs, FFBs, Pull-Outs & Corb' +
          'els'
        DataBinding.FieldName = 'DoorDrawerSlabBPNFFBCorbels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 90
      end
      object tvTotalLF_Frameless: TcxGridDBColumn
        DataBinding.FieldName = 'TotalLF_Frameless'
      end
      object tvShelves: TcxGridDBColumn
        DataBinding.FieldName = 'Shelves'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object tvTK_Platforms: TcxGridDBColumn
        Caption = 'TK Platforms'
        DataBinding.FieldName = 'TK_Platforms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvNum_of_cabs_grey: TcxGridDBColumn
        Caption = '# of Grey Cabs'
        DataBinding.FieldName = 'Num_of_cabs_grey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvNum_of_cabs_yellow: TcxGridDBColumn
        Caption = '# of Yellow Cabs'
        DataBinding.FieldName = 'Num_of_cabs_yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvSheetCountShelves: TcxGridDBColumn
        Caption = 'Sheet Count Shelves'
        DataBinding.FieldName = 'SheetCountShelves'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvEdgeband_Grey: TcxGridDBColumn
        Caption = 'Edgeband Grey'
        DataBinding.FieldName = 'Edgeband_Grey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvEdgeband_yellow: TcxGridDBColumn
        Caption = 'Edgeband Yellow'
        DataBinding.FieldName = 'Edgeband_yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvBrentwoodPanels: TcxGridDBColumn
        Caption = 'Brentwood Panels'
        DataBinding.FieldName = 'BrentwoodPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvAMPanels: TcxGridDBColumn
        Caption = 'AM Panels Recessed'
        DataBinding.FieldName = 'AMPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvAMPanelsApplied: TcxGridDBColumn
        Caption = 'AM Panels Applied'
        DataBinding.FieldName = 'AMPanelsApplied'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
      object tvPanelAppliedMolding: TcxGridDBColumn
        Caption = 'Panel Applied Molding'
        DataBinding.FieldName = 'PanelAppliedMolding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvAppliedSlabs: TcxGridDBColumn
        Caption = 'Applied Slabs'
        DataBinding.FieldName = 'AppliedSlabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvBPN_FFB: TcxGridDBColumn
        Caption = 'BPNs & FFBs'
        DataBinding.FieldName = 'BPN_FFB'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
      end
      object tvWallFillers: TcxGridDBColumn
        Caption = 'Wall Fillers'
        DataBinding.FieldName = 'WallFillers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 55
      end
      object tvLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object tvLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
      end
      object tvLastUpdatedDate: TcxGridDBColumn
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastUpdatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLastUpdatedBy: TcxGridDBColumn
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastUpdatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
      end
      object tvNumOfLoosePanels: TcxGridDBColumn
        Caption = '# of Loose Panels'
        DataBinding.FieldName = 'Num_of_Loose_Panels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object qryMfgQuantities: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM Manuf_Job_Quantities_View'#13#10
    Parameters = <>
    Left = 64
    Top = 136
  end
  object dsMfgQuantities: TDataSource
    DataSet = qryMfgQuantities
    Left = 96
    Top = 136
  end
end
