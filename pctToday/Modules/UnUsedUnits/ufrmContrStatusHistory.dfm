inherited frmContrStatusHistory: TfrmContrStatusHistory
  Left = 591
  Top = 247
  Caption = 'Contractor Status History'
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
      DataController.DataSource = dmLeads.dsqryContrStatusHist
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to assign a new status'
      NewItemRow.Visible = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OnColumnHeaderClick = gvHistoryColumnHeaderClick
      OnCustomDrawColumnHeader = gvHistoryCustomDrawColumnHeader
      object gvHistorylast_edit_date: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'last_edit_date'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 114
      end
      object gvHistorylast_edit_user: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'last_edit_user'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 75
      end
      object gvHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
      object gvHistoryStatusID: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'StatusID'
        Properties.ListColumns = <
          item
            FieldName = 'StatusID'
          end>
        Properties.ListSource = dmLeads.dsContractorStatus
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 123
      end
      object gvHistoryExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        Visible = False
        Width = 96
      end
      object gvHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 503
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
    Left = 222
    Top = 6
  end
end
