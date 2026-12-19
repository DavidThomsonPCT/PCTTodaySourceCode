inherited frmCompanyErrors: TfrmCompanyErrors
  Left = 1990
  Top = 16
  Caption = 'Manufacturing Company Errors Report'
  ClientHeight = 1003
  ClientWidth = 1278
  ExplicitLeft = -193
  ExplicitTop = -195
  ExplicitWidth = 1296
  ExplicitHeight = 1043
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 984
    Width = 1278
    ExplicitTop = 984
    ExplicitWidth = 1278
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1278
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmEmployeeTraining.imgList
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
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object ToolButton9: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
    end
    object ToolButton2: TToolButton
      Left = 499
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 3
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1278
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1274
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1278
    Height = 921
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvCompanyErrors: TcxGridDBTableView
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
      OnEditing = gvCompanyErrorsEditing
      OnEditKeyDown = gvCompanyErrorsEditKeyDown
      DataController.DataSource = dmManufQuantities.dsCompanyErrors
      DataController.KeyFieldNames = 'ErrorID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvCompanyErrorsJobnum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvCompanyErrorsErrorCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvCompanyErrorsJobnum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvCompanyErrorsErrorCost
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = gvMfgTaskHoursDataControllerCompare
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
      OptionsView.HeaderHeight = 30
      OptionsView.Indicator = True
      Styles.ContentOdd = dmEmployeeTraining.styOddRow
      OnCustomDrawColumnHeader = gvCompanyErrorsCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvCompanyErrorsCustomDrawGroupCell
      object gvCompanyErrorsErrorID: TcxGridDBColumn
        Caption = 'Error ID'
        DataBinding.FieldName = 'ErrorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvCompanyErrorspcJobDataID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'pcJobDataID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvCompanyErrorsJobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'Jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvCompanyErrorsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvCompanyErrorsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvCompanyErrorsSubDept: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCompanyErrorsMainItem: TcxGridDBColumn
        Caption = 'Main Item'
        DataBinding.FieldName = 'MainItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCompanyErrorsSpecificItem: TcxGridDBColumn
        Caption = 'Specific Item'
        DataBinding.FieldName = 'SpecificItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCompanyErrorsMainError: TcxGridDBColumn
        Caption = 'Main Error'
        DataBinding.FieldName = 'MainError'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvCompanyErrorsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = Format2DigitYear
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCompanyErrorsErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCompanyErrorsErrorComments: TcxGridDBColumn
        Caption = 'Error Comments'
        DataBinding.FieldName = 'ErrorComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object gvCompanyErrorsActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object gvCompanyErrorsLoginDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCompanyErrorsLoginBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCompanyErrorsLastChangeBy: TcxGridDBColumn
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCompanyErrorsLastChangeDate: TcxGridDBColumn
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvCompanyErrors
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1110
    Top = 14
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1142
    Top = 14
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1078
    Top = 14
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 842
    Top = 4
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 776
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 1044
    Top = 1
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    OnGetPrintTitle = dxComponentPrinter1GetPrintTitle
    Left = 896
    Top = 5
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
        'Manufacturing Process Improvement')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43599.424624814810000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
