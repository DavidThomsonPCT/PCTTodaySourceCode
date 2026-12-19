inherited frmCapacity: TfrmCapacity
  Left = 744
  Top = 129
  Caption = 'Capacity Calendar'
  ClientHeight = 839
  ClientWidth = 752
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 770
  ExplicitHeight = 880
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 820
    Width = 752
    ExplicitTop = 820
    ExplicitWidth = 752
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 39
    Width = 752
    Height = 781
    Align = alClient
    TabOrder = 1
    object gvCapacity: TcxGridDBTableView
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
      OnEditing = gvCapacityEditing
      DataController.DataSource = dmCapacity.dsGrid
      DataController.KeyFieldNames = 'CalendarDays'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCapacityMfg_Cap
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCapacityMfg_Dollar
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCapacityDifference
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvCapacityMfg_Cap
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvCapacityMfg_Dollar
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvCapacityDifference
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = gvCapacityDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmCapacity.styOddRow
      OnCustomDrawColumnHeader = gvCapacityCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvCapacityCustomDrawGroupCell
      object gvCapacityID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCapacityCalendarWeek: TcxGridDBColumn
        Caption = 'Calendar Week'
        DataBinding.FieldName = 'CalendarWeek'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCapacityWeekDays: TcxGridDBColumn
        Caption = 'Day'
        DataBinding.FieldName = 'CalendarWeek'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCapacityCalendarDays: TcxGridDBColumn
        Caption = 'Calendar Day'
        DataBinding.FieldName = 'CalendarDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 91
      end
      object gvCapacityCustom_Dollar: TcxGridDBColumn
        Caption = 'Custom Mfg'
        DataBinding.FieldName = 'Custom_Dollar'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCapacityPD_Dollar: TcxGridDBColumn
        Caption = 'Production Mfg'
        DataBinding.FieldName = 'PD_Dollar'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCapacityMfg_Dollar: TcxGridDBColumn
        Caption = 'Total Mfg'
        DataBinding.FieldName = 'Mfg_Dollar'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCapacityMfg_Cap: TcxGridDBColumn
        Caption = 'Capacity'
        DataBinding.FieldName = 'Mfg_Cap'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCapacityOfficeWorkdays: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'OfficeWorkdays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCapacityDifference: TcxGridDBColumn
        DataBinding.FieldName = 'Difference'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvCapacityCumulative: TcxGridDBColumn
        DataBinding.FieldName = 'Cumulative'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvCapacity
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 752
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmCapacity.imgList
    TabOrder = 2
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
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton2: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton3: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 229
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 9
      Style = tbsSeparator
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 666
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 704
  end
  inherited tmrCheckUpdate: TTimer
    Left = 632
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Capacity Scheduler'
    Version = 0
    Left = 682
    Top = 128
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 400
      PrinterPage.Margins.Top = 200
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45614.357305428240000000
      ReportTitle.Text = 'Install Schedule'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 467
    Top = 6
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 192
    Top = 256
  end
end
