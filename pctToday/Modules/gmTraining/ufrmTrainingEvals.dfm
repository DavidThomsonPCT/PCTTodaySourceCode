inherited frmTrainingEvals: TfrmTrainingEvals
  Left = 1162
  Top = 429
  Caption = 'Employee Evaluation History'
  ClientHeight = 289
  ClientWidth = 557
  ExplicitWidth = 575
  ExplicitHeight = 329
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 270
    Width = 557
    ExplicitTop = 270
    ExplicitWidth = 557
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 557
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
    Width = 557
    Height = 231
    Align = alClient
    Buttons = []
    Caption = 'Evaluation History'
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
      Width = 541
      Height = 193
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvEmployeeEvals: TcxGridDBTableView
        OnKeyDown = gvEmployeeEvalsKeyDown
        Navigator.Buttons.CustomButtons = <>
        OnCanFocusRecord = gvEmployeeEvalsCanFocusRecord
        OnEditing = gvEmployeeEvalsEditing
        OnEditKeyDown = gvEmployeeEvalsEditKeyDown
        DataController.DataSource = dmTrainingMain.dsEvals
        DataController.DetailKeyFieldNames = 'ID'
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new follow up comments'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmTrainingMain.styOddRow
        OnColumnHeaderClick = gvEmployeeEvalsColumnHeaderClick
        object gvEmployeeEvalsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeEvalsEmployeeID: TcxGridDBColumn
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeEvalsLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvEmployeeEvalsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvEmployeeEvalsType: TcxGridDBColumn
          Caption = 'Evaluation Type'
          DataBinding.FieldName = 'EvalType'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            '90 Day - New'
            '90 Day - Transfer'
            'Annual')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvEmployeeEvalsComments: TcxGridDBColumn
          Caption = 'Evaluation Comments'
          DataBinding.FieldName = 'EvalComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvEmployeeEvalsFollowUpDate: TcxGridDBColumn
          Caption = 'Next Evaluation Date'
          DataBinding.FieldName = 'EvalDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvEmployeeEvals
      end
    end
  end
end
