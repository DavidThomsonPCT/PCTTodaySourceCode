inherited frmCommittedChangeLog: TfrmCommittedChangeLog
  Left = 602
  Top = 342
  Caption = 'Committed Delivery Date Change Log'
  ClientHeight = 275
  ClientWidth = 790
  ExplicitWidth = 808
  ExplicitHeight = 316
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 256
    Width = 790
    ExplicitTop = 256
    ExplicitWidth = 790
  end
  object GroupBox2: TGroupBox [1]
    Left = 0
    Top = 39
    Width = 790
    Height = 220
    Align = alTop
    Caption = 'Committed Delivery Date'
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
    object cxGrid2: TcxGrid
      Left = 2
      Top = 15
      Width = 786
      Height = 200
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object gvCommittedDelivery: TcxGridDBTableView
        OnKeyDown = gvCommittedDeliveryKeyDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvCommittedDeliveryCanFocusRecord
        OnEditing = gvCommittedDeliveryEditing
        OnEditKeyDown = gvCommittedDeliveryEditKeyDown
        DataController.DataSource = dmJobDataEntry.dsCommittedDel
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
        OnColumnHeaderClick = gvCommittedDeliveryColumnHeaderClick
        object cxGridDBDateLogged: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object cxGridDBUser: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object cxGridDBChangeTo: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'NewCommitDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object cxGridDBWhy: TcxGridDBColumn
          Caption = 'Committed Delivery Reason for Change'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.Alignment = taLeftJustify
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 200
        end
      end
      object Level3: TcxGridLevel
        GridView = gvCommittedDelivery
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
    object btnCopyCDD: TToolButton
      Left = 94
      Top = 0
      Caption = 'btnCopyCDD'
      ImageIndex = 8
      OnClick = btnCopyCDDClick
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
end
