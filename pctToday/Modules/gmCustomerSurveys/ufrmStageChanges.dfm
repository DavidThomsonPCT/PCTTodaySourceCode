inherited frmStageChanges: TfrmStageChanges
  Left = 1920
  Top = 166
  Caption = 'Survey Stages'
  ClientHeight = 321
  ClientWidth = 738
  ExplicitWidth = 756
  ExplicitHeight = 362
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 302
    Width = 738
    ExplicitTop = 302
    ExplicitWidth = 738
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 738
    Height = 43
    BorderWidth = 1
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'tlbrButtons'
    Color = clBtnFace
    Images = frmCustSurvey.imgLstButtonGlyphs
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 39
      Top = 0
      Action = acCancel
    end
    object Separator1: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'Separator1'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 43
    Width = 738
    Height = 259
    Align = alClient
    Caption = 'Panel1'
    TabOrder = 2
    object grdStages: TcxGrid
      Left = 1
      Top = 1
      Width = 736
      Height = 257
      Align = alClient
      TabOrder = 0
      object tvStages: TcxGridDBTableView
        OnKeyDown = tvStagesKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvStagesCanFocusRecord
        OnEditing = tvStagesEditing
        OnEditKeyDown = tvStagesEditKeyDown
        DataController.DataSource = dsSurveyStageChanges
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add current Survey Stage'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = frmCustSurvey.styOddRow
        OnColumnHeaderClick = tvStagesColumnHeaderClick
        OnCustomDrawColumnHeader = tvStagesCustomDrawColumnHeader
        object tvStagesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object tvStagesJobNumber: TcxGridDBColumn
          DataBinding.FieldName = 'JobNumber'
          Visible = False
        end
        object tvStagesUserName: TcxGridDBColumn
          Caption = 'User Name'
          DataBinding.FieldName = 'UserName'
          Options.Editing = False
          Width = 107
        end
        object tvStagesStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'Stage'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListSource = dmCustomerSurveys.dsStages
          Width = 110
        end
        object tvStagesDate: TcxGridDBColumn
          DataBinding.FieldName = 'Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 108
        end
        object tvStagesComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          Width = 403
        end
        object tvStagesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          Visible = False
        end
      end
      object lvStages: TcxGridLevel
        GridView = tvStages
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 386
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 352
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Top = 164
  end
  object datSurveyStageChanges: TADODataSet
    Connection = dmCustomerSurveys.conMPCS
    CursorType = ctStatic
    BeforePost = datSurveyStageChangesBeforePost
    AfterPost = datSurveyStageChangesAfterPost
    OnNewRecord = datSurveyStageChangesNewRecord
    CommandText = 'SELECT * '#13#10'FROM SurveyStageChanges '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 131
  end
  object dsSurveyStageChanges: TDataSource
    DataSet = datSurveyStageChanges
    Left = 296
    Top = 187
  end
  object ActionList1: TActionList
    Images = frmCustSurvey.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 440
    Top = 123
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 13
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
end
