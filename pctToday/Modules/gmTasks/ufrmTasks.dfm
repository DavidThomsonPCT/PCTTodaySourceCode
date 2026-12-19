inherited frmTasks: TfrmTasks
  Left = 2104
  Top = 53
  Caption = 'Tasks'
  ClientHeight = 825
  ClientWidth = 1532
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 806
    Width = 1532
    ExplicitWidth = 1359
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 1532
    Height = 765
    Align = alClient
    Color = clBackground
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 1359
    object grdTasks: TcxGrid
      Left = 1
      Top = 1
      Width = 1530
      Height = 763
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 1357
      object tvTasks: TcxGridDBTableView
        PopupMenu = pmChangeLog
        OnKeyDown = tvTasksKeyDown
        OnCanFocusRecord = tvTasksCanFocusRecord
        OnEditKeyDown = tvTasksEditKeyDown
        DataController.DataSource = dsTask
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting, dcoInsertOnNewItemRowFocusing]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksSort_Dept
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Labor Rate'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTasks.styOddRow
        Styles.Header = dmTasks.cxBold
        OnColumnHeaderClick = tvTasksColumnHeaderClick
        object tvTasksLaborID: TcxGridDBColumn
          Caption = 'Labor ID'
          DataBinding.FieldName = 'LaborID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 60
        end
        object tvTasksSort_Task: TcxGridDBColumn
          Caption = 'Sort Task'
          DataBinding.FieldName = 'Sort_Task'
          Visible = False
          Width = 50
        end
        object tvTasksWorkGroup: TcxGridDBColumn
          Caption = 'Work Group'
          DataBinding.FieldName = 'WorkGroup'
          Visible = False
          Width = 65
        end
        object tvTasksDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          Visible = False
          Width = 100
        end
        object tvTasksSort_Dept: TcxGridDBColumn
          Caption = 'Sort Department'
          DataBinding.FieldName = 'Sort_Dept'
          Width = 135
        end
        object tvTasksWorkCell: TcxGridDBColumn
          Caption = 'Work Cell'
          DataBinding.FieldName = 'WorkCell'
          Width = 118
        end
        object tvTasksTask_Group: TcxGridDBColumn
          Caption = 'Workstation'
          DataBinding.FieldName = 'Task_Group'
          Width = 135
        end
        object tvTasksTask_Type: TcxGridDBColumn
          Caption = 'Task Type'
          DataBinding.FieldName = 'Task_Type'
          Width = 135
        end
        object tvTasksConstruction_Type: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'Construction_Type'
          Width = 84
        end
        object tvTasksCompletedType: TcxGridDBColumn
          Caption = 'Completed Type'
          DataBinding.FieldName = 'CompletedType'
          Width = 100
        end
        object tvTasksUnitType: TcxGridDBColumn
          Caption = 'Unit Type'
          DataBinding.FieldName = 'UnitType'
          Width = 50
        end
        object tvTasksCalc_Field: TcxGridDBColumn
          Caption = 'Scheduling Field'
          DataBinding.FieldName = 'Calc_Field'
          Width = 100
        end
        object tvTasksTask_Time_MinsPerUnit: TcxGridDBColumn
          Caption = 'Task Time (Mins/Unit)'
          DataBinding.FieldName = 'Task_Time_MinsPerUnit'
          Width = 83
        end
        object tvTasksTask_Time_UnitsPerHour: TcxGridDBColumn
          Caption = 'Task Time (Units/Hour)'
          DataBinding.FieldName = 'Task_Time_UnitsPerHour'
          Width = 83
        end
        object tvTasksBaseline_UnitsPerHour: TcxGridDBColumn
          Caption = 'Baseline (Units/Hour)'
          DataBinding.FieldName = 'Baseline_UnitsPerHour'
          Width = 83
        end
        object tvTasksStartRange0: TcxGridDBColumn
          Caption = 'Start Range'
          DataBinding.FieldName = 'StartRange0'
          Width = 65
        end
        object tvTasksEndRange0: TcxGridDBColumn
          Caption = 'End Range'
          DataBinding.FieldName = 'EndRange0'
          Visible = False
          Width = 65
        end
        object tvTasksLateRange0: TcxGridDBColumn
          Caption = 'Late Range'
          DataBinding.FieldName = 'LateRange0'
          Visible = False
          Width = 65
        end
        object tvTasksJob_Quantity: TcxGridDBColumn
          Caption = 'Job Quantity'
          DataBinding.FieldName = 'Job_Quantity'
          Width = 80
        end
        object tvTasksFinish_Quantity: TcxGridDBColumn
          Caption = 'Finish Quantity'
          DataBinding.FieldName = 'Finish_Quantity'
          Width = 80
        end
        object tvTasksTask_Code: TcxGridDBColumn
          Caption = 'Task Code'
          DataBinding.FieldName = 'Task_Code'
          Visible = False
          Width = 80
        end
        object tvTasksTask_Split: TcxGridDBColumn
          Caption = 'Task Split'
          DataBinding.FieldName = 'Task_Split'
          Visible = False
          Width = 80
        end
        object tvTasksQuantityID: TcxGridDBColumn
          Caption = 'Quantity ID'
          DataBinding.FieldName = 'QuantityID'
          Visible = False
          Width = 80
        end
        object tvTasksFinish_Complete: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'Finish_Complete'
          Visible = False
          Width = 80
        end
        object tvTasksCalc_Variable: TcxGridDBColumn
          Caption = 'Scheduling Variable'
          DataBinding.FieldName = 'Calc_Variable'
          Width = 70
        end
        object tvTasksMaster_Schedule_ID: TcxGridDBColumn
          Caption = 'Master Sched. Column'
          DataBinding.FieldName = 'Master_Schedule_ID'
          Width = 85
        end
        object tvTasksActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvTasksTask_Caption: TcxGridDBColumn
          DataBinding.FieldName = 'Task_Caption'
          Visible = False
        end
        object tvTasksBaseline_MinsPerUnit: TcxGridDBColumn
          DataBinding.FieldName = 'Baseline_MinsPerUnit'
          Visible = False
        end
        object tvTasksLaborRateDate: TcxGridDBColumn
          DataBinding.FieldName = 'LaborRateDate'
          Visible = False
        end
        object tvTasksQuantity_Type: TcxGridDBColumn
          DataBinding.FieldName = 'Quantity_Type'
          Visible = False
        end
        object tvTasksAdjRange: TcxGridDBColumn
          DataBinding.FieldName = 'AdjRange'
          Visible = False
        end
        object tvTasksStartRange: TcxGridDBColumn
          DataBinding.FieldName = 'StartRange'
          Visible = False
        end
        object tvTasksEndRange: TcxGridDBColumn
          DataBinding.FieldName = 'EndRange'
          Visible = False
        end
        object tvTasksLateRange: TcxGridDBColumn
          DataBinding.FieldName = 'LateRange'
          Visible = False
        end
        object tvTasksTask_Time_MinsPerUnit_NEW: TcxGridDBColumn
          DataBinding.FieldName = 'Task_Time_MinsPerUnit_NEW'
          Visible = False
        end
        object tvTaskswlWeight: TcxGridDBColumn
          DataBinding.FieldName = 'wlWeight'
          Visible = False
        end
        object tvTasksCritical: TcxGridDBColumn
          DataBinding.FieldName = 'Critical'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvTasksLabor_Ref_Comment: TcxGridDBColumn
          Caption = 'Comment'
          DataBinding.FieldName = 'Labor_Ref_Comment'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 1532
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 1359
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 480
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmTasks.ButtonImageList
      ParentColor = False
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 26
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 172
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 211
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object ToolButton3: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnAddNewLaborRate: TToolButton
        Left = 258
        Top = 0
        Action = acNew
        ParentShowHint = False
        ShowHint = True
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'btnExcel'
        ImageIndex = 27
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExcelClick
      end
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnChangeLog: TToolButton
        Left = 344
        Top = 0
        Caption = 'Change Log'
        ImageIndex = 22
        OnClick = btnChangeLogClick
      end
      object ToolButton5: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 23
        Style = tbsSeparator
      end
      object btnParts: TToolButton
        Left = 391
        Top = 0
        Caption = 'Parts'
        ImageIndex = 20
        OnClick = ToolButton12Click
      end
      object ToolButton6: TToolButton
        Left = 430
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 21
        Style = tbsSeparator
      end
      object ToolButton7: TToolButton
        Left = 438
        Top = 0
        Caption = 'Bridge'
        ImageIndex = 24
        OnClick = ToolButton7Click
      end
    end
    object GroupBox1: TGroupBox
      Left = 481
      Top = 1
      Width = 166
      Height = 39
      Align = alLeft
      Caption = 'Search'
      TabOrder = 1
      object edtSearch: TEdit
        Left = 8
        Top = 13
        Width = 149
        Height = 21
        TabOrder = 0
        OnChange = edtSearchChange
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 86
    Top = 168
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 86
    Top = 198
  end
  inherited tmrCheckUpdate: TTimer
    Left = 86
    Top = 140
  end
  object alDB: TActionList
    Images = dmTasks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
    Top = 192
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New Task'
      ImageIndex = 23
      OnExecute = acNewExecute
    end
  end
  object datTask: TADODataSet
    Connection = dmTasks.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * FROM Manuf_Reference_Labor ORDER BY LaborID DESC'
    Parameters = <>
    Left = 144
    Top = 152
  end
  object dspTask: TDataSetProvider
    DataSet = datTask
    Left = 176
    Top = 152
  end
  object cdsTask: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTask'
    BeforePost = cdsTaskBeforePost
    Left = 208
    Top = 152
  end
  object dsTask: TDataSource
    DataSet = cdsTask
    Left = 240
    Top = 152
  end
  object pmChangeLog: TPopupMenu
    Left = 184
    Top = 224
    object ShowChangeLog1: TMenuItem
      Caption = 'Show Change Log'
      OnClick = ShowChangeLog1Click
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 86
    Top = 230
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdTasks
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
        'Manufacturing Labor Rates')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Manufacturing Scheduling Total Hours'
      ReportDocument.CreationDate = 44271.361106805550000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 86
    Top = 261
  end
end
