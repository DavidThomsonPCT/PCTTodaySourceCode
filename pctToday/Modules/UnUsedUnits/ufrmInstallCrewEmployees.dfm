object frmInstallCrewEmployees: TfrmInstallCrewEmployees
  Left = 0
  Top = 0
  Caption = 'Install Crew Employees'
  ClientHeight = 817
  ClientWidth = 444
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 444
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 444
    Height = 775
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Install Crew Assignment'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdCrews: TcxGrid
      Left = 1
      Top = 24
      Width = 436
      Height = 744
      Align = alClient
      TabOrder = 0
      object tvCrews: TcxGridDBTableView
        DataController.DataSource = dsCrews
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'CrewID;InstallerBadgeNumber'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvCrewsCrewID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCrewsCrewID
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add New Install Employee'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallersSchedule.styOddRow
        object tvCrewsCrewID: TcxGridDBColumn
          Caption = 'Crew Leader'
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
          Properties.ListSource = dsCrewLeads
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvCrewsInstallerBadgeNumber: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'InstallerBadgeNumber'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'InstallersBadgeNumber'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMembers
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object lvCrews: TcxGridLevel
        GridView = tvCrews
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmInstallersSchedule.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 272
    Top = 176
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datCrews: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM InstallCrewEmployees')
    Left = 320
    Top = 296
    object datCrewsCrewID: TIntegerField
      FieldName = 'CrewID'
      Origin = 'CrewID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datCrewsInstallerBadgeNumber: TIntegerField
      FieldName = 'InstallerBadgeNumber'
      Origin = 'InstallerBadgeNumber'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datCrewsEmployeeID: TIntegerField
      FieldKind = fkLookup
      FieldName = 'EmployeeID'
      LookupDataSet = qryMembers
      LookupKeyFields = 'InstallersBadgeNumber'
      LookupResultField = 'EmployeeID'
      KeyFields = 'InstallerBadgeNumber'
      Lookup = True
    end
  end
  object dsCrews: TDataSource
    DataSet = datCrews
    Left = 312
    Top = 352
  end
  object qryCrewLeads: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM InstallCrews')
    Left = 96
    Top = 296
  end
  object dsCrewLeads: TDataSource
    DataSet = qryCrewLeads
    Left = 96
    Top = 352
  end
  object qryMembers: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'C.ID AS CrewID'
      #9',C.Description'
      #9',LEFT(EL.FullName, CHARINDEX('#39' '#39',EL.FullName))+'
      
        #9#9'CASE WHEN CHARINDEX('#39' '#39', EL.FullName) > 0 THEN SUBSTRING(EL.Fu' +
        'llName, CHARINDEX('#39' '#39', EL.FullName) + 1, 1) ELSE '#39#39' END AS PCTUs' +
        'erID'
      #9',EL.BadgeNumber AS InstallersBadgeNumber'
      #9',EL.FullName'
      #9',EL.FirstName'
      #9',EL.LastName'
      #9',EL.ID AS EmployeeID'
      'FROM InstallCrews C'
      #9'INNER JOIN InstallCrewEmployees E ON E.CrewID = C.ID'
      
        #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.Instal' +
        'lerBadgeNumber'
      ' ORDER BY EL.FullName')
    Left = 176
    Top = 296
  end
  object dsMembers: TDataSource
    DataSet = qryMembers
    Left = 176
    Top = 352
  end
end
