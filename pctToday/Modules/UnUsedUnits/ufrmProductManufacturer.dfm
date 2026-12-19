object frmProductManufacturer: TfrmProductManufacturer
  Left = 2104
  Top = 53
  Caption = 'Manufacturer'
  ClientHeight = 400
  ClientWidth = 551
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 551
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitWidth = 713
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
  end
  object pnlMain: TPanel
    Left = 0
    Top = 39
    Width = 551
    Height = 361
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 713
    ExplicitHeight = 379
    object grdManufacturer: TcxGrid
      Left = 1
      Top = 1
      Width = 549
      Height = 359
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 711
      ExplicitHeight = 377
      object tvManufacturer: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsManufacturer
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvManufacturerManufacturerName
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Manufacturer'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        Styles.Header = dmProducts.styBold
        object tvManufacturerManufacturerID: TcxGridDBColumn
          Caption = 'Manufacturer ID'
          DataBinding.FieldName = 'ManufacturerID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvManufacturerManufacturerName: TcxGridDBColumn
          Caption = 'Manufacturer Name'
          DataBinding.FieldName = 'ManufacturerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 336
        end
      end
      object lvManufacturer: TcxGridLevel
        GridView = tvManufacturer
      end
    end
  end
  object datManufacturer: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'ManufacturerID'#13#10#9',ManufacturerName'#13#10'FROM ProductManufac' +
      'turer'
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dspManufacturer: TDataSetProvider
    DataSet = datManufacturer
    Left = 128
    Top = 144
  end
  object cdsManufacturer: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspManufacturer'
    Left = 128
    Top = 200
  end
  object dsManufacturer: TDataSource
    DataSet = cdsManufacturer
    Left = 128
    Top = 256
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 144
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
  end
end
