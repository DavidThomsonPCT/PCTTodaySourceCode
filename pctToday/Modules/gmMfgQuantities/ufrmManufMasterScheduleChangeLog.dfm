inherited frmManufMasterScheduleChangeLog: TfrmManufMasterScheduleChangeLog
  Left = 1925
  Top = 192
  Caption = 'Master Schedule Captions Change Log'
  ClientHeight = 526
  ClientWidth = 881
  ExplicitWidth = 899
  ExplicitHeight = 566
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 506
    Width = 881
    Height = 20
    ExplicitTop = 506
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
      Hint = 'Save all changes made'
      Caption = '&Save'
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Hint = 'Undo changes'
      Caption = '&Undo'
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
    Height = 467
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tv: TcxGridDBTableView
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
      OnEditing = tvEditing
      OnEditKeyDown = tvEditKeyDown
      DataController.DataSource = dsChangeLogManufMasterSchedule
      DataController.KeyFieldNames = 'Master_Schedule_ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnColumnHeaderClick = tvColumnHeaderClick
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      object tvID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
      object tvMaster_Schedule_ID: TcxGridDBColumn
        DataBinding.FieldName = 'Master_Schedule_ID'
        Visible = False
      end
      object tvColumn: TcxGridDBColumn
        DataBinding.FieldName = 'Column'
        Width = 113
      end
      object tvCaption: TcxGridDBColumn
        DataBinding.FieldName = 'Caption'
        Width = 192
      end
      object tvStartRange: TcxGridDBColumn
        DataBinding.FieldName = 'StartRange'
        Width = 96
      end
      object tvRunning_Late_Adj: TcxGridDBColumn
        Caption = 'Running Late Adj'
        DataBinding.FieldName = 'Running_Late_Adj'
        Width = 114
      end
      object tvComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        Width = 317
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
      ReportDocument.CreationDate = 43607.301877407410000000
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
  object qryChangeLogManufMasterSchedule: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    OnNewRecord = qryChangeLogManufMasterScheduleNewRecord
    Parameters = <
      item
        Name = 'MasterScheduleID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT * FROM ChangeLog_Manuf_Master_Schedule_Columns WHERE Mast' +
        'er_Schedule_ID = :MasterScheduleID')
    Left = 568
    Top = 248
  end
  object dsChangeLogManufMasterSchedule: TDataSource
    DataSet = qryChangeLogManufMasterSchedule
    Left = 568
    Top = 296
  end
  object qryManufMasterScheduleColumnsView: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'MasterScheduleID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM Manuf_Master_Schedule_Columns_View'
      'WHERE Master_Schedule_ID = :MasterScheduleID')
    Left = 608
    Top = 248
  end
  object qryUpdate: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'MasterScheduleID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' UPDATE Manuf_Master_Schedule_Columns'
      #9'SET [Column] = CL.[Column]'
      '        ,Caption = CL.Caption'
      '        ,StartRange = CL.StartRange'
      '        ,Running_Late_Adj = CL.Running_Late_Adj'
      'FROM Manuf_Master_Schedule_Columns MSC'
      #9'INNER JOIN ('
      #9#9'SELECT TOP 1 * '
      #9#9'FROM ChangeLog_Manuf_Master_Schedule_Columns '
      
        #9#9'ORDER BY [Last_Changed_Date] DESC) CL ON CL.Master_Schedule_ID' +
        ' = MSC.Master_Schedule_ID'
      'WHERE MSC.Master_Schedule_ID = :MasterScheduleID')
    Left = 648
    Top = 248
  end
end
