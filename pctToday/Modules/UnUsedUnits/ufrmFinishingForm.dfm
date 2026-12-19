inherited frmFinishingForm: TfrmFinishingForm
  Left = 1921
  Top = 1
  Caption = 'Finishing Data Entry Grid'
  ClientHeight = 993
  ClientWidth = 1268
  WindowState = wsMaximized
  OnKeyUp = FormKeyUp
  ExplicitLeft = 1921
  ExplicitTop = 1
  ExplicitWidth = 1278
  ExplicitHeight = 1022
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 1268
    Height = 935
    ExplicitTop = 39
    ExplicitWidth = 888
    ExplicitHeight = 687
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 974
    Width = 1268
    ExplicitTop = 974
    ExplicitWidth = 1268
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1268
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
      Hint = 'Close Form...'
      Caption = 'btnCloseForm'
      ImageIndex = 12
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCloseFormClick
    end
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 39
    Width = 1268
    Height = 935
    Align = alClient
    TabOrder = 2
    object gvFinishForm: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = gvFinishFormEditing
      OnEditKeyDown = gvFinishFormEditKeyDown
      DataController.DataSource = dmMfgQuantities.dsFinishForm
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvFinishFormCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Doors, Drawers, Pull-Outs Qty'#39's'
          Visible = False
        end
        item
          Caption = 'Doors, Drawers, Pullouts (Towline)'
        end
        item
          Caption = 'Moldings (Towline)'
        end
        item
          Caption = 'Doors, Drawers, Pullouts (QA)'
        end
        item
          Caption = 'Moldings (QA)'
        end
        item
          Caption = 'Doors, Drawers, Pullouts (Glazing)'
        end
        item
          Caption = 'Molding (Glazing)'
        end
        item
          Caption = 'Cabinets (Masking)'
        end
        item
          Caption = 'Cabinets (Towline)'
        end
        item
          Caption = 'Cabinets (Glazing)'
        end
        item
          Caption = 'Cabinets (QA)'
        end
        item
          VisibleForCustomization = False
        end>
      object gvFinishFormID: TcxGridDBBandedColumn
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
      object gvFinishFormJobID: TcxGridDBBandedColumn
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
      object gvFinishFormJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormPart: TcxGridDBBandedColumn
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
      object gvFinishFormOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvFinishFormOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinishFormWood: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFinishFormFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvFinishFormFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 114
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvFinishFormJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvFinishFormHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvFinishFormDDPMCartQty: TcxGridDBBandedColumn
        Caption = 'DDPM Cart Qty'
        DataBinding.FieldName = 'DDPM_CartQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvFinishFormDDPMCartLaps: TcxGridDBBandedColumn
        Caption = 'DDPM Cart Laps'
        DataBinding.FieldName = 'DDPM_CartLaps'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_CartQty: TcxGridDBBandedColumn
        Caption = 'Cabinets Cart Qty'
        DataBinding.FieldName = 'Cabinets_CartQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_CartLaps: TcxGridDBBandedColumn
        Caption = 'Cabinets Cart Laps'
        DataBinding.FieldName = 'Cabinets_CartLaps'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DDP_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'DDP_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'DDP_Hours_Complete'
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
      object gvFinishFormDDP_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DDP_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormDDP_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DDP_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Towline % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'DDP_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormDDP_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormDDP_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_CartQty: TcxGridDBBandedColumn
        Caption = 'Cart Qty'
        DataBinding.FieldName = 'DDP_CartQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_CartLaps: TcxGridDBBandedColumn
        Caption = 'Cart Laps'
        DataBinding.FieldName = 'DDP_CartLaps'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinishFormFinish_Total_PercentComplete: TcxGridDBBandedColumn
        Caption = 'Finishing Dept % Complete'
        DataBinding.FieldName = 'Total_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvFinishFormDoors_TotalQty: TcxGridDBBandedColumn
        Caption = 'Doors'
        DataBinding.FieldName = 'Doors_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormPullOuts_TotalQty: TcxGridDBBandedColumn
        Caption = 'Pull-Outs'
        DataBinding.FieldName = 'PullOuts_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Cleaning_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DDP_Cleaning_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Cleaning_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'DDP_Cleaning_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Cleaning_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'DDP_Cleaning_Hours_Complete'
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
      object gvFinishFormDDP_Cleaning_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DDP_Cleaning_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormDDP_Cleaning_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Cleaning_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DDP_Cleaning_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Cleaning_PercentComplete: TcxGridDBBandedColumn
        AlternateCaption = 'Cleaning % Complete'
        Caption = '% Complete'
        DataBinding.FieldName = 'DDP_Cleaning_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormDDP_Cleaning_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormDDP_Cleaning_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Masking_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_Masking_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Masking_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_Masking_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Masking_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Cabinets_Masking_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Masking_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_Masking_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_Masking_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Masking_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Masking_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Masking_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_Masking_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormCabinets_Masking_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_Masking_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 8
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Glazing_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DDP_Glazing_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Glazing_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'DDP_Glazing_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Glazing_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'DDP_Glazing_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Glazing_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DDP_Glazing_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormDDP_Glazing_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Glazing_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DDP_Glazing_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormDDP_Glazing_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DDP_Glazing_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormDDP_Glazing_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormDDP_Glazing_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Glazing_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Moldings_Glazing_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Glazing_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Moldings_Glazing_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Glazing_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Moldings_Glazing_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Glazing_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_Glazing_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormMoldings_Glazing_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Glazing_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_Glazing_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Glazing_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_Glazing_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormMoldings_Glazing_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormMoldings_Glazing_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 7
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Moldings_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Moldings_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Moldings_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormMoldings_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Moldings_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormMoldings_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormMoldings_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_CartQty: TcxGridDBBandedColumn
        Caption = 'Cart Qty'
        DataBinding.FieldName = 'Moldings_CartQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_CartLaps: TcxGridDBBandedColumn
        Caption = 'Cart Laps'
        DataBinding.FieldName = 'Moldings_CartLaps'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Moldings_Cleaning_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Moldings_Cleaning_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Moldings_Cleaning_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Moldings_Cleaning_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormMoldings_Cleaning_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Moldings_Cleaning_Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Moldings_Cleaning_Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormMoldings_Cleaning_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Moldings_Cleaning_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormMoldings_Cleaning_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormMoldings_Cleaning_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_Towline_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_Towline_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Cabinets_Towline_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_Towline_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_Towline_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Towline_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_Towline_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Towline_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_Towline_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormCabinets_Towline_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_Towline_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 9
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_QA_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_QA_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Cabinets_QA_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_QA_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_QA_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_QA_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_QA_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_QA_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_QA_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormCabinets_QA_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_QA_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 11
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'Cabinets_Glazing_Hours_Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0 '#39'Hrs'#39'.;(,0.0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_Hours_Remaining: TcxGridDBBandedColumn
        Caption = 'Task Hrs Remaining'
        DataBinding.FieldName = 'Cabinets_Glazing_Hours_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_Hours_Complete: TcxGridDBBandedColumn
        Caption = 'Task Hrs Complete'
        DataBinding.FieldName = 'Cabinets_Glazing_Hours_Complete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'Cabinets_Glazing_TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_Glazing_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Cabinets_Glazing_Remaining'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Cabinets_Glazing_Completed'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormCabinets_Glazing_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'Cabinets_Glazing_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvFinishFormCabinets_Glazing_PercentCompletePropertiesValidate
        OnGetDisplayText = gvFinishFormFinish_Total_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvFinishFormCabinets_Glazing_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 50
        Position.BandIndex = 10
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinishFormTowlineSUM: TcxGridDBBandedColumn
        DataBinding.FieldName = 'TowlineSUM'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object gvFinishFormGlazingSUM: TcxGridDBBandedColumn
        DataBinding.FieldName = 'GlazingSUM'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object gvFinishFormQASUM: TcxGridDBBandedColumn
        DataBinding.FieldName = 'QASUM'
        Visible = False
        Position.BandIndex = 0
        Position.ColIndex = 20
        Position.RowIndex = 0
      end
      object gvFinishFormTowlineRemaining: TcxGridDBBandedColumn
        DataBinding.FieldName = 'TowlineRemainingSUM'
        Visible = False
        Position.BandIndex = 0
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
      object gvFinishFormGlazingRemaining: TcxGridDBBandedColumn
        DataBinding.FieldName = 'GlazingRemainingSUM'
        Visible = False
        Position.BandIndex = 0
        Position.ColIndex = 22
        Position.RowIndex = 0
      end
      object gvFinishFormQARemaining: TcxGridDBBandedColumn
        DataBinding.FieldName = 'QARemainingSUM'
        Visible = False
        Position.BandIndex = 0
        Position.ColIndex = 23
        Position.RowIndex = 0
      end
      object gvFinishFormComments_Towline: TcxGridDBBandedColumn
        Caption = 'Towline Comments'
        DataBinding.FieldName = 'Comments_Towline'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
        Position.BandIndex = 12
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinishFormComments_QA: TcxGridDBBandedColumn
        Caption = 'QA Comments'
        DataBinding.FieldName = 'Comments_QA'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
        Position.BandIndex = 12
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinishFormComments: TcxGridDBBandedColumn
        Caption = 'Finishing Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 200
        Position.BandIndex = 12
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinishFormPlanned_Shipped_Date: TcxGridDBBandedColumn
        Caption = 'Planned Ship Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 12
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinishFormWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 24
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvFinishForm
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 498
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 530
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 466
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    CustomizeDlgOptions = []
    Version = 0
    OnEndGenerateReport = dxComponentPrinter1EndGenerateReport
    OnStartGenerateReport = dxComponentPrinter1StartGenerateReport
    Left = 630
    Top = 6
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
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
      ReportDocument.CreationDate = 41141.320059953700000000
      ShrinkToPageWidth = True
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 692
    Top = 4
  end
end
