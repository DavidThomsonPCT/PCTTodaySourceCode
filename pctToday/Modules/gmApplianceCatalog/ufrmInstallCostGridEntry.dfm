object frmInstallCostGridEntry: TfrmInstallCostGridEntry
  Left = 0
  Top = 0
  Caption = 'Install Cost Grid Entry'
  ClientHeight = 442
  ClientWidth = 628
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
    Width = 628
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 370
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
      Images = dmApplianceCatalog.ButtonImageList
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
        OnClick = btnCancelClick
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
  object grdInstallCost: TcxGrid
    Left = 0
    Top = 41
    Width = 628
    Height = 401
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 56
    ExplicitWidth = 601
    ExplicitHeight = 369
    object tvInstallCost: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsInstallCost
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object tvInstallCostVendorID: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'CompanyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsVendors
        HeaderAlignmentHorz = taCenter
        Width = 195
      end
      object tvInstallCostBrandID: TcxGridDBColumn
        Caption = 'Brand'
        DataBinding.FieldName = 'BrandID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Brand'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBrands
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvInstallCostTypeID: TcxGridDBColumn
        Caption = 'Appliance Type'
        DataBinding.FieldName = 'TypeID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ApplianceType'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsTypes
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvInstallCostSize: TcxGridDBColumn
        DataBinding.FieldName = 'Size'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.ListColumns = <>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSizes
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallCostCost: TcxGridDBColumn
        DataBinding.FieldName = 'Cost'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
    end
    object lvInstallCost: TcxGridLevel
      GridView = tvInstallCost
    end
  end
  object alDB: TActionList
    Images = dmApplianceCatalog.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
    Top = 56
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
    end
  end
  object datInstallCost: TFDQuery
    CachedUpdates = True
    Connection = dmApplianceCatalog.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'VendorID'
      #9',BrandID'
      #9',TypeID'
      #9',Size'
      #9',Cost'
      'FROM ApplianceVendorInstallCost')
    Left = 56
    Top = 128
  end
  object dsInstallCost: TDataSource
    DataSet = datInstallCost
    Left = 56
    Top = 184
  end
  object qryVendors: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'V.VendorID'
      #9',V.CompanyName'
      'FROM Vendor V'
      #9'INNER JOIN VendorProductLines VPL ON VPL.VendorID = V.VendorID '
      #9#9'AND VPL.ProductLineID = 2 '
      #9#9'AND ISNULL(VPL.Labor,0) = 1')
    Left = 136
    Top = 128
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 136
    Top = 184
  end
  object qryBrands: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',Brand'
      'FROM ApplianceCatalogBrand')
    Left = 192
    Top = 128
  end
  object dsBrands: TDataSource
    DataSet = qryBrands
    Left = 192
    Top = 184
  end
  object qryTypes: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',ApplianceType'
      'FROM ApplianceCatalogType')
    Left = 248
    Top = 128
  end
  object dsTypes: TDataSource
    DataSet = qryTypes
    Left = 248
    Top = 184
  end
  object qrySizes: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'Size'
      'FROM ApplianceCatalog')
    Left = 304
    Top = 128
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 304
    Top = 184
  end
end
