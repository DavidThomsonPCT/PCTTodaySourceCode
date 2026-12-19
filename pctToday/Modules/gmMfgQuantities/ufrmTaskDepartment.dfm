object frmTaskDepartment: TfrmTaskDepartment
  Left = 0
  Top = 0
  Caption = 'Department Productivity'
  ClientHeight = 392
  ClientWidth = 983
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 983
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 78
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clLime
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmPartsQtyDataEntry.imgList
      ParentColor = False
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = frmTaskDepartmentChangelog.grdCL
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = frmTaskDepartmentChangelog.grdCL
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 983
    Height = 351
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 981
      Height = 349
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsTaskDepartment
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTaskDepartment
          end
          item
            Format = 'Average: ,0.00'
            Kind = skAverage
            Column = tvProductivityPercent
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmManufQuantities.styOddRow
        Styles.Header = dmManufQuantities.styBold
        object tvTaskDepartmentID: TcxGridDBColumn
          Caption = 'Task Dept ID'
          DataBinding.FieldName = 'TaskDepartmentID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvTaskDepartment: TcxGridDBColumn
          Caption = 'Task Department'
          DataBinding.FieldName = 'TaskDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 175
        end
        object tvProductivityPercent: TcxGridDBColumn
          Caption = 'Productivity %'
          DataBinding.FieldName = 'ProductivityPercent'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0%;(,0%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvReason: TcxGridDBColumn
          Caption = 'Reason for Change'
          DataBinding.FieldName = 'Reason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 505
        end
        object tvLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object qryTaskDepartment: TADODataSet
    Connection = dmManufQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TD.TaskDepartmentID'#13#10#9',TD.TaskDepartment'#13#10#9',TD.Productivi' +
      'tyPercent * 100.00 AS ProductivityPercent'#13#10#9',TD.SortSequence'#13#10#9',' +
      'TD.SortDepartment'#13#10#9',CL.*'#13#10'FROM Manuf_Task_Department TD'#13#10#9'LEFT ' +
      'OUTER JOIN '#13#10#9#9'(SELECT ID'#13#10#9#9#9#9',TaskDepartmentID'#13#10#9#9#9#9',Reason'#13#10#9 +
      #9#9#9',ProductivityPercent'#13#10#9#9#9#9',LoggedDate'#13#10#9#9#9#9',LoggedBy'#13#10#9#9#9'FROM' +
      ' mpcs.dbo.Changelog_Manuf_Task_Department AS LF1'#13#10#9#9#9'WHERE ID = ' +
      #13#10#9#9#9'(SELECT MAX(ID) '#13#10#9#9#9'FROM mpcs.dbo.Changelog_Manuf_Task_Dep' +
      'artment '#13#10#9#9#9'WHERE TaskDepartmentID = LF1.TaskDepartmentID)) CL ' +
      'ON CL.TaskDepartmentID = TD.TaskDepartmentID'
    Parameters = <>
    Left = 184
    Top = 144
  end
  object dsTaskDepartment: TDataSource
    DataSet = qryTaskDepartment
    Left = 184
    Top = 208
  end
  object alDB: TActionList
    Images = dmManufQuantities.imgList
    Left = 64
    Top = 224
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
    end
  end
end
