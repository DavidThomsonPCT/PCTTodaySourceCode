inherited frmStatusInfo: TfrmStatusInfo
  Left = 2019
  Top = 263
  Caption = 'Contractor Assignment Change Log'
  ClientHeight = 638
  ClientWidth = 912
  ExplicitWidth = 930
  ExplicitHeight = 679
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 619
    Width = 912
    ExplicitTop = 619
    ExplicitWidth = 912
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 47
    Width = 912
    Height = 572
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvHistory: TcxGridDBTableView
      OnKeyDown = gvHistoryKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvHistoryCanFocusRecord
      OnEditing = gvHistoryEditing
      OnEditKeyDown = gvHistoryEditKeyDown
      DataController.DataSource = dmLeads.dsContractorStatusInfo
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = styOddRow
      OnColumnHeaderClick = gvHistoryColumnHeaderClick
      OnCustomDrawColumnHeader = gvHistoryCustomDrawColumnHeader
      object gvHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvHistoryLast_Edit_User: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Last_Edit_User'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object gvHistoryLast_Edit_Date: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Last_Edit_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 87
      end
      object gvHistoryExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvHistoryStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'StatusID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvHistoryStageID: TcxGridDBColumn
        Caption = 'StageID'
        DataBinding.FieldName = 'StatusDetailID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvHistoryOld_Status: TcxGridDBColumn
        Caption = 'Old Status'
        DataBinding.FieldName = 'Old_Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvHistoryOld_Stage: TcxGridDBColumn
        Caption = 'Old Stage'
        DataBinding.FieldName = 'Old_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvHistoryOld_Rep: TcxGridDBColumn
        Caption = 'PCT Old Sales Rep'
        DataBinding.FieldName = 'Old_Rep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object gvHistoryNew_Status: TcxGridDBColumn
        Caption = 'New Status'
        DataBinding.FieldName = 'New_Status'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'StatusID'
        Properties.ListColumns = <
          item
            FieldName = 'StatusID'
          end>
        Properties.ListSource = dmLeads.dsAcctStatus
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvHistoryNew_Stage: TcxGridDBColumn
        Caption = 'New Stage'
        DataBinding.FieldName = 'New_Stage'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Name'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLeads.dsAcctStage
        Properties.OnInitPopup = gvHistoryNew_StagePropertiesInitPopup
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvHistoryNew_Rep: TcxGridDBColumn
        Caption = 'PCT New Sales Rep'
        DataBinding.FieldName = 'New_Rep'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListSource = dmLeads.dsSalesReps
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object gvHistoryPDS_Old_Rep: TcxGridDBColumn
        Caption = 'PDS Old Sales Rep'
        DataBinding.FieldName = 'PDS_Old_Rep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object gvHistoryPDS_New_Rep: TcxGridDBColumn
        Caption = 'PDS New Sales Rep'
        DataBinding.FieldName = 'PDS_New_Rep'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListSource = dmLeads.dsSalesReps
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 80
      end
      object gvHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object Level1: TcxGridLevel
      GridView = gvHistory
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 912
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Hint = 'Post Data to the Database'
      Enabled = False
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 50
      Top = 0
      Hint = 'Cancel Changes'
      Enabled = False
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton3: TToolButton
      Left = 91
      Top = 0
      Width = 7
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 330
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 538
    Top = 38
  end
  inherited tmrCheckUpdate: TTimer
    Left = 426
    Top = 28
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 174
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end
