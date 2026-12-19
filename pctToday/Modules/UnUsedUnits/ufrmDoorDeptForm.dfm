inherited frmDoorDeptForm: TfrmDoorDeptForm
  Left = 1948
  Top = 109
  Caption = 'Door Department Data Entry Grid'
  ClientHeight = 812
  ClientWidth = 1061
  ExplicitLeft = 1948
  ExplicitTop = 109
  ExplicitWidth = 1071
  ExplicitHeight = 841
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 1061
    Height = 754
    ExplicitLeft = 2
    ExplicitTop = 39
    ExplicitWidth = 286
    ExplicitHeight = 578
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 793
    Width = 1061
    ExplicitTop = 793
    ExplicitWidth = 1213
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1061
    Height = 39
    ButtonHeight = 39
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
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 39
    Width = 1061
    Height = 754
    Align = alClient
    TabOrder = 2
    object gvDoorDeptForm: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = gvDoorDeptFormEditing
      OnEditKeyDown = gvDoorDeptFormEditKeyDown
      DataController.DataSource = dmMfgQuantities.dsDoorDeptForm
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OptionsView.BandHeaderHeight = 60
      Styles.Header = dmMfgQuantities.styGrayHeader
      Styles.BandHeader = dmMfgQuantities.cxStyle4
      OnCustomDrawColumnHeader = gvDoorDeptFormCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Door Receiving'
        end
        item
          Caption = 'Door Boring'
        end
        item
          Caption = 'Door Sanding'
        end>
      object gvDoorDeptFormJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvDoorDeptFormJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvDoorDeptFormPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvDoorDeptFormJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 95
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvDoorDeptFormWood: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvDoorDeptFormFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvDoorDeptFormFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoors_Needed: TcxGridDBBandedColumn
        Caption = 'Doors Ordered'
        DataBinding.FieldName = 'Doors_Needed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoors_Due: TcxGridDBBandedColumn
        Caption = 'Doors Due'
        DataBinding.FieldName = 'Doors_Due'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoor_Vendor: TcxGridDBBandedColumn
        Caption = 'Door Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        Visible = False
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvDoorDeptFormJobSchedule: TcxGridDBBandedColumn
        Caption = 'Job Schedule'
        DataBinding.FieldName = 'JobSchedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvDoorDeptFormHoursPerJob: TcxGridDBBandedColumn
        Caption = 'Hours Per Job'
        DataBinding.FieldName = 'HoursPerJob'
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
      object gvDoorDeptFormMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvDoorDeptFormOrders: TcxGridDBBandedColumn
        Caption = 'Order'
        DataBinding.FieldName = 'Orders'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.OnGetContentStyle = gvDoorDeptFormOrdersStylesGetContentStyle
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvDoorDeptFormNum_of_Cabs: TcxGridDBBandedColumn
        Caption = '# of Cabs'
        DataBinding.FieldName = 'Num_of_Cabs'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 30
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoorReceiving_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DoorReceiving_Hours_Total'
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
      object gvDoorDeptFormDoorReceiving_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DoorReceiving_TotalQty'
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvDoorDeptFormDoorReceiving_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoorReceiving_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DoorReceiving_Completed'
        PropertiesClassName = 'TcxCalcEditProperties'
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
      object gvDoorDeptFormDoorReceiving_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DoorReceiving_Remaining'
        PropertiesClassName = 'TcxCalcEditProperties'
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
      object gvDoorDeptFormDoor_Receiving_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DoorReceiving_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvDoorDeptFormDoor_Receiving_PercentCompletePropertiesValidate
        OnGetDisplayText = gvDoorDeptFormDoor_Receiving_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvDoorDeptFormDoor_Receiving_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 100
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoorBoring_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DoorBoring_Hours_Total'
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
      object gvDoorDeptFormDoorBoring_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DoorBoring_TotalQty'
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvDoorDeptFormDoorBoring_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoorBoring_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DoorBoring_Completed'
        PropertiesClassName = 'TcxCalcEditProperties'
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
      object gvDoorDeptFormDoorBoring_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DoorBoring_Remaining'
        PropertiesClassName = 'TcxCalcEditProperties'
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
      object gvDoorDeptFormDoorBoring_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DoorBoring_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvDoorDeptFormDoorBoring_PercentCompletePropertiesValidate
        OnGetDisplayText = gvDoorDeptFormDoor_Receiving_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvDoorDeptFormDoorBoring_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 100
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoorSanding_Hours_Total: TcxGridDBBandedColumn
        Caption = 'Task Hrs'
        DataBinding.FieldName = 'DoorSanding_Hours_Total'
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
      object gvDoorDeptFormDoorSanding_TotalQty: TcxGridDBBandedColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'DoorSanding_TotalQty'
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvDoorDeptFormDoorSanding_TotalQtyStylesGetContentStyle
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvDoorDeptFormDoorSanding_Completed: TcxGridDBBandedColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'DoorSanding_Completed'
        PropertiesClassName = 'TcxCalcEditProperties'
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
      object gvDoorDeptFormDoorSanding_Remaining: TcxGridDBBandedColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'DoorSanding_Remaining'
        PropertiesClassName = 'TcxCalcEditProperties'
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
      object gvDoorDeptFormDoorSanding_PercentComplete: TcxGridDBBandedColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'DoorSanding_PercentComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Properties.OnValidate = gvDoorDeptFormDoorSanding_PercentCompletePropertiesValidate
        OnGetDisplayText = gvDoorDeptFormDoor_Receiving_PercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.OnGetContentStyle = gvDoorDeptFormDoorSanding_PercentCompleteStylesGetContentStyle
        Styles.Header = dmMfgQuantities.cxStyle7
        Width = 100
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvDoorDeptFormWeekDays: TcxGridDBBandedColumn
        DataBinding.FieldName = 'WeekDays'
        Visible = False
        VisibleForCustomization = False
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvDoorDeptForm
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 860
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 892
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 828
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 984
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
      ReportDocument.CreationDate = 41102.331546851850000000
      ShrinkToPageWidth = True
      BuiltInReportLink = True
    end
  end
end
