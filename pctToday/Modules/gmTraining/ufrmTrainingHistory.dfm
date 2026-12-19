inherited frmTrainingHistory: TfrmTrainingHistory
  Left = 2321
  Top = 425
  Caption = 'Employee Training History'
  ClientHeight = 481
  ClientWidth = 798
  ExplicitWidth = 816
  ExplicitHeight = 521
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 462
    Width = 798
    ExplicitTop = 462
    ExplicitWidth = 798
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 798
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
    Width = 798
    Height = 423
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
      Width = 782
      Height = 385
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvEmployeeTraining: TcxGridDBTableView
        OnKeyDown = gvEmployeeTrainingKeyDown
        Navigator.Buttons.CustomButtons = <>
        OnCanFocusRecord = gvEmployeeTrainingCanFocusRecord
        OnEditing = gvEmployeeTrainingEditing
        OnEditKeyDown = gvEmployeeTrainingEditKeyDown
        DataController.DataSource = dmTrainingMain.dsTrainingHours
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
        OnColumnHeaderClick = gvEmployeeTrainingColumnHeaderClick
        object gvEmployeeTrainingID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeTrainingEmployeeID: TcxGridDBColumn
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeTrainingLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvEmployeeTrainingLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvEmployeeTrainingTraining_Dept: TcxGridDBColumn
          Caption = 'Training for'
          DataBinding.FieldName = 'Training_Dept'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvEmployeeTrainingTraining_Task: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'Training_Task'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.DropDownListStyle = lsFixedList
          Properties.DropDownWidth = 300
          Properties.KeyFieldNames = 'TaskName'
          Properties.ListColumns = <
            item
              FieldName = 'TaskName'
            end
            item
              FieldName = 'SubDept'
            end>
          Properties.ListSource = dmTrainingMain.dsTrainingTaskSearch
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvEmployeeTrainingTraining_Start: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'Training_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvEmployeeTrainingTraining_Skill: TcxGridDBColumn
          Caption = 'Current Task Level'
          DataBinding.FieldName = 'Training_Skill'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            '1'
            '2'
            '3 '
            '4')
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvEmployeeTrainingTraining_Status: TcxGridDBColumn
          Caption = 'Training Status'
          DataBinding.FieldName = 'Training_Status'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Outstanding'
            'On Track '
            'Review')
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvEmployeeTrainingTraining_Comments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Training_Comments'
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 200
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvEmployeeTraining
      end
    end
  end
end
