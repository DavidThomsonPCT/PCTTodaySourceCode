inherited frmPartsEstAct: TfrmPartsEstAct
  Left = 518
  Top = 205
  Caption = 'Parts Qty - Estimate vs Actual'
  ClientHeight = 679
  ClientWidth = 951
  Position = poOwnerFormCenter
  ExplicitWidth = 969
  ExplicitHeight = 719
  PixelsPerInch = 96
  TextHeight = 13
  object PCTResetGrid2: TPCTResetGrid [0]
    Left = 192
    Top = 16
    Hint = 'Reset Grid to Default View'
    Caption = 'PCTResetGrid2'
    ParentShowHint = False
    ShowHint = True
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 660
    Width = 951
    ExplicitTop = 660
    ExplicitWidth = 951
  end
  object pnlGrid: TPanel [2]
    Left = 0
    Top = 41
    Width = 951
    Height = 619
    Align = alClient
    ParentBackground = False
    TabOrder = 1
    object grdPartsEstAct: TcxGrid
      Left = 1
      Top = 1
      Width = 949
      Height = 617
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      RootLevelOptions.DetailTabsPosition = dtpTop
      object tvPartsEstAct: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsPartsEstAct
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = 'Parts Count: ,0'
            Kind = skCount
            Position = spFooter
            Column = tvPartsEstActPart
          end
          item
            Format = ',0.0;-0.0'
            Kind = skSum
            Position = spFooter
            Column = tvPartsEstActEstimate
          end
          item
            Format = ',0.0;-0.0'
            Kind = skSum
            Position = spFooter
            Column = tvPartsEstActActual
          end
          item
            Format = ',0.0;-0.0'
            Kind = skSum
            Position = spFooter
            Column = tvPartsEstActDifference
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '0.0;-0.0'
            Kind = skSum
            Column = tvPartsEstActActual
          end
          item
            Format = '0.0;-0.0'
            Kind = skSum
            Column = tvPartsEstActDifference
          end
          item
            Format = '0.0;-0.0'
            Kind = skSum
            Column = tvPartsEstActEstimate
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPartsEstActPart
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
        Styles.Header = dmPartsQtyDataEntry.styBold
        OnCustomDrawColumnHeader = tvPartsEstActCustomDrawColumnHeader
        object tvPartsEstActJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvPartsEstActPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvPartsEstActPartType: TcxGridDBColumn
          Caption = 'Part Type/ Section'
          DataBinding.FieldName = 'PartType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 118
        end
        object tvPartsEstActPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          SortIndex = 1
          SortOrder = soAscending
          Width = 202
        end
        object tvPartsEstActDifference: TcxGridDBColumn
          DataBinding.FieldName = 'Difference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;-,0.0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvPartsEstActEstimate: TcxGridDBColumn
          DataBinding.FieldName = 'Estimate'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;-,0.0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 99
        end
        object tvPartsEstActActual: TcxGridDBColumn
          DataBinding.FieldName = 'Actual'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;-,0.0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object tvPartsEstActFinishesID: TcxGridDBColumn
          Caption = 'Finishes ID'
          DataBinding.FieldName = 'FinishesID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPartsEstActComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          Width = 116
        end
        object tvPartsEstActWoodType: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'WoodType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
        object tvPartsEstActFinishType: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'FinishType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 82
        end
        object tvPartsEstActFinishColor: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'FinishColor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
      end
      object tvTasksEstAct: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsTasksEstAct
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = 'Task Count: ,0'
            Kind = skCount
            Position = spFooter
            Column = tvTasksEstActTask_Type
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Position = spFooter
            Column = tvTasksEstActActualQty
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Position = spFooter
            Column = tvTasksEstActEstimateQty
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Position = spFooter
            Column = tvTasksEstActEstimate_Mfg_Hours_Total
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Position = spFooter
            Column = tvTasksEstActActual_Mfg_Hours_Total
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Position = spFooter
            Column = tvTasksEstActDifferenceQty
          end
          item
            Format = ',0.0;-0.0'
            Kind = skSum
            Position = spFooter
            Column = tvTasksEstActMfgHoursDifference
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksEstActTask_Type
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Column = tvTasksEstActActualQty
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Column = tvTasksEstActEstimateQty
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Column = tvTasksEstActEstimate_Mfg_Hours_Total
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Column = tvTasksEstActActual_Mfg_Hours_Total
          end
          item
            Format = ',0.0;-,0.0'
            Kind = skSum
            Column = tvTasksEstActDifferenceQty
          end
          item
            Format = ',0.0;-0.0'
            Kind = skSum
            Column = tvTasksEstActMfgHoursDifference
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
        Styles.Header = dmPartsQtyDataEntry.styBold
        OnCustomDrawColumnHeader = tvPartsEstActCustomDrawColumnHeader
        object tvTasksEstActPartsQtyID: TcxGridDBColumn
          Caption = 'Parts Qty ID'
          DataBinding.FieldName = 'PartsQtyID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksEstActJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksEstActPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksEstActPartType: TcxGridDBColumn
          Caption = 'Part Type/ Section'
          DataBinding.FieldName = 'PartType'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTasksEstActPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 146
        end
        object tvTasksEstActFinishesID: TcxGridDBColumn
          Caption = 'Finishes ID'
          DataBinding.FieldName = 'FinishesID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksEstActTask_ID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'Task_ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksEstActSort_Dept: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'Sort_Dept'
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 121
        end
        object tvTasksEstActTask_Type: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'Task_Type'
          HeaderAlignmentHorz = taCenter
          Width = 169
        end
        object tvTasksEstActEstimateQty: TcxGridDBColumn
          Caption = 'Estimate Qty'
          DataBinding.FieldName = 'EstimateQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;-,0.0'
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvTasksEstActActualQty: TcxGridDBColumn
          Caption = 'Actual Qty'
          DataBinding.FieldName = 'ActualQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;-,0.0'
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvTasksEstActDifferenceQty: TcxGridDBColumn
          Caption = 'Qty:  Act-Est'
          DataBinding.FieldName = 'DifferenceQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;-,0.0'
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvTasksEstActMfgHoursDifference: TcxGridDBColumn
          Caption = 'Hour:  Act-Est'
          DataBinding.FieldName = 'MfgHoursDifference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;-,0.0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 63
        end
        object tvTasksEstActEstimate_Mfg_Hours_Total: TcxGridDBColumn
          Caption = 'Estimate Hours'
          DataBinding.FieldName = 'EstimateHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;-,0.0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvTasksEstActActual_Mfg_Hours_Total: TcxGridDBColumn
          Caption = 'Actual Hours'
          DataBinding.FieldName = 'ActualHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvTasksEstActTotalPartQty: TcxGridDBColumn
          Caption = 'Total Part Qty'
          DataBinding.FieldName = 'TotalPartQty'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTasksEstActBaseline_UnitsPerHour: TcxGridDBColumn
          Caption = 'Baseline Units/Hour'
          DataBinding.FieldName = 'Baseline_UnitsPerHour'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvPartsEstAct: TcxGridLevel
        Caption = 'Parts'
        GridView = tvPartsEstAct
      end
      object lvTasksEstAct: TcxGridLevel
        Caption = 'Tasks'
        GridView = tvTasksEstAct
      end
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 951
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 248
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnResetGrid: TPCTResetGrid
        Left = 8
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPartsEstAct
      end
      object ToolButton1: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 55
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPartsEstAct
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 94
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPartsEstAct
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
  end
  object qryPartsEstAct: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'SELECT '#13#10#9' PQ.JobID'#13#10#9',PQ.PartID'#13 +
      #10#9',PQ.FinishesID, F.WoodType, F.FinishType, F.FinishColor'#13#10#9',PQ.' +
      'Comments'#13#10#9',CP.PartType'#13#10#9',CP.Part'#13#10#9',CMP.EstimateQty AS Estimat' +
      'e'#13#10#9',TotalPartQty AS Actual'#13#10#9',ISNULL(TotalPartQty,0) - ISNULL(C' +
      'MP.EstimateQty,0) AS [Difference]'#13#10'FROM '#13#10#9'(SELECT'#13#10#9#9' COALESCE(' +
      'ACT.PartsQtyID, EST.PartsQtyID) AS PartsQtyID'#13#10#9#9',ACT.TotalPartQ' +
      'ty AS ActualQty'#13#10#9#9',EST.TotalPartQty AS EstimateQty'#13#10#9'FROM _vMfg' +
      'PartsReportView ACT'#13#10#9#9'FULL OUTER JOIN '#13#10#9#9'(SELECT PartsQtyID, T' +
      'otalPartQty FROM _vMfgPartsReportView_Estimate WHERE JobID >= @J' +
      'OBID) EST ON EST.PartsQtyID = ACT.PartsQtyID'#13#10#9'WHERE ACT.JobID >' +
      '= @JOBID) CMP'#13#10#9'INNER JOIN _MfgPartsQty PQ ON PQ.PartsQtyID = CM' +
      'P.PartsQtyID'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = PQ.JobID'#13#10#9'INN' +
      'ER JOIN _vMfgConstructionParts CP ON CP.PartID = PQ.PartID'#13#10#9'LEF' +
      'T OUTER JOIN _vMfgFinishes F ON F.FinishesID = PQ.FinishesID'#13#10'WH' +
      'ERE JD.ID = @JOBID'#13#10'ORDER BY PQ.PartsQtyID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftString
        Size = 6
        Value = '391645'
      end>
    Left = 336
    Top = 144
  end
  object dsPartsEstAct: TDataSource
    DataSet = qryPartsEstAct
    Left = 336
    Top = 176
  end
  object qryTasksEstAct: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT '#13#10#9' PQ.*'#13#10#9',CMP.*'#13#10#9',ISNULL(' +
      'CMP.ActualQty,0) - ISNULL(CMP.EstimateQty,0) AS DifferenceQty'#13#10#9 +
      ',CP.PartType'#13#10#9',CP.Part'#13#10#9',T.Sort_Dept'#13#10#9',T.Baseline_UnitsPerHou' +
      'r'#13#10#9',T.Task_Type'#13#10#9',ROUND((CMP.EstimateQty  / NULLIF(T.Baseline_' +
      'UnitsPerHour, 0)),2) AS EstimateHours'#13#10#9',ROUND((CMP.ActualQty  /' +
      ' NULLIF(T.Baseline_UnitsPerHour, 0)),2) AS ActualHours'#13#10#9',ROUND(' +
      '(ISNULL(CMP.ActualQty,0)  / NULLIF(T.Baseline_UnitsPerHour, 0)) ' +
      #13#10#9' - (ISNULL(CMP.EstimateQty,0)  / NULLIF(T.Baseline_UnitsPerHo' +
      'ur, 0)),2) AS MfgHoursDifference'#13#10'FROM _MfgPartsQty PQ'#13#10#9'INNER J' +
      'OIN _vMfgConstructionParts CP ON CP.PartID = PQ.PartID'#13#10#9'INNER J' +
      'OIN  '#13#10#9#9'(SELECT'#13#10#9#9#9' COALESCE(ACT.PartsQtyID, EST.PartsQtyID) A' +
      'S PartsQtyID'#13#10#9#9#9',COALESCE(ACT.Task_ID, EST.Task_ID) AS Task_ID'#13 +
      #10#9#9#9',ACT.TotalQty AS ActualQty'#13#10#9#9#9',EST.TotalQty AS EstimateQty'#13 +
      #10#9#9'FROM Manuf_Task_Quantities ACT'#13#10#9#9#9'FULL OUTER JOIN '#13#10#9#9#9'(SELE' +
      'CT PartsQtyID, ManufID, Task_ID, TotalQty FROM _MfgTasksQty_Esti' +
      'mate WHERE JobID >= @JOBID) EST ON EST.ManufID = ACT.ManufID'#13#10#9#9 +
      'WHERE ACT.JobID >= @JOBID) CMP ON CMP.PartsQtyID = PQ.PartsQtyID' +
      #13#10#9'INNER JOIN _vMfgTasks T ON T.LaborID = CMP.Task_ID'#13#10'WHERE PQ.' +
      'JobID = @JOBID'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftString
        Size = 6
        Value = '390463'
      end>
    Left = 376
    Top = 144
  end
  object dsTasksEstAct: TDataSource
    DataSet = qryTasksEstAct
    Left = 376
    Top = 176
  end
end
