inherited frmContractorSalesPersonHistory: TfrmContractorSalesPersonHistory
  Left = 727
  Top = 237
  Caption = 'Contractor Assigned Sales Person History'
  ClientHeight = 442
  ClientWidth = 761
  ExplicitWidth = 779
  ExplicitHeight = 483
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 423
    Width = 761
    ExplicitTop = 423
    ExplicitWidth = 964
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 761
    Height = 42
    BorderWidth = 1
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'tlbrButtons'
    Color = clBtnFace
    DrawingStyle = dsGradient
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
  object grdStatusLog: TcxGrid [2]
    Left = 0
    Top = 42
    Width = 761
    Height = 381
    Align = alClient
    TabOrder = 2
    object gvSalesPersonHistory: TcxGridDBTableView
      OnKeyDown = gvSalesPersonHistoryKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvSalesPersonHistoryCanFocusRecord
      OnEditing = gvSalesPersonHistoryEditing
      OnEditKeyDown = gvSalesPersonHistoryEditKeyDown
      DataController.DataSource = dmLeads.dsContSPHistory
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to change assigned sales person'
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OnColumnHeaderClick = gvSalesPersonHistoryColumnHeaderClick
      OnCustomDrawColumnHeader = gvSalesPersonHistoryCustomDrawColumnHeader
      object gvSalesPersonHistorylast_edit_date: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'last_edit_date'
        HeaderAlignmentHorz = taCenter
        Width = 131
      end
      object gvSalesPersonHistorylast_edit_user: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'last_edit_user'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvSalesPersonHistorySalesRep: TcxGridDBColumn
        Caption = 'Assigned Sales Person'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLeads.dsSalesReps
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvSalesPersonHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object gvSalesPersonHistoryExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        Visible = False
      end
    end
    object Level1: TcxGridLevel
      GridView = gvSalesPersonHistory
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 192
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 220
    Top = 6
  end
end
