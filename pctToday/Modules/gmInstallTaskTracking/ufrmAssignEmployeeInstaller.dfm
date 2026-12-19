object frmAssignEmployeeInstaller: TfrmAssignEmployeeInstaller
  Left = 0
  Top = 0
  Caption = 'Assign Employee as Installer'
  ClientHeight = 635
  ClientWidth = 451
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 451
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmInstallTaskTracking.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object grdEmployees: TcxGrid
    Left = 0
    Top = 41
    Width = 451
    Height = 594
    Align = alClient
    TabOrder = 1
    object tvEmployees: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsInstallers
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to assign an Employee'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      object tvEmployeesBadgeNumber: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'BadgeNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'BadgeNumber'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsEmployees
        HeaderAlignmentHorz = taCenter
        Width = 430
      end
    end
    object lvEmployees: TcxGridLevel
      GridView = tvEmployees
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 120
    Top = 128
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datInstallers: TFDQuery
    BeforePost = datInstallersBeforePost
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'I.BadgeNumber'
      #9',E.FullName'
      'FROM _dmJobHoursInstallers I'
      
        #9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNum' +
        'ber')
    Left = 120
    Top = 200
  end
  object dsInstallers: TDataSource
    DataSet = datInstallers
    Left = 152
    Top = 200
  end
  object qryEmployees: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.BadgeNumber'
      #9',E.FullName'
      'FROM HR.dbo.vEmployeeList E'
      'ORDER BY '
      #9'E.FullName')
    Left = 120
    Top = 264
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 152
    Top = 264
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS EmployeeCount '
      'FROM _dmJobHoursInstallers'
      'WHERE BadgeNumber = :BadgeNumber')
    Left = 288
    Top = 352
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
