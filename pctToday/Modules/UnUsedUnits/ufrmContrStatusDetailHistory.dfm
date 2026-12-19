inherited frmContrStatusDetailHistory: TfrmContrStatusDetailHistory
  Left = 381
  Top = 509
  Caption = 'Contractor Status Detail History'
  ClientHeight = 474
  ClientWidth = 818
  ExplicitWidth = 836
  ExplicitHeight = 515
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 455
    Width = 818
    ExplicitTop = 455
    ExplicitWidth = 818
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 818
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
  object grdChangeLog: TcxGrid [2]
    Left = 0
    Top = 42
    Width = 818
    Height = 413
    Align = alClient
    TabOrder = 2
    object gvHistory: TcxGridDBTableView
      OnKeyDown = gvHistoryKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvHistoryCanFocusRecord
      OnEditing = gvHistoryEditing
      OnEditKeyDown = gvHistoryEditKeyDown
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to assign a new status detail'
      NewItemRow.Visible = True
      OptionsData.Deleting = False
      OptionsView.HeaderAutoHeight = True
      OnColumnHeaderClick = gvHistoryColumnHeaderClick
      OnCustomDrawColumnHeader = gvHistoryCustomDrawColumnHeader
      object gvHistorylast_edit_date: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'last_edit_date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 127
      end
      object gvHistorylast_edit_user: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'last_edit_user'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 109
      end
      object gvHistoryStatusDetailID: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetailID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLeads.dstblStatusDetail
        Properties.OnPopup = gvHistoryStatusDetailIDPropertiesPopup
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 176
      end
      object gvHistoryExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        Visible = False
      end
      object gvHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 403
      end
      object gvHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
    end
    object Level1: TcxGridLevel
      GridView = gvHistory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 170
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 202
    Top = 4
  end
end
