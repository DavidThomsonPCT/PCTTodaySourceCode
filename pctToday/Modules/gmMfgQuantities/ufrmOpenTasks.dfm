inherited frmOpenTasks: TfrmOpenTasks
  Left = 2096
  Top = 242
  Caption = 'View Open Tasks'
  ClientHeight = 643
  ClientWidth = 1099
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1117
  ExplicitHeight = 684
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 624
    Width = 1099
    ExplicitTop = 624
    ExplicitWidth = 1099
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1099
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
    object ToolButton4: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 19
      OnClick = btnExportClick
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1099
    Height = 585
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvOpenTasks: TcxGridDBTableView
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
      DataController.DataSource = dsSearch
      DataController.KeyFieldNames = 'ManufID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvOpenTasksJobNum
        end
        item
          Format = ',0.00 Hrs;(,0.00 Hrs)'
          Kind = skSum
          Position = spFooter
          Column = gvOpenTasksTotalBaselineHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvOpenTasksJobNum
        end
        item
          Format = ',0.00 Hrs;(,0.00 Hrs)'
          Kind = skSum
          Column = gvOpenTasksTotalBaselineHours
        end>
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
      Styles.ContentOdd = dmManufQuantities.styOddRow
      object gvOpenTasksJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object gvOpenTasksPartID: TcxGridDBColumn
        DataBinding.FieldName = 'PartID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object gvOpenTasksLaborID: TcxGridDBColumn
        DataBinding.FieldName = 'LaborID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object gvOpenTasksManufID: TcxGridDBColumn
        DataBinding.FieldName = 'ManufID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvOpenTasksTask_ID: TcxGridDBColumn
        DataBinding.FieldName = 'Task_ID'
        DataBinding.IsNullValueType = True
        Visible = False
        Width = 34
      end
      object gvOpenTasksJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvOpenTasksPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvOpenTasksMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvOpenTasksSort_Dept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Sort_Dept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object gvOpenTasksWorkCell: TcxGridDBColumn
        DataBinding.FieldName = 'WorkCell'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object gvOpenTasksTask_Group: TcxGridDBColumn
        Caption = 'Workstation'
        DataBinding.FieldName = 'Task_Group'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 162
      end
      object gvOpenTasksTask_Type: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'Task_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 184
      end
      object gvOpenTasksTotalTaskQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvOpenTasksCompletedTaskQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object gvOpenTasksRemainingTaskQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvOpenTasksPercentComplete: TcxGridDBColumn
        Caption = '% Complete'
        DataBinding.FieldName = 'PercentComplete'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvOpenTasksPercentCompleteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvOpenTasksSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 102
      end
      object gvOpenTasksTotalBaselineHours: TcxGridDBColumn
        Caption = 'Remaining Baseline Hours'
        DataBinding.FieldName = 'Baseline_Remaining_Hours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00 Hrs;(,0.00 Hrs)'
        HeaderAlignmentHorz = taCenter
      end
      object gvOpenTasksTask_Code: TcxGridDBColumn
        DataBinding.FieldName = 'Task_Code'
        DataBinding.IsNullValueType = True
        Visible = False
        Width = 62
      end
      object gvOpenTasksTrueCumulative: TcxGridDBColumn
        Caption = 'Adjusted Cumulative Total'
        DataBinding.FieldName = 'TrueCumulative'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvOpenTasksWoodType: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'WoodType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvOpenTasksFinishType: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'FinishType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvOpenTasksFinishColor: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'FinishColor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvOpenTasksLateDays: TcxGridDBColumn
        Caption = 'Days Late'
        DataBinding.FieldName = 'LateDays'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvOpenTasks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 572
    Top = 65534
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 604
    Top = 65534
  end
  inherited tmrCheckUpdate: TTimer
    Left = 540
    Top = 65534
  end
  object dsSearch: TDataSource
    AutoEdit = False
    DataSet = qrySearch
    Left = 744
    Top = 2
  end
  object qrySearch: TADOQuery
    Connection = dmManufQuantities.dbMPCS
    CursorType = ctStatic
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
    SQL.Strings = (
      'SELECT Manuf_Task_Quantities.ManufID'
      #9',Manuf_Task_Quantities.JobID'
      #9',Manuf_Task_Quantities.Task_ID'
      #9',Manuf_Reference_Labor.Sort_Dept'
      #9',Manuf_Reference_Labor.WorkGroup'
      #9',Manuf_Reference_Labor.WorkCell'
      #9',Manuf_Reference_Labor.Task_Group'
      #9',Manuf_Reference_Labor.Task_Type'
      #9',Manuf_Reference_Labor.Task_Code'
      #9',Manuf_Task_Quantities.TotalQty'
      #9',Manuf_Task_Quantities.CompletedQty'
      #9',Manuf_Task_Quantities.RemainingQty'
      #9',Manuf_Task_Quantities.PercentComplete'
      #9',Manuf_Task_Quantities.Schedule'
      #9',Manuf_Task_Quantities.TrueCumulative'
      #9',_MfgWoodType.Description AS WoodType'
      #9',_MfgFinishType.Description AS FinishType'
      #9',_MfgFinishColor.Description AS FinishColor'
      
        #9',Manuf_Task_Quantities.RemainingQty / COALESCE(Manuf_Reference_' +
        'Labor.Baseline_UnitsPerHour, 0) AS Baseline_Remaining_Hours'
      #9',derivedtbl_1.LateDays'
      #9',PCJobData.Mfg_Start'
      #9',CASE '
      #9#9'WHEN dbo.PCJobData.JobNum = 888'
      #9#9#9'THEN '#39'WO# '#39' + CAST(ISNULL(MJI.WONumber, '#39#39') AS VARCHAR(10))'
      #9#9'ELSE CAST(dbo.PCJobData.JobNum AS VARCHAR(10))'
      #9#9'END AS JobNum'
      #9',PCJobData.Part'
      'FROM Manuf_Reference_Labor'
      
        #9'INNER JOIN Manuf_Task_Quantities ON Manuf_Reference_Labor.Labor' +
        'ID = Manuf_Task_Quantities.Task_ID'
      
        #9'INNER JOIN PCJobData ON Manuf_Task_Quantities.JobID = PCJobData' +
        '.ID'
      
        #9'LEFT OUTER JOIN dbo._MfgJobInfo AS MJI ON MJI.JobID = dbo.PCJob' +
        'Data.ID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ManufID,MAX(LateDays) AS LateDays'
      #9#9'FROM Manuf_Late_Tasks'
      #9#9'GROUP BY ManufID'
      
        #9') AS derivedtbl_1 ON Manuf_Task_Quantities.ManufID = derivedtbl' +
        '_1.ManufID'
      #9'LEFT OUTER JOIN _MfgWoodType'
      
        #9'INNER JOIN _MfgFinishes ON _MfgWoodType.WoodTypeID = _MfgFinish' +
        'es.WoodTypeID'
      
        #9'INNER JOIN _MfgFinishType ON _MfgFinishes.FinishTypeID = _MfgFi' +
        'nishType.FinishTypeID'
      
        #9'INNER JOIN _MfgFinishColor ON _MfgFinishes.FinishColorID = _Mfg' +
        'FinishColor.FinishColorID'
      
        #9'INNER JOIN _MfgPartsQty ON _MfgFinishes.FinishesID = _MfgPartsQ' +
        'ty.FinishesID ON Manuf_Task_Quantities.PartsQtyID = _MfgPartsQty' +
        '.PartsQtyID '
      'WHERE manuf_task_Quantities.JobID = :JobID')
    Left = 792
    Top = 2
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 424
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 450
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 250
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45523.634744270840000000
      OptionsSize.AutoWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 924
    Top = 3
  end
end
