inherited frmReconcileTasks: TfrmReconcileTasks
  Left = 2011
  Top = 148
  Caption = 'Reconcile Tasks'
  ClientHeight = 530
  ClientWidth = 1183
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1201
  ExplicitHeight = 571
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 511
    Width = 1183
    ExplicitTop = 511
    ExplicitWidth = 1183
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1183
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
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
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 94
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 133
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
    end
    object PCTPrint1: TPCTPrint
      Left = 172
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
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
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1183
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.MultiSelect = True
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Today'
      'Yesterday')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1183
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1183
    Height = 448
    Align = alClient
    TabOrder = 3
    object gvReconcileTasks: TcxGridDBTableView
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
      OnEditing = gvReconcileTasksEditing
      DataController.DataSource = dsReconcileTasks
      DataController.KeyFieldNames = 'TimeID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvReconcileTasksJobNum
        end
        item
          Kind = skSum
          Position = spFooter
          Column = gvReconcileTasksTimeOnTask
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvReconcileTasksJobNum
        end
        item
          Kind = skSum
          Column = gvReconcileTasksTimeOnTask
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OnCustomDrawColumnHeader = gvReconcileTasksCustomDrawColumnHeader
      object gvReconcileTasksID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object gvReconcileTasksJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvReconcileTasksPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvReconcileTasksContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvReconcileTasksJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvReconcileTasksDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvReconcileTasksTaskName: TcxGridDBColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'TaskName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object gvReconcileTasksRequest_Date: TcxGridDBColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'Request_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvReconcileTasksRequest_By: TcxGridDBColumn
        Caption = 'Requested By'
        DataBinding.FieldName = 'Request_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvReconcileTasksNeeded_Date: TcxGridDBColumn
        Caption = 'Needed Date'
        DataBinding.FieldName = 'Needed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvReconcileTasksRequest_Comments: TcxGridDBColumn
        Caption = 'Request Comments'
        DataBinding.FieldName = 'Request_Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvReconcileTasksAssigned_Eng: TcxGridDBColumn
        Caption = 'Assigned Engineer'
        DataBinding.FieldName = 'Assigned_Eng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvReconcileTasksTimeID: TcxGridDBColumn
        DataBinding.FieldName = 'TimeID'
        Visible = False
        VisibleForCustomization = False
        Width = 55
      end
      object gvReconcileTasksLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object gvReconcileTasksLoggedInBy: TcxGridDBColumn
        Caption = 'Task Time Logged By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvReconcileTasksComments: TcxGridDBColumn
        Caption = 'Task Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvReconcileTasksTimeOnTask: TcxGridDBColumn
        Caption = 'Task Time'
        DataBinding.FieldName = 'TimeOnTask'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvReconcileTasks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 764
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 796
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 732
    Top = 6
  end
  object dsReconcileTasks: TDataSource
    DataSet = qryReconcileTasks
    Left = 400
    Top = 6
  end
  object qryReconcileTasks: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM Prod_Task_Time_View')
    Left = 500
    Top = 7
  end
end
