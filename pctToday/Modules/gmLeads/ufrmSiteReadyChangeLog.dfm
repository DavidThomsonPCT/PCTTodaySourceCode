inherited frmSiteReadyChangeLog: TfrmSiteReadyChangeLog
  Left = 2037
  Top = 309
  Caption = 'Site Ready Date Change Log'
  ClientHeight = 260
  ClientWidth = 810
  Color = clBtnFace
  ExplicitWidth = 828
  ExplicitHeight = 301
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 241
    Width = 810
    ExplicitTop = 241
    ExplicitWidth = 810
  end
  object GroupBox1: TGroupBox [1]
    Left = 0
    Top = 39
    Width = 810
    Height = 202
    Align = alTop
    Caption = 'Site Ready Date'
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
      Width = 806
      Height = 184
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvSiteReady: TcxGridDBTableView
        OnKeyDown = gvSiteReadyKeyDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvSiteReadyCanFocusRecord
        OnEditing = gvSiteReadyEditing
        OnEditKeyDown = gvSiteReadyEditKeyDown
        DataController.DataSource = dmLeads.dsSiteReady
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
        OnColumnHeaderClick = gvSiteReadyColumnHeaderClick
        object gvSiteReadydatelogged: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.WeekNumbers = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Sorting = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvSiteReadyuserlogged: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Sorting = False
          Width = 75
        end
        object gvSiteReadychangeto: TcxGridDBColumn
          Caption = 'Site Ready Date'
          DataBinding.FieldName = 'NewReadyDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.ShowTime = False
          Properties.WeekNumbers = True
          HeaderAlignmentHorz = taCenter
          MinWidth = 75
          Options.Sorting = False
          Width = 75
        end
        object gvSiteReadyContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ValidateOnEnter = True
          HeaderAlignmentHorz = taCenter
          Options.Sorting = False
          Width = 50
        end
        object gvSiteReadywhy: TcxGridDBColumn
          Caption = 'Site Ready Date Reason for Change'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Options.Sorting = False
          Width = 200
        end
        object gvSiteReadyStatusID: TcxGridDBColumn
          Caption = 'Job Status'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListSource = dmLeads.dsStatusList
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object Level2: TcxGridLevel
        GridView = gvSiteReady
      end
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 810
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmLeads.imgLstNavButtons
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
      ImageIndex = 19
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 18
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
  end
end
