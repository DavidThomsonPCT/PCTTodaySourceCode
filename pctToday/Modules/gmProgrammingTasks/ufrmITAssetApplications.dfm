object frmITAssetApplications: TfrmITAssetApplications
  Left = 0
  Top = 0
  Caption = 'IT Asset Applications'
  ClientHeight = 776
  ClientWidth = 931
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 931
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 927
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 917
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProgrammingTasks.cxImageList32
      TabOrder = 0
      object btnNewStatus: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnNewRelease: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 931
    Height = 735
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 927
    ExplicitHeight = 734
    object grdApps: TcxGrid
      Left = 1
      Top = 1
      Width = 929
      Height = 733
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 925
      ExplicitHeight = 732
      object tvApps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsApplications
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProgrammingTasks.styOdd
        Styles.Header = dmProgrammingTasks.styBold
        object tvAppsAppID: TcxGridDBColumn
          DataBinding.FieldName = 'AppID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvAppsApplication_Name: TcxGridDBColumn
          Caption = 'Exe Name'
          DataBinding.FieldName = 'Application_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAppsModule_Sort: TcxGridDBColumn
          Caption = 'Module Sort'
          DataBinding.FieldName = 'Module_Sort'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object tvAppsModule: TcxGridDBColumn
          DataBinding.FieldName = 'Module'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAppsApplication_Sort: TcxGridDBColumn
          Caption = 'App. Sort'
          DataBinding.FieldName = 'Application_Sort'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvAppsApplication: TcxGridDBColumn
          Caption = 'Application Name'
          DataBinding.FieldName = 'Application'
          DataBinding.IsNullValueType = True
          Width = 200
        end
        object tvAppsGrid_Sort: TcxGridDBColumn
          Caption = 'Grid Sort'
          DataBinding.FieldName = 'Grid_Sort'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvAppsGrid: TcxGridDBColumn
          DataBinding.FieldName = 'Grid'
          DataBinding.IsNullValueType = True
          Width = 150
        end
        object tvAppsForm: TcxGridDBColumn
          DataBinding.FieldName = 'Form'
          DataBinding.IsNullValueType = True
          Width = 150
        end
        object tvAppsChange_Requests_Count: TcxGridDBColumn
          Caption = 'Change Requests Count'
          DataBinding.FieldName = 'Change_Requests_Count'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAppsStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvApps: TcxGridLevel
        GridView = tvApps
      end
    end
  end
  object alDB: TActionList
    Images = dmProgrammingTasks.cxImageList16
    OnUpdate = alDBUpdate
    Left = 248
    Top = 152
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 1
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 2
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 0
      OnExecute = acNewExecute
    end
  end
  object datApplications: TFDQuery
    CachedUpdates = True
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      'SELECT * '
      'FROM Applications'
      '')
    Left = 152
    Top = 232
  end
  object dsApplications: TDataSource
    DataSet = datApplications
    Left = 248
    Top = 232
  end
end
