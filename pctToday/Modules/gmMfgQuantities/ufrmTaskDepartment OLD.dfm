inherited frmTaskDepartment: TfrmTaskDepartment
  Caption = 'Adjusted Productivity'
  ClientHeight = 391
  ClientWidth = 503
  ExplicitWidth = 521
  ExplicitHeight = 431
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 41
    Width = 503
    Height = 331
    ExplicitTop = -6
    ExplicitWidth = 905
    ExplicitHeight = 497
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 372
    Width = 503
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 503
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitLeft = 432
    ExplicitTop = 137
    ExplicitWidth = 185
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 501
      Height = 39
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      ExplicitWidth = 903
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Hint = 'Post'
        Caption = 'btnPost'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Caption = 'btnCancel'
        ImageIndex = 12
        OnClick = btnCancelClick
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel [3]
    Left = 0
    Top = 41
    Width = 503
    Height = 331
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    ExplicitLeft = 8
    ExplicitTop = 47
    ExplicitWidth = 889
    ExplicitHeight = 444
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 501
      Height = 329
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 0
      ExplicitTop = 39
      ExplicitWidth = 881
      ExplicitHeight = 447
      object tv: TcxGridDBTableView
        OnKeyDown = tvKeyDown
        OnMouseDown = tvMouseDown
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.First.Visible = True
        NavigatorButtons.PriorPage.Visible = True
        NavigatorButtons.Prior.Visible = True
        NavigatorButtons.Next.Visible = True
        NavigatorButtons.NextPage.Visible = True
        NavigatorButtons.Last.Visible = True
        NavigatorButtons.Insert.Visible = True
        NavigatorButtons.Append.Visible = False
        NavigatorButtons.Delete.Visible = True
        NavigatorButtons.Edit.Visible = True
        NavigatorButtons.Post.Visible = True
        NavigatorButtons.Cancel.Visible = True
        NavigatorButtons.Refresh.Visible = True
        NavigatorButtons.SaveBookmark.Visible = True
        NavigatorButtons.GotoBookmark.Visible = True
        NavigatorButtons.Filter.Visible = True
        OnCanFocusRecord = tvCanFocusRecord
        OnEditKeyDown = tvEditKeyDown
        DataController.DataSource = dsTaskDepartment
        DataController.KeyFieldNames = 'Master_Schedule_ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Deleting = False
        OptionsSelection.CellSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMfgQuantities.styOdder
        Styles.Header = dmMfgQuantities.styBold
        OnColumnHeaderClick = tvColumnHeaderClick
        OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
        object tvTaskDepartmentID: TcxGridDBColumn
          Caption = 'Task Depart ID'
          DataBinding.FieldName = 'TaskDepartmentID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 88
        end
        object tvTaskDepartment: TcxGridDBColumn
          Caption = 'Task Department'
          DataBinding.FieldName = 'TaskDepartment'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 216
        end
        object tvProductivityPercent: TcxGridDBColumn
          Caption = 'Productivity Percent'
          DataBinding.FieldName = 'ProductivityPercent'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 183
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 172
    Top = 90
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 212
    Top = 90
  end
  inherited tmrCheckUpdate: TTimer
    Left = 132
    Top = 90
  end
  object qryTaskDepartment: TADOQuery
    Active = True
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Manuf_Task_Department')
    Left = 288
    Top = 216
  end
  object dsTaskDepartment: TDataSource
    DataSet = qryTaskDepartment
    Left = 288
    Top = 264
  end
end
