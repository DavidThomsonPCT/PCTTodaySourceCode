inherited frmManufMasterSchedule: TfrmManufMasterSchedule
  Left = 1925
  Top = 192
  Caption = 'Master Schedule Captions'
  ClientHeight = 506
  ClientWidth = 881
  Menu = JvMainMenu1
  ExplicitWidth = 899
  ExplicitHeight = 566
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 486
    Width = 881
    Height = 20
    ExplicitTop = 486
    ExplicitWidth = 881
    ExplicitHeight = 20
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 881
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
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Hint = 'Post'
      Caption = 'btnPost'
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object grd: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 881
    Height = 447
    Align = alClient
    TabOrder = 2
    object tv: TcxGridDBTableView
      OnDblClick = tvDblClick
      OnKeyDown = tvKeyDown
      OnMouseDown = tvMouseDown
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
      OnCanFocusRecord = tvCanFocusRecord
      OnEditKeyDown = tvEditKeyDown
      DataController.DataSource = dsManufMasterSchedule
      DataController.KeyFieldNames = 'Master_Schedule_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsData.Deleting = False
      OptionsSelection.CellSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnColumnHeaderClick = tvColumnHeaderClick
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      object tvMaster_Schedule_ID: TcxGridDBColumn
        DataBinding.FieldName = 'Master_Schedule_ID'
        Visible = False
        VisibleForCustomization = False
      end
      object tvColumn: TcxGridDBColumn
        DataBinding.FieldName = 'Column'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvCaption: TcxGridDBColumn
        DataBinding.FieldName = 'Caption'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvStartRange: TcxGridDBColumn
        Caption = 'Start Range'
        DataBinding.FieldName = 'StartRange'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvDaily_Start_Range_Adj: TcxGridDBColumn
        Caption = 'Daily Start Range Adj'
        DataBinding.FieldName = 'Daily_Start_Range_Adj'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvShop_Hours: TcxGridDBColumn
        Caption = 'Shop Hours'
        DataBinding.FieldName = 'Shop_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvRunning_Late_Adj: TcxGridDBColumn
        Caption = 'Running Late Adj'
        DataBinding.FieldName = 'Running_Late_Adj'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvAdj_Schedule_Start_Range: TcxGridDBColumn
        Caption = 'Adj Schedule Start Range'
        DataBinding.FieldName = 'Adj_Schedule_Start_Range'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdj_Schedule_End_Range: TcxGridDBColumn
        Caption = 'Adj Schedule End Range'
        DataBinding.FieldName = 'Adj_Schedule_End_Range'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvRunning_Late: TcxGridDBColumn
        Caption = 'Running Late'
        DataBinding.FieldName = 'Running_Late'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 426
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 458
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 394
    Top = 0
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 490
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grd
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
      ReportDocument.CreationDate = 43599.396457627320000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grd
    PopupMenus = <>
    Left = 356
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 524
    Top = 65535
  end
  object qryManufMasterSchedule: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Manuf_Master_Schedule_Columns_View')
    Left = 512
    Top = 240
  end
  object dsManufMasterSchedule: TDataSource
    DataSet = qryManufMasterSchedule
    Left = 544
    Top = 240
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 74
    Top = 107
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object askChangeLogReport1: TMenuItem
        Caption = 'Change Log Report'
        OnClick = askChangeLogReport1Click
      end
    end
  end
end
