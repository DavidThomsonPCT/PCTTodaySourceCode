object frmManufacturer: TfrmManufacturer
  Left = 2104
  Top = 53
  Caption = 'Manufacturer'
  ClientHeight = 429
  ClientWidth = 347
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 347
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitWidth = 587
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
      Hint = 'Save changes'
      Caption = '&Save'
      ImageIndex = 2
      OnClick = btnSaveClick
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 39
    Width = 347
    Height = 390
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 587
    object grdManufacturer: TcxGrid
      Left = 1
      Top = 1
      Width = 345
      Height = 388
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitLeft = 2
      ExplicitTop = 0
      ExplicitWidth = 585
      object tvManufacturer: TcxGridDBTableView
        OnDblClick = tvManufacturerDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvManufacturerEditing
        DataController.DataSource = dsManufacturer
        DataController.KeyFieldNames = 'ManufacturerID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Manufacturer'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        Styles.Header = dmProducts.styBold
        object tvManufacturerManufacturerID: TcxGridDBColumn
          Caption = 'Manufacturer ID'
          DataBinding.FieldName = 'ManufacturerID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvManufacturerManufacturerName: TcxGridDBColumn
          Caption = 'Manufacturer'
          DataBinding.FieldName = 'ManufacturerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvManufacturerCollectionCount: TcxGridDBColumn
          Caption = '# of Collections'
          DataBinding.FieldName = 'CollectionCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvManufacturerGroupCount: TcxGridDBColumn
          Caption = '# of Groups'
          DataBinding.FieldName = 'GroupCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvManufacturer: TcxGridLevel
        GridView = tvManufacturer
      end
    end
  end
  object qryManufacturer: TADODataSet
    Active = True
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' M.ManufacturerID'#13#10#9',M.ManufacturerName'#13#10#9',(SELECT COU' +
      'NT(DISTINCT MC.CollectionID) FROM ManufacturerCollections MC WHE' +
      'RE MC.ManufacturerID = M.ManufacturerID) AS CollectionCount '#13#10#9',' +
      '(SELECT COUNT(DISTINCT MG.GroupID) FROM ManufacturerGroups MG WH' +
      'ERE MG.ManufacturerID = M.ManufacturerID) AS GroupCount '#13#10'FROM M' +
      'anufacturer M'#13#10'ORDER BY M.ManufacturerName'#9#13#10
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dsManufacturer: TDataSource
    DataSet = qryManufacturer
    Left = 128
    Top = 144
  end
end
