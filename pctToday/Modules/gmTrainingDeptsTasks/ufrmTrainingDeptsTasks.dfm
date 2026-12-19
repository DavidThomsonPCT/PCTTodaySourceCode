inherited frmTrainingDeptsTasks: TfrmTrainingDeptsTasks
  Left = 2104
  Top = 53
  Caption = 'Training Tasks'
  ClientHeight = 824
  ClientWidth = 705
  Position = poOwnerFormCenter
  ExplicitWidth = 719
  ExplicitHeight = 864
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 805
    Width = 705
    ExplicitTop = 804
    ExplicitWidth = 701
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 705
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 701
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmTrainingDepstTasks.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDeptsTasks
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDeptsTasks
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
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 6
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDeptsTasks
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDeptsTasks
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 1
        OnClick = btnAddNewClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnDepartments: TToolButton
        Left = 352
        Top = 0
        Hint = 'Departments'
        Caption = 'Edit Departments'
        ImageIndex = 21
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDepartmentsClick
      end
    end
  end
  object grdDeptsTasks: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 705
    Height = 764
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 701
    ExplicitHeight = 763
    object tvDeptsTasks: TcxGridDBTableView
      OnMouseMove = tvDeptsTasksMouseMove
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = tvDeptsTasksCellDblClick
      OnEditing = tvDeptsTasksEditing
      DataController.DataSource = dsDepartmentsTasks
      DataController.KeyFieldNames = 'TaskID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0.0 hrs'
          Kind = skSum
          Position = spFooter
          Column = tvDeptsTasksTotalTimeTrained
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.0 hrs'
          Kind = skSum
          Column = tvDeptsTasksTotalTimeTrained
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmTrainingDepstTasks.styOddRow
      object tvDeptsTasksDepartmentID: TcxGridDBColumn
        Caption = 'Dept. ID'
        DataBinding.FieldName = 'DepartmentID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
      end
      object tvDeptsTasksDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 250
      end
      object tvDeptsTasksTaskID: TcxGridDBColumn
        Caption = 'Task ID'
        DataBinding.FieldName = 'TaskID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
      end
      object tvDeptsTasksTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 250
      end
      object tvDeptsTasksTotalTimeTrained: TcxGridDBColumn
        Caption = 'Total Time Trained'
        DataBinding.FieldName = 'TotalTimeTrained'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0 hrs'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvDeptsTasksQualifiedTrainers: TcxGridDBColumn
        Caption = 'Qualified Trainers'
        DataBinding.FieldName = 'QualifiedTrainers'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvDeptsTasks: TcxGridLevel
      GridView = tvDeptsTasks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 198
    Top = 224
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 226
    Top = 224
  end
  inherited tmrCheckUpdate: TTimer
    Left = 222
    Top = 128
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 220
    Top = 176
  end
  object qryDepartmentsTasks: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' D.ID AS DepartmentID'#13#10#9',FORMAT(D.ID, '#39'00'#39') +'#39' - '#39'+ D.' +
      'Department AS Department'#13#10#9',T.ID AS TaskID'#13#10#9',T.Task'#13#10#9',(SELECT ' +
      'SUM(Hours) FROM Training_Time WHERE TaskID = T.ID) AS TotalTimeT' +
      'rained'#13#10#9',(SELECT COUNT(DISTINCT EmployeeID) FROM Training_Time_' +
      'Qualified WHERE TaskID = T.ID)  AS QualifiedTrainers'#13#10'FROM Train' +
      'ing_Time_Departments D'#13#10#9'LEFT OUTER JOIN Training_Time_Tasks T O' +
      'N T.DepartmentID = D.ID'#13#10'GROUP BY '#13#10#9' D.ID'#13#10#9',D.Department'#13#10#9',T.' +
      'ID'#13#10#9',T.Task'
    Parameters = <>
    Left = 72
    Top = 112
  end
  object dsDepartmentsTasks: TDataSource
    DataSet = qryDepartmentsTasks
    Left = 72
    Top = 160
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 214
    Top = 272
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdDeptsTasks
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45084.290186909720000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 352
    Top = 408
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 216
    Top = 351
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdDeptsTasks
    PopupMenus = <>
    Left = 144
    Top = 536
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -11
    HintStyle.CaptionFont.Name = 'Tahoma'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -11
    HintStyle.Font.Name = 'Tahoma'
    HintStyle.Font.Style = []
    Left = 496
    Top = 448
  end
end
