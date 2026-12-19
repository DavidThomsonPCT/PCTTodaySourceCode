object frmCrewsDEF: TfrmCrewsDEF
  Left = 0
  Top = 0
  Caption = 'Crews'
  ClientHeight = 570
  ClientWidth = 550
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
    Width = 550
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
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
    end
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 550
    Height = 529
    Align = alClient
    Buttons = []
    Caption = 'Crews'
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
      Width = 542
      Height = 498
      Align = alClient
      TabOrder = 0
      object tvCrews: TcxGridDBTableView
        DataController.DataSource = dsCrews
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        NewItemRow.InfoText = 'Click here to add a new Type'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmInstallCrewsEmployees.styOddRow
        object tvCrewsID: TcxGridDBColumn
          Caption = 'Crew ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCrewsDescription: TcxGridDBColumn
          Caption = 'Crew Name'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvCrewsLeadBadgeNumber: TcxGridDBColumn
          Caption = 'Crew Lead'
          DataBinding.FieldName = 'LeadBadgeNumber'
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
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvCrews: TcxGridLevel
        Caption = 'Type'
        GridView = tvCrews
      end
    end
  end
  object alDB: TActionList
    Images = dmInstallCrewsEmployees.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 64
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
  object datCrews: TFDQuery
    Connection = dmInstallCrewsEmployees.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM InstallCrews'
      '')
    Left = 144
    Top = 137
  end
  object dsCrews: TDataSource
    DataSet = datCrews
    Left = 144
    Top = 193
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
    Left = 232
    Top = 177
  end
  object dsInstallers: TDataSource
    DataSet = qryInstallers
    Left = 232
    Top = 233
  end
end
