inherited frmPickFromLists: TfrmPickFromLists
  Left = 2104
  Top = 53
  Caption = 'Pick From Lists'
  ClientHeight = 824
  ClientWidth = 948
  Position = poOwnerFormCenter
  ExplicitWidth = 966
  ExplicitHeight = 865
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 805
    Width = 948
    ExplicitTop = 805
    ExplicitWidth = 948
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 948
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPickFromLists.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPickFromLists
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPickFromLists
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 211
        Top = 0
        Hint = 'Create a New Permit P F L'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
    object RadioGroup1: TRadioGroup
      Left = 710
      Top = 1
      Width = 217
      Height = 36
      Columns = 2
      Items.Strings = (
        'Filter'
        'Search')
      TabOrder = 1
      OnClick = RadioGroup1Click
    end
  end
  object grdPickFromLists: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 948
    Height = 764
    Align = alClient
    TabOrder = 2
    object tvPickFromLists: TcxGridDBTableView
      PopupMenu = PopupMenu1
      OnDblClick = tvPickFromListsDblClick
      Navigator.Buttons.CustomButtons = <>
      FindPanel.Behavior = fcbSearch
      FindPanel.DisplayMode = fpdmAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPickFromListsEditing
      DataController.DataSource = dsPickFromLists
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPickFromListsDescription
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPickFromLists.styOddRow
      OnCustomDrawColumnHeader = tvPickFromListsCustomDrawColumnHeader
      object tvPickFromListsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPickFromListsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 318
      end
      object tvPickFromListsExeName: TcxGridDBColumn
        Caption = 'Exe Name'
        DataBinding.FieldName = 'ExeName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object tvPickFromListsUsedIn: TcxGridDBColumn
        Caption = 'Used In / Comments'
        DataBinding.FieldName = 'UsedIn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 207
      end
      object tvPickFromListsActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPickFromListsRunProgram: TcxGridDBColumn
        Caption = 'Run Program'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Run Program'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        Properties.OnButtonClick = tvPickFromListsRunProgramPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
    end
    object lvPickFromLists: TcxGridLevel
      GridView = tvPickFromLists
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 338
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 375
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 302
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 411
    Top = 4
  end
  object qryPickfromLists: TADODataSet
    Connection = dmPickFromLists.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',Description'#13#10#9',ExeName'#13#10#9',UsedIn'#13#10#9',CASE WHEN Ac' +
      'tive = 1 THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS Active'#13#10'FROM pctToday.dbo.P' +
      'ickFromLists'#13#10'ORDER BY Description'
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end
      item
        Name = 'Description'
        DataType = ftString
        Size = 150
      end
      item
        Name = 'ExeName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'UsedIn'
        DataType = ftString
        Size = 1000
      end
      item
        Name = 'Active'
        Attributes = [faFixed]
        DataType = ftBoolean
      end>
    Parameters = <>
    StoreDefs = True
    Left = 128
    Top = 160
  end
  object dsPickFromLists: TDataSource
    DataSet = qryPickfromLists
    Left = 128
    Top = 208
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPickFromLists
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44970.511919907410000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 304
    Top = 384
    object Launch1: TMenuItem
      Caption = 'Launch'
      OnClick = Launch1Click
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 144
    Top = 409
  end
end
