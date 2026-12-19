object frmSize: TfrmSize
  Left = 2104
  Top = 53
  Caption = 'Size'
  ClientHeight = 418
  ClientWidth = 518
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
    Width = 518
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
    Width = 518
    Height = 379
    Align = alClient
    TabOrder = 0
    object grdSize: TcxGrid
      Left = 1
      Top = 1
      Width = 516
      Height = 377
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvSize: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSize
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSizeDescription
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
        object tvSizeProductSizeID: TcxGridDBColumn
          Caption = 'Product Size ID'
          DataBinding.FieldName = 'ProductSizeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSizeDescription: TcxGridDBColumn
          Caption = 'Size Name'
          DataBinding.FieldName = 'SizeName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 353
        end
        object tvSizeAbbreviation: TcxGridDBColumn
          Caption = 'Size Abbr.'
          DataBinding.FieldName = 'SizeAbbreviation'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 149
        end
      end
      object lvSize: TcxGridLevel
        GridView = tvSize
      end
    end
  end
  object datSize: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'ProductSizeID'#13#10#9',SizeName'#13#10#9',SizeAbbreviation'#13#10'FROM Pro' +
      'ductSize'
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dspSize: TDataSetProvider
    DataSet = datSize
    Left = 128
    Top = 144
  end
  object cdsSize: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSize'
    Left = 128
    Top = 200
  end
  object dsSize: TDataSource
    DataSet = cdsSize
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
