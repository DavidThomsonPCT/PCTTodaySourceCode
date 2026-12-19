object frmAppAudit: TfrmAppAudit
  Left = 0
  Top = 0
  Caption = 'App Audit'
  ClientHeight = 661
  ClientWidth = 493
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object grdApps: TcxGrid
    Left = 0
    Top = 0
    Width = 493
    Height = 661
    Align = alClient
    TabOrder = 0
    object tvApps: TcxGridDBTableView
      OnEditing = tvAppsEditing
      DataController.DataSource = dsAppAudit
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'AppID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAppsAppID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAppsAppID
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAssets.styOdd
      object tvAppsAppID: TcxGridDBColumn
        Caption = 'App Name'
        DataBinding.FieldName = 'AppID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 230
      end
      object tvAppsUserID: TcxGridDBColumn
        Caption = 'User ID'
        DataBinding.FieldName = 'UserID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvAppsOpenDate: TcxGridDBColumn
        Caption = 'Opened Date'
        DataBinding.FieldName = 'OpenDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
    end
    object lvApps: TcxGridLevel
      GridView = tvApps
    end
  end
  object qryAppAudit: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM gasBinder.dbo.gasAppAudit '
      'WHERE AppID = :AppID')
    Left = 224
    Top = 144
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Value = 'gmLeads.exe'
      end>
  end
  object dsAppAudit: TDataSource
    DataSet = qryAppAudit
    Left = 224
    Top = 200
  end
end
