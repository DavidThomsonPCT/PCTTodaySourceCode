inherited frmFinishForm: TfrmFinishForm
  Left = 2031
  Top = 108
  Caption = 'Finishing Data Entry Form'
  ClientHeight = 709
  ClientWidth = 1020
  ExplicitLeft = 2031
  ExplicitTop = 108
  ExplicitWidth = 1030
  ExplicitHeight = 738
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 1020
    Height = 651
    ExplicitTop = 39
    ExplicitWidth = 843
    ExplicitHeight = 651
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 690
    Width = 1020
    ExplicitTop = 690
    ExplicitWidth = 843
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1020
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    ExplicitWidth = 843
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 0
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 39
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton1: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 86
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 125
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 164
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 203
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 211
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 250
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 39
    Width = 1020
    Height = 651
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 843
    object gvFinishingForm: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = gvFinishingFormEditing
      OnEditKeyDown = gvFinishingFormEditKeyDown
      DataController.DataSource = dmMfgQuantities.dsFinishForm
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      OnCustomDrawColumnHeader = gvFinishingFormCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Cabinets LF'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Glazed Cabinets LF'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Doors'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Drawer Faces'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Finish Shelves'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Small Wood Tops'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Large Wood Tops'
          Styles.Header = dmMfgQuantities.cxStyle4
        end
        item
          Caption = 'Moldings'
          Styles.Header = dmMfgQuantities.cxStyle4
        end>
      object gvFinishingFormID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        VisibleForCustomization = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormWood: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFinishingFormFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFinishingFormFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFinishingFormJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        VisibleForCustomization = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishingFormMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishingFormOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinishingFormFinish_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Finish Dept % Complete'
        DataBinding.FieldName = 'Finish_Total_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFinishingFormHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFinishingFormJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFinishingFormCabinets_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Cabinet LF Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormCabinets_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormCabinets_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Cabinet LF Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormCabinets_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormCabinets_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Cabinet LF Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormCabinets_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormCabinets_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Cabinet LF % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormCabinets_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormCabinets_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormCabinets_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Cabinets_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormGlazed_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Glazed Cabinet LF Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Glazed_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormCabinets_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormGlazed_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormGlazed_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Glazed Cabinet LF Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Glazed_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormCabinets_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormGlazed_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Glazed Cabinet LF Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Glazed_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormCabinets_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormGlazed_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Glazed Cabinet LF % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'Glazed_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormGlazed_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormGlazed_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormGlazed_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Glazed_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormDoors_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Doors Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Doors_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormDoors_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormDoors_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Doors Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Doors_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormDoors_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Doors Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Doors_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormDoors_CompletedPropertiesValidate
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormDoors_CompletedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormDoors_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Doors % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'Doors_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormDoors_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Doors_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormDrawerFaces_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Drawer Faces Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DrawerFaces_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormDrawerFaces_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormDrawerFaces_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Drawer Faces Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DrawerFaces_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormDrawerFaces_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Drawer Faces Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DrawerFaces_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormDrawerFaces_CompletedPropertiesValidate
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormDrawerFaces_CompletedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormDrawerFaces_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Drawer Faces % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'DrawerFaces_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormDrawerFaces_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'DrawerFaces_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormFinishShelves_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Shelves Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'FinishShelves_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormFinishShelves_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormFinishShelves_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Shelves Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'FinishShelves_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormFinishShelves_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Shelves Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'FinishShelves_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormFinishShelves_CompletedPropertiesValidate
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormFinishShelves_CompletedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormFinishShelves_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Shelves % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'FinishShelves_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormFinishShelves_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'FinishShelves_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsSmall_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Small Wood Tops Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'WoodTopsSmall_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormWoodTopsSmall_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsSmall_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Small Wood Tops Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'WoodTopsSmall_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsSmall_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Small Wood Tops Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'WoodTopsSmall_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormWoodTopsSmall_CompletedPropertiesValidate
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormWoodTopsSmall_CompletedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsSmall_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Small Wood Tops % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'WoodTopsSmall_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsSmall_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WoodTopsSmall_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsLarge_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Large Wood Tops Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'WoodTopsLarge_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormWoodTopsLarge_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsLarge_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Large Wood Tops Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'WoodTopsLarge_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsLarge_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Large Wood Tops Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'WoodTopsLarge_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormWoodTopsLarge_CompletedPropertiesValidate
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormWoodTopsLarge_CompletedStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsLarge_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Large Wood Tops % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'WoodTopsLarge_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormWoodTopsLarge_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WoodTopsLarge_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 7
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormMoldings_TotalQty: TcxGridDBBandedColumn
        AlternateCaption = 'Moldings Total Qty'
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormMoldings_TotalQtyStylesGetContentStyle
        Width = 60
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishingFormMoldings_Remaining: TcxGridDBBandedColumn
        AlternateCaption = 'Moldings Remaining Qty'
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishingFormMoldings_Completed: TcxGridDBBandedColumn
        AlternateCaption = 'Moldings Completed Qty'
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Moldings_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = gvFinishingFormDoors_TotalQtyGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishingFormMoldings_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Moldings % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_PercentComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvFinishingFormMoldings_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishingFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishingFormMoldings_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 60
        Position.BandIndex = 8
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishingFormMoldings_LaborRate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Moldings_LaborRate'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 8
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishingFormComments: TcxGridDBBandedColumn
        Caption = 'Finish Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvFinishingForm
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 362
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 394
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 330
    Top = 4
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 584
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 482
    Top = 4
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      BuiltInReportLink = True
    end
  end
end
