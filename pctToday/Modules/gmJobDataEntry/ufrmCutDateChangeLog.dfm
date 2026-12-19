inherited frmCutDateChangeLog: TfrmCutDateChangeLog
  Left = 536
  Top = 297
  Caption = 'Cut Date Change Log'
  ClientHeight = 244
  ClientWidth = 790
  ExplicitWidth = 808
  ExplicitHeight = 285
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 225
    Width = 790
    ExplicitTop = 227
    ExplicitWidth = 790
  end
  object GroupBox1: TGroupBox [1]
    Left = 0
    Top = 39
    Width = 790
    Height = 191
    Align = alTop
    Caption = 'Cut Date'
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentColor = False
    ParentFont = False
    TabOrder = 1
    object cxGrid1: TcxGrid
      Left = 2
      Top = 15
      Width = 786
      Height = 170
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object gvCutDate: TcxGridDBTableView
        OnKeyDown = gvCutDateKeyDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvCutDateCanFocusRecord
        OnEditing = gvCutDateEditing
        OnEditKeyDown = gvCutDateEditKeyDown
        DataController.DataSource = dmJobDataEntry.dsCutDate
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting, dcoInsertOnNewItemRowFocusing]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OnColumnHeaderClick = gvCutDateColumnHeaderClick
        object gvCutDatedatelogged: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.WeekNumbers = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Sorting = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvCutDateuserlogged: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Sorting = False
          Width = 75
        end
        object gvCutDatechangeto: TcxGridDBColumn
          Caption = 'Cut Date'
          DataBinding.FieldName = 'NewCutDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Properties.WeekNumbers = True
          HeaderAlignmentHorz = taCenter
          MinWidth = 75
          Options.Sorting = False
          Width = 75
        end
        object gvCutDateContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ValidateOnEnter = True
          HeaderAlignmentHorz = taCenter
          Options.Sorting = False
          Width = 50
        end
        object gvCutDatewhy: TcxGridDBColumn
          Caption = 'Cut Date Reason for Change'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Options.Sorting = False
          Width = 200
        end
      end
      object Level2: TcxGridLevel
        GridView = gvCutDate
      end
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 790
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmJobDataEntry.ButtonImageList
    TabOrder = 2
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
      Caption = 'btnPost'
      ImageIndex = 0
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 1
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnCopyCD: TToolButton
      Left = 94
      Top = 0
      Caption = 'btnCopyCD'
      ImageIndex = 8
    end
    object ToolButton3: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 388
  end
end
