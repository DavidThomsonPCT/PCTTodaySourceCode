inherited frmTrainingTransfers: TfrmTrainingTransfers
  Left = 912
  Top = 525
  Caption = 'Employee Department Transfer History'
  ClientHeight = 495
  ClientWidth = 502
  ExplicitWidth = 520
  ExplicitHeight = 535
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 476
    Width = 502
    ExplicitTop = 476
    ExplicitWidth = 502
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 502
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmTrainingMain.imgList
    TabOrder = 1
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
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlFollowup: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 502
    Height = 437
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 1
      Top = 23
      Width = 486
      Height = 399
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvEmployeeTransfers: TcxGridDBTableView
        OnKeyDown = gvEmployeeTransfersKeyDown
        Navigator.Buttons.CustomButtons = <>
        OnCanFocusRecord = gvEmployeeTransfersCanFocusRecord
        OnEditing = gvEmployeeTransfersEditing
        OnEditKeyDown = gvEmployeeTransfersEditKeyDown
        DataController.DataSource = dmTrainingMain.dsTransfers
        DataController.DetailKeyFieldNames = 'ID'
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add department transfer information'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmTrainingMain.styOddRow
        OnColumnHeaderClick = gvEmployeeTransfersColumnHeaderClick
        object gvEmployeeTransfersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeTransfersEmployeeID: TcxGridDBColumn
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeTransfersLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 70
        end
        object gvEmployeeTransfersLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvEmployeeTransfersFrom: TcxGridDBColumn
          Caption = 'Transfer From'
          DataBinding.FieldName = 'Transfer_From'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmTrainingMain.cxStyle1
          Width = 120
        end
        object gvEmployeeTransfersTo: TcxGridDBColumn
          Caption = 'Transfer To'
          DataBinding.FieldName = 'Transfer_To'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'SubDept'
          Properties.ListColumns = <
            item
              FieldName = 'SubDept'
            end>
          Properties.ListSource = dmTrainingMain.dsTransferList
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvEmployeeTransfersDate: TcxGridDBColumn
          Caption = 'Transfer Date'
          DataBinding.FieldName = 'Transfer_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvEmployeeTransfers
      end
    end
  end
end
