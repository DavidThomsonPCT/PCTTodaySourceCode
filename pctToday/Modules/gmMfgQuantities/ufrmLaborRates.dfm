object frmLaborRates: TfrmLaborRates
  Left = 2066
  Top = 0
  Caption = 'Task Reference Table'
  ClientHeight = 1036
  ClientWidth = 1682
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = JvMainMenu1
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1682
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 0
    ExplicitWidth = 1678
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
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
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
    object btnAddNewLaborRate: TToolButton
      Left = 305
      Top = 0
      Hint = 'Add New Task'
      Caption = 'btnAddNewLaborRate'
      ImageIndex = 37
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAddNewLaborRateClick
    end
    object btnExcel: TToolButton
      Left = 344
      Top = 0
      Hint = 'Export To Excel'
      Caption = 'btnExcel'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExcelClick
    end
    object ToolButton6: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object btnParts: TToolButton
      Left = 391
      Top = 0
      Caption = 'Parts'
      ImageIndex = 41
      OnClick = btnPartsClick
    end
    object ToolButton3: TToolButton
      Left = 430
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object btnBridge: TToolButton
      Left = 438
      Top = 0
      Caption = 'Bridge Parts & Tasls'
      ImageIndex = 40
      OnClick = btnBridgeClick
    end
    object ToolButton7: TToolButton
      Left = 477
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 41
      Style = tbsSeparator
    end
    object btnNewLaborRate: TToolButton
      Left = 485
      Top = 0
      Hint = 'New Labor Rate'
      Caption = 'New Labor Rate'
      ImageIndex = 37
      ParentShowHint = False
      ShowHint = True
      OnClick = btnNewLaborRateClick
    end
    object ToolButton8: TToolButton
      Left = 524
      Top = 0
      Width = 8
      Caption = 'ToolButton8'
      ImageIndex = 38
      Style = tbsSeparator
    end
    object btnEditLaborRate: TToolButton
      Left = 532
      Top = 0
      Hint = 'Edit Labor Rate'
      Caption = 'Edit Labor Rate'
      ImageIndex = 30
      ParentShowHint = False
      ShowHint = True
      OnClick = btnEditLaborRateClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 63
    Width = 1682
    Height = 973
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1678
    ExplicitHeight = 972
    object gvLaborRates: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmMfgQuantities.dsLaborRatesForm
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = dmMfgQuantities.styOddRow
      object gvLaborRatesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvLaborRatesDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvLaborRatesTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvLaborRatesMinutesPerPiece: TcxGridDBColumn
        Caption = 'Minutes / Unit'
        DataBinding.FieldName = 'MinutesPerPiece'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLaborRatesPerHour: TcxGridDBColumn
        Caption = 'Units / Hr'
        DataBinding.FieldName = 'PerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvLaborRatesLaborRateDate: TcxGridDBColumn
        Caption = 'Labor Rate Date'
        DataBinding.FieldName = 'LaborRateDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object gvEngLaborRates: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsEngLaborRates
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object gvEngLaborRatesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvEngLaborRatesDoorOrder_LaborRate: TcxGridDBColumn
        Caption = 'Door Order Unit/Hr'
        DataBinding.FieldName = 'DoorOrder_LaborRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvEngLaborRatesJobPrep_LaborRate: TcxGridDBColumn
        Caption = 'Job Prep Unit/Hr'
        DataBinding.FieldName = 'JobPrep_LaborRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvEngLaborRatesJobEng_LaborRate: TcxGridDBColumn
        Caption = 'Job Eng Unit/Hr'
        DataBinding.FieldName = 'JobEng_LaborRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvEngLaborRatesCheckOptimization_LaborRate: TcxGridDBColumn
        Caption = 'Check Optimization Unit/Hr'
        DataBinding.FieldName = 'CheckOptimization_LaborRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvEngLaborRatesJobReview_LaborRate: TcxGridDBColumn
        Caption = 'Job Review Unit/Hr'
        DataBinding.FieldName = 'JobReview_LaborRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvEngLaborRatesLaborRate_Date: TcxGridDBColumn
        Caption = 'LaborRate Date'
        DataBinding.FieldName = 'LaborRate_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object gvCustomLaborRates: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsCustomLaborRates
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object gvCustomLaborRatesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomLaborRatesName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvCustomLaborRatesHoursPerPiece: TcxGridDBColumn
        Caption = 'Hours/Unit'
        DataBinding.FieldName = 'HoursPerPiece'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomLaborRatesProdBaseRate: TcxGridDBColumn
        Caption = 'Baseline/Hr'
        DataBinding.FieldName = 'ProdBaseRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvCustomLaborRatesLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object gvSHLaborRates: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsSHLaborRates
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object gvSHLaborRatesTypeID: TcxGridDBColumn
        DataBinding.FieldName = 'TypeID'
        DataBinding.IsNullValueType = True
        Visible = False
        Width = 50
      end
      object gvSHLaborRatesName: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvSHLaborRatesLaborRate: TcxGridDBColumn
        Caption = 'Minutes / Unit'
        DataBinding.FieldName = 'LaborRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSHLaborRatesLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvSHLaborRatesLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object gvFinishLaborRates: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsFinishLaborRates
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      object gvFinishLaborRatesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvFinishLaborRatesItem: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'Item'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvFinishLaborRatesUnfinished: TcxGridDBColumn
        Caption = 'Unfinished/Hr'
        DataBinding.FieldName = 'Unfinished'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesClear: TcxGridDBColumn
        Caption = 'Clear/Hr'
        DataBinding.FieldName = 'Clear'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesStain: TcxGridDBColumn
        Caption = 'Stain/Hr'
        DataBinding.FieldName = 'Stain'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesStainGlaze: TcxGridDBColumn
        Caption = 'Stain Glaze/Hr'
        DataBinding.FieldName = 'StainGlaze'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesSpecialStain: TcxGridDBColumn
        Caption = 'Special Stain/Hr'
        DataBinding.FieldName = 'SpecialStain'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesPaint: TcxGridDBColumn
        Caption = 'Paint/Hr'
        DataBinding.FieldName = 'Paint'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesPaintGlaze: TcxGridDBColumn
        Caption = 'Paint Glaze/Hr'
        DataBinding.FieldName = 'PaintGlaze'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesSpecialPaint: TcxGridDBColumn
        Caption = 'Special Paint/Hr'
        DataBinding.FieldName = 'SpecialPaint'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishLaborRatesLaborRateDate: TcxGridDBColumn
        Caption = 'Labor Rate Date'
        DataBinding.FieldName = 'LaborRateDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
    end
    object gvManufLaborRates: TcxGridDBTableView
      OnDblClick = gvManufLaborRatesDblClick
      OnMouseDown = gvManufLaborRatesMouseDown
      OnMouseMove = gvManufLaborRatesMouseMove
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
      OnCellClick = gvManufLaborRatesCellClick
      OnEditing = gvManufLaborRatesEditing
      DataController.DataSource = dmMfgQuantities.dsManufLabor
      DataController.KeyFieldNames = 'LaborID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvManufLaborRatesSort_Dept
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvManufLaborRatesSort_Dept
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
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
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnColumnHeaderClick = gvManufLaborRatesColumnHeaderClick
      OnCustomDrawColumnHeader = gvManufLaborRatesCustomDrawColumnHeader
      object gvManufLaborRatesLaborID: TcxGridDBColumn
        DataBinding.FieldName = 'LaborID'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvManufLaborRatesPartCount: TcxGridDBColumn
        Caption = 'Parts'
        DataBinding.FieldName = 'PartCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',#'
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvManufLaborRatesSort_Task: TcxGridDBColumn
        Caption = 'Sort Task'
        DataBinding.FieldName = 'Sort_Task'
        DataBinding.IsNullValueType = True
        Visible = False
        SortIndex = 1
        SortOrder = soAscending
        Width = 50
      end
      object gvManufLaborRatesWorkGroup: TcxGridDBColumn
        Caption = 'Workgroup'
        DataBinding.FieldName = 'WorkGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvManufLaborRatesSort_Dept: TcxGridDBColumn
        Caption = 'Sort Department'
        DataBinding.FieldName = 'Sort_Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 133
      end
      object gvManufLaborRatesWorkCell: TcxGridDBColumn
        Caption = 'Workcell'
        DataBinding.FieldName = 'WorkCell'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvManufLaborRatesTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 132
      end
      object gvManufLaborRatesTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvManufLaborRatesConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object gvManufLaborRatesCompletedType: TcxGridDBColumn
        Caption = 'Completed Type'
        DataBinding.FieldName = 'CompletedType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvManufLaborRatesUnitType: TcxGridDBColumn
        Caption = 'Unit Type'
        DataBinding.FieldName = 'UnitType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvManufLaborRatesCalc_Field: TcxGridDBColumn
        Caption = 'Scheduling Field'
        DataBinding.FieldName = 'Calc_Field'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvManufLaborRatesTask_Time_MinsPerUnit: TcxGridDBColumn
        Caption = 'Task Time (Mins/Unit)'
        DataBinding.FieldName = 'Task_Time_MinsPerUnit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesTask_Time_UnitsPerHour: TcxGridDBColumn
        Caption = 'Task Time (Units/Hour)'
        DataBinding.FieldName = 'Task_Time_UnitsPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesBaseline_UnitsPerHour: TcxGridDBColumn
        Caption = 'Baseline (Units/Hour)'
        DataBinding.FieldName = 'Baseline_UnitsPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange0'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesEndRange: TcxGridDBColumn
        Caption = 'End Range'
        DataBinding.FieldName = 'EndRange0'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesLateRange: TcxGridDBColumn
        Caption = 'Late Range'
        DataBinding.FieldName = 'LateRange0'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvManufLaborRatesJob_Quantity: TcxGridDBColumn
        Caption = 'Job Quantity'
        DataBinding.FieldName = 'Job_Quantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesFinish_Quantity: TcxGridDBColumn
        Caption = 'Finish Quantity'
        DataBinding.FieldName = 'Finish_Quantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesTask_Caption: TcxGridDBColumn
        Caption = 'Task Caption'
        DataBinding.FieldName = 'Task_Caption'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesTask_Code: TcxGridDBColumn
        Caption = 'Task Code'
        DataBinding.FieldName = 'Task_Code'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesTask_Split: TcxGridDBColumn
        Caption = 'Task Split'
        DataBinding.FieldName = 'Task_Split'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesQuantity_ID: TcxGridDBColumn
        Caption = 'Quantity ID'
        DataBinding.FieldName = 'QuantityID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesFinish_Complete: TcxGridDBColumn
        Caption = 'Finish Complete'
        DataBinding.FieldName = 'Finish_Complete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesCalc_Variable: TcxGridDBColumn
        Caption = 'Scheduling Variable'
        DataBinding.FieldName = 'Calc_Variable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object gvManufLaborRatesColumn: TcxGridDBColumn
        Caption = 'Master Sched. Column'
        DataBinding.FieldName = 'Column'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 68
      end
      object gvManufLaborRatesCaption: TcxGridDBColumn
        Caption = 'Master Sched. Caption'
        DataBinding.FieldName = 'Caption'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 96
      end
      object gvManufLaborRatesMaster_Schedule_ID: TcxGridDBColumn
        DataBinding.FieldName = 'Master_Schedule_ID'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object gvManufLaborRatesActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        DataBinding.IsNullValueType = True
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
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvManufLaborRatesLaborRateDate: TcxGridDBColumn
        Caption = 'Last Changed Date'
        DataBinding.FieldName = 'LaborRateDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvManufLaborRatesCritical: TcxGridDBColumn
        Caption = 'Critical Task'
        DataBinding.FieldName = 'Critical'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvManufLaborRatesProdDeptPercent: TcxGridDBColumn
        Caption = 'Productivity Dept. %'
        DataBinding.FieldName = 'ProdDeptPercent'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvManufLaborRatesLabor_Ref_Comment: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'Labor_Ref_Comment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 193
      end
      object gvManufLaborRatesTaskDepartmentID: TcxGridDBColumn
        Caption = 'Productivity Department ID'
        DataBinding.FieldName = 'TaskDepartmentID'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvManufLaborRates
    end
  end
  object cxTabControl1: TcxTabControl
    Left = 0
    Top = 39
    Width = 1682
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.Style = 8
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Tasks')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 1678
    ClientRectBottom = 24
    ClientRectRight = 1682
    ClientRectTop = 24
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 626
    Top = 62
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
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Manufacturing Labor Rates')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Manufacturing Scheduling Total Hours'
      ReportDocument.CreationDate = 45110.394748888890000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 492
    Top = 62
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 660
    Top = 61
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 58
    Top = 163
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object askChangeLogReport1: TMenuItem
        Caption = 'Task Change Log Report'
        OnClick = askChangeLogReport1Click
      end
    end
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
    Left = 152
    Top = 296
  end
  object pmShowParts: TPopupMenu
    OnPopup = pmShowPartsPopup
    Left = 152
    Top = 192
    object Parts1: TMenuItem
      Caption = 'Parts'
      OnClick = Parts1Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 224
    Top = 376
  end
end
