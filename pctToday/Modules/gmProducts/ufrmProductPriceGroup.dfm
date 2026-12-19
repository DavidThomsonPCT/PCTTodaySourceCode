object frmProductPriceGroup: TfrmProductPriceGroup
  Left = 2104
  Top = 53
  Caption = 'Product Price Group'
  ClientHeight = 394
  ClientWidth = 313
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
    Width = 313
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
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
    Width = 313
    Height = 355
    Align = alClient
    TabOrder = 0
    object grdProductPriceGroup: TcxGrid
      Left = 1
      Top = 1
      Width = 311
      Height = 353
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvProductPriceGroup: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsProductPriceGroup
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProductPriceGroupProductPriceGroupCode
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Part Type'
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
        object tvProductPriceGroupProductPriceGroupID: TcxGridDBColumn
          Caption = 'Product Price Group ID'
          DataBinding.FieldName = 'ProductPriceGroupID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvProductPriceGroupProductPriceGroupCode: TcxGridDBColumn
          Caption = 'Product Price Group'
          DataBinding.FieldName = 'ProductPriceGroupCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 190
        end
      end
      object lvProductPriceGroup: TcxGridLevel
        GridView = tvProductPriceGroup
      end
    end
  end
  object datProductPriceGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9' ProductPriceGroupID'#13#10#9',ProductPriceGroupCode'#13#10'FROM Pro' +
      'ductPriceGroup'
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dspProductPriceGroup: TDataSetProvider
    DataSet = datProductPriceGroup
    Left = 128
    Top = 144
  end
  object cdsProductPriceGroup: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProductPriceGroup'
    Left = 128
    Top = 200
  end
  object dsProductPriceGroup: TDataSource
    DataSet = cdsProductPriceGroup
    Left = 128
    Top = 256
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 144
    object acSave: TAction
      Caption = '&Save'
      Hint = 'Save changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
