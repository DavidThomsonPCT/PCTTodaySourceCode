inherited frmChangeLogDetails: TfrmChangeLogDetails
  Left = 1957
  Top = 150
  Caption = 'Change Log Details'
  ClientHeight = 622
  ClientWidth = 1135
  ExplicitWidth = 1153
  ExplicitHeight = 662
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 603
    Width = 1135
    ExplicitTop = 603
    ExplicitWidth = 1135
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1135
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmManufQuantities.imgList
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
      GridLink = grd
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grd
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
      GridLink = grd
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grd
    end
    object ToolButton4: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object grd: TcxGrid [2]
    Left = 0
    Top = 63
    Width = 1135
    Height = 540
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tv: TcxGridDBTableView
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
      DataController.DataSource = dsChangeLog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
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
      Styles.ContentOdd = dmManufQuantities.cxStyle4
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      object tvID: TcxGridDBColumn
        Caption = 'Change Log ID'
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taRightJustify
        Width = 90
      end
      object tvManufID: TcxGridDBColumn
        Caption = 'Manuf ID'
        DataBinding.FieldName = 'ManufID'
        Visible = False
        SortIndex = 0
        SortOrder = soAscending
        Width = 76
      end
      object tvJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        Visible = False
        Width = 50
      end
      object tvLaborID: TcxGridDBColumn
        Caption = 'Labor ID'
        DataBinding.FieldName = 'LaborID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 42
      end
      object tvDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        Width = 110
      end
      object tvWorkcell: TcxGridDBColumn
        DataBinding.FieldName = 'Workcell'
        Visible = False
        Width = 110
      end
      object tvTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        Width = 110
      end
      object tvDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        Width = 110
      end
      object tvOldValue: TcxGridDBColumn
        Caption = 'Old Value'
        DataBinding.FieldName = 'OldValue'
        HeaderAlignmentHorz = taRightJustify
      end
      object tvNewValue: TcxGridDBColumn
        Caption = 'New Value'
        DataBinding.FieldName = 'NewValue'
        HeaderAlignmentHorz = taRightJustify
      end
      object tvDifference: TcxGridDBColumn
        DataBinding.FieldName = 'Difference'
        HeaderAlignmentHorz = taRightJustify
      end
      object tvLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 134
      end
      object tvStaticLaborRate: TcxGridDBColumn
        Caption = 'Static Labor Rate'
        DataBinding.FieldName = 'StaticLaborRate'
        Visible = False
        HeaderAlignmentHorz = taRightJustify
        Width = 68
      end
      object tvTaskCompleteDate: TcxGridDBColumn
        Caption = 'Task Complete Date'
        DataBinding.FieldName = 'TaskCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvProdBaseline: TcxGridDBColumn
        Caption = 'Prod Base Line'
        DataBinding.FieldName = 'ProdBaseline'
        Visible = False
        HeaderAlignmentHorz = taRightJustify
        Width = 68
      end
      object tvProdBaselineHrs: TcxGridDBColumn
        Caption = 'Prod Base Line Hrs'
        DataBinding.FieldName = 'ProdBaselineHrs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.000;(,0.000)'
        Visible = False
        HeaderAlignmentHorz = taRightJustify
        Width = 79
      end
      object tvSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 1135
    Height = 24
    Align = alTop
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.Style = 8
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Changlog Details'
      '')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    ClientRectBottom = 24
    ClientRectRight = 1135
    ClientRectTop = 24
    object StringGrid1: TStringGrid
      Left = 1206
      Top = 20
      Width = 320
      Height = 120
      TabOrder = 0
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 692
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 724
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 660
    Top = 6
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grd
    PopupMenus = <>
    Left = 458
    Top = 2
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 358
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grd
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 400
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43599.424457569450000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object adoChangeLog: TADODataSet
    Connection = dmManufQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.JobNum, JD.Part, CM.* FROM ChangeLog_MfgQuantities CM'#13 +
      #10'INNER JOIN PCJobData JD ON JD.ID = CM.JobID'#13#10'WHERE CM.JobID = :' +
      'JobID'#13#10'ORDER BY CM.LoggedInDate'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 104
    Top = 144
  end
  object dsChangeLog: TDataSource
    DataSet = adoChangeLog
    Left = 104
    Top = 184
  end
end
