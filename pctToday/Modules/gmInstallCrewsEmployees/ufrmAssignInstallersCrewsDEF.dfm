object frmAssignInstallersCrewsDEF: TfrmAssignInstallersCrewsDEF
  Left = 2104
  Top = 53
  Caption = 'Assign Installers to Crews'
  ClientHeight = 732
  ClientWidth = 739
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 739
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 615
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmInstallCrewsEmployees.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlInstallCrewsEmployees: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 739
    Height = 691
    Align = alClient
    Buttons = []
    Caption = 'Assign Installers to Crews'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 615
    ExplicitHeight = 336
    object grdAssign: TcxGrid
      Left = 1
      Top = 24
      Width = 731
      Height = 660
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 32
      ExplicitWidth = 625
      ExplicitHeight = 361
      object tvAssign: TcxGridDBTableView
        DataController.DataSource = dsInstallCrewEmployees
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'CrewID;InstallerBadgeNumber'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAssignInstallerBadgeNumber
          end>
        NewItemRow.InfoText = 'Click here to Assign Installer to Crew'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallCrewsEmployees.styOddRow
        object tvAssignInstallerBadgeNumber: TcxGridDBColumn
          Caption = 'Installer'
          DataBinding.FieldName = 'InstallerBadgeNumber'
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
          Properties.ListSource = dsInstallers
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvAssignCrewID: TcxGridDBColumn
          Caption = 'Crew'
          DataBinding.FieldName = 'CrewID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCrews
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
      end
      object lvAssign: TcxGridLevel
        GridView = tvAssign
      end
    end
  end
  object alDB: TActionList
    Images = dmInstallCrewsEmployees.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 88
    Top = 272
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsInstallCrewEmployees: TDataSource
    DataSet = datInstallCrewEmployees
    Left = 120
    Top = 192
  end
  object datInstallCrewEmployees: TFDQuery
    BeforePost = datInstallCrewEmployeesBeforePost
    Connection = dmInstallCrewsEmployees.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM InstallCrewEmployees'
      '')
    Left = 120
    Top = 129
  end
  object qryInstallers: TFDQuery
    Connection = dmInstallCrewsEmployees.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BadgeNumber'
      #9',FullName +'#39' ('#39'+EmployeeStatus+'#39')'#39' AS FullName'
      'FROM HR.dbo.vEmployeeList'
      'WHERE Department = '#39'Install'#39
      'ORDER BY EmployeeStatus, FullName')
    Left = 240
    Top = 129
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 240
    Top = 185
  end
  object qryCrews: TFDQuery
    Connection = dmInstallCrewsEmployees.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallCrews'
      'ORDER BY Description')
    Left = 336
    Top = 137
  end
  object dsCrews: TDataSource
    DataSet = qryCrews
    Left = 336
    Top = 193
  end
end
