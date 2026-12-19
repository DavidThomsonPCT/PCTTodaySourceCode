inherited frmTasksChangeLog: TfrmTasksChangeLog
  Left = 2104
  Top = 53
  Caption = 'Tasks Change Log'
  ClientHeight = 595
  ClientWidth = 1482
  ExplicitWidth = 1500
  ExplicitHeight = 635
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 576
    Width = 1482
    ExplicitTop = 576
    ExplicitWidth = 1482
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 0
    Width = 1482
    Height = 576
    Align = alClient
    TabOrder = 1
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1480
      Height = 574
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsTasksChangeLog
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmParts.styOddRow
        Styles.Header = dmParts.styBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          HeaderAlignmentHorz = taCenter
        end
        object tvLaborID: TcxGridDBColumn
          Caption = 'Labor ID'
          DataBinding.FieldName = 'LaborID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSort_Dept: TcxGridDBColumn
          Caption = 'Sort Dept'
          DataBinding.FieldName = 'Sort_Dept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSort_Task: TcxGridDBColumn
          Caption = 'Sort Task'
          DataBinding.FieldName = 'Sort_Task'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvWorkGroup: TcxGridDBColumn
          DataBinding.FieldName = 'WorkGroup'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvWorkCell: TcxGridDBColumn
          DataBinding.FieldName = 'WorkCell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTask_Caption: TcxGridDBColumn
          Caption = 'Task Caption'
          DataBinding.FieldName = 'Task_Caption'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTask_Group: TcxGridDBColumn
          Caption = 'Task Group'
          DataBinding.FieldName = 'Task_Group'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTask_Code: TcxGridDBColumn
          Caption = 'Task Code'
          DataBinding.FieldName = 'Task_Code'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTask_Type: TcxGridDBColumn
          Caption = 'Task Type'
          DataBinding.FieldName = 'Task_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTask_Split: TcxGridDBColumn
          Caption = 'Task Split'
          DataBinding.FieldName = 'Task_Split'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvTask_Time_MinsPerUnit: TcxGridDBColumn
          Caption = 'Task Time Mins/Unit'
          DataBinding.FieldName = 'Task_Time_MinsPerUnit'
          HeaderAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvTask_Time_UnitsPerHour: TcxGridDBColumn
          Caption = 'Task Time Units/Hour'
          DataBinding.FieldName = 'Task_Time_UnitsPerHour'
          HeaderAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvBaseline_MinsPerUnit: TcxGridDBColumn
          Caption = 'Baseline Mins/Unit'
          DataBinding.FieldName = 'Baseline_MinsPerUnit'
          HeaderAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvBaseline_UnitsPerHour: TcxGridDBColumn
          Caption = 'Baseline Units/Hour'
          DataBinding.FieldName = 'Baseline_UnitsPerHour'
          HeaderAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvLaborRateDate: TcxGridDBColumn
          Caption = 'Labor Rate Date'
          DataBinding.FieldName = 'LaborRateDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvConstruction_Type: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'Construction_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvQuantity_Type: TcxGridDBColumn
          Caption = 'Quantity Type'
          DataBinding.FieldName = 'Quantity_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJob_Quantity: TcxGridDBColumn
          Caption = 'Job Quantity'
          DataBinding.FieldName = 'Job_Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFinish_Quantity: TcxGridDBColumn
          Caption = 'Finish Quantity'
          DataBinding.FieldName = 'Finish_Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFinish_Complete: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'Finish_Complete'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvStartRange: TcxGridDBColumn
          Caption = 'Start Range'
          DataBinding.FieldName = 'StartRange'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEndRange: TcxGridDBColumn
          Caption = 'End Range'
          DataBinding.FieldName = 'EndRange'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLateRange: TcxGridDBColumn
          Caption = 'Late Range'
          DataBinding.FieldName = 'LateRange'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvUnitType: TcxGridDBColumn
          Caption = 'Unit Type'
          DataBinding.FieldName = 'UnitType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvCompletedType: TcxGridDBColumn
          Caption = 'Completed Type'
          DataBinding.FieldName = 'CompletedType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTask_Time_MinsPerUnit_NEW: TcxGridDBColumn
          Caption = 'Task Time Mins/Unit (NEW)'
          DataBinding.FieldName = 'Task_Time_MinsPerUnit_NEW'
          HeaderAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvLast_Changed_By: TcxGridDBColumn
          Caption = 'Last Changed By'
          DataBinding.FieldName = 'Last_Changed_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLast_Changed_Date: TcxGridDBColumn
          Caption = 'Last Changed Date'
          DataBinding.FieldName = 'Last_Changed_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 130
        end
        object tvMaster_Schedule_ID: TcxGridDBColumn
          Caption = 'Master Schedule ID'
          DataBinding.FieldName = 'Master_Schedule_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvCritical: TcxGridDBColumn
          DataBinding.FieldName = 'Critical'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 126
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object qryTasksChangeLog: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT '#13#10#9'CL.*'#13#10'FROM  tChangeLog_Manuf_Reference_Labor CL'#13#10
    Parameters = <>
    Left = 104
    Top = 120
  end
  object dsTasksChangeLog: TDataSource
    DataSet = qryTasksChangeLog
    Left = 136
    Top = 120
  end
end
