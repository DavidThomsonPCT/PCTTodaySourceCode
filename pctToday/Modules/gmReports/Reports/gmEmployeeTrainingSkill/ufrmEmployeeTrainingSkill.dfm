inherited frmEmployeeTrainingSkill: TfrmEmployeeTrainingSkill
  Left = 1916
  Top = -4
  Caption = 'Employee Skills Matrix'
  ClientHeight = 990
  ClientWidth = 1266
  Position = poMainFormCenter
  WindowState = wsMaximized
  ExplicitWidth = 1284
  ExplicitHeight = 1031
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 971
    Width = 1266
    ExplicitTop = 971
    ExplicitWidth = 1266
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1266
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmEmployeeTrainingSkill.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnRefresh: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnRefresh'
      ImageIndex = 1
      OnClick = btnRefreshClick
    end
    object btnReset: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnReset'
      ImageIndex = 0
      OnClick = btnResetClick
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
    object ToolButton6: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object ToolButton9: TToolButton
      Left = 344
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 63
    Width = 1266
    Height = 908
    Align = alClient
    TabOrder = 2
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvSkillsMatrix: TcxGridDBTableView
      OnKeyDown = gvSkillsMatrixKeyDown
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvSkillsMatrixCanFocusRecord
      OnEditing = gvSkillsMatrixEditing
      OnEditKeyDown = gvSkillsMatrixEditKeyDown
      DataController.DataSource = dmEmployeeTrainingSkill.dsSkills
      DataController.KeyFieldNames = 'FullName'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = '0.00'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = gvTrainingEngDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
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
      Styles.ContentOdd = dmEmployeeTrainingSkill.styOddRow
      OnColumnHeaderClick = gvSkillsMatrixColumnHeaderClick
      OnCustomDrawColumnHeader = gvSkillsMatrixCustomDrawColumnHeader
      object gvSkillsMatrixFullName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'FullName'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvSkillsMatrixSubDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'SubDept'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvSkillsMatrixCustomItems: TcxGridDBColumn
        Caption = 'Custom Items'
        DataBinding.FieldName = 'CustomItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle1
        Width = 65
      end
      object gvSkillsMatrixSandingCustomItems: TcxGridDBColumn
        Caption = 'Sanding Custom Items'
        DataBinding.FieldName = 'SandingCustomItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle1
        Width = 65
      end
      object gvSkillsMatrixDoorReceiving: TcxGridDBColumn
        Caption = 'Door Receiving'
        DataBinding.FieldName = 'DoorReceiving'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle2
        Width = 65
      end
      object gvSkillsMatrixDoorBoring: TcxGridDBColumn
        Caption = 'Door Boring'
        DataBinding.FieldName = 'DoorBoring'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle2
        Width = 65
      end
      object gvSkillsMatrixDoorSanding: TcxGridDBColumn
        Caption = 'Door Sanding'
        DataBinding.FieldName = 'DoorSanding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle2
        Width = 65
      end
      object gvSkillsMatrixDoorOrders: TcxGridDBColumn
        Caption = 'Door Orders'
        DataBinding.FieldName = 'DoorOrders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixJobPrep: TcxGridDBColumn
        Caption = 'Job Prep'
        DataBinding.FieldName = 'JobPrep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixProdJobEng: TcxGridDBColumn
        Caption = 'Prod Job Eng'
        DataBinding.FieldName = 'ProdJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixCustomJobEng: TcxGridDBColumn
        Caption = 'Custom Job Eng'
        DataBinding.FieldName = 'CustomJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixFramelessJobEng: TcxGridDBColumn
        Caption = 'Frameless Job Eng'
        DataBinding.FieldName = 'FramelessJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixJobCheck: TcxGridDBColumn
        Caption = 'Job Check'
        DataBinding.FieldName = 'JobCheck'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixJobReview: TcxGridDBColumn
        Caption = 'Job Review'
        DataBinding.FieldName = 'JobReview'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle3
        Width = 65
      end
      object gvSkillsMatrixCutting: TcxGridDBColumn
        DataBinding.FieldName = 'Cutting'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixKitting: TcxGridDBColumn
        DataBinding.FieldName = 'Kitting'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixFFAssembly: TcxGridDBColumn
        Caption = 'FF Assembly'
        DataBinding.FieldName = 'FFAssembly'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixShakerPanels: TcxGridDBColumn
        Caption = 'Shaker Panels'
        DataBinding.FieldName = 'ShakerPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixBeadedOpenings: TcxGridDBColumn
        Caption = 'Beaded Openings'
        DataBinding.FieldName = 'BeadedOpenings'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixRaisedPanels: TcxGridDBColumn
        Caption = 'Raised Panels'
        DataBinding.FieldName = 'RaisedPanels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixPanelFrames: TcxGridDBColumn
        Caption = 'Panel Frames'
        DataBinding.FieldName = 'PanelFrames'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixFlutesCorbels: TcxGridDBColumn
        Caption = 'Flutes Corbels'
        DataBinding.FieldName = 'FlutesCorbels'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle4
        Width = 65
      end
      object gvSkillsMatrixDrawerBox: TcxGridDBColumn
        Caption = 'Drawer Box'
        DataBinding.FieldName = 'DrawerBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixDrawerFaceSlide: TcxGridDBColumn
        Caption = 'Drawer Face Slide'
        DataBinding.FieldName = 'DrawerFaceSlide'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixDrawerInstall: TcxGridDBColumn
        Caption = 'Drawer Install'
        DataBinding.FieldName = 'DrawerInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixShelfDoorInstall: TcxGridDBColumn
        Caption = 'Shelf Door Install'
        DataBinding.FieldName = 'ShelfDoorInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixSpecialHardware: TcxGridDBColumn
        Caption = 'Special Hardware'
        DataBinding.FieldName = 'SpecialHardware'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixFinalInspection: TcxGridDBColumn
        Caption = 'Final Inspection'
        DataBinding.FieldName = 'FinalInspection'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixEuroBox: TcxGridDBColumn
        Caption = 'Euro Box'
        DataBinding.FieldName = 'EuroBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle5
        Width = 65
      end
      object gvSkillsMatrixCabinetMasking: TcxGridDBColumn
        Caption = 'Cabinet Masking'
        DataBinding.FieldName = 'CabinetMasking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixLoadingTowline: TcxGridDBColumn
        Caption = 'Loading Towline'
        DataBinding.FieldName = 'LoadingTowline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixSandingStainWiping: TcxGridDBColumn
        Caption = 'Sanding/Stain Wiping'
        DataBinding.FieldName = 'SandingStainWiping'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixUnloadingTowline: TcxGridDBColumn
        Caption = 'Unloading Towline'
        DataBinding.FieldName = 'UnloadingTowline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixCabinetCleaning: TcxGridDBColumn
        Caption = 'Cabinet Cleaning'
        DataBinding.FieldName = 'CabinetCleaning'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixDoorQA: TcxGridDBColumn
        Caption = 'Door QA'
        DataBinding.FieldName = 'DoorQA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixMoldingQA: TcxGridDBColumn
        Caption = 'Molding QA'
        DataBinding.FieldName = 'MoldingQA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixCabinetQA: TcxGridDBColumn
        Caption = 'Cabinet QA'
        DataBinding.FieldName = 'CabinetQA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixStainSpray: TcxGridDBColumn
        Caption = 'Stain Spray'
        DataBinding.FieldName = 'StainSpray'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixSealerPrimerSpray: TcxGridDBColumn
        Caption = 'Sealer Primer Spray'
        DataBinding.FieldName = 'SealerPrimerSpray'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixClearTonerSpray: TcxGridDBColumn
        Caption = 'Clear Toner Spray'
        DataBinding.FieldName = 'ClearTonerSpray'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixPaintSpray: TcxGridDBColumn
        Caption = 'Paint Spray'
        DataBinding.FieldName = 'PaintSpray'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixGlazing: TcxGridDBColumn
        DataBinding.FieldName = 'Glazing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixFinishTouchup: TcxGridDBColumn
        Caption = 'Finish Touch-up'
        DataBinding.FieldName = 'FinishTouchup'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle6
        Width = 65
      end
      object gvSkillsMatrixSanding: TcxGridDBColumn
        DataBinding.FieldName = 'Sanding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixPanelInstall: TcxGridDBColumn
        Caption = 'Panel Install'
        DataBinding.FieldName = 'PanelInstall'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixSandingQA: TcxGridDBColumn
        Caption = 'Sanding QA'
        DataBinding.FieldName = 'SandingQA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixBeamSaw_380: TcxGridDBColumn
        Caption = 'Beam Saw'
        DataBinding.FieldName = 'BeamSaw_380'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixGreenBrown_BookCutting: TcxGridDBColumn
        Caption = 'Green & Brown Book Cutting'
        DataBinding.FieldName = 'GreenBrown_BookCutting'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixEdgeBanding: TcxGridDBColumn
        Caption = 'Edge Banding'
        DataBinding.FieldName = 'EdgeBanding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixPointToPoint: TcxGridDBColumn
        Caption = 'Point To Point'
        DataBinding.FieldName = 'PointToPoint'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixDoweling: TcxGridDBColumn
        DataBinding.FieldName = 'Doweling'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle7
        Width = 65
      end
      object gvSkillsMatrixFeedGangRip: TcxGridDBColumn
        Caption = 'Feed Gang Rip'
        DataBinding.FieldName = 'FeedGangRip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle8
        Width = 65
      end
      object gvSkillsMatrixTailingGangRip: TcxGridDBColumn
        Caption = 'Tailing Gang Rip'
        DataBinding.FieldName = 'TailingGangRip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle8
        Width = 65
      end
      object gvSkillsMatrixFeedMolding: TcxGridDBColumn
        Caption = 'Feed Molding'
        DataBinding.FieldName = 'FeedMolding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle8
        Width = 65
      end
      object gvSkillsMatrixPullMolding: TcxGridDBColumn
        Caption = 'Pull Molding'
        DataBinding.FieldName = 'PullMolding'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle8
        Width = 65
      end
      object gvSkillsMatrixTooling: TcxGridDBColumn
        DataBinding.FieldName = 'Tooling'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle8
        Width = 65
      end
      object gvSkillsMatrixSetupMolder: TcxGridDBColumn
        Caption = 'Setup Molder'
        DataBinding.FieldName = 'SetupMolder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle8
        Width = 65
      end
      object gvSkillsMatrixStacking: TcxGridDBColumn
        DataBinding.FieldName = 'Stacking'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle9
        Width = 65
      end
      object gvSkillsMatrixNailingCabinet: TcxGridDBColumn
        Caption = 'Nailing Cabinet'
        DataBinding.FieldName = 'NailingCabinet'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle9
        Width = 65
      end
      object gvSkillsMatrixNailingIsland: TcxGridDBColumn
        Caption = 'Nailing Island'
        DataBinding.FieldName = 'NailingIsland'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle9
        Width = 65
      end
      object gvSkillsMatrixLoadingTrucks: TcxGridDBColumn
        Caption = 'Loading Trucks'
        DataBinding.FieldName = 'LoadingTrucks'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle10
        Width = 65
      end
      object gvSkillsMatrixReceivingSupplies: TcxGridDBColumn
        Caption = 'Receiving Supplies'
        DataBinding.FieldName = 'ReceivingSupplies'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle10
        Width = 65
      end
      object gvSkillsMatrixStoringCabinets: TcxGridDBColumn
        Caption = 'Storing Cabinets'
        DataBinding.FieldName = 'StoringCabinets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmEmployeeTrainingSkill.cxStyle10
        Width = 65
      end
    end
    object gvDaysPerDept: TcxGridDBTableView
      OnKeyDown = gvSkillsMatrixKeyDown
      Navigator.Buttons.CustomButtons = <>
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
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvSkillsMatrixCanFocusRecord
      OnEditing = gvSkillsMatrixEditing
      OnEditKeyDown = gvSkillsMatrixEditKeyDown
      DataController.DataSource = dmEmployeeTrainingSkill.dsDays
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvDaysPerDeptFullName
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_CDR
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Door
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Eng
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_FaceFrame
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_FinalAssembly
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Finishing
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_LineSanding
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Milling
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Molding
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Nailing
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Storage
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvDaysPerDeptFullName
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_CDR
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Door
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Eng
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_FaceFrame
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_FinalAssembly
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Finishing
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_LineSanding
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Milling
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Molding
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Nailing
        end
        item
          Format = '0.00'
          Kind = skSum
          OnGetText = gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText
          Column = gvDaysPerDeptTotal_Storage
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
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
      OnColumnHeaderClick = gvSkillsMatrixColumnHeaderClick
      OnCustomDrawColumnHeader = gvSkillsMatrixCustomDrawColumnHeader
      object gvDaysPerDeptFullName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvDaysPerDeptTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDaysPerDeptTotal_Eng: TcxGridDBColumn
        Caption = 'Engineering'
        DataBinding.FieldName = 'Eng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_Milling: TcxGridDBColumn
        DataBinding.FieldName = 'Milling'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_FaceFrame: TcxGridDBColumn
        Caption = 'Face Frame'
        DataBinding.FieldName = 'FaceFrame'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_Nailing: TcxGridDBColumn
        DataBinding.FieldName = 'Nailing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_LineSanding: TcxGridDBColumn
        Caption = 'Line Sanding'
        DataBinding.FieldName = 'LineSanding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_Door: TcxGridDBColumn
        DataBinding.FieldName = 'Door'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_CDR: TcxGridDBColumn
        DataBinding.FieldName = 'CDR'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_FinalAssembly: TcxGridDBColumn
        Caption = 'Final Assembly'
        DataBinding.FieldName = 'FinalAssembly'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_Molding: TcxGridDBColumn
        DataBinding.FieldName = 'Molding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_Finishing: TcxGridDBColumn
        DataBinding.FieldName = 'Finishing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvDaysPerDeptTotal_Storage: TcxGridDBColumn
        DataBinding.FieldName = 'Storage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvDaysPerDeptTotal_EngGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvSkillsMatrix
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 1266
    Height = 24
    Align = alTop
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Hours per Task'
      'Days per Dept')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1262
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 286
    Top = 206
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 382
    Top = 206
  end
  inherited tmrCheckUpdate: TTimer
    Left = 142
    Top = 161
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 562
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 456
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 60
    Top = 161
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 688
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Employee Follow-up Log')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44454.328747731480000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
