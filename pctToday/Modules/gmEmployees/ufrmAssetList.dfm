object frmAssetList: TfrmAssetList
  Left = 0
  Top = 0
  Caption = 'Asset List'
  ClientHeight = 527
  ClientWidth = 1151
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdAssetList: TcxGrid
    Left = 0
    Top = 41
    Width = 1151
    Height = 486
    Align = alClient
    TabOrder = 0
    object tvHardware: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FindPanel.Behavior = fcbSearch
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsHardware
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'grdKey'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvHardwareAssetType
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvHardwareAssetType
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployees.styOdd
      Styles.Header = dmEmployees.styBold
      object tvHardwaregrdKey: TcxGridDBColumn
        DataBinding.FieldName = 'grdKey'
        DataBinding.IsNullValueType = True
        Visible = False
        Width = 75
      end
      object tvHardwareID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvHardwareAssetType: TcxGridDBColumn
        Caption = 'Asset Type'
        DataBinding.FieldName = 'AssetType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvHardwareMake: TcxGridDBColumn
        DataBinding.FieldName = 'Make'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 101
      end
      object tvHardwareModel: TcxGridDBColumn
        DataBinding.FieldName = 'Model'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvHardwareServiceTag: TcxGridDBColumn
        Caption = 'ServiceTag / Serial Number'
        DataBinding.FieldName = 'ServiceTag'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 179
      end
      object tvHardwareStatusID: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'StatusID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmEmployees.dsStatus
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvHardwareAssetID: TcxGridDBColumn
        Caption = 'Asset#'
        DataBinding.FieldName = 'AssetID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHardwareFullName: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'FullName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 107
      end
      object tvHardwareUserStatus: TcxGridDBColumn
        Caption = 'User Status'
        DataBinding.FieldName = 'UserStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvHardwareAssignedDate: TcxGridDBColumn
        Caption = 'Assigned Date'
        DataBinding.FieldName = 'AssignedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvHardwareLocation: TcxGridDBColumn
        DataBinding.FieldName = 'Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 133
      end
      object tvHardwareSoftwareInstalled: TcxGridDBColumn
        Caption = 'Software'
        DataBinding.FieldName = 'InstalledSoftware'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvHardware: TcxGridLevel
      Caption = 'Hardware'
      GridView = tvHardware
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1151
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 656
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 40
      Caption = 'ToolBar1'
      Images = dmEmployees.pctImages
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAssetList
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 40
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAssetList
      end
    end
  end
  object dsHardware: TDataSource
    DataSet = qryHardware
    Left = 480
    Top = 190
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 288
    Top = 190
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 384
    Top = 190
  end
  object qryLocations: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ITAssetsV2.dbo.Location'
      'ORDER BY Description')
    Left = 288
    Top = 137
  end
  object qryStatus: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ITAssetsV2.dbo.Status'
      'ORDER BY Description')
    Left = 384
    Top = 137
  end
  object qryHardware: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ITAssetsV2.dbo.vAssetHardwareList'
      'WHERE BadgeNumber= :BadgeNumber')
    Left = 480
    Top = 137
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
