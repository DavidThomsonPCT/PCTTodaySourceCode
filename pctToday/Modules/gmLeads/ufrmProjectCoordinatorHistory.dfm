inherited frmProjectCoordHistory: TfrmProjectCoordHistory
  Left = 1920
  Top = 348
  Caption = 'Project Coordinator History'
  ClientHeight = 442
  ClientWidth = 819
  ExplicitWidth = 837
  ExplicitHeight = 483
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 423
    Width = 819
    ExplicitTop = 423
    ExplicitWidth = 819
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 819
    Height = 42
    BorderWidth = 1
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'tlbrButtons'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Hint = 'Post Data'
      Caption = 'Post'
      Enabled = False
      ImageIndex = 19
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 39
      Top = 0
      Hint = 'Cancel Changes'
      Caption = 'Cancel'
      ImageIndex = 18
      OnClick = btnCancelClick
    end
  end
  object grdStatusLog: TcxGrid [2]
    Left = 0
    Top = 42
    Width = 819
    Height = 381
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitTop = 36
    object gvProjCoordHistory: TcxGridDBTableView
      OnKeyDown = gvProjCoordHistoryKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvProjCoordHistoryCanFocusRecord
      OnEditing = gvProjCoordHistoryEditing
      OnEditKeyDown = gvProjCoordHistoryEditKeyDown
      DataController.DataModeController.SmartRefresh = True
      DataController.DataSource = dmLeads.dsProjCoordHistory
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to change assigned Project Coordinator'
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OnColumnHeaderClick = gvProjCoordHistoryColumnHeaderClick
      OnCustomDrawColumnHeader = gvProjCoordHistoryCustomDrawColumnHeader
      object gvProjCoordHistoryLast_edit_date: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'Last_edit_date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object gvProjCoordHistoryLast_edit_user: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'Last_edit_user'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProjCoordHistoryName: TcxGridDBColumn
        Caption = 'Assigned Coordinator'
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLeads.dsProjCoord
        HeaderAlignmentHorz = taCenter
        Width = 147
      end
      object gvProjCoordHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 459
      end
      object gvProjCoordHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvProjCoordHistoryExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object Level1: TcxGridLevel
      GridView = gvProjCoordHistory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 192
    Top = 65532
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 240
    Top = 65532
  end
  inherited tmrCheckUpdate: TTimer
    Left = 310
    Top = 65532
  end
end
