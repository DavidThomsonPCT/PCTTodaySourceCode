object frmManufacturerDEF: TfrmManufacturerDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Manufacturer Data Entry'
  ClientHeight = 424
  ClientWidth = 531
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 531
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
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
  object pnlManufacturer: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 531
    Height = 66
    Align = alTop
    Buttons = []
    Caption = 'Manufacturer'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 64
      Top = 32
      Width = 95
      Height = 13
      Caption = 'Manufacturer Name'
    end
    object edtManufacturerName: TcxDBTextEdit
      Left = 165
      Top = 29
      DataBinding.DataField = 'ManufacturerName'
      DataBinding.DataSource = dsManufacturer
      TabOrder = 0
      Width = 200
    end
  end
  object pnlCollectionGroup: TPanel
    Left = 0
    Top = 105
    Width = 531
    Height = 319
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object pnlCollections: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 265
      Height = 319
      Align = alLeft
      Buttons = []
      Caption = 'Collections'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdCollections: TcxGrid
        Left = 1
        Top = 24
        Width = 257
        Height = 288
        Align = alClient
        TabOrder = 0
        object tvCollections: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsCollections
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvCollectionsCollectionName
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Collection'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProducts.styOddRow
          object tvCollectionsManufacturerID: TcxGridDBColumn
            Caption = 'Manufacturer ID'
            DataBinding.FieldName = 'ManufacturerID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCollectionsCollectionID: TcxGridDBColumn
            Caption = 'Collection ID'
            DataBinding.FieldName = 'CollectionID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCollectionsCollectionName: TcxGridDBColumn
            Caption = 'Collection'
            DataBinding.FieldName = 'CollectionID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsEditList
            Properties.KeyFieldNames = 'CollectionID'
            Properties.ListColumns = <
              item
                FieldName = 'CollectionName'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsCollection
            Properties.OnNewLookupDisplayText = tvCollectionsCollectionNamePropertiesNewLookupDisplayText
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 170
          end
          object tvCollectionsSortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
        end
        object lvCollections: TcxGridLevel
          GridView = tvCollections
        end
      end
    end
    object pnlGroups: TJvCaptionPanel
      Left = 265
      Top = 0
      Width = 266
      Height = 319
      Align = alClient
      Buttons = []
      Caption = 'Groups'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdGroups: TcxGrid
        Left = 1
        Top = 24
        Width = 258
        Height = 288
        Align = alClient
        TabOrder = 0
        object tvGroups: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsGroups
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvGroupsGroupName
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Group'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProducts.styOddRow
          object tvGroupsManufacturerID: TcxGridDBColumn
            Caption = 'Manufacturer ID'
            DataBinding.FieldName = 'ManufacturerID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvGroupsGroupID: TcxGridDBColumn
            DataBinding.FieldName = 'GroupID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvGroupsGroupName: TcxGridDBColumn
            Caption = 'Group'
            DataBinding.FieldName = 'GroupID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsEditList
            Properties.KeyFieldNames = 'GroupID'
            Properties.ListColumns = <
              item
                FieldName = 'GroupName'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsGroup
            Properties.OnNewLookupDisplayText = tvGroupsGroupNamePropertiesNewLookupDisplayText
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 170
          end
          object tvGroupsSortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
        end
        object lvGroups: TcxGridLevel
          GridView = tvGroups
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save changes'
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
      Caption = 'New Product Name'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datManufacturer: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT *'#13#10'FROM Manufacturer'#13#10'WHERE ManufacturerID = :Manufacture' +
      'rID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 128
    Top = 61
  end
  object dsManufacturer: TDataSource
    DataSet = datManufacturer
    Left = 200
    Top = 53
  end
  object datCollections: TADODataSet
    Active = True
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    OnNewRecord = datCollectionsNewRecord
    CommandText = 
      'SELECT '#13#10#9'MC.CollectionID'#13#10#9',MC.ManufacturerID'#13#10#9',MC.SortOrder'#13#10 +
      'FROM ManufacturerCollections MC'#13#10'WHERE MC.ManufacturerID = :Manu' +
      'facturerID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 24
    Top = 197
  end
  object datGroups: TADODataSet
    Active = True
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    OnNewRecord = datGroupsNewRecord
    CommandText = 
      'SELECT '#13#10#9'MG.GroupID'#13#10#9',MG.ManufacturerID'#13#10#9',MG.SortOrder'#13#10'FROM ' +
      'ManufacturerGroups MG'#13#10'WHERE MG.ManufacturerID = :ManufacturerID'
    Parameters = <
      item
        Name = 'ManufacturerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 272
    Top = 197
  end
  object dsCollections: TDataSource
    DataSet = datCollections
    Left = 24
    Top = 253
  end
  object dsGroups: TDataSource
    DataSet = datGroups
    Left = 272
    Top = 245
  end
  object qryCollection: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Collections'#13#10'ORDER BY CollectionName'
    Parameters = <>
    Left = 152
    Top = 184
  end
  object dsCollection: TDataSource
    DataSet = qryCollection
    Left = 152
    Top = 232
  end
  object qryGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'G.GroupID'#13#10#9',G.GroupName'#13#10'FROM Groups G'#13#10'ORDER BY G.Gr' +
      'oupName'
    Parameters = <>
    Left = 400
    Top = 184
  end
  object dsGroup: TDataSource
    DataSet = qryGroup
    Left = 400
    Top = 232
  end
  object cmdAddCollection: TADOCommand
    CommandText = 
      'DECLARE @COLLECTIONNAME VARCHAR(150)  = :CollectionName'#13#10'DECLARE' +
      ' @FOUND BIT'#13#10#13#10'SET @FOUND = (SELECT COUNT(*) FROM Collections WH' +
      'ERE CollectionName = @COLLECTIONNAME)'#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9 +
      'INSERT INTO Collections (CollectionName) VALUES (@COLLECTIONNAME' +
      ')'#13#10'END'
    Connection = dmProducts.conProducts
    Parameters = <
      item
        Name = 'CollectionName'
        DataType = ftString
        Size = 150
        Value = Null
      end>
    Left = 312
    Top = 8
  end
  object cmdAddGroup: TADOCommand
    CommandText = 
      'DECLARE @GROUPNAME VARCHAR(150)  = :GroupName'#13#10'DECLARE @FOUND BI' +
      'T'#13#10#13#10'SET @FOUND = (SELECT COUNT(*) FROM Groups WHERE GroupName =' +
      ' @GROUPNAME)'#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Groups (Group' +
      'Name) VALUES (@GROUPNAME)'#13#10'END'
    Connection = dmProducts.conProducts
    Parameters = <
      item
        Name = 'GroupName'
        Size = -1
        Value = Null
      end>
    Left = 392
    Top = 8
  end
end
