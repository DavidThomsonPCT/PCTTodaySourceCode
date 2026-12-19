inherited frmContrCreditTermsHistory: TfrmContrCreditTermsHistory
  Left = 407
  Top = 500
  Caption = 'Contractor Credit Terms History'
  ClientHeight = 475
  ClientWidth = 818
  ExplicitWidth = 836
  ExplicitHeight = 516
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 456
    Width = 818
    ExplicitTop = 456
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
    Height = 414
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvHistory: TcxGridDBTableView
      OnKeyDown = gvHistoryKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvHistoryCanFocusRecord
      OnEditing = gvHistoryEditing
      OnEditKeyDown = gvHistoryEditKeyDown
      DataController.DataSource = dmLeads.dsContrCreditTermsHist
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to assign a new credit term'
      NewItemRow.Visible = True
      OptionsData.Deleting = False
      OnColumnHeaderClick = gvHistoryColumnHeaderClick
      OnCustomDrawColumnHeader = gvHistoryCustomDrawColumnHeader
      object gvHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
      end
      object gvHistorylast_edit_date: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'last_edit_date'
        HeaderAlignmentHorz = taCenter
      end
      object gvHistorylast_edit_user: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'last_edit_user'
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object gvHistoryExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        Visible = False
      end
      object gvHistoryBillTerms: TcxGridDBColumn
        Caption = 'Billing Terms'
        DataBinding.FieldName = 'BillTerms'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Items.Strings = (
          'Credit Hold'
          'Net 30'
          'Net 45'
          'No Terms'
          'Special Terms')
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 568
      end
    end
    object Level1: TcxGridLevel
      GridView = gvHistory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 236
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 268
    Top = 8
  end
end
