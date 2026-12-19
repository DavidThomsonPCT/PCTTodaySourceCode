inherited frmSuggest: TfrmSuggest
  Left = 2178
  Top = 68
  Caption = 'Employee Suggestions'
  ClientHeight = 918
  ClientWidth = 1301
  Menu = JvMainMenu1
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1319
  ExplicitHeight = 959
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 899
    Width = 1301
    ExplicitTop = 899
    ExplicitWidth = 1301
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1301
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBackground
    GradientEndColor = clBtnFace
    Images = dmSuggest.imgList
    ParentColor = False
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
      GridLink = grdSuggest
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSuggest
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
      GridLink = grdSuggest
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSuggest
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object grdSuggest: TcxGrid [2]
    Left = 0
    Top = 63
    Width = 1301
    Height = 836
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    object tvSuggest: TcxGridDBTableView
      OnDblClick = tvSuggestDblClick
      DataController.DataSource = dsSuggest
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSuggestComments
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSuggestComments
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new employee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmSuggest.styOddRow
      OnCustomDrawColumnHeader = tvSuggestCustomDrawColumnHeader
      object tvSuggestID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSuggestImage: TcxGridDBColumn
        Caption = 'Badge #'
        DataBinding.FieldName = 'EmployeeBadgeNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSuggestSubDept: TcxGridDBColumn
        Caption = 'Employee Dept'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvSuggestPosition: TcxGridDBColumn
        DataBinding.FieldName = 'Position'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSuggestMainCategory: TcxGridDBColumn
        Caption = 'Category'
        DataBinding.FieldName = 'MainCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestSubCategory: TcxGridDBColumn
        Caption = 'Sub Category'
        DataBinding.FieldName = 'SubCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSuggestComments: TcxGridDBColumn
        Caption = 'Suggestion'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvSuggestFullName: TcxGridDBColumn
        Caption = 'Suggested By'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvSuggestLoggedInDate: TcxGridDBColumn
        Caption = 'Suggested Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestAssignedDate: TcxGridDBColumn
        Caption = 'Reviewed Date'
        DataBinding.FieldName = 'AssignedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSuggestApprovedDate: TcxGridDBColumn
        Caption = 'Approved Date'
        DataBinding.FieldName = 'ImplementDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestApprovedBy: TcxGridDBColumn
        Caption = 'Approved By'
        DataBinding.FieldName = 'ImplementBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestNotes: TcxGridDBColumn
        Caption = 'Notes'
        DataBinding.FieldName = 'ImplementNotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvSuggestCompleteDate: TcxGridDBColumn
        Caption = 'Completed Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestCompleteBy: TcxGridDBColumn
        Caption = 'Completed By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestCancelDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestCancelBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSuggestStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'CalcStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
    end
    object lvSuggest: TcxGridLevel
      GridView = tvSuggest
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 1301
    Height = 24
    Align = alTop
    Color = clGradientInactiveCaption
    ParentBackground = False
    ParentColor = False
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 1
    Properties.Tabs.Strings = (
      'Quality'
      'Safety'
      'All Suggestions'
      'Performance')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1301
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 776
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 808
    Top = 10
  end
  inherited tmrCheckUpdate: TTimer
    Left = 744
    Top = 10
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = grdSuggest
    PopupMenus = <>
    Left = 941
    Top = 12
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 868
    Top = 16
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 646
    Top = 10
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSuggest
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
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44762.414957581020000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qrySuggest: TADODataSet
    Connection = dmSuggest.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM Employee_Performance_View '#13#10'WHERE (MainCategory ' +
      '= :Category) AND (LoggedInDate >=  DATEADD(yy, -2, GETDATE()))'#13#10 +
      'ORDER BY LoggedInDate '
    Parameters = <
      item
        Name = 'Category'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 300
        Value = Null
      end>
    Left = 272
    Top = 168
  end
  object dsSuggest: TDataSource
    DataSet = qrySuggest
    Left = 272
    Top = 216
  end
  object qrySuggestAll: TADODataSet
    Connection = dmSuggest.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      #13#10'SELECT * '#13#10'FROM Employee_Performance_View '#13#10'ORDER BY LoggedInD' +
      'ate '#13#10
    Parameters = <>
    Left = 344
    Top = 168
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 440
    Top = 280
  end
end
