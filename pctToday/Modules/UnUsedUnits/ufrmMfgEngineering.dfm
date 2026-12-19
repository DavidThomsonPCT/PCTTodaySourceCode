inherited frmMfgEngineering: TfrmMfgEngineering
  Left = 1920
  Top = 0
  Caption = 'Manufacturing Engineering Data Entry Grid'
  ClientHeight = 1003
  ClientWidth = 1278
  WindowState = wsMaximized
  ExplicitLeft = 1920
  ExplicitTop = 0
  ExplicitWidth = 1288
  ExplicitHeight = 1032
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 1278
    Height = 945
    ExplicitTop = 39
    ExplicitWidth = 1116
    ExplicitHeight = 565
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 984
    Width = 1278
    ExplicitTop = 984
    ExplicitWidth = 1278
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1278
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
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
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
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
    object ToolButton3: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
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
    object ToolButton4: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object lblDate: TcxLabel
      Left = 305
      Top = 0
      AutoSize = False
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Height = 38
      Width = 450
      AnchorX = 530
      AnchorY = 19
    end
    object btnCloseForm: TToolButton
      Left = 755
      Top = 0
      Caption = 'btnCloseForm'
      ImageIndex = 12
      OnClick = btnCloseFormClick
    end
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 39
    Width = 1278
    Height = 945
    Align = alClient
    TabOrder = 2
    object gvMfgEngineeringForm: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = gvMfgEngineeringFormEditing
      OnEditKeyDown = gvMfgEngineeringFormEditKeyDown
      DataController.DataSource = dmMfgQuantities.dsMfgEngForm
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvMfgEngineeringFormCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Doors Ordered'
        end
        item
          Caption = 'Job Prepped'
        end
        item
          Caption = 'Job Engineered'
        end
        item
          Caption = 'Job Checked & Optimized'
        end
        item
          Caption = 'Job Reviewed'
        end
        item
        end>
      object gvMfgEngineeringFormJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormOrdersStylesGetContentStyle
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormWood_Type_Final: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormMfg_Stage: TcxGridDBBandedColumn
        Caption = 'Mfg Stage'
        DataBinding.FieldName = 'Mfg_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        OnGetDisplayText = Format2DigitYear
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormTotal_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Mfg Eng Dept % Complete'
        DataBinding.FieldName = 'Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoors_Needed: TcxGridDBBandedColumn
        Caption = 'Door Order Date'
        DataBinding.FieldName = 'Doors_Needed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoors_Due: TcxGridDBBandedColumn
        Caption = 'Door Due Date'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoor_Vendor: TcxGridDBBandedColumn
        Caption = 'Door Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoorOrder_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DoorOrder_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoorOrder_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DoorOrder_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormDoorOrder_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoorOrder_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DoorOrder_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoorOrder_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DoorOrder_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormDoorOrder_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DoorOrder_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvMfgEngineeringFormDoorOrder_PercentCompletePropertiesValidate
        OnGetDisplayText = gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormDoorOrder_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobPrep_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'JobPrep_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobPrep_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'JobPrep_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormJobPrep_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobPrep_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'JobPrep_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobPrep_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'JobPrep_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobPrep_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'JobPrep_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvMfgEngineeringFormJobPrep_PercentCompletePropertiesValidate
        OnGetDisplayText = gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormJobPrep_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobEng_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'JobEng_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobEng_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'JobEng_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormJobEng_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobEng_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'JobEng_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobEng_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'JobEng_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobEng_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'JobEng_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvMfgEngineeringFormJobEng_PercentCompletePropertiesValidate
        OnGetDisplayText = gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormJobEng_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormCheckOptimization_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'CheckOptimization_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormCheckOptimization_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'CheckOptimization_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormCheckOptimization_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormCheckOptimization_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'CheckOptimization_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormCheckOptimization_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CheckOptimization_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormCheckOptimization_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'CheckOptimization_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvMfgEngineeringFormCheckOptimization_PercentCompletePropertiesValidate
        OnGetDisplayText = gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormCheckOptimization_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobReview_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'JobReview_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobReview_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'JobReview_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormJobReview_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobReview_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'JobReview_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobReview_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'JobReview_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormJobReview_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'JobReview_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvMfgEngineeringFormJobReview_PercentCompletePropertiesValidate
        OnGetDisplayText = gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvMfgEngineeringFormJobReview_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormComments: TcxGridDBBandedColumn
        Caption = 'Mfg Engineering Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormPlanned_Shipped_Date: TcxGridDBBandedColumn
        Caption = 'Planned Ship Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvMfgEngineeringFormWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvMfgEngineeringForm
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 500
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 532
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 468
    Top = 8
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 688
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 858
    Top = 6
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 400
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 200
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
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
