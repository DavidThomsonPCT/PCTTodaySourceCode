object frmTaskDescriptions: TfrmTaskDescriptions
  Left = 0
  Top = 0
  Caption = 'Task Descriptions'
  ClientHeight = 797
  ClientWidth = 631
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdTasks: TcxGrid
    Left = 0
    Top = 0
    Width = 631
    Height = 797
    Align = alClient
    TabOrder = 0
    object tvTasks: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsTasks
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      object tvTasksID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvTasksDescription: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 167
      end
      object tvTasksUOMDescription: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'UOMDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 332
      end
      object tvTasksActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTasksUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object lvTasks: TcxGridLevel
      GridView = tvTasks
    end
  end
  object qryTasks: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT T.ID'
      #9',T.Description'
      #9',T.UOMDescription'
      #9',T.Active'
      #9',U.Description AS UOM'
      'FROM InstallTasks T'
      #9'LEFT OUTER JOIN InstallUOM U ON U.ID = T.UOMID'
      'WHERE T.Active = 1'
      'ORDER BY T.SortOrder')
    Left = 440
    Top = 128
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 440
    Top = 192
  end
end
