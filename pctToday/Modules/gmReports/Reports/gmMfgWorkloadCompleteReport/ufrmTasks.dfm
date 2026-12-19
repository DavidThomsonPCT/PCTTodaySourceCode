object frmTasks: TfrmTasks
  Left = 0
  Top = 0
  Caption = 'Workload Tasks'
  ClientHeight = 831
  ClientWidth = 1123
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1123
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1119
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMfgWorkloadCompleteReport.imgList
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
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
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
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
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
      object ToolButton9: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object lblDepartment: TcxLabel
      Left = 468
      Top = 8
      Caption = '01 - Department'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -16
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfUltraFlat
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taLeftJustify
      Properties.Alignment.Vert = taVCenter
      AnchorY = 21
    end
    object cxLabel1: TcxLabel
      Left = 392
      Top = 12
      Caption = 'Department:'
    end
    object cxLabel2: TcxLabel
      Left = 736
      Top = 11
      Caption = 'Report Date:'
    end
    object lblReportDate: TcxLabel
      Left = 813
      Top = 7
      Caption = '06/14/2023'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -16
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfUltraFlat
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taLeftJustify
      Properties.Alignment.Vert = taVCenter
      AnchorY = 20
    end
  end
  object grdTasks: TcxGrid
    Left = 0
    Top = 41
    Width = 1123
    Height = 790
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1119
    ExplicitHeight = 789
    object tvTasks: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvTasksEditing
      DataController.DataSource = dsTasks
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTasksJobNum
        end
        item
          Format = ',0.00 Hrs ;(,0.00 Hrs)'
          Kind = skSum
          Position = spFooter
          Column = tvTasksProductivityBaseline
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTasksJobNum
        end
        item
          Format = ',0.00 Hrs;(,0.00 Hrs)'
          Kind = skSum
          Column = tvTasksProductivityBaseline
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgWorkloadCompleteReport.styOddRow
      OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
      object tvTasksJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvTasksJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvTasksContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTasksJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTasksWorkcell: TcxGridDBColumn
        DataBinding.FieldName = 'Workcell'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTasksWorkstation: TcxGridDBColumn
        DataBinding.FieldName = 'Workstation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTasksTaskType: TcxGridDBColumn
        Caption = 'Task Type'
        DataBinding.FieldName = 'TaskType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTasksQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTasksBaseline: TcxGridDBColumn
        Caption = 'Baseline Pcs/Hour'
        DataBinding.FieldName = 'Baseline'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTasksProductivityBaseline: TcxGridDBColumn
        Caption = 'Productivity Baseline'
        DataBinding.FieldName = 'ProductivityBaseline'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00 Hrs;(,0.00 Hrs)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvTasksSchedule: TcxGridDBColumn
        DataBinding.FieldName = 'Schedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lvTasks: TcxGridLevel
      GridView = tvTasks
    end
  end
  object qryTasks: TFDQuery
    Connection = dmMfgWorkloadCompleteReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      'DECLARE @DATE DATETIME = :Date'
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',COALESCE(MRL.Sort_Dept, CM.Department) AS Department'
      #9',CM.Workcell'
      #9',CM.Task AS WorkStation'
      #9',CM.Description AS TaskType'
      #9',CM.Difference AS Qty'
      #9',CM.ProdBaseline AS Baseline'
      #9',CM.ProdBaselineHrs AS ProductivityBaseline'
      #9',CM.Schedule'
      'FROM dbo.ChangeLog_MfgQuantities AS CM'
      
        #9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = CM' +
        '.LaborID'
      #9'LEFT OUTER JOIN dbo.PCJobData AS JD ON JD.ID = CM.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        'WHERE MRL.Sort_Dept = @DEPARTMENT AND CONVERT(VARCHAR(10),CM.Tas' +
        'kCompleteDate,120) = CONVERT(VARCHAR(10),@DATE,120)'
      'UNION ALL'
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',MRL.Sort_Dept AS Department'
      #9',MRL.Workcell'
      #9',MRL.WorkGroup'
      #9',MRL.Task_Type AS TaskType'
      #9',MLT.RemainingQty AS Qty'
      #9',MRL.Baseline_UnitsPerHour AS Baseline'
      
        #9',MLT.RemainingQty / MRL.Baseline_UnitsPerHour AS ProductivityBa' +
        'seline'
      #9',CAST(MLT.LateDays AS VARCHAR(10)) + '#39' Days Late'#39' As Schedule'
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ML' +
        'T.Task_ID'
      #9'LEFT OUTER JOIN dbo.PCJobData AS JD ON JD.ID = MLT.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        'WHERE MRL.Sort_Dept = @DEPARTMENT AND CONVERT(VARCHAR(10),MLT.To' +
        'dayWas,120) = CONVERT(VARCHAR(10),@DATE,120)')
    Left = 592
    Top = 208
    ParamData = <
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = '01 - Engineering'
      end
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45091d
      end>
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 592
    Top = 272
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 480
    Top = 5
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdTasks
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
        'Task Details')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 540
    Top = 3
  end
end
