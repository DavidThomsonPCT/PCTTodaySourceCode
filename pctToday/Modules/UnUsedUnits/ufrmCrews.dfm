inherited frmCrews: TfrmCrews
  Left = 1372
  Top = 296
  Caption = 'Install Crew Assignment'
  ClientHeight = 613
  ClientWidth = 331
  ExplicitLeft = 1372
  ExplicitTop = 296
  ExplicitWidth = 341
  ExplicitHeight = 642
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 331
    Height = 555
    StartColor = clNone
    EndColor = clNone
    ExplicitTop = 29
    ExplicitWidth = 344
    ExplicitHeight = 510
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 594
    Width = 331
    ExplicitTop = 539
    ExplicitWidth = 344
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 331
    Height = 555
    Align = alClient
    TabOrder = 1
    object gvCrews: TcxGridDBTableView
      OnKeyDown = gvCrewsKeyDown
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
      OnCanFocusRecord = gvCrewsCanFocusRecord
      OnEditing = gvCrewsEditing
      OnEditKeyDown = gvCrewsEditKeyDown
      DataController.DataSource = frmInstallSchedule.dsCrews
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new employee'
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OnColumnHeaderClick = gvCrewsColumnHeaderClick
      OnCustomDrawColumnHeader = gvCrewsCustomDrawColumnHeader
      object gvCrewsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object gvCrewsEmployeeName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'EmployeeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object gvCrewsSubDept: TcxGridDBColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
      object gvCrewsCrew: TcxGridDBColumn
        DataBinding.FieldName = 'Crew'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object gvCrewsSort: TcxGridDBColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 50
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvCrews
    end
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 331
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clNone
    Images = frmInstallSchedule.Images
    ParentColor = False
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnGoldenKey: TToolButton
      Left = 8
      Top = 0
      Hint = 'Allows User To Edit Grid Data'
      Caption = 'Golden Key'
      Enabled = False
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnGoldenKeyClick
    end
    object ToolButton3: TToolButton
      Left = 49
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 124
    Top = 534
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 156
    Top = 534
  end
  inherited tmrCheckUpdate: TTimer
    Left = 92
    Top = 534
  end
end
