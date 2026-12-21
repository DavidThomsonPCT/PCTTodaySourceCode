inherited frmMfgQuantities: TfrmMfgQuantities
  Left = 1957
  Top = 0
  Caption = 'Manufacturing Schedule'
  ClientHeight = 756
  ClientWidth = 1110
  Color = clBtnFace
  TransparentColorValue = clNone
  Menu = JvMainMenu1
  Position = poMainFormCenter
  TextHeight = 13
  object SpeedButton1: TSpeedButton [0]
    Left = 554
    Top = 354
    Width = 23
    Height = 22
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 737
    Width = 1110
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1110
    Height = 672
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 658
    ExplicitHeight = 274
    object gvMfgQuantities: TcxGridDBTableView
      OnDblClick = gvMfgQuantitiesDblClick
      OnMouseDown = gvLoadJobsMouseDown
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsMfgQuantities
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvMfgQuantitiesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvMfgQuantitiesJobNum
        end>
      DataController.OnCompare = gvLoadJobsDataControllerCompare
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
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvLoadJobsCustomDrawGroupCell
      object gvMfgQuantitiesJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 50
      end
      object gvMfgQuantitiesJobNum: TcxGridDBColumn
        AlternateCaption = 'JobNum'
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 40
      end
      object gvMfgQuantitiesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 30
      end
      object gvMfgQuantitiesSales_Class: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesOrders: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvMfgQuantitiesOrdersStylesGetContentStyle
        Width = 50
      end
      object gvMfgQuantitiesNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvMfgQuantitiesConstruction_Type: TcxGridDBColumn
        AlternateCaption = 'Construction_Type'
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgQuantitiesConstruction_TypeStylesGetContentStyle
        Width = 140
      end
      object gvMfgQuantitiesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 120
      end
      object gvMfgQuantitiesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 80
      end
      object gvMfgQuantitiesBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 75
      end
      object gvMfgQuantitiesMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 65
      end
      object gvMfgQuantitiesPercent_Complete_of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgQuantitiesCustom_LF: TcxGridDBColumn
        Caption = 'Custom Job LF'
        DataBinding.FieldName = 'Custom_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesCustom_LFGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesProduction_LF: TcxGridDBColumn
        Caption = 'Prod. Job LF'
        DataBinding.FieldName = 'Production_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesCustom_LFGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesTotal_LF: TcxGridDBColumn
        Caption = 'Total Job LF'
        DataBinding.FieldName = 'Total_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesCustom_LFGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesRaisedPanels: TcxGridDBColumn
        Caption = 'Raised Panels'
        DataBinding.FieldName = 'RaisedPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesSheetCount: TcxGridDBColumn
        Caption = 'Sheet Count Grey'
        DataBinding.FieldName = 'SheetCountGrey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesSheetCount2: TcxGridDBColumn
        Caption = 'Sheet Count Yellow'
        DataBinding.FieldName = 'SheetCountYellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesPullOutShelves: TcxGridDBColumn
        Caption = 'Pull Out Shelves'
        DataBinding.FieldName = 'PullOutShelves'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesDrawerBoxes: TcxGridDBColumn
        Caption = 'Drawer Boxes'
        DataBinding.FieldName = 'DrawerBoxes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesDadoDrawerBoxes: TcxGridDBColumn
        Caption = 'Dado Drawers'
        DataBinding.FieldName = 'DadoDrawerBoxes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesDovetailDrawers: TcxGridDBColumn
        Caption = 'Dovetail Drawers'
        DataBinding.FieldName = 'DovetailDrawers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesNonDovetailDrawers: TcxGridDBColumn
        Caption = 'Non - Dovetail Drawers'
        DataBinding.FieldName = 'NonDovetailDrawers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesFaceFrames: TcxGridDBColumn
        Caption = 'Face Frames'
        DataBinding.FieldName = 'FaceFrames'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesBeadedOpenings: TcxGridDBColumn
        Caption = 'Beaded Opening'
        DataBinding.FieldName = 'BeadedOpenings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesFluting: TcxGridDBColumn
        DataBinding.FieldName = 'Fluting'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesQuarterPanels: TcxGridDBColumn
        Caption = '1/4" Panels'
        DataBinding.FieldName = 'QuarterPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesShakerPanel: TcxGridDBColumn
        Caption = 'Shaker Panels'
        DataBinding.FieldName = 'ShakerPanel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesAppliedPanels: TcxGridDBColumn
        Caption = 'Applied Panels'
        DataBinding.FieldName = 'AppliedPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesCorbels: TcxGridDBColumn
        DataBinding.FieldName = 'Corbels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesDoors: TcxGridDBColumn
        DataBinding.FieldName = 'Doors'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesDrawerFaces: TcxGridDBColumn
        Caption = 'Drawer Faces'
        DataBinding.FieldName = 'DrawerFaces'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesDoorAndDrawerFaces: TcxGridDBColumn
        Caption = 'Doors, Drawer Faces, Pull-Outs & Corbels'
        DataBinding.FieldName = 'DoorAndDrawerFaces'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvMfgQuantitiesDoors_InHouse: TcxGridDBColumn
        Caption = 'Doors - In House'
        DataBinding.FieldName = 'Doors_InHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesDrawerFaces_InHouse: TcxGridDBColumn
        Caption = 'Drawer Faces - In House'
        DataBinding.FieldName = 'DrawerFaces_InHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesDoorAndDrawerFaces_InHouse: TcxGridDBColumn
        Caption = 'Doors, Drawer Faces, Pull-Outs & Corbels'
        DataBinding.FieldName = 'DoorAndDrawerFaces_InHouse'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvMfgQuantitiesDoorDrawerSlabBPNFFB: TcxGridDBColumn
        Caption = 'Doors, Drawer Faces, Applied Slabs, BPNs & FFBs'
        DataBinding.FieldName = 'DoorDrawerSlabBPNFFB'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvMfgQuantitiesDoorDrawerSlabBPNFFBCorbels: TcxGridDBColumn
        Caption = 
          'Doors, Drawer Faces, Applied Slabs, BPNs, FFBs, Pull-Outs & Corb' +
          'els'
        DataBinding.FieldName = 'DoorDrawerSlabBPNFFBCorbels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvMfgQuantitiesTotalLF_Frameless: TcxGridDBColumn
        Caption = 'Total LF Frameless'
        DataBinding.FieldName = 'TotalLF_Frameless'
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgQuantitiesShelves: TcxGridDBColumn
        DataBinding.FieldName = 'Shelves'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMfgQuantitiesRaisedPanelsGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taRightJustify
        Width = 65
      end
      object gvMfgQuantitiesTK_Platforms: TcxGridDBColumn
        Caption = 'TK Platforms'
        DataBinding.FieldName = 'TK_Platforms'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesNum_of_cabs_grey: TcxGridDBColumn
        Caption = '# of Grey Cabs'
        DataBinding.FieldName = 'Num_of_cabs_grey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesNum_of_cabs_yellow: TcxGridDBColumn
        Caption = '# of Yellow Cabs'
        DataBinding.FieldName = 'Num_of_cabs_yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesSheetCountShelves: TcxGridDBColumn
        Caption = 'Sheet Count Shelves'
        DataBinding.FieldName = 'SheetCountShelves'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesEdgeband_Grey: TcxGridDBColumn
        Caption = 'Edgeband Grey'
        DataBinding.FieldName = 'Edgeband_Grey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesEdgeband_yellow: TcxGridDBColumn
        Caption = 'Edgeband Yellow'
        DataBinding.FieldName = 'Edgeband_yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesBrentwoodPanels: TcxGridDBColumn
        Caption = 'Brentwood Panels'
        DataBinding.FieldName = 'BrentwoodPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesAMPanels: TcxGridDBColumn
        Caption = 'AM Panels Recessed'
        DataBinding.FieldName = 'AMPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesAMPanelsApplied: TcxGridDBColumn
        Caption = 'AM Panels Applied'
        DataBinding.FieldName = 'AMPanelsApplied'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgQuantitiesPanelAppliedMolding: TcxGridDBColumn
        Caption = 'Panel Applied Molding'
        DataBinding.FieldName = 'PanelAppliedMolding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesAppliedSlabs: TcxGridDBColumn
        Caption = 'Applied Slabs'
        DataBinding.FieldName = 'AppliedSlabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesBPN_FFB: TcxGridDBColumn
        Caption = 'BPNs & FFBs'
        DataBinding.FieldName = 'BPN_FFB'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgQuantitiesWallFillers: TcxGridDBColumn
        Caption = 'Wall Fillers'
        DataBinding.FieldName = 'WallFillers'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMfgQuantitiesLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgQuantitiesLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgQuantitiesLastUpdatedDate: TcxGridDBColumn
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastUpdatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgQuantitiesLastUpdatedBy: TcxGridDBColumn
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastUpdatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgQuantitiesWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
      end
      object gvMfgQuantitiesNumOfLoosePanels: TcxGridDBColumn
        Caption = '# of Loose Panels'
        DataBinding.FieldName = 'Num_of_Loose_Panels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgQuantitiesOldJobEntryForm: TcxGridDBColumn
        Caption = 'Old Form'
        DataBinding.FieldName = 'OldJobEntryForm'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object gvFaceFrame: TcxGridDBBandedTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsFaceFrame
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvFaceFrameJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'JobID'
          Column = gvFaceFrameJobNum
        end>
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
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Cutting'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Kitting'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Assembly'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Shaker Panels'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Beaded Openings'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Panels'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Misc Tasks'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
        end>
      object gvFaceFrameID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFramePart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFaceFrameOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFaceFrameNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFaceFrameContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFaceFrameJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFaceFrameConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFaceFrameFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFaceFrameWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFaceFrameMfg_Stage: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Mfg Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFaceFrameMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Face Frame % Complete'
        DataBinding.FieldName = 'FF_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFaceFrameHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvFaceFrameJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Cutting_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Cutting Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_Cutting_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Cutting_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Cutting_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Cutting Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FF_Cutting_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Cutting_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Cutting Completed Qty'
        Caption = 'Completed'
        DataBinding.FieldName = 'FF_Cutting_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Cutting_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Cutting % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_Cutting_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Cutting_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Kitting_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Kitting Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_Kitting_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Kitting_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Kitting_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Kitting Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FF_Kitting_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Kitting_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Kitting Completed Qty'
        Caption = 'Completed'
        DataBinding.FieldName = 'FF_Kitting_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Kitting_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Kitting % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_Kitting_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Kitting_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Assembly_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Assembly Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_Assembly_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Assembly_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Assembly_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Assembly Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FF_Assembly_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Assembly_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Assembly Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'FF_Assembly_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Assembly_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Assembly_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Assembly % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_Assembly_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_Assembly_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_BeadedOpenings_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hrs'
        DataBinding.FieldName = 'FF_BeadedOpenings_TotalTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        OnGetDisplayText = gvFaceFrameMiscTasksTotalTaskHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_BeadedOpenings_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_BeadedOpenings_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Beaded Openings Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_BeadedOpenings_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_BeadedOpenings_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_BeadedOpenings_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Beaded Openings Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FF_BeadedOpenings_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_BeadedOpenings_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Beaded Openings % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_BeadedOpenings_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_BeadedOpenings_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_AssemblePanels_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_AssemblePanels_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_AssemblePanels_PercentCompleteStylesGetContentSty
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_AssemblePanels_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FF_AssemblePanels_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_AssemblePanels_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'FF_AssemblePanels_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_AssemblePanels_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_AssemblePanels_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_AssemblePanels_PercentCompleteStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_ShakerPanels_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Shaker Panels Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_ShakerPanels_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_ShakerPanels_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_ShakerPanels_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Shaker Panels Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FF_ShakerPanels_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_ShakerPanels_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Shaker Panels Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'FF_ShakerPanels_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_ShakerPanels_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_ShakerPanels_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Face Frame Shaker Panels % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_ShakerPanels_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameFF_ShakerPanels_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Comments: TcxGridDBBandedColumn
        Caption = 'Face Frame Comments'
        DataBinding.FieldName = 'FF_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFramePlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvFaceFrameMiscTasksTotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FF_Misc_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameMiscTasksPercentCompleteStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFaceFrameMiscTasksTotalTaskHours: TcxGridDBBandedColumn
        Caption = 'Total Task Hrs'
        DataBinding.FieldName = 'FF_Misc_TotalTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        OnGetDisplayText = gvFaceFrameMiscTasksTotalTaskHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameMiscTasksPercentCompleteStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFaceFrameMiscTasksCompletedTaskHours: TcxGridDBBandedColumn
        Caption = 'Completed Task Hours'
        DataBinding.FieldName = 'FF_Misc_CompTaskHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFaceFrameMiscTasksPercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'FF_Misc_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFaceFrameMiscTasksPercentCompleteStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFaceFrameFF_Misc_RemainingQty: TcxGridDBBandedColumn
        DataBinding.FieldName = 'FF_Misc_RemainingQty'
        Visible = False
        Position.BandIndex = 7
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFaceFrameMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object gvNailing: TcxGridDBBandedTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsNailing
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvNailingJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvNailingJobNum
        end>
      DateTimeHandling.UseLongDateFormat = False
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
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Stacking'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Custom Nailing'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Production Nailing'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Sanding'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Panel Ends'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Custom Items - Nailing'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Nailing Complete'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Styles.Header = dmMfgQuantities.cxStyle4
        end>
      object gvNailingJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvNailingOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvNailingContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvNailingJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvNailingConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvNailingWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvNailingFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvNailingMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvNailingMfg_Stage: TcxGridDBBandedColumn
        Caption = 'Mfg Stage'
        DataBinding.FieldName = 'Mfg_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvNailingNail_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Nailing Dept % Complete'
        DataBinding.FieldName = 'Nail_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvNailingHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvNailingJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvNailingNail_Stacking_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Nail_Stacking_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_Stacking_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_Stacking_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'NAIL_Stacking_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNail_Stacking_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'NAIL_Stacking_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNail_Stacking_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Nail_Stacking_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_Stacking_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingNail_CustomNail_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'NAIL_Custom_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvNailingNail_ProductNail_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_CustomNail_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_CustomNail_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'NAIL_Custom_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNail_CustomNail_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'NAIL_Custom_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_CustomNail_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNail_CustomNail_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Nail_Custom_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_CustomNail_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingNail_ProductNail_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'NAIL_Production_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvNailingNail_ProductNail_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_ProductNail_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_ProductNail_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'NAIL_Production_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNail_ProductNail_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'NAIL_Production_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_ProductNail_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNail_ProductNail_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Nail_Production_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_ProductNail_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingNail_Sanding_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Nail_Sanding_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvNailingNail_ProductNail_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_Sanding_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_Sanding_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'NAIL_Sanding_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNail_Sanding_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'NAIL_Sanding_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_Sanding_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNail_Sanding_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Nail_Sanding_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_Sanding_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingNail_PanelEnds_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Nail_PanelEnds_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_PanelEnds_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_PanelEnds_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'NAIL_PanelEnds_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNail_PanelEnds_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'NAIL_PanelEnds_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_PanelEnds_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNail_PanelEnds_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Nail_PanelEnds_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_PanelEnds_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingNail_Comments: TcxGridDBBandedColumn
        Caption = 'Nailing Comments'
        DataBinding.FieldName = 'Nail_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingPlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_NailingComplete_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Nail_NailingComplete_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_NailingComplete_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNail_NailingComplete_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'NAIL_NailingComplete_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNail_NailingComplete_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'NAIL_NailingComplete_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_NailingComplete_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNail_NailingComplete_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Nail_NailingComplete_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNail_NailingComplete_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvNailingNAIL_CustomItems_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'NAIL_CustomItems_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        OnGetDisplayText = gvNailingNAIL_CustomItems_Hours_TotalGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNAIL_CustomItems_Hours_TotalStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvNailingNAIL_CustomItems_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Completed Hours'
        DataBinding.FieldName = 'NAIL_CustomItems_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvNailingNAIL_CustomItems_Hours_TotalGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvNailingNAIL_CustomItems_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Hours'
        DataBinding.FieldName = 'NAIL_CustomItems_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvNailingNAIL_CustomItems_Hours_TotalGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNAIL_CustomItems_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'NAIL_CustomItems_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleNail_TotalNail_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvNailingNAIL_CustomItems_Hours_TotalStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvNailingMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvNailingNum_of_cabs_grey: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Num_of_cabs_grey'
        Visible = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvNailingNum_of_cabs_yellow: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Num_of_cabs_yellow'
        Visible = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
    end
    object gvCDR: TcxGridDBBandedTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsCDR
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvCDRJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvCDRJobNum
        end>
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
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Dovetail Drawer Receiving'
          Styles.Header = dmMfgQuantities.cxStyle4
          Visible = False
        end
        item
          Caption = 'Door Receiving'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Door Boring'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Door Sanding'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
        end>
      object gvCDRJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCDRJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCDRPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCDROrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvCDROrdersStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvCDRNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvCDRContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCDRJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvCDRConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvCDRWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvCDRFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvCDRDoors_Needed: TcxGridDBBandedColumn
        Caption = 'Doors Ordered'
        DataBinding.FieldName = 'Doors_Needed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvCDRDoors_Due: TcxGridDBBandedColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvCDRDrawers_Due: TcxGridDBBandedColumn
        Caption = 'Dovetails Due'
        DataBinding.FieldName = 'Drawers_Due'
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvCDRDoor_Vendor: TcxGridDBBandedColumn
        Caption = 'Door Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvCDRMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvCDRCDR_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Door Dept % Complete'
        DataBinding.FieldName = 'CDR_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvCDRHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvCDRJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvCDRCDR_DovetailReceive_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Dovetail Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'CDR_DovetailReceive_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DovetailReceive_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCDRCDR_DovetailReceive_RemainingQty: TcxGridDBBandedColumn
        AlternateCaption = 'Dovetail Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'CDR_DovetailReceive_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCDRCDR_DovetailReceive_CompletedQty: TcxGridDBBandedColumn
        AlternateCaption = 'Dovetail Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CDR_DovetailReceive_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCDRCDR_DovetailReceive_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Dovetail % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'CDR_DovetailReceive_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DovetailReceive_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorReceive_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Door Receiving Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'CDR_DoorReceive_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DoorReceive_TotalQtyStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorReceive_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Door Receiving Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'CDR_DoorReceive_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorReceive_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Door Receiving Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CDR_DoorReceive_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorReceive_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Door Receiving % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'CDR_DoorReceive_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DoorReceive_TotalQtyStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorBoring_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Door Boring Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'CDR_DoorBoring_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DoorBoring_TotalQtyStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorBoring_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Door Boring Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'CDR_DoorBoring_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorBoring_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Door Boring Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CDR_DoorBoring_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorBoring_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Door Boring % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'CDR_DoorBoring_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DoorBoring_TotalQtyStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorSanding_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Door Sanding Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'CDR_DoorSanding_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DoorSanding_TotalQtyStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorSanding_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Door Sanding Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'CDR_DoorSanding_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorSanding_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Door Sanding Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CDR_DoorSanding_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCDRCDR_DoorSanding_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Door Sanding % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'CDR_DoorSanding_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCDRCDR_DoorSanding_TotalQtyStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCDRCDR_Comments: TcxGridDBBandedColumn
        Caption = 'Door Receiving Comments'
        DataBinding.FieldName = 'CDR_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCDRCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Styles.OnGetContentStyle = gvCDRPlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCDRWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object gvCDRMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object gvFinalAssembly: TcxGridDBBandedTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsWorkload3
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvFinalAssemblyJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Final_DrawerBox_TotalQty'
          Column = gvFinalAssemblyFinal_DrawerBox_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyFinal_DrawerFaceSlide_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyFinal_DrawerInstall_TotalQty
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyFinal_SpecialHardware_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyFinal_FinalInspection_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyFinal_CabinetBoxAssy_TotalQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvFinalAssemblyJobNum
        end>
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
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Drawer Box Assembly'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Dovetail Drawer Receiving'
        end
        item
          Caption = 'Drawer Face & Slide Assembly'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Drawer Install'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Special Hardware'
        end
        item
          Caption = 'Final Inspection'
        end
        item
          Caption = 'Euro Box Assembly'
        end
        item
        end>
      object gvFinalAssemblyJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFinalAssemblyOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinalAssemblyNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinalAssemblyContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinalAssemblyConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinalAssemblyWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFinalAssemblyMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFinalAssemblyHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFinalAssemblyJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Final Assembly Dept % Complete'
        DataBinding.FieldName = 'Final_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerBox_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Final_DrawerBox_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DrawerBox_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerBox_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_DrawerBox_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerBox_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_DrawerBox_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerBox_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_DrawerBox_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DrawerBox_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DovetailReceive_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Final_DovetailReceive_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DovetailReceive_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DovetailReceive_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_DovetailReceive_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DovetailReceive_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_DovetailReceive_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DovetailReceive_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_DovetailReceive_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DovetailReceive_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerFaceSlide_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Final_DrawerFaceSlide_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DrawerFaceSlide_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerFaceSlide_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_DrawerFaceSlide_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerFaceSlide_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_DrawerFaceSlide_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerFaceSlide_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_DrawerFaceSlide_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DrawerFaceSlide_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerInstall_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Final_DrawerInstall_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DrawerInstall_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerInstall_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_DrawerInstall_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerInstall_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_DrawerInstall_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_DrawerInstall_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_DrawerInstall_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_DrawerInstall_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_SpecialHardware_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Special Hardware Total Qty'
        Caption = 'Total Task Hrs'
        DataBinding.FieldName = 'Final_SpecialHardware_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_SpecialHardware_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_SpecialHardware_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Final_SpecialHardware_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_SpecialHardware_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Special Hardware Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_SpecialHardware_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_SpecialHardware_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Special Hardware Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_SpecialHardware_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_SpecialHardware_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Special Hardware % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_SpecialHardware_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameOldFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_SpecialHardware_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_FinalInspection_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Final_FinalInspection_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_FinalInspection_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_FinalInspection_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_FinalInspection_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_FinalInspection_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_FinalInspection_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_FinalInspection_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_FinalInspection_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_FinalInspection_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_CabinetBoxAssy_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Final_CabinetBoxAssy_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_CabinetBoxAssy_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_CabinetBoxAssy_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Final_CabinetBoxAssy_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_CabinetBoxAssy_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Final_CabinetBoxAssy_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Assembly_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_CabinetBoxAssy_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Final_CabinetBoxAssy_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameOldFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyFinal_CabinetBoxAssy_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_Comments: TcxGridDBBandedColumn
        Caption = 'Final Assembly Comments'
        DataBinding.FieldName = 'Final_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalAssemblyCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalAssemblyPlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAssemblyFinal_Hours_Total: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Final_Hours_Total'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvFinalAssemblyWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvFinalAssemblyMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object gvFinishingQuantities: TcxGridDBTableView
      OnDblClick = gvFinishingQuantitiesDblClick
      OnMouseDown = gvFinishingQuantitiesMouseDown
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsFinishingQuantities
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.OnCompare = gvLoadJobsDataControllerCompare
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
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvFinishingQuantitiesCustomDrawGroupCell
      object gvFinishingQuantitiesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
      object gvFinishingQuantitiesJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object gvFinishingQuantitiesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvFinishingQuantitiesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvFinishingQuantitiesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvFinishingQuantitiesbidtype: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishingQuantitiesConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvFinishingQuantitiesOrders: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFinishingQuantitiesOrdersStylesGetContentStyle
        Width = 30
      end
      object gvFinishingQuantitiesContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvFinishingQuantitiesJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvFinishingQuantitiesMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
      end
      object gvFinishingQuantitiesPercent_Complete_of_Job: TcxGridDBColumn
        Caption = '% Job Complete'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesWood: TcxGridDBColumn
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishingQuantitiesFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishingQuantitiesFinish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvFinishingQuantitiesNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvFinishingQuantitiesCabinets_Masking_TotalQty: TcxGridDBColumn
        Caption = 'Cabinet Masking'
        DataBinding.FieldName = 'Cabinets_Masking_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesDDP_TotalQty: TcxGridDBColumn
        Caption = 'DDP Towline'
        DataBinding.FieldName = 'DDP_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesMoldings_TotalQty: TcxGridDBColumn
        Caption = 'Moldings Towline'
        DataBinding.FieldName = 'Moldings_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesCabinets_Towline_TotalQty: TcxGridDBColumn
        Caption = 'Cabinets Towline'
        DataBinding.FieldName = 'Cabinets_Towline_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesDDP_Glazing_TotalQty: TcxGridDBColumn
        Caption = 'DDP Glazing'
        DataBinding.FieldName = 'DDP_Glazing_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesMoldings_Glazing_TotalQty: TcxGridDBColumn
        Caption = 'Moldings Glazing'
        DataBinding.FieldName = 'Moldings_Glazing_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesCabinets_Glazing_TotalQty: TcxGridDBColumn
        Caption = 'Cabinets Glazing'
        DataBinding.FieldName = 'Cabinets_Glazing_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesDDP_Cleaning_TotalQty: TcxGridDBColumn
        Caption = 'DDP QA'
        DataBinding.FieldName = 'DDP_Cleaning_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesMoldings_Cleaning_TotalQty: TcxGridDBColumn
        Caption = 'Moldings QA'
        DataBinding.FieldName = 'Moldings_Cleaning_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesCabinets_QA_TotalQty: TcxGridDBColumn
        Caption = 'Cabinets QA'
        DataBinding.FieldName = 'Cabinets_QA_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishingQuantitiesComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvFinishingQuantitiesComments_Towline: TcxGridDBColumn
        Caption = 'Towline Comments'
        DataBinding.FieldName = 'Comments_Towline'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvFinishingQuantitiesComments_QA: TcxGridDBColumn
        Caption = 'QA Comments'
        DataBinding.FieldName = 'Comments_QA'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvFinishingQuantitiesWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        Width = 50
      end
      object gvFinishingQuantitiesFrameless_AppliedSlabs: TcxGridDBColumn
        Caption = 'Applied Slabs'
        DataBinding.FieldName = 'Frameless_AppliedSlabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvFinishingQuantitiesFrameless_LoosePanels: TcxGridDBColumn
        Caption = 'Loose Panels'
        DataBinding.FieldName = 'Frameless_LoosePanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvFinishingQuantitiesAddCart: TcxGridDBColumn
        Caption = 'Misc Carts'
        DataBinding.FieldName = 'AddCart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvFinishingQuantitiesNum_Of_Cabs_Yellow: TcxGridDBColumn
        Caption = '# of Cabs Yellow'
        DataBinding.FieldName = 'Num_Of_Cabs_Yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object gvMolding: TcxGridDBBandedTableView
      OnEditing = gvMoldingEditing
      DataController.DataSource = dmMfgQuantities.dsMolding
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvMoldingJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvMoldingJobNum
        end>
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 60
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Pulled'
        end
        item
        end>
      object gvMoldingJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMoldingTask_ID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Task_ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvMoldingJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMoldingPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMoldingContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMoldingJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMoldingConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMoldingConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvMoldingWood_Type: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvMoldingFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvMoldingFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvMoldingMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 49
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvMoldingOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvMoldingOrdersStylesGetContentStyle
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMoldingHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvMoldingJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvMoldingMolding_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Molding Dept % Complete'
        DataBinding.FieldName = 'Molding_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvMoldingTotalQty: TcxGridDBBandedColumn
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMoldingTotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMoldingCompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMoldingRemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMoldingPercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMoldingTotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMoldingMold_Comments: TcxGridDBBandedColumn
        Caption = 'Molding Comments'
        DataBinding.FieldName = 'Comments_Moldings'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMoldingCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMoldingPlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMoldingWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvMoldingMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object gvMainSchedule: TcxGridDBTableView
      OnDblClick = gvMainScheduleDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvMainScheduleEditing
      DataController.DataSource = dmMfgQuantities.dsMainScheduling
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvMainScheduleJobNum
        end>
      DataController.Summary.OnAfterSummary = gvMainScheduleDataControllerSummaryAfterSummary
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CellMultiSelect = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderHeight = 40
      OptionsView.Indicator = True
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      object gvMainScheduleID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 50
      end
      object gvMainScheduleJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvMainSchedulePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvMainScheduleLink: TcxGridDBColumn
        Caption = 'Link To Redbook'
        DataBinding.FieldName = 'LinkToRedBook'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvMainScheduleOrders: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvMainScheduleOrdersStylesGetContentStyle
        Width = 33
      end
      object gvMainScheduleNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvMainScheduleContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvMainScheduleJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Width = 120
      end
      object gvMainScheduleSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvMainScheduleWood_Type_Final: TcxGridDBColumn
        Caption = 'Material'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMainScheduleFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvMainScheduleConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Styles.OnGetContentStyle = gvMainScheduleConstruction_TypeStylesGetContentStyle
        Width = 75
      end
      object gvMainScheduleFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMainScheduleFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMainScheduleLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 39
      end
      object gvMainScheduleMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvMainScheduleMfg_StartGetDisplayText
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
      end
      object gvMainScheduleDaysBetween_MfgStart_Today: TcxGridDBColumn
        Caption = 'Days Between Mfg Start & Today'
        DataBinding.FieldName = 'DaysBetween_MfgStart_Today'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMainScheduleSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMainScheduleHoursPerJob: TcxGridDBColumn
        Caption = 'Job Shop Hours'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvMainScheduleJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMainScheduleMfgEng_PercentComplete: TcxGridDBColumn
        Caption = 'Eng Dept.'
        DataBinding.FieldName = 'MfgEng_PercentComplete2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleMfgEng_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleMfgEng_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleCDR_DoorReceive_PercentComplete: TcxGridDBColumn
        Caption = 'Door Recv % Comp'
        DataBinding.FieldName = 'CDR_DoorReceive_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvMainScheduleCDR_DoorSanding_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvMainScheduleCDR_DoorSanding_TotalQty: TcxGridDBColumn
        Caption = 'Door Total Qty'
        DataBinding.FieldName = 'CDR_DoorSanding_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMainScheduleCDR_DoorSanding_PercentComplete: TcxGridDBColumn
        Caption = 'Door Dept.'
        DataBinding.FieldName = 'CDR_DoorSanding_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleCDR_DoorSanding_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleCDR_DoorSanding_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleDDPM_Finish_PercentComplete: TcxGridDBColumn
        Caption = 'DDPM Finish'
        DataBinding.FieldName = 'DDPM_Finish_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvMainScheduleCDR_DoorBoring_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleFinish_DDP_Cleaning_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleDoors_Finish_Percent_Complete: TcxGridDBColumn
        Caption = 'Door Finish'
        DataBinding.FieldName = 'Doors_Finish_Percent_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleDoors_Finish_Percent_CompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleDoors_Finish_Percent_CompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleMoldings_Finish_Percent_Complete: TcxGridDBColumn
        Caption = 'Moldings Finish'
        DataBinding.FieldName = 'Moldings_Finish_Percent_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleMoldings_Finish_Percent_CompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleMoldings_Finish_Percent_CompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleDoors_Due: TcxGridDBColumn
        Caption = 'Doors Due Date'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMainScheduleMil_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Milling Dept.'
        DataBinding.FieldName = 'Mil_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleMil_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleMil_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleFF_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Face Frame'
        DataBinding.FieldName = 'FF_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleFF_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleFF_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleNail_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Nailing Dept.'
        DataBinding.FieldName = 'Nail_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleNail_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleNail_Sanding_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleFinal_CabinetBoxAssy_PercentComplete: TcxGridDBColumn
        Caption = 'Euro Box Assembly'
        DataBinding.FieldName = 'Final_CabinetBoxAssy_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleFinal_CabinetBoxAssy_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleFinal_CabinetBoxAssy_PercentCompleteStylesGetContentStyle
        Width = 50
      end
      object gvMainScheduleCDR_CustomItems_TotalQty2: TcxGridDBColumn
        Caption = 'Custom Items Total Qty'
        DataBinding.FieldName = 'CDR_CustomItems_TotalQty2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMainScheduleCDR_CustomItems_PercentComplete2: TcxGridDBColumn
        Caption = 'Custom Dept.'
        DataBinding.FieldName = 'CDR_CustomItems_PercentComplete2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleCDR_CustomItems_PercentComplete2StylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleFinish_Cabinets_QA_PercentComplete: TcxGridDBColumn
        Caption = 'Cabinet Finish'
        DataBinding.FieldName = 'Finish_Cabinets_QA_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleFinish_Cabinets_QA_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleFinish_Cabinets_QA_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleFinal_FinalInspection_PercentComplete: TcxGridDBColumn
        Caption = 'Final Assy'
        DataBinding.FieldName = 'Final_FinalInspection_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMainScheduleFinal_FinalInspection_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleFinal_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMainScheduleClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed By Manufacting'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMainSchedulePercent_Complete_of_Job: TcxGridDBColumn
        Caption = 'Percent Complete of Job'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvMainSchedulePercent_Complete_of_JobPropertiesValidate
        Visible = False
        OnGetDisplayText = gvMainScheduleCDR_DoorBoring_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMainScheduleCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMainScheduleCommitted_Delivery_DateStylesGetContentStyle
        Width = 62
      end
      object gvMainScheduleShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object gvMainScheduleMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 245
      end
      object gvMainScheduleWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMainScheduleHours_Eng: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_Eng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_Doors: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_Doors'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_DoorFinish: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_DoorFinish'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_Moldings: TcxGridDBColumn
        Caption = 'Hours_Molding'
        DataBinding.FieldName = 'Hours_Moldings'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 50
      end
      object gvMainScheduleHours_Milling: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_Milling'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_FaceFrame: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_FaceFrame'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_Nailing: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_Nailing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_EuroBox: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_EuroBox'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_CI: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_CI'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_CabFinish: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_CabFinish'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
      object gvMainScheduleHours_Final: TcxGridDBColumn
        DataBinding.FieldName = 'Hours_Final'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
      end
    end
    object gvMfgEngineering: TcxGridDBBandedTableView
      OnDblClick = gvMfgEngineeringDblClick
      OnCellClick = gvMfgEngineeringCellClick
      DataController.DataSource = dmMfgQuantities.dsMfgEng
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringDoorOrder_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringJobPrep_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringJobEng_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringCheckOptimization_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringJobReview_TotalQty
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvMfgEngineeringJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringENG_BBGEng_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringENG_GrayEng_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvMfgEngineeringENG_RedEng_TotalQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringDoorOrder_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringJobPrep_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringJobEng_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringCheckOptimization_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringJobReview_TotalQty
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvMfgEngineeringJobNum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringENG_GrayEng_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringENG_RedEng_TotalQty
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvMfgEngineeringENG_BBGEng_TotalQty
        end>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.BandsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvMfgEngineeringCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Material Ordered'
          Width = 64
        end
        item
          Caption = 'Doors Ordered'
          Width = 85
        end
        item
          Caption = 'Job Prepped'
          Width = 85
        end
        item
          Caption = 'Job Engineered'
          Visible = False
        end
        item
          Caption = 'Job Engineered - Gray'
          Width = 85
        end
        item
          Caption = 'Job Engineered - BBG'
          Width = 85
        end
        item
          Caption = 'Job Engineered - Red'
          Width = 85
        end
        item
          Caption = 'Job Checked & Optimized'
          Width = 85
        end
        item
          Caption = 'Job Reviewed'
          Width = 85
        end
        item
        end>
      object gvMfgEngineeringJobID: TcxGridDBBandedColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 22
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringOrdersStylesGetContentStyle
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringLinkToRedBook: TcxGridDBBandedColumn
        Caption = 'Link To Red Book'
        DataBinding.FieldName = 'LinkToRedBook'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringLinkToGrayBook: TcxGridDBBandedColumn
        Caption = 'Link to Gray Book'
        DataBinding.FieldName = 'LinkToGrayBook'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMfgEngineeringWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringWood_Type_FinalStylesGetContentStyle
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvMfgEngineeringConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringConstruction_TypeStylesGetContentStyle
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvMfgEngineeringHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvMfgEngineeringGreen_Folder_Completed: TcxGridDBBandedColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 26
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFinalized_Sales: TcxGridDBBandedColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 27
        Position.RowIndex = 0
      end
      object gvMfgEngineeringEng_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 25
        Position.RowIndex = 0
      end
      object gvMfgEngineeringMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoors_Needed: TcxGridDBBandedColumn
        Caption = 'Door Order Date'
        DataBinding.FieldName = 'Doors_Needed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoors_Due: TcxGridDBBandedColumn
        Caption = 'Door Due Date'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoor_Vendor: TcxGridDBBandedColumn
        Caption = 'Door Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoors_Received: TcxGridDBBandedColumn
        Caption = 'Doors Received'
        DataBinding.FieldName = 'Doors_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDrawers_Needed: TcxGridDBBandedColumn
        Caption = 'Dovetail Order Date'
        DataBinding.FieldName = 'Drawers_Needed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDrawers_Due: TcxGridDBBandedColumn
        Caption = 'Dovetail Due Date'
        DataBinding.FieldName = 'Drawers_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDrawers_Vendor: TcxGridDBBandedColumn
        Caption = 'Dovetail Vendor'
        DataBinding.FieldName = 'Drawers_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDrawers_Received: TcxGridDBBandedColumn
        Caption = 'Dovetail Received'
        DataBinding.FieldName = 'Drawers_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 20
        Position.RowIndex = 0
      end
      object gvMfgEngineeringOrderDoors: TcxGridDBBandedColumn
        Caption = 'Order Doors Trigger'
        DataBinding.FieldName = 'OrderDoors'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 24
        Position.RowIndex = 0
      end
      object gvMfgEngineeringTotal_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Mfg Eng Dept % Complete'
        DataBinding.FieldName = 'Eng_Total_PercentComplete2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
      object gvMfgEngineeringMfgProcessed: TcxGridDBBandedColumn
        Caption = 'MTO Processed'
        DataBinding.FieldName = 'MfgProcessed'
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
        Styles.OnGetContentStyle = gvMfgEngineeringMfgProcessedStylesGetContentStyle
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 29
        Position.RowIndex = 0
      end
      object gvMfgEngineeringMTO: TcxGridDBBandedColumn
        DataBinding.FieldName = 'MTO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringMTOStylesGetContentStyle
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 30
        Position.RowIndex = 0
      end
      object gvMfgEngineeringLastExpectedDate: TcxGridDBBandedColumn
        Caption = 'Last MTO Expected'
        DataBinding.FieldName = 'LastExpectedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 31
        Position.RowIndex = 0
      end
      object gvMfgEngineeringWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        Position.BandIndex = 0
        Position.ColIndex = 23
        Position.RowIndex = 0
      end
      object gvMfgEngineeringLongLeadMaterial: TcxGridDBBandedColumn
        DataBinding.FieldName = 'LongLeadMaterial'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 28
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCADTool: TcxGridDBBandedColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 32
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoorOrder_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_DoorOrder_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoorOrder_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_DoorOrder_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringDoorOrder_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoorOrder_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_DoorOrder_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoorOrder_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_DoorOrder_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringDoorOrder_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_DoorOrder_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringDoorOrder_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringMaterialTotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_OrderMaterial_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringMaterialComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_OrderMaterial_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobPrep_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_JobPrep_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobPrep_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_JobPrep_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobPrep_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobPrep_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_JobPrep_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobPrep_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_JobPrep_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobPrep_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_JobPrep_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobPrep_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobEng_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_JobEng_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobEng_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_JobEng_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobEng_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_JobEng_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobEng_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_JobEng_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobEng_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Eng_JobEng_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_GrayEng_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_GrayEng_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_GrayEng_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_GrayEng_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_GrayEng_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_GrayEng_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_GrayEng_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_GrayEng_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringEng_GrayEng_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_GrayEng_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;-,0.0'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_BBGEng_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_BBGEng_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_BBGEng_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_BBGEng_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringENG_BBGEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_BBGEng_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_BBGEng_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_BBGEng_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_BBGEng_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringEng_BBGEng_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_BBGEng_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;-,0.0'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringENG_BBGEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_RedEng_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_RedEng_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_RedEng_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_RedEng_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringENG_RedEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_RedEng_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_RedEng_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringENG_RedEng_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_RedEng_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringEng_RedEng_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_RedEng_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0;-,0.0'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringENG_RedEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCheckOptimization_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_CheckOptimization_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCheckOptimization_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_CheckOptimization_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringCheckOptimization_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCheckOptimization_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_CheckOptimization_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCheckOptimization_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_CheckOptimization_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCheckOptimization_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_CheckOptimization_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringCheckOptimization_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobReview_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'ENG_JobReview_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvMfgQuantitiesTotalCustomerHrsGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobReview_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'ENG_JobReview_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobReview_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobReview_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'ENG_JobReview_RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobReview_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'ENG_JobReview_CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringJobReview_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Comp.'
        DataBinding.FieldName = 'Eng_JobReview_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringJobReview_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMfgEngineeringCommitted_Delivery_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringComments: TcxGridDBBandedColumn
        Caption = 'Mfg Engineering Comments'
        DataBinding.FieldName = 'MfgEng_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 10
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringLateChangeStatus: TcxGridDBBandedColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
    end
    object gvLoadJobs: TcxGridDBTableView
      OnDblClick = gvSchedulingDblClick
      OnMouseDown = gvLoadJobsMouseDown
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnCellClick = gvLoadJobsCellClick
      OnEditing = gvLoadJobsEditing
      DataController.DataSource = dmMfgQuantities.dsScheduling
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsMfg_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsFF_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsMil_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsNail_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsCDR_Total_Hours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsHoursPerJob
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsLF_Size_Final
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsFinal_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsFinishing_Total_Baseline_Total
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsMfg_Total_Hours_FirstHalf
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsMfgEng_Baseline_Hours_Total
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsMfg_Cost_Amount_Total
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsRevenuePerShopHour
        end
        item
          Format = ',0.00'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsJobMargin
        end
        item
          Format = ',0.00'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsCabinetMargin
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsCabinetCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsComputerCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsTotalCost
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsField_Custom_BaselineTotal
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsRevenuePerFinalLF
        end
        item
          Format = ',0.00'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsShopHourPerLF
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvLoadJobsJobNum
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsEst_Mfg_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsShopHourPerLF
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsMfgShopHours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsField_Sanding_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsField_Storage_BaselineTotal
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsMillingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsFaceFrameRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsNailingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsSandingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsDoorsRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsCustomRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsFinishingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsFinalRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Position = spFooter
          Column = gvLoadJobsStorageRatio
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsCalcMFGShopHours
        end
        item
          Format = '$,0;($,)'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsFinalized
        end
        item
          Format = '0.0;-0.0'
          Kind = skSum
          Position = spFooter
          Column = gvLoadJobsCalcMFGandShopHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsMfg_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsFF_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsMil_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsNail_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsCDR_Total_Hours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = gvLoadJobsHoursPerJob
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = gvLoadJobsFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvLoadJobsLF_Size_Final
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsFinal_Total_Hours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsFinishing_Total_Baseline_Total
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsMfg_Total_Hours_FirstHalf
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsMfgEng_Baseline_Hours_Total
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = gvLoadJobsMfg_Cost_Amount_Total
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = gvLoadJobsRevenuePerShopHour
        end
        item
          Format = ',0.00'
          Kind = skCount
          Column = gvLoadJobsJobMargin
        end
        item
          Format = ',0.00'
          Kind = skAverage
          Column = gvLoadJobsCabinetMargin
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = gvLoadJobsCabinetCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = gvLoadJobsComputerCost
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = gvLoadJobsTotalCost
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsField_Custom_BaselineTotal
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = gvLoadJobsRevenuePerFinalLF
        end
        item
          Format = ',0.00'
          Kind = skAverage
          Column = gvLoadJobsShopHourPerLF
        end
        item
          Format = ',0'
          Kind = skCount
          Column = gvLoadJobsJobNum
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsEst_Mfg_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsMfgShopHours
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsField_Sanding_BaselineTotal
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsField_Storage_BaselineTotal
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsMillingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsFaceFrameRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsNailingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsSandingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsDoorsRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsCustomRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsFinishingRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsFinalRatio
        end
        item
          Format = ',0%'
          Kind = skAverage
          Column = gvLoadJobsStorageRatio
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvLoadJobsCalcMFGShopHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvLoadJobsFinalized
        end
        item
          Format = '0,0;-0.0'
          Kind = skSum
          Column = gvLoadJobsCalcMFGandShopHours
        end>
      DataController.Summary.OnAfterSummary = gvLoadJobsDataControllerSummaryAfterSummary
      DataController.OnCompare = gvLoadJobsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationSorted = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CellMultiSelect = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.GroupSummary = dmManufQuantities.cxStyle6
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvLoadJobsCustomDrawGroupCell
      object gvLoadJobsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        Width = 50
      end
      object gvLoadJobsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        VisibleForCustomization = False
        Width = 50
      end
      object gvLoadJobsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvLoadJobsOrdersEdit: TcxGridDBColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvLoadJobsOrdersEditPropertiesValidate
        OnGetDisplayText = gvLoadJobsOrdersEditGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvLoadJobsOrdersEditStylesGetContentStyle
        Width = 30
      end
      object gvLoadJobsOrders: TcxGridDBColumn
        Caption = 'Order2'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsOrdersStylesGetContentStyle
        VisibleForCustomization = False
        Width = 30
      end
      object gvLoadJobsNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Field_NumOfCabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvLoadJobsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Width = 95
      end
      object gvLoadJobsLeadTimeRank: TcxGridDBColumn
        Caption = 'Lead Time Rank'
        DataBinding.FieldName = 'LeadTimeRank'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvLoadJobsLeadWeeks: TcxGridDBColumn
        Caption = 'Lead Weeks'
        DataBinding.FieldName = 'LeadWeeks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 wks;-,0 wks'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForRowLayout = bTrue
        Width = 45
      end
      object gvLoadJobsOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Width = 80
      end
      object gvLoadJobsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Width = 80
      end
      object gvLoadJobsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object gvLoadJobsLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvLoadJobsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arch. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvLoadJobsCalcSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'CalcSelectionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLoadJobsLotStatus: TcxGridDBColumn
        Caption = 'Lot Status'
        DataBinding.FieldName = 'LotStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsLongLeadMaterial: TcxGridDBColumn
        Caption = 'Long Lead Time Material'
        DataBinding.FieldName = 'LongLeadMaterial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLoadJobsLongLeadComments: TcxGridDBColumn
        Caption = 'Long Lead Time Comments'
        DataBinding.FieldName = 'LongLeadComments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taLeftJustify
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvLoadJobsWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Styles.OnGetContentStyle = gvLoadJobsWood_Type_FinalStylesGetContentStyle
        Width = 50
      end
      object gvLoadJobsFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Width = 70
      end
      object gvLoadJobsDoorVendor: TcxGridDBColumn
        Caption = 'Door Supplier'
        DataBinding.FieldName = 'Door_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvLoadJobsMfg_Days: TcxGridDBColumn
        Caption = 'Mfg Days'
        DataBinding.FieldName = 'Mfg_Days'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLoadJobsMfg_Complete: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'Mfg_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvLoadJobspd_SelectionsStage: TcxGridDBColumn
        Caption = 'Selections Stage (PD)'
        DataBinding.FieldName = 'pd_SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvLoadJobsConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Styles.OnGetContentStyle = gvLoadJobsConstruction_TypeStylesGetContentStyle
        Width = 109
      end
      object gvLoadJobsCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvLoadJobspd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from PO Complete to Committed Delivery'
        DataBinding.FieldName = 'WeeksFromPOCompleteCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object gvLoadJobsWeeksFromGFCCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from GFC to Committed Delivery'
        DataBinding.FieldName = 'WeeksFromGFCCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object gvLoadJobsMfgStartvsDoorDel: TcxGridDBColumn
        Caption = 'Mfg Start vs Door Del'
        DataBinding.FieldName = 'MfgStartvsDoorDel'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;-0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMfgStartvsDoorDelStylesGetContentStyle
        Width = 62
      end
      object gvLoadJobsDoors_Due: TcxGridDBColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsDoors_DueStylesGetContentStyle
        Width = 62
      end
      object gvLoadJobsDrawers_Due: TcxGridDBColumn
        Caption = 'Dovetails Due'
        DataBinding.FieldName = 'Drawers_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsDrawers_DueStylesGetContentStyle
        Width = 62
      end
      object gvLoadJobsSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsSite_Ready_DateStylesGetContentStyle
        Width = 62
      end
      object gvLoadJobsCommitted_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvLoadJobsEng_Start: TcxGridDBColumn
        Caption = 'Eng Start'
        DataBinding.FieldName = 'Eng_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days From Site To Commit'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsMfgStartOrderDoors: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'MfgStartOrderDoors'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvLoadJobsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvLoadJobsMfg_StartStylesGetContentStyle
        Width = 62
      end
      object gvLoadJobspd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days From Start to Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object gvLoadJobsServices: TcxGridDBColumn
        DataBinding.FieldName = 'Services'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object gvLoadJobsStorageToCommitt: TcxGridDBColumn
        Caption = 'Storage To Committ'
        DataBinding.FieldName = 'StorageToCommit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLoadJobsSite_Inspect_Date: TcxGridDBColumn
        Caption = 'Site Approved'
        DataBinding.FieldName = 'Site_Inspect_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsSite_Inspect_Notes: TcxGridDBColumn
        Caption = 'Site Inspection Notes'
        DataBinding.FieldName = 'Site_Inspect_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLoadJobsInspection_Results: TcxGridDBColumn
        Caption = 'Site Inspection Result'
        DataBinding.FieldName = 'Inspection_Results'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object gvLoadJobsEarliestMfgStart: TcxGridDBColumn
        Caption = 'Earliest Mfg Start Date'
        DataBinding.FieldName = 'EarliestMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvLoadJobsJobSiteClosed: TcxGridDBColumn
        Caption = 'Job Shut-down'
        DataBinding.FieldName = 'JobSiteClosed'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
          end
          item
            Description = 'No'
            Value = False
          end
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsJobSiteClosedStylesGetContentStyle
        Width = 64
      end
      object gvLoadJobsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object gvLoadJobsPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsComments: TcxGridDBColumn
        Caption = 'Delivery Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvLoadJobsFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;-$,0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLoadJobsLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized Sales LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object gvLoadJobsRevenuePerShopHour: TcxGridDBColumn
        Caption = 'Revenue / Mfg Hours'
        DataBinding.FieldName = 'RevenuePerShopHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsRevenuePerFinalLF: TcxGridDBColumn
        Caption = 'Revenue / Final LF'
        DataBinding.FieldName = 'RevenuePerFinalLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsShopHourPerLF: TcxGridDBColumn
        Caption = 'Mfg Hours / LF'
        DataBinding.FieldName = 'ShopHourPerLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvLoadJobsMfg_Cost_Amount_Total: TcxGridDBColumn
        Caption = 'Mfg Cost Amount'
        DataBinding.FieldName = 'Mfg_Cost_Amount_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object gvLoadJobsJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvLoadJobsCabinetMargin: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'CabinetMargin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvLoadJobsTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsCabinetCost: TcxGridDBColumn
        Caption = 'Cabinet Cost'
        DataBinding.FieldName = 'CabinetCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsComputerCost: TcxGridDBColumn
        Caption = 'Computer Cost'
        DataBinding.FieldName = 'ComputerCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;-$,0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsHoursPerJob: TcxGridDBColumn
        Caption = 'Shop Hours'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvLoadJobsCalc_HoursPerJob: TcxGridDBColumn
        Caption = 'Calc Shop Hours'
        DataBinding.FieldName = 'Calc_HoursPerJob'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvLoadJobsJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;-,0.0'
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvLoadJobsJobOnHold: TcxGridDBColumn
        Caption = 'Hold Hours'
        DataBinding.FieldName = 'JobOnHold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0 hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvLoadJobsFinalPost: TcxGridDBColumn
        Caption = 'Final Post'
        DataBinding.FieldName = 'FinalPost'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 38
      end
      object gvLoadJobsManufHoursStage: TcxGridDBColumn
        Caption = 'Manuf Hours Stage'
        DataBinding.FieldName = 'ManufHoursStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsOrderMaterialPerc: TcxGridDBColumn
        Caption = 'Order Material %'
        DataBinding.FieldName = 'OrderMaterialPerc'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsMfgProcessed: TcxGridDBColumn
        Caption = 'MTO Processed'
        DataBinding.FieldName = 'MfgProcessed'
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
        Styles.OnGetContentStyle = gvLoadJobsMfgProcessedStylesGetContentStyle
        Width = 60
      end
      object gvLoadJobsMTO: TcxGridDBColumn
        DataBinding.FieldName = 'MTO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMTOStylesGetContentStyle
      end
      object gvLoadJobsLastExpectedDate: TcxGridDBColumn
        Caption = 'Last MTO Expected'
        DataBinding.FieldName = 'LastExpectedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLoadJobsPercent_Complete_of_Job: TcxGridDBColumn
        Caption = '% Complete of Job'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLoadJobsMfg_Total_HoursRemaining: TcxGridDBColumn
        Caption = 'Mfg Hours Remaining'
        DataBinding.FieldName = 'Mfg_Total_HoursRemaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLoadJobsMfg_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Mfg % Complete'
        DataBinding.FieldName = 'Mfg_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLoadJobsMfg_Total_Hours_FirstHalf: TcxGridDBColumn
        Caption = 'Manufacturing Front End Hrs'
        DataBinding.FieldName = 'Mfg_Total_Hours_FirstHalf'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        VisibleForCustomization = False
        Width = 100
      end
      object gvLoadJobsMfgShopHours: TcxGridDBColumn
        Caption = 'Mfg Shop Hours'
        DataBinding.FieldName = 'MfgShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.#;-,#.#'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
      end
      object gvLoadJobsCalcMFGandShopHours: TcxGridDBColumn
        Caption = 'Calculated & MFG Shop Hours'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = 
          #1'IF([Mfg Shop Hours]>0,[Mfg Shop Hours],[Calculated MFG Shop Hou' +
          'rs])'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0;(0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLoadJobsEst_Mfg_BaselineTotal: TcxGridDBColumn
        Caption = 'Est Mfg Total Hours'
        DataBinding.FieldName = 'Est_Mfg_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsMfg_Total_Hours: TcxGridDBColumn
        Caption = 'Mfg Total Hours'
        DataBinding.FieldName = 'Field_Mfg_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsMfgEng_Baseline_Hours_Total: TcxGridDBColumn
        Caption = 'Mfg Eng Total Hours'
        DataBinding.FieldName = 'Field_MfgEng_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsMil_Total_Hours: TcxGridDBColumn
        Caption = 'Milling Total Hours'
        DataBinding.FieldName = 'Field_Mil_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsMillingRatio: TcxGridDBColumn
        Caption = 'Milling Total Hrs / Mfg Shop Hrs'
        DataBinding.FieldName = 'MillingRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsMillingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsMillingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsFF_Total_Hours: TcxGridDBColumn
        Caption = 'Face Frame Total Hours'
        DataBinding.FieldName = 'Field_FF_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsFaceFrameRatio: TcxGridDBColumn
        Caption = 'Face Frame Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'FaceFrameRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsFaceFrameRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsFaceFrameRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsNail_Total_Hours: TcxGridDBColumn
        Caption = 'Nailing Total Hours'
        DataBinding.FieldName = 'Field_Nail_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsNailingRatio: TcxGridDBColumn
        Caption = 'Nailing Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'NailingRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsNailingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsNailingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsField_Sanding_BaselineTotal: TcxGridDBColumn
        Caption = 'Sanding Total Hours'
        DataBinding.FieldName = 'Field_Sanding_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsSandingRatio: TcxGridDBColumn
        Caption = 'Sanding Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'SandingRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsSandingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsSandingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsCDR_Total_Hours: TcxGridDBColumn
        Caption = 'Doors Total Hours'
        DataBinding.FieldName = 'Field_CDR_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsDoorsRatio: TcxGridDBColumn
        Caption = 'Doors Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'DoorsRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsDoorsRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsDoorsRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsField_Custom_BaselineTotal: TcxGridDBColumn
        Caption = 'Custom Total Hours'
        DataBinding.FieldName = 'Field_Custom_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsFinish_Total_Hours: TcxGridDBColumn
        Caption = 'Finish Total Hrs'
        DataBinding.FieldName = 'Finish_Total_Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object gvLoadJobsCustomRatio: TcxGridDBColumn
        Caption = 'Custom Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'CustomRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsCustomRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsCustomRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsFinishing_Total_Baseline_Total: TcxGridDBColumn
        Caption = 'Finishing Total Hours'
        DataBinding.FieldName = 'Field_Finish_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsFinishingRatio: TcxGridDBColumn
        Caption = 'Finish Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'FinishingRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsFinishingRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsFinishingRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsFinal_Total_Hours: TcxGridDBColumn
        Caption = 'Final Assembly Total Hours'
        DataBinding.FieldName = 'Field_Final_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsFinalRatio: TcxGridDBColumn
        Caption = 'Final Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'FinalRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsFinalRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsFinalRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsField_Storage_BaselineTotal: TcxGridDBColumn
        Caption = 'Storage Total Hours'
        DataBinding.FieldName = 'Field_Storage_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsField_Molding_BaselineTotal: TcxGridDBColumn
        Caption = 'Molding Total Hours'
        DataBinding.FieldName = 'Field_Molding_BaselineTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = cxStyle2
        Width = 70
      end
      object gvLoadJobsWeekDays: TcxGridDBColumn
        Caption = 'Weekday'
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLoadJobsOldJobEntryForm: TcxGridDBColumn
        Caption = 'Old Form'
        DataBinding.FieldName = 'OldJobEntryForm'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvLoadJobsStorageRatio: TcxGridDBColumn
        Caption = 'Storage Total Hrs / Mfg Shop Hours'
        DataBinding.FieldName = 'StorageRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLoadJobsMillingRatioStylesGetContentStyle
        Styles.OnGetFooterStyleEx = gvLoadJobsStorageRatioStylesGetFooterStyleEx
        Styles.OnGetGroupSummaryStyle = gvLoadJobsStorageRatioStylesGetGroupSummaryStyle
        Width = 70
      end
      object gvLoadJobsFinalized: TcxGridDBColumn
        DataBinding.FieldName = 'Finalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLoadJobsCalcMFGShopHours: TcxGridDBColumn
        Caption = 'Calculated MFG Shop Hours'
        DataBinding.FieldName = 'CalcMFGShopHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object gvFinishNEW: TcxGridDBBandedTableView
      DataController.DataSource = dmMfgQuantities.dsFinishView
      DataController.KeyFieldNames = 'Manuf_FinishID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvFinishNEWJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvFinishNEWJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OptionsView.BandHeaderHeight = 30
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvFinishNEWCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Masking'
        end
        item
          Caption = 'Cabinets'
          Position.BandIndex = 1
          Position.ColIndex = 0
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Towline'
        end
        item
          Caption = 'DDP'
          Position.BandIndex = 3
          Position.ColIndex = 0
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Moldings'
          Position.BandIndex = 3
          Position.ColIndex = 1
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Cabinets'
          Position.BandIndex = 3
          Position.ColIndex = 2
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Glazing'
        end
        item
          Caption = 'DDP'
          Position.BandIndex = 7
          Position.ColIndex = 0
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Moldings'
          Position.BandIndex = 7
          Position.ColIndex = 1
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Cabinets'
          Position.BandIndex = 7
          Position.ColIndex = 2
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'QA'
        end
        item
          Caption = 'DDP'
          Position.BandIndex = 11
          Position.ColIndex = 0
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Moldings'
          Position.BandIndex = 11
          Position.ColIndex = 1
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
          Caption = 'Cabinets'
          Position.BandIndex = 11
          Position.ColIndex = 2
          Styles.Header = dmMfgQuantities.styGrayHeader
        end
        item
        end>
      object gvFinishNEWID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFinishNEWOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishNEWJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinishNEWConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFinishNEWMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFinishNEWWood: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFinishNEWFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFinishNEWFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFinishNEWJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFinishNEWFinish_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Finish Dept % Complete'
        DataBinding.FieldName = 'Finish_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvFinishNEWHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_TotalQty: TcxGridDBBandedColumn
        Caption = 'Finish Cabinet LF'
        DataBinding.FieldName = 'Cabinets_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        OnGetDisplayText = gvFaceFrameFF_Cutting_RemainingGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Masking_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_Masking_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Masking_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_Masking_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Masking_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_Masking_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_Masking_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Masking_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Masking_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Masking_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_Masking_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Masking_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_Masking_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_Masking_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DDP_Towline_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'DDP_Towline_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DDP_Towline_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWDDP_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DDP_Towline_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DDP_Towline_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DDP_Towline_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWDDP_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Moldings_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Moldings_Towline_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_Towline_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWMoldings_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_Towline_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Moldings_Towline_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_Towline_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWMoldings_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Towline_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_Towline_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Towline_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_Towline_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Towline_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_Towline_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_Towline_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Towline_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Towline_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Towline_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_Towline_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Towline_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_Towline_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_Towline_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Glazing_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DDP_Glazing_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Glazing_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'DDP_Glazing_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Glazing_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DDP_Glazing_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWDDP_Glazing_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Glazing_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DDP_Glazing_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Glazing_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DDP_Glazing_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Glazing_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DDP_Glazing_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWDDP_Glazing_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 8
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Glazing_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Moldings_Glazing_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Glazing_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Moldings_Glazing_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Glazing_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_Glazing_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWMoldings_Glazing_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 9
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Glazing_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_Glazing_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Glazing_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Moldings_Glazing_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Glazing_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_Glazing_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWMoldings_Glazing_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 9
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Glazing_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_Glazing_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Glazing_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_Glazing_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Glazing_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_Glazing_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_Glazing_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 10
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Glazing_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Glazing_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Glazing_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_Glazing_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_Glazing_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_Glazing_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_Glazing_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 10
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Cleaning_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DDP_QA_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 12
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Cleaning_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'DDP_QA_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 12
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Cleaning_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DDP_QA_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWDDP_Cleaning_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 12
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Cleaning_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DDP_QA_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 12
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Cleaning_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DDP_QA_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 12
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWDDP_Cleaning_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DDP_QA_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWDDP_Cleaning_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 12
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Cleaning_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Moldings_QA_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 13
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Cleaning_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Moldings_QA_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 13
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Cleaning_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_QA_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWMoldings_Cleaning_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 13
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Cleaning_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_QA_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 13
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Cleaning_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Moldings_QA_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 13
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWMoldings_Cleaning_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_QA_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWMoldings_Cleaning_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 13
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_QA_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_QA_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 14
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_QA_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_QA_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 14
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_QA_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_QA_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_QA_TotalQtyStylesGetContentStyle
        Width = 40
        Position.BandIndex = 14
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_QA_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_QA_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 14
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_QA_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_QA_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 14
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishNEWCabinets_QA_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_QA_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWCabinets_QA_TotalQtyStylesGetContentStyle
        Width = 52
        Position.BandIndex = 14
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishNEWComments: TcxGridDBBandedColumn
        Caption = 'Finishing Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 15
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishNEWCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinishNEWPlanned_Shipped_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 15
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishNEWWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvFinishNEWMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 15
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object gvFinishMaterials: TcxGridDBBandedTableView
      OnEditing = gvFinishMaterialsEditing
      DataController.DataSource = dmMfgQuantities.dsFinishMaterials
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0,0'
          Kind = skCount
          Position = spFooter
          Column = gvFinishMaterialsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0,0'
          Kind = skCount
          Column = gvFinishMaterialsJobNum
        end>
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OptionsView.BandHeaderHeight = 30
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvFinishNEWCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Materials'
        end>
      object gvFinishMaterialsID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishMaterialsJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishMaterialsJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishMaterialsPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishMaterialsMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishMaterialsOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFinishMaterialsOrdersStylesGetContentStyle
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishMaterialsJobSchedule: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFinishMaterialsHoursPerJob: TcxGridDBBandedColumn
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFinishMaterialsNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishMaterialsJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFinishMaterialsConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFinishMaterialsWood: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFinishMaterialsFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFinishMaterialsDoors_Needed: TcxGridDBBandedColumn
        Caption = 'Door Order Date'
        DataBinding.FieldName = 'Doors_Needed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinishMaterialsClosed_by_Mfg: TcxGridDBBandedColumn
        Caption = 'Closed By Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvFinishMaterialsMaterial_Ordered_Date: TcxGridDBBandedColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'Material_Ordered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishMaterialsMaterial_Qty: TcxGridDBBandedColumn
        Caption = 'Quantity'
        DataBinding.FieldName = 'Material_Qty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishMaterialsMaterial_Scheduled_Date: TcxGridDBBandedColumn
        Caption = 'Scheduled Delivery Date'
        DataBinding.FieldName = 'Material_Scheduled'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishMaterialsMaterial_Received_Date: TcxGridDBBandedColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'Material_Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishMaterialsMaterial_Comments: TcxGridDBBandedColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'Material_Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishMaterialsWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
    end
    object gvCustom: TcxGridDBBandedTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsCustom
      DataController.KeyFieldNames = 'JobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvCustomJobNum
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Position = spFooter
          Column = gvCustomCDR_CustomItems_Hours_Total
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvCustomJobNum
        end
        item
          Format = ',0.0;-,0.0'
          Kind = skSum
          Column = gvCustomCDR_CustomItems_Hours_Total
        end>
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
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Custom Items'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
        end>
      object gvCustomJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomOrders: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCustomNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvCustomContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvCustomJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvCustomConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCustomConstruction_TypeStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvCustomWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type Final'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvCustomFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvCustomDoors_Needed: TcxGridDBBandedColumn
        Caption = 'Doors Needed'
        DataBinding.FieldName = 'Doors_Needed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvCustomDoors_Due: TcxGridDBBandedColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvCustomDoor_Vendor: TcxGridDBBandedColumn
        Caption = 'Door Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvCustomMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvCustomHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvCustomJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvCustomCDR_CustomItems_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'CDR_CustomItems_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.0;-,0.0'
        OnGetDisplayText = gvCustomCDR_CustomItems_Hours_TotalGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCustomCDR_CustomItems_Hours_TotalStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomCDR_CustomItems_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Completed Hours'
        DataBinding.FieldName = 'CDR_CustomItems_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvCustomCDR_CustomItems_Hours_TotalGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomCDR_CustomItems_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Hours'
        DataBinding.FieldName = 'CDR_CustomItems_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        Visible = False
        OnGetDisplayText = gvCustomCDR_CustomItems_Hours_TotalGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomCDR_CustomItems_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'CDR_CustomItems_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvCDRCDR_CustomItems_PercentComplete2GetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCustomCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Comm. Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCustomCommitted_Delivery_DateStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomCDR_Comments: TcxGridDBBandedColumn
        Caption = 'CDR Comments'
        DataBinding.FieldName = 'CDR_Comments'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
    end
    object gvWorkorders: TcxGridDBTableView
      OnDblClick = gvWorkordersDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvWorkordersEditing
      DataController.DataSource = dmMfgQuantities.dsWorkorders
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvWorkordersJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvWorkordersJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnCustomDrawColumnHeader = gvWorkordersCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvLoadJobsCustomDrawGroupCell
      object gvWorkordersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkordersJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkordersJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 60
      end
      object gvWorkordersPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWorkordersClass: TcxGridDBColumn
        DataBinding.FieldName = 'Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object gvWorkordersType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkorderswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderswoLinkToPDF: TcxGridDBColumn
        Caption = 'Work Order Link'
        DataBinding.FieldName = 'woLinkToPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = gvWorkorderswoLinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkordersGreenFolderLink: TcxGridDBColumn
        Caption = 'Green Folder Link'
        DataBinding.FieldName = 'GreenFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        Visible = False
        OnGetDisplayText = gvWorkorderswoLinkToPDFGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkorderswoReceived: TcxGridDBColumn
        Caption = 'Received'
        DataBinding.FieldName = 'woReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkorderswoReceivedStylesGetContentStyle
        Width = 72
      end
      object gvWorkorderswoEngineered: TcxGridDBColumn
        Caption = 'Engineered'
        DataBinding.FieldName = 'woEngineered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkorderswoEngineeredStylesGetContentStyle
        Width = 72
      end
      object gvWorkorderswoManufactured: TcxGridDBColumn
        Caption = 'Manufactured'
        DataBinding.FieldName = 'woManufactured'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Styles.OnGetContentStyle = gvWorkorderswoManufacturedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styBold
        Width = 85
        OnHeaderClick = gvWorkorderswoManufacturedHeaderClick
      end
      object gvWorkorderswoFinished: TcxGridDBColumn
        Caption = 'Finished'
        DataBinding.FieldName = 'woFinished'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Styles.OnGetContentStyle = gvWorkorderswoFinishedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styBold
        Width = 85
        OnHeaderClick = gvWorkorderswoFinishedHeaderClick
      end
      object gvWorkordersCompleteDate: TcxGridDBColumn
        Caption = 'Completed'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Styles.OnGetContentStyle = gvWorkordersCompleteDateStylesGetContentStyle
        Styles.Header = dmMfgQuantities.styBold
        Width = 85
        OnHeaderClick = gvWorkordersCompleteDateHeaderClick
      end
      object gvWorkordersJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkordersWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkordersFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkordersConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvWorkordersCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkordersCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkordersInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Scorecard Date'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkorderswobinnum: TcxGridDBColumn
        Caption = 'Bin # / Status'
        DataBinding.FieldName = 'wobinnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkorderswobinnumStylesGetContentStyle
        Width = 100
      end
      object gvWorkordersCabInstall_Complete: TcxGridDBColumn
        Caption = 'Install Complete 100%'
        DataBinding.FieldName = 'CabInstall_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkordersMissingReasons: TcxGridDBColumn
        Caption = 'Missed Reasons'
        DataBinding.FieldName = 'MissingReasons'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWorkordersCommitDate: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkordersComplete: TcxGridDBColumn
        Caption = 'Complete 100%'
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvWorkordersMissingDept: TcxGridDBColumn
        Caption = 'Missing Dept'
        DataBinding.FieldName = 'Missing_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvWorkordersMissingProcess: TcxGridDBColumn
        Caption = 'Missing Process'
        DataBinding.FieldName = 'Missing_Process'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvWorkorderswoPartsComment: TcxGridDBColumn
        Caption = 'Workorder Comments'
        DataBinding.FieldName = 'woComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvWorkordersLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkordersLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkordersWOLoggedInBy: TcxGridDBColumn
        Caption = 'WO Logged In By'
        DataBinding.FieldName = 'WOLoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkordersWOLoggedInDate: TcxGridDBColumn
        Caption = 'WO Logged In Date'
        DataBinding.FieldName = 'WOLoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvWorkordersHighlight_PL: TcxGridDBColumn
        Caption = 'New Punchlist'
        DataBinding.FieldName = 'Highlight_PL'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkordersHighlight_PLStylesGetContentStyle
        Width = 60
      end
      object gvWorkorderswoapptdate: TcxGridDBColumn
        Caption = 'Appt Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkordersPunch_Del_CompleteDate: TcxGridDBColumn
        Caption = 'Punchlist Delivery Complete Date'
        DataBinding.FieldName = 'Punch_Del_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkordersPunch_Inst_CompleteDate: TcxGridDBColumn
        Caption = 'Punchlist Install Complete Date'
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkordersMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object gvWorkordersSourceView: TcxGridDBColumn
        Caption = 'Source View'
        DataBinding.FieldName = 'SourceView'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object gvMillingNew: TcxGridDBBandedTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmMfgQuantities.dsMilling
      DataController.KeyFieldNames = 'JobID'
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.DataRowHeight = 30
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFaceFrameCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmManufQuantities.cxStyle6
          Width = 256
        end
        item
          Caption = 'Beam Saw'
          Styles.Header = dmManufQuantities.cxStyle6
        end
        item
          Caption = 'Yellow'
          Position.BandIndex = 1
          Position.ColIndex = 0
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Grey'
          Position.BandIndex = 1
          Position.ColIndex = 1
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Shelves'
          Position.BandIndex = 1
          Position.ColIndex = 2
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Edgebander'
          Styles.Header = dmManufQuantities.cxStyle6
        end
        item
          Caption = 'Yellow'
          Position.BandIndex = 5
          Position.ColIndex = 0
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Grey'
          Position.BandIndex = 5
          Position.ColIndex = 1
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Shelves'
          Position.BandIndex = 5
          Position.ColIndex = 2
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'CNC'
          Styles.Header = dmManufQuantities.cxStyle6
        end
        item
          Caption = 'Yellow (CNC)'
          Position.BandIndex = 9
          Position.ColIndex = 0
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Grey (CNC)'
          Position.BandIndex = 9
          Position.ColIndex = 1
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Fluting/Arches'
          Position.BandIndex = 9
          Position.ColIndex = 2
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Dado & Dowel'
          Styles.Header = dmManufQuantities.cxStyle6
        end
        item
          Caption = 'Yellow (Dado, Dowel)'
          Position.BandIndex = 13
          Position.ColIndex = 0
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Grey (Dado & Dowel)'
          Position.BandIndex = 13
          Position.ColIndex = 1
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Cut Off Saw'
          Styles.Header = dmManufQuantities.cxStyle6
        end
        item
          Caption = 'Yellow (TK, NL, ST, Skid)'
          Position.BandIndex = 16
          Position.ColIndex = 0
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Grey (NL, Skid, WF)'
          Position.BandIndex = 16
          Position.ColIndex = 1
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Green (Cut, Dado, Dowel)'
          Position.BandIndex = 16
          Position.ColIndex = 2
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'TK Platforms'
          Position.BandIndex = 16
          Position.ColIndex = 3
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
          Caption = 'Stacking'
          Styles.Header = dmManufQuantities.cxStyle6
        end
        item
          Caption = 'Stacking'
          Position.BandIndex = 21
          Position.ColIndex = 0
          Styles.Header = dmManufQuantities.cxStyle7
        end
        item
        end>
      object gvMillingNewJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmMfgQuantities.cxStyle19
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmMfgQuantities.cxStyle19
        Width = 20
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewJob_Name: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewHoursPerJob: TcxGridDBBandedColumn
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewJobSchedule: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvMillingNewMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvMillingNewOrders: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmMfgQuantities.cxStyle19
        Styles.OnGetContentStyle = gvMillingNewOrdersStylesGetContentStyle
        Width = 20
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvMillingNewPlanned_Shipped_Date: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvMillingNewConstruction_Type: TcxGridDBBandedColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMillingNewConstruction_TypeGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Styles.OnGetContentStyle = gvMillingNewConstruction_TypeStylesGetContentStyle
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvMillingNewWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Content = cxStyle5
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvMillingNewFinish_Type: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvMillingNewWeekdays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvMillingNewMilling_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Milling Rem. Task Hours'
        DataBinding.FieldName = 'Milling_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = '0.0;(0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvMillingNewPercentComplete: TcxGridDBBandedColumn
        Caption = 'Milling % Complete'
        DataBinding.FieldName = 'Milling_Percent_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        Visible = False
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvMillingNewNum_of_cabs_yellow: TcxGridDBBandedColumn
        Caption = '# of Yellow Cabs'
        DataBinding.FieldName = 'Num_of_cabs_yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvMillingNewNum_of_cabs_grey: TcxGridDBBandedColumn
        Caption = '# of Grey Cabs'
        DataBinding.FieldName = 'Num_of_cabs_grey'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Yellow_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'BeamSaw_Yellow_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Yellow_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'BeamSaw_Yellow_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Yellow_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'BeamSaw_Yellow_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Yellow_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'BeamSaw_Yellow_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewBeamSaw_Yellow_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Yellow_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'BeamSaw_Yellow_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Yellow_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'BeamSaw_Yellow_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 3
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Grey_TotalQty2: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'BeamSaw_Grey_TotalQty2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Grey_CompletedQty2: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'BeamSaw_Grey_CompletedQty2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Grey_RemainingQty2: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'BeamSaw_Grey_RemainingQty2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Grey_Hours_Remaining2: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'BeamSaw_Grey_Hours_Remaining2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewBeamSaw_Grey_Hours_Remaining2StylesGetContentStyle
        Width = 48
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Grey_PercentComplete2: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'BeamSaw_Grey_PercentComplete2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewBeamSaw_Grey_Hours_Total2: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'BeamSaw_Grey_Hours_Total2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 2
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewBeamsaw_Shelves_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Beamsaw_Shelves_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewBeamsaw_Shelves_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Beamsaw_Shelves_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewBeamsaw_Shelves_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Beamsaw_Shelves_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewBeamsaw_Shelves_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Beamsaw_Shelves_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewBeamsaw_Shelves_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewBeamsaw_Shelves_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Beamsaw_Shelves_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewBeamsaw_Shelves_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Beamsaw_Shelves_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 4
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Yellow_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Edgeband_Yellow_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Yellow_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Edgeband_Yellow_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Yellow_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Edgeband_Yellow_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Yellow_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Edgeband_Yellow_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewEdgeband_Yellow_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Yellow_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Edgeband_Yellow_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Yellow_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Edgeband_Yellow_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 6
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Grey_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Edgeband_Grey_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Grey_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Edgeband_Grey_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Grey_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Edgeband_Grey_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Grey_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Edgeband_Grey_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewEdgeband_Grey_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Grey_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Edgeband_Grey_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 7
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Grey_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Edgeband_Grey_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 7
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Shelves_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Edgeband_Shelves_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Shelves_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Edgeband_Shelves_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Shelves_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Edgeband_Shelves_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Shelves_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Edgeband_Shelves_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewEdgeband_Shelves_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 8
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Shelves_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Edgeband_Shelves_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 8
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewEdgeband_Shelves_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Edgeband_Shelves_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 8
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Yellow_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Point_Yellow_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 10
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Yellow_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Point_Yellow_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 10
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Yellow_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Point_Yellow_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 10
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Yellow_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Point_Yellow_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewPoint_Yellow_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 10
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Yellow_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Point_Yellow_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 10
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Yellow_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Point_Yellow_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 10
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Grey_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Point_Grey_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 11
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Grey_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Point_Grey_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 11
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Grey_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Point_Grey_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 11
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Grey_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Point_Grey_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewPoint_Grey_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 11
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Grey_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Point_Grey_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 11
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Grey_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Point_Grey_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 11
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Fluting_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Point_Fluting_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 12
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Fluting_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Point_Fluting_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 12
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Fluting_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Point_Fluting_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 12
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Fluting_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Point_Fluting_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewPoint_Fluting_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 12
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Fluting_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Point_Fluting_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 12
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewPoint_Fluting_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Point_Fluting_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 12
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Brown_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cutoff_Brown_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 17
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Brown_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cutoff_Brown_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 17
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Brown_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cutoff_Brown_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 17
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Brown_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Cutoff_Brown_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewCutoff_Brown_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 17
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Brown_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cutoff_Brown_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 17
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Brown_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Cutoff_Brown_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 17
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Grey_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cutoff_Grey_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 18
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Grey_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cutoff_Grey_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 18
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Grey_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cutoff_Grey_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 18
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Grey_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Cutoff_Grey_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewCutoff_Grey_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 18
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Grey_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cutoff_Grey_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 18
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Grey_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Cutoff_Grey_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 18
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Green_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cutoff_Green_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 19
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Green_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cutoff_Green_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 19
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Green_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cutoff_Green_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 19
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Green_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Cutoff_Green_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewCutoff_Green_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 19
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Green_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cutoff_Green_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 19
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_Green_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Cutoff_Green_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 19
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_TK_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cutoff_TK_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 20
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_TK_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cutoff_TK_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 20
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_TK_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cutoff_TK_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 20
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_TK_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Cutoff_TK_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = '0.0;(0.0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewCutoff_TK_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 20
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_TK_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cutoff_TK_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 20
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewCutoff_TK_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Cutoff_TK_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 20
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Yellow_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DowelDado_Yellow_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 14
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Yellow_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DowelDado_Yellow_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 14
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Yellow_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DowelDado_Yellow_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 14
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Yellow_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'DowelDado_Yellow_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewDowelDado_Yellow_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 14
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Yellow_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DowelDado_Yellow_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 14
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Yellow_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'DowelDado_Yellow_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 14
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Grey_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DowelDado_Grey_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 15
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Grey_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DowelDado_Grey_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 15
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Grey_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DowelDado_Grey_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 15
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Grey_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'DowelDado_Grey_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewDowelDado_Grey_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 15
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Grey_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DowelDado_Grey_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 15
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewDowelDado_Grey_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'DowelDado_Grey_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 15
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewMisc_Stacking_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Misc_Stacking_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 22
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewMisc_Stacking_CompletedQty: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Misc_Stacking_CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 22
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMillingNewMisc_Stacking_RemainingQty: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Misc_Stacking_RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 22
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMillingNewMisc_Stacking_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Rem. Task'
        DataBinding.FieldName = 'Misc_Stacking_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0;(0)'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewMisc_Stacking_Hours_RemainingStylesGetContentStyle
        Width = 48
        Position.BandIndex = 22
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMillingNewMisc_Stacking_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Misc_Stacking_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 22
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMillingNewMisc_Stacking_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Total Task Hours'
        DataBinding.FieldName = 'Misc_Stacking_Hours_Total'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
        Position.BandIndex = 22
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMillingNewCommittedDeliveryDate: TcxGridDBBandedColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingNewCommittedDeliveryDateStylesGetContentStyle
        Width = 65
        Position.BandIndex = 23
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMillingNewMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 23
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object gvWorkloadReport2: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      FilterBox.Visible = fvAlways
      DataController.DataSource = dsWorkLoad3
      DataController.KeyFieldNames = 'ManufID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvWorkloadReport2JobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport2RemainingQty
        end
        item
          Format = '0.00 Staff'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport2Bodies
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport2TaskTime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport2Baseline
        end
        item
          Format = '0.00 Staff'
          Kind = skSum
          Position = spFooter
          Column = gvWorkloadReport2ActualBodies
        end>
      DataController.OnCompare = gvWorkloadReport2DataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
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
      Styles.Content = dmManufQuantities.cxStyle7
      Styles.Footer = dmMfgQuantities.cxStyle21
      Styles.Group = dmMfgQuantities.cxStyle21
      Styles.GroupSummary = dmMfgQuantities.cxStyle21
      Styles.Header = dmMfgQuantities.cxStyle21
      OnCustomDrawColumnHeader = gvWorkloadReport2CustomDrawColumnHeader
      object gvWorkloadReport2ManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Task_ID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'Task_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2JobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2JobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object gvWorkloadReport2Part: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object gvWorkloadReport2Sales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Mfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object gvWorkloadReport2WeekDays: TcxGridDBColumn
        Caption = 'Weekday'
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Orders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkloadReport2OrdersStylesGetContentStyle
        Width = 46
      end
      object gvWorkloadReport2Construction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Wood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkloadReport2Finish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkloadReport2Sort_Dept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object gvWorkloadReport2WorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object gvWorkloadReport2Task_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkloadReport2Task_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWorkloadReport2Task_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Task_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Baseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2RemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport2TotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport2CompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkloadReport2OldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object gvWorkloadReport2TaskTime: TcxGridDBColumn
        Caption = 'Remaining Task Hours'
        DataBinding.FieldName = 'TaskTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvWorkloadReport2Baseline: TcxGridDBColumn
        Caption = 'Remaining Baseline Hours'
        DataBinding.FieldName = 'Baseline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvWorkloadReport2PercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvWorkloadReport2PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object gvWorkloadReport2JobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2StartRange: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2JobSchedule_Adj: TcxGridDBColumn
        Caption = 'Task Schedule'
        DataBinding.FieldName = 'JobSchedule_Adj'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object gvWorkloadReport2WorkHours: TcxGridDBColumn
        Caption = 'Mfg Hours'
        DataBinding.FieldName = 'WorkHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object gvWorkloadReport2Schedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkloadReport2Bodies: TcxGridDBColumn
        Caption = 'Team Members'
        DataBinding.FieldName = 'Bodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvWorkloadReport2ActualBodies: TcxGridDBColumn
        Caption = 'Adjusted Team Members'
        DataBinding.FieldName = 'ActualBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvWorkloadReport2Committed_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvWorkloadReport2Committed_Delivery_DateStylesGetContentStyle
        Width = 80
      end
    end
    object gvMasterSchedule: TcxGridDBTableView
      PopupMenu = PopUpMasterSchd
      OnDblClick = gvMasterScheduleDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnCellClick = gvMasterScheduleCellClick
      OnEditing = gvMasterScheduleEditing
      DataController.DataSource = dmMfgQuantities.dsMasterSchedule
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvMasterScheduleJobNum
        end
        item
          Format = '0,0'
          Kind = skSum
          Position = spFooter
          Column = gvMasterScheduleNum_of_Cabs
        end
        item
          Format = '0,0'
          Kind = skSum
          Position = spFooter
          Column = gvMasterScheduleLF_Size_Final
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvMasterScheduleJobNum
        end
        item
          Format = '0,0'
          Kind = skSum
          Column = gvMasterScheduleNum_of_Cabs
        end
        item
          Format = '0,0'
          Kind = skSum
          Column = gvMasterScheduleLF_Size_Final
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OnCustomDrawColumnHeader = gvMasterScheduleCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvMasterScheduleCustomDrawGroupCell
      object gvMasterScheduleID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvMasterSchedulePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvMasterScheduleOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvMasterScheduleOrdersStylesGetContentStyle
        Width = 42
      end
      object gvMasterScheduleNum_of_Cabs: TcxGridDBColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 45
      end
      object gvMasterScheduleJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object gvMasterScheduleSales_Initial: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleMfg_Start_Days: TcxGridDBColumn
        Caption = 'Mfg Start Days'
        DataBinding.FieldName = 'Mfg_Start_Days'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object gvMasterScheduleMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvMasterScheduleMfg_StartGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object gvMasterScheduleHoursPerJob: TcxGridDBColumn
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleLinkToRedBook: TcxGridDBColumn
        Caption = 'Link To RedBook'
        DataBinding.FieldName = 'LinkToRedBook'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmMfgQuantities.cxStyle22
        Width = 75
      end
      object gvMasterSchedulelongleadMaterial: TcxGridDBColumn
        Caption = 'Long Lead Time Material'
        DataBinding.FieldName = 'longleadMaterial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMasterScheduleLongLeadComments: TcxGridDBColumn
        Caption = 'Long Lead Time Comments'
        DataBinding.FieldName = 'LongLeadComments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvMasterScheduleCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleConstruction_TypeStylesGetContentStyle
        Width = 95
      end
      object gvMasterScheduleWood_Type_Final: TcxGridDBColumn
        Caption = 'Material'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleWood_Type_FinalStylesGetContentStyle
        Width = 77
      end
      object gvMasterScheduleFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object gvMasterScheduleLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object gvMasterSchedulePercent_Complete_of_Job: TcxGridDBColumn
        Caption = 'Percent Complete of Job'
        DataBinding.FieldName = 'Percent_Complete_of_Job'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleClosed_by_Mfg: TcxGridDBColumn
        Caption = 'Closed by Mfg'
        DataBinding.FieldName = 'Closed_by_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleMTO: TcxGridDBColumn
        DataBinding.FieldName = 'MTO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleMTOStylesGetContentStyle
        Width = 64
      end
      object gvMasterScheduleJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMasterScheduleEng_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption1'
        DataBinding.FieldName = 'Eng_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleEng_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleFFA_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption2'
        DataBinding.FieldName = 'FFA_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleFFA_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleMIY_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption3'
        DataBinding.FieldName = 'MIY_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleMIY_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleMOL_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption4'
        DataBinding.FieldName = 'MOL_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleMOL_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleCUS_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption5'
        DataBinding.FieldName = 'CUS_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleCUS_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleDRS_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption6'
        DataBinding.FieldName = 'DRS_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleDRS_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleNAL_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption7'
        DataBinding.FieldName = 'NAL_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleNAL_Total_PercentCompleteStylesGetContentStyle
        Width = 45
      end
      object gvMasterScheduleDRF_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption8'
        DataBinding.FieldName = 'DRF_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleDRF_Total_PercentCompleteStylesGetContentStyle
        Width = 53
      end
      object gvMasterScheduleMLF_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption9'
        DataBinding.FieldName = 'MLF_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleMLF_Total_PercentCompleteStylesGetContentStyle
        Width = 53
      end
      object gvMasterScheduleCBF_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption10'
        DataBinding.FieldName = 'CBF_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleCBF_Total_PercentCompleteStylesGetContentStyle
        Width = 53
      end
      object gvMasterScheduleMIG_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption11'
        DataBinding.FieldName = 'MIG_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleMIG_Total_PercentCompleteStylesGetContentStyle
        Width = 46
      end
      object gvMasterScheduleFAS_Total_PercentComplete: TcxGridDBColumn
        Caption = 'Caption12'
        DataBinding.FieldName = 'FAS_Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        OnGetDisplayText = gvMasterScheduleEng_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleFAS_Total_PercentCompleteStylesGetContentStyle
        Width = 53
      end
      object gvMasterScheduleCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvMasterScheduleCommitted_Delivery_DateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMasterScheduleCommitted_Delivery_DateStylesGetContentStyle
        Width = 61
      end
      object gvMasterScheduleShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleJobSiteClosed: TcxGridDBColumn
        Caption = 'Job Shut-down'
        DataBinding.FieldName = 'JobSiteClosed'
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
        Styles.OnGetContentStyle = gvLoadJobsJobSiteClosedStylesGetContentStyle
        Width = 71
      end
      object gvMasterScheduleSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleDoors_Due: TcxGridDBColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMasterScheduleWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMasterScheduleMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comments'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 206
      end
      object gvMasterScheduleENG_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'ENG_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleFFA_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'FFA_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleMIY_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'MIY_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleMOL_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'MOL_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleCUS_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'CUS_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleDRS_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'DRS_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleNAL_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'NAL_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleDRF_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'DRF_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleMLF_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'MLF_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleCBF_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'CBF_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleMIG_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'MIG_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
      object gvMasterScheduleFAS_HighLight: TcxGridDBColumn
        DataBinding.FieldName = 'FAS_HighLight'
        Visible = False
        VisibleForCustomization = False
      end
    end
    object gvShopWorkLoad: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      FilterBox.Visible = fvAlways
      OnEditing = gvShopWorkLoadEditing
      DataController.DataSource = dmMfgQuantities.dsWorkload
      DataController.KeyFieldNames = 'ManufID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvShopWorkLoadRemainingQty
        end
        item
          Format = '0.0 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvShopWorkLoadBaselineHrs_Remaining
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvShopWorkLoadTask_Hours_Remaining
        end
        item
          Format = '0.0 Staff'
          Kind = skSum
          Position = spFooter
          Column = gvShopWorkLoadBodies
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          FieldName = 'ManufID'
          Column = gvShopWorkLoadJobNum
        end
        item
          Format = '0.0 Staff'
          Kind = skSum
          Position = spFooter
          Column = gvShopWorkLoadActualBodies
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0'
          Kind = skSum
          Column = gvShopWorkLoadRemainingQty
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Column = gvShopWorkLoadTask_Hours_Remaining
        end
        item
          Format = '0.00 Hrs'
          Kind = skSum
          Column = gvShopWorkLoadBaselineHrs_Remaining
        end
        item
          Format = '0.0 Staff'
          Kind = skSum
          Column = gvShopWorkLoadBodies
        end
        item
          Kind = skCount
          FieldName = 'ManufID'
          Column = gvShopWorkLoadJobNum
        end
        item
          Format = '0.0 Staff'
          Kind = skSum
          Column = gvShopWorkLoadActualBodies
        end>
      DataController.OnCompare = gvShopWorkLoadDataControllerCompare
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
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnColumnHeaderClick = gvShopWorkLoadColumnHeaderClick
      OnCustomDrawColumnHeader = gvShopWorkLoadCustomDrawColumnHeader
      object gvShopWorkLoadManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadTask_ID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'Task_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvShopWorkLoadSales_Class: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvShopWorkLoadOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvShopWorkLoadOrdersStylesGetContentStyle
        Width = 46
      end
      object gvShopWorkLoadConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvShopWorkLoadWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvShopWorkLoadFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvShopWorkLoadDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvShopWorkLoadSort_Dept: TcxGridDBColumn
        AlternateCaption = 'Department'
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 100
      end
      object gvShopWorkLoadWorkGroup: TcxGridDBColumn
        Caption = 'Workgroup'
        DataBinding.FieldName = 'WorkGroup'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvShopWorkLoadWorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvShopWorkLoadTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 180
      end
      object gvShopWorkLoadTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvShopWorkLoadSort_Task: TcxGridDBColumn
        Caption = 'Sort Task'
        DataBinding.FieldName = 'Sort_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadTask_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadTask_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadBaseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadRemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadCompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadOldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvShopWorkLoadPercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvShopWorkLoadPercentCompletePropertiesValidate
        Visible = False
        OnGetDisplayText = gvShopWorkLoadPercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadTask_Hours_Remaining: TcxGridDBColumn
        Caption = 'Remaining Task Hours'
        DataBinding.FieldName = 'TaskTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvShopWorkLoadJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvShopWorkLoadStartRange: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvShopWorkLoadAdj_Task: TcxGridDBColumn
        Caption = 'Adj Task'
        DataBinding.FieldName = 'Adj_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadJobSchedule_Adj: TcxGridDBColumn
        Caption = 'Task Schedule'
        DataBinding.FieldName = 'JobSchedule_Adj'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvShopWorkLoadWeekDays: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        Width = 100
      end
      object gvShopWorkLoadCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvShopWorkLoadStartRange2: TcxGridDBColumn
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvShopWorkLoadEndRange: TcxGridDBColumn
        DataBinding.FieldName = 'EndRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvShopWorkLoadBaselineHrs_Remaining: TcxGridDBColumn
        Caption = 'Remaining Baseline'
        DataBinding.FieldName = 'Baseline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvShopWorkLoadSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 77
      end
      object gvShopWorkLoadBodies: TcxGridDBColumn
        Caption = 'Team Members'
        DataBinding.FieldName = 'Bodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00 Staff'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvShopWorkLoadActualBodies: TcxGridDBColumn
        Caption = 'Adjusted Team Members'
        DataBinding.FieldName = 'ActualBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00 Staff'
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadCumulativeTask: TcxGridDBColumn
        Caption = 'Cumulative Total'
        DataBinding.FieldName = 'CumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 77
      end
      object gvShopWorkLoadDeptCumulativeTask: TcxGridDBColumn
        Caption = 'Cumulative by Dept'
        DataBinding.FieldName = 'DeptCumulativeTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object gvShopWorkLoadCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Cumulative Excl. Eng.'
        DataBinding.FieldName = 'CumulativeTaskExclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object gvShopWorkLoadActualCumulativeTask: TcxGridDBColumn
        Caption = 'Actual Cumulative Total'
        DataBinding.FieldName = 'TrueCumulative'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadActualDeptCumulativeTask: TcxGridDBColumn
        Caption = 'Actual Cumulative by Dept'
        DataBinding.FieldName = 'TrueDeptCumulative'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn
        Caption = 'Actual Cumulative Excl. Eng.'
        DataBinding.FieldName = 'ActualCumulativeTaskExclEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadActualBaseline: TcxGridDBColumn
        Caption = 'Actual Baseline'
        DataBinding.FieldName = 'ActualBaseline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvShopWorkLoadProductivityPercent: TcxGridDBColumn
        Caption = 'Productivity %'
        DataBinding.FieldName = 'ProductivityPercent'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        OnGetDisplayText = gvShopWorkLoadProductivityPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvFinalAssembly: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      FilterBox.Visible = fvAlways
      DataController.DataSource = dmMfgQuantities.dsWorkload3
      DataController.KeyFieldNames = 'ManufID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFinalAssemblyJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFinalAssemblyRemainingQty
        end
        item
          Format = '0.00 Staff'
          Kind = skSum
          Position = spFooter
          Column = tvFinalAssemblyBodies
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvFinalAssemblyTaskTime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvFinalAssemblyBaseline
        end
        item
          Format = '0.00 Staff'
          Kind = skSum
          Position = spFooter
          Column = tvFinalAssemblyActualBodies
        end>
      DataController.OnCompare = tvFinalAssemblyDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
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
      Styles.Content = dmManufQuantities.cxStyle7
      Styles.Footer = dmMfgQuantities.cxStyle21
      Styles.Group = dmMfgQuantities.cxStyle21
      Styles.GroupSummary = dmMfgQuantities.cxStyle21
      Styles.Header = dmMfgQuantities.cxStyle21
      OnCustomDrawColumnHeader = tvFinalAssemblyCustomDrawColumnHeader
      object tvFinalAssemblyManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyTask_ID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'Task_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvFinalAssemblyPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tvFinalAssemblySales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvFinalAssemblyWeekDays: TcxGridDBColumn
        Caption = 'Weekday'
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyOrders: TcxGridDBColumn
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFinalAssemblyOrdersStylesGetContentStyle
        Width = 46
      end
      object tvFinalAssemblyConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvFinalAssemblyFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvFinalAssemblySort_Dept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvFinalAssemblyWorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 84
      end
      object tvFinalAssemblyTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 120
      end
      object tvFinalAssemblyTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvFinalAssemblyTask_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyTask_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyBaseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyRemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalAssemblyTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalAssemblyCompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalAssemblyOldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvFinalAssemblyTaskTime: TcxGridDBColumn
        Caption = 'Remaining Task Hours'
        DataBinding.FieldName = 'TaskTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalAssemblyBaseline: TcxGridDBColumn
        Caption = 'Remaining Baseline Hours'
        DataBinding.FieldName = 'Baseline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalAssemblyPercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvFinalAssemblyPercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvFinalAssemblyJobSchedule: TcxGridDBColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyStartRange: TcxGridDBColumn
        Caption = 'Task Start'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinalAssemblyJobSchedule_Adj: TcxGridDBColumn
        Caption = 'Task Schedule'
        DataBinding.FieldName = 'JobSchedule_Adj'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvFinalAssemblyCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvFinalAssemblyCommitted_Delivery_DateStylesGetContentStyle
        Width = 99
      end
      object tvFinalAssemblySchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 75
      end
      object tvFinalAssemblyWorkHours: TcxGridDBColumn
        Caption = 'Mfg Hours'
        DataBinding.FieldName = 'WorkHours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvFinalAssemblyBodies: TcxGridDBColumn
        Caption = 'Team Members'
        DataBinding.FieldName = 'Bodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalAssemblyActualBodies: TcxGridDBColumn
        Caption = 'Adjusted Team Members'
        DataBinding.FieldName = 'ActualBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;-0.00'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalAssemblyGroup_Comments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'Group_Comments'
        Visible = False
        GroupSummaryAlignment = taCenter
        Width = 300
      end
      object tvFinalAssemblyJobComments: TcxGridDBColumn
        Caption = 'Job Comments'
        DataBinding.FieldName = 'JobComments'
        Visible = False
        GroupSummaryAlignment = taCenter
        Width = 300
      end
      object tvFinalAssemblyMasterSchedule_Comment: TcxGridDBColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        Visible = False
        Width = 300
      end
    end
    object gvCustomFinishes: TcxGridDBTableView
      OnDblClick = gvCustomFinishesDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = gvCustomFinishesEditing
      DataController.DataSource = dmManufQuantities.dsCustomFinishes
      DataController.KeyFieldNames = 'CC_ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvCustomFinishesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvCustomFinishesJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = cxStyle1
      object gvCustomFinishesCC_ID: TcxGridDBColumn
        DataBinding.FieldName = 'CC_ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 50
      end
      object gvCustomFinishesJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomFinishesPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvCustomFinishesSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvCustomFinishesPCT_CC_Num: TcxGridDBColumn
        Caption = 'Custom Color #'
        DataBinding.FieldName = 'PCT_CC_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomFinishesMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomFinishesApproved_Date: TcxGridDBColumn
        Caption = 'Approved to Formulate'
        DataBinding.FieldName = 'Approved_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomFinishesApproved_By: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'Approved_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomFinishesFinishCategory: TcxGridDBColumn
        Caption = 'Finish Category'
        DataBinding.FieldName = 'FinishType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvCustomFinishesDescription: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCustomFinishesConstructionStyle: TcxGridDBColumn
        Caption = 'Construction Style'
        DataBinding.FieldName = 'ConstructionStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomFinishesSubmitted: TcxGridDBColumn
        DataBinding.FieldName = 'Submitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomFinishesSubmitted_By: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'Submitted_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomFinishesSampleType: TcxGridDBColumn
        Caption = 'Sample Type'
        DataBinding.FieldName = 'SampleType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object gvCustomFinishesSheen: TcxGridDBColumn
        DataBinding.FieldName = 'Sheen'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCustomFinishesGlazeType: TcxGridDBColumn
        Caption = 'Glaze Type'
        DataBinding.FieldName = 'GlazeType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomFinishesGlazeColor: TcxGridDBColumn
        Caption = 'Glaze Color'
        DataBinding.FieldName = 'GlazeColor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object gvCustomFinishesDoorStyle: TcxGridDBColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvCustomFinishesCancelled_Finish: TcxGridDBColumn
        Caption = 'Cancelled Finish'
        DataBinding.FieldName = 'Cancelled_Finish'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomFinishesCancelled_Approval: TcxGridDBColumn
        Caption = 'Cancelled Approval'
        DataBinding.FieldName = 'Cancelled_Approval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomFinishesFormulaStage: TcxGridDBColumn
        Caption = 'Formulation Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object gvCustomFinishesColor_Description: TcxGridDBColumn
        Caption = 'Color Description'
        DataBinding.FieldName = 'Color_Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object gvCustomFinishesSprayOut_Date: TcxGridDBColumn
        Caption = 'Spray-Out Date'
        DataBinding.FieldName = 'SprayOut_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomFinishesSprayOut_Approved: TcxGridDBColumn
        Caption = 'Spray-Out Approved'
        DataBinding.FieldName = 'SprayOut_Approved'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomFinishesFormula_Link: TcxGridDBColumn
        Caption = 'Link to Formula'
        DataBinding.FieldName = 'Formula_Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvWorkorders
    end
  end
  object pnlTop: TPanel [3]
    Left = 0
    Top = 0
    Width = 1110
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 658
    DesignSize = (
      1110
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 1051
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmMfgQuantities.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTRefreshButton1Click
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTResetGrid1Click
        GridLink = cxGrid1
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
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
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnTaskRanges: TToolButton
        Left = 305
        Top = 0
        Hint = 'View Shop Workload'
        Caption = 'Workload'
        ImageIndex = 21
        ParentShowHint = False
        ShowHint = True
        OnClick = btnTaskRangesClick
      end
      object btnExport: TToolButton
        Left = 344
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton7: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object lblSchedule: TcxLabel
        Left = 391
        Top = 0
        AutoSize = False
        Caption = 'Tomorrow'#39's Schedule: '
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        Properties.Alignment.Vert = taVCenter
        Properties.WordWrap = True
        TabOrder = 0
        Height = 38
        Width = 73
        AnchorX = 464
        AnchorY = 19
      end
      object lblDate: TcxLabel
        Left = 464
        Top = 0
        AutoSize = False
        Caption = ' 1/1/1900'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 1
        Height = 38
        Width = 58
        AnchorX = 493
        AnchorY = 19
      end
      object cxLabel1: TcxLabel
        Left = 522
        Top = 0
        AutoSize = False
        Caption = ' Mfg Work Hours:'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.WordWrap = True
        TabOrder = 2
        Height = 38
        Width = 72
        AnchorX = 558
        AnchorY = 19
      end
      object lblHours: TcxLabel
        Left = 594
        Top = 0
        AutoSize = False
        Caption = '9'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 3
        Height = 38
        Width = 21
        AnchorX = 605
        AnchorY = 19
      end
      object ToolButton6: TToolButton
        Left = 615
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnViewTomorrowSchedule: TToolButton
        Left = 623
        Top = 0
        Hint = 'View Tomorrow'#39's Schedule...'
        Caption = 'btnViewTomorrowSchedule'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnViewTomorrowScheduleClick
      end
      object ToolButton3: TToolButton
        Left = 662
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnToggleDataSets: TToolButton
        Left = 670
        Top = 0
        Hint = 'View All'
        Caption = 'Show All Records'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnToggleDataSetsClick
      end
      object ToolButton10: TToolButton
        Left = 709
        Top = 0
        Width = 8
        Caption = 'ToolButton10'
        ImageIndex = 34
        Style = tbsSeparator
      end
      object cxLabel2: TcxLabel
        Left = 717
        Top = 0
        AutoSize = False
        Caption = ' Check Report:'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.WordWrap = True
        TabOrder = 4
        Height = 38
        Width = 57
        AnchorX = 746
        AnchorY = 19
      end
      object lblCheckReport: TcxLabel
        Left = 774
        Top = 0
        AutoSize = False
        Caption = '9'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 5
        Height = 38
        Width = 23
        AnchorX = 786
        AnchorY = 19
      end
      object ToolButton8: TToolButton
        Left = 797
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 22
        Style = tbsSeparator
      end
      object btnTaskSchedule: TcxButton
        Left = 805
        Top = 0
        Width = 113
        Height = 38
        Caption = 'Task Schedule'
        Enabled = False
        LookAndFeel.Kind = lfOffice11
        LookAndFeel.SkinName = ''
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D760C00000000000036000000280000001C0000001C000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FF818487FF818487FF818486FF818487FF828687FF828687FF8286
          87FF828688FF828688FF828788FF838789FF838789FF838789FF838889FF8388
          8AFF84888AFF84888AFF84898BFF84898BFF84898BFF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFBFBFAFFF8F8F7FFF6F6F4FFF3F3F2FFF0F0EFFFEEEEEDFFEBEB
          EAFFE9E9E7FFE6E6E5FFE3E3E2FFE1E1E0FFDCDCDAFFD5D5D4FFD0D0CFFFCACA
          CAFFC5C5C5FF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFBFBFAFFF8F8
          F7FFF6F6F4FFF3F3F2FFF0F0EFFFEEEEEDFFEBEBEAFFE9E9E7FFE6E6E5FFE3E3
          E2FFE1E1E0FFDCDCDAFFD5D5D4FFD0D0CFFFCACACAFF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFCBEEFFFFCBEEFFFFCBEE
          FFFFCBEEFFFFCBEEFFFFCBEEFFFFCBEEFFFFCBEEFFFFF6F6F4FFF3F3F2FFF0F0
          EFFFEEEEEDFFEBEBEAFFE9E9E7FFE6E6E5FFE3E3E2FFE1E1E0FFDCDCDAFFD5D5
          D4FFD0D0CFFF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFCBEEFFFF44BDFFFF23A7EDFF23A7EDFF23A7EDFF23A7EDFF42B7
          F6FFBAD9E9FFE0E0DEFFDDDDDCFFDCDCDAFFE1E1E0FFEBEBEAFFEBEBEAFFE9E9
          E7FFE6E6E5FFE3E3E2FFE1E1E0FFDCDCDAFFD5D5D4FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFCBEEFFFF44BDFFFF6963
          64FF696364FF44BDFFFF676062FF3BA1D9FF656560FF7A7675FF5D595AFF4B46
          47FF69686CFF7D7E83FF7B8087FF80848BFF84898FFF8F9096FF8F9096FFE1E1
          E0FFDCDCDAFF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFCBEEFFFF44BDFFFF696364FF44BDFFFF696364FF827D7EFF0084
          FFFF0084FFFF0084FFFF0084FFFF006ED4FF919092FF7E8186FFA3A7AFFFBAC0
          C7FF81848AFFBFBDC0FF8F9096FFE3E3E2FFE1E1E0FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFCBEEFFFF44BDFFFF44BD
          FFFF44BDFFFF44BDFFFF43BBFBFF0084FFFF27A1DDFF23A7EDFF169FF4FF0282
          F2FF006ED4FFA9510AFF919092FFC0C0BFFFD8D8D7FFE9E9E7FFE9E9E7FFE6E6
          E5FFE3E3E2FF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFCBEEFFFFCBEEFFFF8F9096FF8F9096FFA1A1A1FF939692FFABAA
          A4FF0082FAFF2CB8FCFF26B4FFFF17A5FFFFA6500AFFC0590CFF894109FF676B
          70FF696D72FF818288FF8E8F93FFEAEAE9FFE7E7E6FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FFBFBDC0FF8C8C8BFFA09E9DFFC5C4BDFFA49F99FF0084FFFF2CBAFFFFA951
          0AFFC75C0CFFF48C30FFC25A0CFF894109FF686B6FFF989798FF818288FFEAEA
          E9FFEAEAE9FF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC25A
          0CFF894109FF919092FFC0C0BFFFD8D8D7FFEAEAE9FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FF8F9096FFA1A1A1FF939692FFACABA5FF908F89FFB1ABAAFF868081FFC75C
          0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC25A0CFF894109FF737378FFC0C0
          BFFFD8D8D7FF828688FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFF8F9096FFBFBDC0FF8C8C8BFFA09E9DFFC5C4
          BDFFA49F99FFE0D9D7FFCFC6C9FFA6A4A4FFC75C0DFFF7AF6CFFF6A355FFF69E
          4BFFF48C30FFC25A0CFF894109FF919092FFC0C0BFFF777A7DFFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC25A0CFF8941
          09FF919092FF696B6DFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFF8F9096FF8F9096FFA1A1A1FF939692FFACAB
          A5FF908F89FFB1ABAAFF868081FF696364FF88868BFF8F9096FFC75C0DFFF7AF
          6CFFF6A355FFF69E4BFFF48C30FFC25A0CFF894109FF6A6C6EFFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FFBFBDC0FF8C8C8BFFA09E9DFFC5C4BDFFA49F99FFE0D9D7FFCFC6C9FFA6A4
          A4FFBFBDC0FFACB1B7FFD0D7E0FFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C
          30FFC25A0CFF894109FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFC75C0DFFF7AF6CFFF6A355FFF69E4BFFF48C30FFC65C0CFF874109FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFF8F90
          96FF8F9096FFA1A1A1FF939692FFACABA5FF908F89FFB1ABAAFF868081FF6963
          64FF88868BFF8F9096FF838990FF81868CFF84898FFFC75C0DFFF7AF6CFFF6A3
          55FFF69E4BFFF48C30FF894109FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFF8F9096FFBFBDC0FF8C8C8BFFA09E9DFFC5C4
          BDFFA49F99FFE0D9D7FFCFC6C9FFA6A4A4FFBFBDC0FFACB1B7FFD0D7E0FFCED4
          DCFF82868BFFBFBDC0FFC75C0DFFF7AF6CFFF6A355FFF69E4BFF894109FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFC75C
          0DFFC75C0DFF894109FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00959696FFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFEFCFFFEFE
          FCFFFEFEFCFF838789FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00959696FF838383FF838383FF838383FF838383FF838383FF838383FF8383
          83FF838383FF838383FF838383FF838383FF838384FF838384FF838484FF8384
          84FF838789FF838789FF838789FF838789FF838789FF838789FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        TabOrder = 6
        WordWrap = True
        OnClick = btnTaskScheduleClick
      end
      object btnJobQtyDataEntry: TToolButton
        Left = 918
        Top = 0
        Hint = 'Job Qty Data Entry'
        Caption = 'Job Qty Data Entry'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        OnClick = btnJobQtyDataEntryClick
      end
      object ToolButton9: TToolButton
        Left = 957
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 23
        Style = tbsSeparator
      end
      object btnCalcShopHours: TToolButton
        Left = 965
        Top = 0
        Hint = 'Toggle SQL Fields'
        Caption = 'btnCalcShopHours'
        ImageIndex = 44
        OnClick = btnCalcShopHoursClick
      end
      object ToolButton11: TToolButton
        Left = 1004
        Top = 0
        Width = 8
        Caption = 'ToolButton11'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnProductivityTable: TToolButton
        Left = 1012
        Top = 0
        Caption = 'Productivity Table'
        ImageIndex = 13
        OnClick = btnProductivityTableClick
      end
    end
    object lbDeptProductivity: TcxLabel
      Left = 1052
      Top = 1
      Align = alLeft
      Caption = ' Dept. Productivity: 100%'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Visible = False
      AnchorX = 1182
      AnchorY = 21
    end
    object pnlOrderDate: TPanel
      Left = 823
      Top = -1
      Width = 127
      Height = 40
      Anchors = [akTop, akRight]
      TabOrder = 2
      ExplicitLeft = 371
      object Label1: TLabel
        Left = 6
        Top = 10
        Width = 64
        Height = 26
        Alignment = taRightJustify
        Caption = 'Todays Door Order Date'
        WordWrap = True
      end
      object lbDoorOrderDate: TLabel
        Left = 76
        Top = 13
        Width = 44
        Height = 13
        Caption = '00/00/00'
      end
    end
    object pnlCommittedDeliveryDate: TPanel
      Left = 956
      Top = -1
      Width = 154
      Height = 40
      Anchors = [akTop, akRight]
      TabOrder = 3
      ExplicitLeft = 504
      object Label2: TLabel
        Left = 3
        Top = 10
        Width = 92
        Height = 26
        Alignment = taRightJustify
        Caption = 'Todays Committed Delivery Date'
        WordWrap = True
      end
      object lbTodaysCommittedDeliveryDate: TLabel
        Left = 101
        Top = 12
        Width = 44
        Height = 13
        Caption = '00/00/00'
      end
    end
    object btnBalance: TButton
      Left = 1196
      Top = 8
      Width = 129
      Height = 25
      Caption = 'Balance MFG Start Date'
      TabOrder = 4
      OnClick = btnBalanceClick
    end
    object btnWOandSamples: TButton
      Left = 1709
      Top = 8
      Width = 93
      Height = 25
      Caption = 'WO Only'
      TabOrder = 5
      Visible = False
      WordWrap = True
      OnClick = btnWOandSamplesClick
    end
    object btnJobsOnly: TButton
      Left = 1628
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Jobs Only'
      TabOrder = 6
      Visible = False
      OnClick = btnJobsOnlyClick
    end
    object btnWOSchedule: TButton
      Left = 1056
      Top = 8
      Width = 132
      Height = 25
      Caption = 'WO Task Schedule'
      TabOrder = 7
      OnClick = btnWOScheduleClick
    end
    object btnRevenue: TButton
      Left = 1331
      Top = 8
      Width = 238
      Height = 25
      Caption = 'MFG 3/4-3/10 Revenue $0,000,000'
      TabOrder = 8
      OnClick = btnRevenueClick
    end
    object cbWorkorders: TcxComboBox
      Left = 1864
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Workorders'
        'Unassigned')
      Properties.OnChange = cbWorkordersPropertiesChange
      TabOrder = 9
      Text = 'Workorders'
      Visible = False
      Width = 145
    end
  end
  object cxTabControl1: TcxTabControl [4]
    Left = 0
    Top = 41
    Width = 1110
    Height = 24
    Align = alTop
    Color = clWhite
    ParentBackground = False
    ParentColor = False
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.HotTrack = True
    Properties.Style = 8
    Properties.TabIndex = 12
    Properties.Tabs.Strings = (
      'Mfg Quantities'
      'Finish Quantities'
      'Load Jobs'
      'Master Schedule'
      'Engineering'
      'Milling'
      'Face Frame'
      'Nailing'
      'Sanding'
      'Doors'
      'Custom'
      'Finishing- Main'
      'Finishing - Materials'
      'Final Assembly'
      'Molding'
      'Workorders'
      'New Dept Schedule'
      'Master Schedule'
      'Shop Work Load'
      'Storage'
      'Custom Finishes')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1110
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Top = 344
  end
  inherited popmnuSystem: TJvPopupMenu
    Top = 522
  end
  inherited tmrCheckUpdate: TTimer
    Left = 172
    Top = 304
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 84
    Top = 184
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    OnEndGenerateReport = dxComponentPrinter1EndGenerateReport
    OnStartGenerateReport = dxComponentPrinter1StartGenerateReport
    Left = 172
    Top = 248
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 400
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Manufacturing Scheduling Total Hours'
      ReportDocument.CreationDate = 45768.283887800930000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <
      item
        HitTypes = [gvhtCell]
        Index = 0
      end>
    Left = 172
    Top = 344
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 172
    Top = 161
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object Manufacturing1: TMenuItem
        Caption = 'Manufacturing'
        object ManufacturingQuantitiesHistoryReport1: TMenuItem
          Caption = 'Quantities && Hours Completed'
          OnClick = ManufacturingQuantitiesHistoryReport1Click
        end
        object ManufacturingLateTaskReport1: TMenuItem
          Caption = 'Manufacturing Late Task Report'
          OnClick = ManufacturingLateTaskReport1Click
        end
        object ManufacturingAverageLateTaskReport1: TMenuItem
          Caption = 'Manufacturing Average Late Task Report'
          OnClick = ManufacturingAverageLateTaskReport1Click
        end
        object N2: TMenuItem
          Caption = '-'
        end
        object ManufacturingPartsQtyReport1: TMenuItem
          Caption = 'Manufacturing Parts Qty Report'
          OnClick = ManufacturingPartsQtyReport1Click
        end
        object ManufacturingPartsQtyReportEstimates1: TMenuItem
          Caption = 'Manufacturing Parts Qty Report - Estimates'
          OnClick = ManufacturingPartsQtyReportEstimates1Click
        end
        object ManufacturingTasksQtyReport1: TMenuItem
          Caption = 'Manufacturing Tasks Qty Report'
          OnClick = ManufacturingTasksQtyReport1Click
        end
        object ManufacturingTasksQtyReportEstimates1: TMenuItem
          Caption = 'Manufacturing Tasks Qty Report - Estimates'
          OnClick = ManufacturingTasksQtyReportEstimates1Click
        end
        object N3: TMenuItem
          Caption = '-'
        end
        object ManufacturingCheckSum: TMenuItem
          Caption = 'Manufacturing Check Sum'
          OnClick = ManufacturingCheckSumClick
        end
        object DoorOrdersReport1: TMenuItem
          Caption = 'Door Orders Report'
          OnClick = DoorOrders1Click
        end
        object ProcessImprovement: TMenuItem
          Caption = 'Process Improvement'
          OnClick = ProcessImprovementClick
        end
        object WorkorderScorecard1: TMenuItem
          Caption = 'Workorder Scorecard'
          OnClick = WorkorderScorecard1Click
        end
        object MaintenanceRequests1: TMenuItem
          Caption = 'Maintenance Requests'
          OnClick = MaintenanceRequests1Click
        end
        object DoorOrders1: TMenuItem
          Caption = 'Door Orders'
          OnClick = DoorOrders1Click
        end
        object WorkCalendarReport: TMenuItem
          Caption = 'Work Schedule Report'
          OnClick = WorkCalendarReportClick
        end
        object DepartmentBaselineVariance1: TMenuItem
          Caption = 'Department Baseline Variance'
          OnClick = DepartmentBaselineVariance1Click
        end
        object WorkloadCompleteReport1: TMenuItem
          Caption = 'Workload Complete Report'
          OnClick = WorkloadCompleteReport1Click
        end
        object MFGProductivityGraph1: TMenuItem
          Caption = 'MFG Productivity Graph'
          OnClick = MFGProductivityGraph1Click
        end
        object MFGLoadedvsCompletedTaskHours1: TMenuItem
          Caption = 'MFG Loaded vs Completed Task Hours'
          OnClick = MFGLoadedvsCompletedTaskHours1Click
        end
        object MFGLoadedLFvsShippedLF1: TMenuItem
          Caption = 'MFG Loaded LF vs Shipped LF'
          OnClick = MFGLoadedLFvsShippedLF1Click
        end
        object CabinetStorageReport1: TMenuItem
          Caption = 'Cabinet Storage Report'
          OnClick = CabinetStorageReport1Click
        end
        object BalanceLoadJobsReport1: TMenuItem
          Caption = 'Balance Load Jobs Report'
          OnClick = BalanceLoadJobsReport1Click
        end
        object ManufacturingCalendarReport1: TMenuItem
          Caption = 'Manufacturing Calendar Report'
          OnClick = ManufacturingCalendarReport1Click
        end
      end
      object raining2: TMenuItem
        Caption = 'Employee Task Tracking'
        object askHoursReport1: TMenuItem
          Caption = 'Task Hours Report'
          OnClick = askHoursReport1Click
        end
        object EmployeeFollowup1: TMenuItem
          Caption = 'Employee Follow-up'
          OnClick = EmployeeFollowup1Click
        end
        object SkillsMatrix1: TMenuItem
          Caption = 'Skills Matrix'
          OnClick = SkillsMatrix1Click
        end
        object EmployeePerformance2: TMenuItem
          Caption = 'Employee Performance'
          OnClick = EmployeePerformance2Click
        end
        object SuggestionsReport: TMenuItem
          Caption = 'Suggestions Report'
          OnClick = SuggestionsReportClick
        end
        object raining1: TMenuItem
          Caption = 'Employee Task Hours'
          OnClick = raining1Click
        end
      end
      object OutsideServices1: TMenuItem
        Caption = 'Outside Services'
        object ShippedReport1: TMenuItem
          Caption = 'Shipped Report'
          OnClick = ShippedReport1Click
        end
        object CompletionScorecard1: TMenuItem
          Caption = 'Delivery Scorecard'
          OnClick = CompletionScorecard1Click
        end
        object InstallScorecard1: TMenuItem
          Caption = 'Install Scorecard'
          OnClick = InstallScorecard1Click
        end
      end
      object GetMTOItems1: TMenuItem
        Caption = 'Get MTO Items'
        OnClick = GetMTOItems1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object askReferenceTable1: TMenuItem
        Caption = 'Labor Reference Table'
        OnClick = askReferenceTable1Click
      end
      object CalendarModule1: TMenuItem
        Caption = 'Calendar Module'
        OnClick = CalendarModule1Click
      end
      object MasterScheduleCaptions1: TMenuItem
        Caption = 'Master Schedule Captions'
        OnClick = MasterScheduleCaptions1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object PartsReference1: TMenuItem
        Caption = 'Parts Reference'
        OnClick = PartsReference1Click
      end
      object BridgeReference1: TMenuItem
        Caption = 'Bridge Reference'
        OnClick = BridgeReference1Click
      end
      object FinishesReference1: TMenuItem
        Caption = 'Finishes Reference'
        OnClick = FinishesReference1Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object MfgRatio1: TMenuItem
        Caption = 'Mfg Ratios'
        OnClick = MfgRatio1Click
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object YellowList1: TMenuItem
        Caption = 'Yellow List'
        Visible = False
        OnClick = YellowList1Click
      end
      object GreyList1: TMenuItem
        Caption = 'Grey List'
        Visible = False
        OnClick = GreyList1Click
      end
      object AddWorkOrderJobs1: TMenuItem
        Caption = 'Add Work Order Jobs'
        OnClick = AddWorkOrderJobs1Click
      end
      object AddMockUpJobs1: TMenuItem
        Caption = 'Add Mock-Up Jobs'
        OnClick = AddMockUpJobs1Click
      end
      object EstimateHelper1: TMenuItem
        Caption = 'Estimate Helper'
        OnClick = EstimateHelper1Click
      end
    end
    object EmployeeCalendar1: TMenuItem
      Caption = 'Employee Calendar'
      object ShopStaffing1: TMenuItem
        Caption = 'Shop Staffing'
        OnClick = ShopStaffing1Click
      end
      object EmployeePTO1: TMenuItem
        Caption = 'Employee PTO'
        OnClick = EmployeePTO1Click
      end
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 52
    Top = 306
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 52
    Top = 480
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoBk
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -7
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
    end
    object styClosed: TcxStyle
      AssignedValues = [svColor]
      Color = 11777023
    end
    object styOpen: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
  end
  object cxStyleRepository2: TcxStyleRepository
    Left = 172
    Top = 476
    PixelsPerInch = 96
    object cxStyle2: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle6: TcxStyle
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor]
      Color = 8454143
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clGray
      TextColor = clCaptionText
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor]
      Color = 8454143
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clGrayText
      TextColor = clCaptionText
    end
  end
  object popColorCell: TPopupMenu
    OnPopup = popColorCellPopup
    Left = 172
    Top = 431
    object OrangeHighlights: TMenuItem
      Caption = 'Rush (orange)'
      OnClick = OrangeHighlightsClick
    end
    object ColorCellRed: TMenuItem
      Caption = 'Super Urgent (red)'
      OnClick = ColorCellRedClick
    end
    object ColorCellYellow: TMenuItem
      Caption = 'Urgent (yellow)'
      OnClick = ColorCellYellowClick
    end
    object ClearHighlights1: TMenuItem
      Caption = 'Clear Highlights'
      OnClick = ClearHighlights1Click
    end
    object IncompleteDelivery1: TMenuItem
      Caption = 'Incomp. Delivery (Gray)'
      OnClick = IncompleteDelivery1Click
    end
  end
  object imgLstSortGlyphsold: TImageList
    ShareImages = True
    Left = 304
    Top = 388
    Bitmap = {
      494C010106000800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD00A5A5A500A5A5A500A5A5A500A5A5A500424242000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009C9C
      9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDEDE00C6C6C6006363
      6300636363000000000000000000000000000000000000000000000000005200
      180052001800520018005200180052001800520018005200180000008400D6D6
      FF00080808005200180000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009C9C9C00CECE
      CE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD0094949400CECECE00C6C6
      C60094949400636363000000000000000000000000000000000000000000FF4A
      7300FFD6E700FFD6E700FFD6E700FFD6E700FFD6E70000008400D6D6FF000000
      FF0008080800FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C9C9C00CECECE00C6C6
      C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6C600B5B5B500A5A5
      A500C6C6C600949494006363630000000000000000000000000000000000FF4A
      7300F7FFFF00F7FFFF00F7FFFF00F7FFFF0000008400D6D6FF000000FF000808
      0800F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CECECE00C6C6C600C6C6
      C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6C600CECECE00CECE
      CE00A5A5A500C6C6C6005252520000000000000000000000000000000000FF4A
      7300F7FFFF00F7FFFF00F7FFFF0000008400D6D6FF000000FF0008080800F7FF
      FF00F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00CECECE00CECE
      CE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6C600CECECE00CECE
      CE00DEDEDE00CECECE006363630000000000000000000000000000000000FF4A
      7300F7FFFF00F7FFFF0084848400F7FFFF000000FF0008080800F7FFFF00F7FF
      FF00F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BDBDBD00C6C6C600CECECE00CECE
      CE00CECECE00B5B5B5000000000094949400C6C6C600C6C6C600CECECE00A5A5
      A500C6C6C600C6C6C600C6C6C600424242000000000000000000080808007B7B
      7B001818180018181800080808008484840008080800F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BDBDBD00C6C6C600C6C6C600C6C6
      C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADADAD00ADADAD00C6C6
      C600C6C6C600C6C6C600C6C6C600424242000000000084848400FFD68C00FFFF
      8C00FFD6E700CECECE007B7B7B0008080800F7FFFF00F7FFFF00F7FFFF00FF4A
      7300F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BDBDBD00C6C6C600C6C6C600C6C6
      C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6C600BDBDBD00BDBD
      BD00C6C6C600C6C6C600C6C6C60042424200000000007B7B7B00FFFFD600FFFF
      D600FFD6E700FFF7D600FFD68C0018181800F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00FF4A7300FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009C9C9C00CECECE00C6C6C600C6C6
      C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5A500BDBDBD00CECE
      CE00C6C6C600C6C6C6009494940063636300000000007B7B7B00FFFF2100FFFF
      D600FFD6E700FFF7D600FFFF210018181800F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00C6C6C600C6C6
      C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6C600BDBDBD00C6C6
      C600C6C6C600C6C6C6006363630000000000000000007B7B7B00FFFFD600FFFF
      8C00FFD6E700FFF7D600FFF7D6007B7B7B00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00FF8CAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD00C6C6C600C6C6
      C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADADAD00CECECE00C6C6
      C600C6C6C600C6C6C60042424200000000000000000084848400FFD68C00FFFF
      D600FFD6E700FFFF21007B7B7B0008080800F7FFFF00F7FFFF00F7FFFF005200
      1800520018005200180000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CECECE00CECE
      CE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6C600C6C6C600DEDE
      DE00CECECE005252520000000000000000000000000000000000848484007B7B
      7B007B7B7B007B7B7B0008080800F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6
      E700FF8CAD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CECE
      CE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDEDE00EFEFEF00CECE
      CE0052525200000000000000000000000000000000000000000000000000FF4A
      7300F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FF6B
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6C600000000006363
      630000000000000000000000000000000000000000000000000000000000FF4A
      7300FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF00F81FFFFF00000000E007E00300000000
      C003E003000000008001E003000000008001E003000000008001E00300000000
      0200C00300000000000080030000000000008003000000000000800300000000
      80018003000000008001800300000000C003C00700000000E007E00F00000000
      F02FE01F00000000FFFFFFFF00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      E03FE38FCEE7FE7FE00FE38FCC67FE7FE7CFE38FCC67FE7FE7E7E387CC67FE7F
      E7E7C927C927FE7FE7E7C927C927FE7FE7E7C927C927FC3FE7E79933CBA7F99F
      E7E79933C387F99FE7CF9C73C387F3CFE00F1C79C7C7E3C7E03F3C79C7C7E7E7
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object popChangeSortingFormat: TPopupMenu
    Left = 306
    Top = 430
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupThisColumnByYear1Click
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 52
    Top = 391
  end
  object spUpdateLinkToRedBook: TADOStoredProc
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@tari2600;Persist Security Info=Tru' +
      'e;User ID=sa;Initial Catalog=mpcs;Data Source=PCT-SQLPROD'
    ProcedureName = 'spUpdateLinkToRedBook;1'
    Parameters = <>
    Left = 704
    Top = 244
  end
  object spUpdateDaysBetweenStart: TADOStoredProc
    Connection = dmManufQuantities.dbMPCS
    ProcedureName = 'spUpdateDaysBetweenStart;1'
    Parameters = <>
    Left = 544
    Top = 340
  end
  object qryDepartments: TADODataSet
    Connection = dmManufQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Department, Sort_Dept '#13#10'FROM Manuf_Reference_Lab' +
      'or '#13#10'WHERE Department IS NOT NULL '#13#10#9'AND Sort_Dept IS NOT NULL '#13 +
      #10#9'AND ISNULL(Active,1) = 1 '#13#10'ORDER BY Sort_Dept'
    Parameters = <>
    Left = 544
    Top = 396
  end
  object qryTaskDepartment: TADODataSet
    Connection = dmManufQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' TaskDepartmentID'#13#10#9',TaskDepartment'#13#10#9',ProductivityPerc' +
      'ent * 100 AS ProductivityPercent'#13#10'FROM Manuf_Task_Department'#13#10'WH' +
      'ERE TaskDepartmentID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 172
    Top = 520
  end
  object spUpdateDaysBetweenClosed: TADOStoredProc
    Connection = dmManufQuantities.dbMPCS
    ProcedureName = 'spUpdateDaysBetweenClosed;1'
    Parameters = <>
    Left = 704
    Top = 340
  end
  object PopupMenu1: TPopupMenu
    Left = 304
    Top = 344
  end
  object PopUpMasterSchd: TPopupMenu
    Left = 304
    Top = 480
    object ViewOpenItems: TMenuItem
      Caption = 'View Open Tasks'
      OnClick = ViewOpenItemsClick
    end
  end
  object spUpdateShopHours: TADOStoredProc
    Connection = dmManufQuantities.dbMPCS
    ProcedureName = 'spUpdateShopHours;1'
    Parameters = <
      item
        Name = '@MfgStart'
        Attributes = [paNullable]
        DataType = ftDateTime
        Size = 10
        Value = Null
      end>
    Left = 708
    Top = 408
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 14156288
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -11
    HintStyle.CaptionFont.Name = 'Tahoma'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -11
    HintStyle.Font.Name = 'Tahoma'
    HintStyle.Font.Style = []
    Left = 488
    Top = 560
  end
  object qryDoorOrderDate: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 CalcOrderDoors, OfficeWorkdays '#13#10'FROM Calendar '#13#10'WH' +
      'ERE CONVERT(VARCHAR(10), CalendarDays, 120) >= CONVERT(VARCHAR(1' +
      '0), GETDATE(), 120) '#13#10#9'AND CalcOrderDoors IS NOT NULL'
    Parameters = <>
    Left = 808
    Top = 192
  end
  object qryTodaysCommittedDeliveryDate: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TodaysCommittedDeliveryDate '#13#10'FROM vTodaysCommittedDelive' +
      'ryDate'
    Parameters = <>
    Left = 912
    Top = 240
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 344
    Top = 275
  end
  object qryMTOReport: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9#9',MTO.BarCode'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN' +
      ' CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(1' +
      '0))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9#9',JD.Committed_Delivery_Date' +
      #13#10#9#9',MTO.PartNum'#13#10#9#9',MTO.PartDescription'#13#10#9#9',MTO.Qty'#13#10#9#9',MTO.UOM' +
      #13#10#9#9',MTO.Manuf'#13#10#9#9',MTO.WONum'#13#10#9#9',MTO.Room_Cabinets AS RoomCabNo'#13 +
      #10#9#9',MTO.ArrivedQty AS QuantityReceiced'#13#10#9#9','#39' '#39' AS WhatEverThisIs' +
      #13#10#9#9',CASE WHEN ISNULL(MTO.ArrivedQty,0) = 0 THEN 0 ELSE (MTO.Arr' +
      'ivedQty / MTO.Qty) * 100 END AS PercComplete'#13#10#9#9',MTO.LocationCod' +
      'e'#13#10#9#9',MTO.PutScanDate'#13#10#9#9',MTO.PutScanBy'#13#10#9#9',MTO.PutScanQty'#13#10#9#9',M' +
      'TO.GetScanDate'#13#10#9#9',MTO.GetScanBy'#13#10#9#9',MTO.GetScanQty'#13#10#9#9',MTO.Comm' +
      'ents'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.Manuf_Job_Quantit' +
      'ies AS MJQ ON MJQ.JobID = JD.ID'#13#10'INNER JOIN ('#13#10#9'SELECT MTQ.JobID' +
      #13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Complete' +
      'dQty END) AS FAS_Job_CompletedQty'#13#10#9#9',SUM(CASE WHEN MRL.Master_S' +
      'chedule_ID = 12 THEN MTQ.TotalQty END) AS FAS_Job_TotalQty'#13#10#9#9',M' +
      'AX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Schedule_S' +
      'tart_Range END) AS FAS_Start'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedu' +
      'le_ID = 12 THEN MSC.Adj_Schedule_End_Range END) AS FAS_End'#13#10#9#9',M' +
      'AX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Running_Late E' +
      'ND) AS FAS_Late'#13#10#9'FROM dbo.Manuf_Task_Quantities AS MTQ'#13#10#9'LEFT O' +
      'UTER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = MTQ.' +
      'Task_ID'#13#10#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_View AS M' +
      'SC ON MSC.Master_Schedule_ID = MRL.Master_Schedule_ID'#13#10#9'WHERE (M' +
      'RL.Master_Schedule_ID IS NOT NULL)'#13#10#9'GROUP BY MTQ.JobID'#13#10#9') AS M' +
      'S ON MS.JobID = MJQ.JobID'#13#10'INNER JOIN ('#13#10#9'SELECT '#13#10#9#9'M.JobID'#13#10#9#9 +
      ',M.wonum'#13#10#9#9',MO.ID AS BarCode'#13#10#9#9',MO.PartNum'#13#10#9#9',MO.PartDescript' +
      'ion'#13#10#9#9',MO.Qty'#13#10#9#9',MO.UOM'#13#10#9#9',MO.Manuf'#13#10#9#9',MO.Room_Cabinets'#13#10#9#9',' +
      'MA.ArrivedQty'#13#10#9#9',ML.LocationCode'#13#10#9#9',ML.PutScanDate'#13#10#9#9',ML.PutS' +
      'canBy'#13#10#9#9',ML.PutScanQty'#13#10#9#9',ML.GetScanDate'#13#10#9#9',ML.GetScanBy'#13#10#9#9',' +
      'ML.GetScanQty'#13#10#9#9',ML.Comments'#13#10#9'FROM dbo.MTO AS M'#13#10#9#9'INNER JOIN ' +
      'dbo.MTO_Orders AS MO ON MO.MTO_ID = M.ID'#13#10#9#9'LEFT OUTER JOIN MTO_' +
      'Arrived MA ON MA.MTOOrderID = MO.ID'#13#10#9#9'LEFT OUTER JOIN ('#13#10#9#9#9'SEL' +
      'ECT *'#13#10#9#9#9'FROM MTO_Location L1'#13#10#9#9#9'WHERE (ID = '#13#10#9#9#9#9#9'(SELECT MA' +
      'X(ID) AS MaxID'#13#10#9#9#9#9#9' FROM MTO_Location AS L2'#13#10#9#9#9#9#9' WHERE L2.MT' +
      'OOrderID = L1.MTOOrderID'#13#10#9#9#9#9#9'))) AS ML ON ML.MTOOrderID = MO.I' +
      'D'#13#10#9'WHERE (MO.Parts_CancelledDate IS NULL) AND (M.wonum IS NULL)' +
      #13#10#9') AS MTO ON MTO.JobID = JD.ID'#13#10#13#10'WHERE (JD.Mfg_Start IS NOT N' +
      'ULL)'#13#10#9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'#13#10#9'AND (JD.JobSchedule IS' +
      ' NOT NULL)'#13#10#9'AND (CASE '#13#10#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9'OR FAS_' +
      'Job_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_Total' +
      'Qty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE '#13#10#9#9#9#9'WHEN JobSchedule BETWEE' +
      'N MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9'WHEN JobSchedule' +
      ' >= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Yellow'#39#13#10#9 +
      #9#9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9#9'END) = ' +
      #39'Green'#39#13#10'ORDER BY'#13#10#9'CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobN' +
      'um AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Pa' +
      'rt END, '#13#10#9'MTO.BarCode'
    Parameters = <>
    Left = 640
    Top = 616
  end
  object dsMTOReport: TDataSource
    DataSet = qryMTOReport
    Left = 640
    Top = 664
  end
  object qryMfgRatios: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'Department'#13#10#9',UpperExtreme'#13#10#9',Upper'#13#10#9',Lower'#13#10#9',LowerE' +
      'xtreme'#13#10#9',IgnoreHoursBelow'#13#10'FROM MfgRatios'
    Parameters = <>
    Left = 960
    Top = 440
  end
  object mMfgRatios: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 960
    Top = 496
    object mMfgRatiosDepartment: TStringField
      FieldName = 'Department'
      Size = 50
    end
    object mMfgRatiosLower: TIntegerField
      FieldName = 'Lower'
    end
    object mMfgRatiosUpper: TIntegerField
      FieldName = 'Upper'
    end
    object mMfgRatiosLowerExtreme: TIntegerField
      FieldName = 'LowerExtreme'
    end
    object mMfgRatiosUpperExtreme: TIntegerField
      FieldName = 'UpperExtreme'
    end
    object mMfgRatiosIgnoreHoursBelow: TIntegerField
      FieldName = 'IgnoreHoursBelow'
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 248
    Top = 216
  end
  object qryWorkLoad3: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Mfg_Workload'#13#10'WHERE Department = :Department'#13#10
    Parameters = <
      item
        Name = 'Department'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = 'Final Assembly'
      end>
    Left = 704
    Top = 488
  end
  object dsWorkLoad3: TDataSource
    DataSet = qryWorkLoad3
    Left = 704
    Top = 544
  end
  object qryRevenue: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME'#13#10'DECLARE @ENDDATE DATETIME'#13#10'DECLARE ' +
      '@CALCSITEREADYDATE DATETIME'#13#10'DECLARE @MINMFGSTARTDATE DATETIME'#13#10 +
      #13#10'SET @STARTDATE = '#13#10#9'(SELECT TOP 1 CalcOrderDoors '#13#10#9' FROM Cale' +
      'ndar '#13#10#9' WHERE CONVERT(VARCHAR(10), CalendarDays, 120) >= CONVER' +
      'T(VARCHAR(10), GETDATE(), 120))'#13#10#13#10'SET @ENDDATE = '#13#10#9'(SELECT MAX' +
      '(CalendarDays) AS Expr1'#13#10#9' FROM ('#13#10#9#9#9'SELECT TOP (5) CalendarDay' +
      's'#13#10#9#9#9'FROM dbo.Calendar AS Calendar_4'#13#10#9#9#9'WHERE (CalendarDays >=' +
      ' @STARTDATE)'#13#10#9#9#9#9'AND (OfficeWorkdays = '#39'Workday'#39')'#13#10#9#9#9'ORDER BY ' +
      'CalendarDays '#13#10#9#9#9') AS This)'#13#10#13#10'SELECT @MINMFGSTARTDATE = MIN(Mf' +
      'g_Start)'#13#10'FROM PCJobData'#13#10'WHERE Mfg_Start BETWEEN @STARTDATE AND' +
      ' @ENDDATE'#13#10#13#10#13#10'SET @CALCSITEREADYDATE = '#13#10#9'(SELECT MAX(CalendarD' +
      'ays) AS Expr1'#13#10#9' FROM ('#13#10#9#9#9'SELECT TOP (8) CalendarDays'#13#10#9#9#9'FROM' +
      ' dbo.Calendar AS Calendar_4'#13#10#9#9#9'WHERE (CalendarDays >= @MINMFGST' +
      'ARTDATE)'#13#10#9#9#9#9'AND (OfficeWorkdays = '#39'Workday'#39')'#13#10#9#9#9'ORDER BY Cale' +
      'ndarDays '#13#10#9#9#9') AS This)'#13#10#13#10'SELECT @STARTDATE AS StartDate'#13#10#9',@E' +
      'NDDATE AS EndDate'#13#10#9',SUM(Finalized_Sales_Amount) AS FinalizedSal' +
      'esAmount'#13#10#9',MAX(Site_Ready_Date) AS SiteReadyDate'#13#10#9',@CALCSITERE' +
      'ADYDATE AS CalcSiteReadyDate'#13#10'FROM PCJobData'#13#10'WHERE Mfg_Start BE' +
      'TWEEN @STARTDATE AND @ENDDATE'#13#10
    Parameters = <>
    Left = 160
    Top = 656
  end
  object spUpdateLinkToGrayBook: TADOStoredProc
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@tari2600;Persist Security Info=Tru' +
      'e;User ID=sa;Initial Catalog=mpcs;Data Source=PCT-SQLPROD'
    ProcedureName = 'spUpdateLinkToGrayBook;1'
    Parameters = <>
    Left = 704
    Top = 284
  end
end
