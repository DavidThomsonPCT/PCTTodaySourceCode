object frmProductName: TfrmProductName
  Left = 2104
  Top = 53
  Caption = 'Product Name'
  ClientHeight = 684
  ClientWidth = 827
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 827
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 136
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnExpand: TPCTExpandAll
        Left = 0
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductName
      end
      object btnCollpase: TPCTCollapseAll
        Left = 39
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductName
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 86
        Top = 0
        Caption = 'New Product Name'
        ImageIndex = 2
        OnClick = btnNewClick
      end
    end
  end
  object grdProductName: TcxGrid
    Left = 0
    Top = 41
    Width = 827
    Height = 643
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvProductName: TcxGridDBTableView
      OnDblClick = tvProductNameDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvProductNameEditing
      DataController.DataSource = dsProductName
      DataController.KeyFieldNames = 'ProductNameID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProductNameProductName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProductNameProductName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new ProductName'
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProducts.styOddRow
      Styles.Header = dmProducts.styBold
      object tvProductNameProductNameID: TcxGridDBColumn
        Caption = 'Product Name ID'
        DataBinding.FieldName = 'ProductNameID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductNameProductTypeID: TcxGridDBColumn
        Caption = 'Product Type ID'
        DataBinding.FieldName = 'ProductTypeID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductNameProductTypeName: TcxGridDBColumn
        Caption = 'Product Type'
        DataBinding.FieldName = 'ProductTypeName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 204
      end
      object tvProductNameProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 204
      end
      object tvProductNameBrochure: TcxGridDBColumn
        DataBinding.FieldName = 'Brochure'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProductNameWebSite: TcxGridDBColumn
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvProductName: TcxGridLevel
      GridView = tvProductName
    end
  end
  object qryProductName: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' PN.ProductNameID'#13#10#9',PN.ProductName'#13#10#9',PN.Brochure'#13#10#9',P' +
      'N.WebSite'#13#10#9',PN.ProductTypeID'#13#10#9',PT.ProductTypeName'#13#10'FROM Produc' +
      'tName PN'#13#10#9'LEFT OUTER JOIN ProductType PT ON PT.ProductTypeID = ' +
      'PN.ProductTypeID'#13#10
    Parameters = <>
    Left = 168
    Top = 176
  end
  object dsProductName: TDataSource
    DataSet = qryProductName
    Left = 168
    Top = 224
  end
end
