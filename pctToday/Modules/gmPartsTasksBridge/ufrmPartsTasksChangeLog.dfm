inherited frmPartsTasksChangeLog: TfrmPartsTasksChangeLog
  Left = 2104
  Top = 53
  Caption = 'Bridge Change Log'
  ClientHeight = 595
  ClientWidth = 1223
  ExplicitWidth = 1241
  ExplicitHeight = 635
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 576
    Width = 1223
    ExplicitTop = 576
    ExplicitWidth = 1223
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 0
    Width = 1223
    Height = 576
    Align = alClient
    TabOrder = 1
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1221
      Height = 574
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsPartsChangeLog
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPartsTasksBridge.styOddRow
        Styles.Header = dmPartsTasksBridge.cxBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPartsTasksID: TcxGridDBColumn
          Caption = 'Parts Tasks ID'
          DataBinding.FieldName = 'PartsTasksID'
          HeaderAlignmentHorz = taCenter
        end
        object tvLaborID: TcxGridDBColumn
          Caption = 'Labor ID'
          DataBinding.FieldName = 'LaborID'
          HeaderAlignmentHorz = taCenter
        end
        object tvMultiplier: TcxGridDBColumn
          DataBinding.FieldName = 'Multiplier'
          HeaderAlignmentHorz = taCenter
        end
        object tvActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvChangeType: TcxGridDBColumn
          Caption = 'Change Type'
          DataBinding.FieldName = 'ChangeType'
          HeaderAlignmentHorz = taCenter
          Width = 139
        end
        object tvChangeDate: TcxGridDBColumn
          Caption = 'Changed Date'
          DataBinding.FieldName = 'ChangeDate'
          HeaderAlignmentHorz = taCenter
        end
        object tvUserID: TcxGridDBColumn
          Caption = 'Changed By'
          DataBinding.FieldName = 'UserID'
          HeaderAlignmentHorz = taCenter
          Width = 143
        end
        object tvPartID: TcxGridDBColumn
          Caption = 'Part ID'
          DataBinding.FieldName = 'PartID'
          HeaderAlignmentHorz = taCenter
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartType: TcxGridDBColumn
          Caption = 'Part Type'
          DataBinding.FieldName = 'PartType'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvConstructionType: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'ConstructionType'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSort_Dept: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'Sort_Dept'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTask_Type: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'Task_Type'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          Width = 250
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 128
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 158
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 92
  end
  object qryPartsChangeLog: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CL.*'#13#10#9',CP.Part'#13#10#9',CP.PartType'#13#10#9',CP.ConstructionType ' +
      #13#10#9',T.Sort_Dept'#13#10#9',T.Task_Type'#13#10'FROM  tChangeLog_mfgPartsTasks C' +
      'L'#13#10#9'LEFT OUTER JOIN _vMfgConstructionParts CP ON CP.PartID = CL.' +
      'PartID'#13#10#9'LEFT OUTER JOIN _vMfgTasks T ON T.LaborID = CL.LaborID'#13 +
      #10'ORDER BY CL.ID DESC'
    Parameters = <>
    Left = 120
    Top = 128
  end
  object dsPartsChangeLog: TDataSource
    DataSet = qryPartsChangeLog
    Left = 152
    Top = 128
  end
end
