object frmProductType: TfrmProductType
  Left = 2104
  Top = 53
  Caption = 'Product Type'
  ClientHeight = 330
  ClientWidth = 823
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
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 823
    Height = 289
    Align = alClient
    TabOrder = 0
    object PCTResetGrid1: TPCTResetGrid
      Left = 152
      Top = -32
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ParentShowHint = False
      ShowHint = True
    end
    object grdProductType: TcxGrid
      Left = 1
      Top = 1
      Width = 821
      Height = 287
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvProductType: TcxGridDBTableView
        OnDblClick = tvProductTypeDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvProductTypeEditing
        DataController.DataSource = dsProductType
        DataController.KeyFieldNames = 'ProductTypeID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProductTypeProductTypeName
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Part Type'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        Styles.Header = dmProducts.styBold
        object tvProductTypeProductTypeID: TcxGridDBColumn
          Caption = 'Product Type ID'
          DataBinding.FieldName = 'ProductTypeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvProductTypeProductTypeName: TcxGridDBColumn
          Caption = 'Product Type Name'
          DataBinding.FieldName = 'ProductTypeName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 138
        end
        object tvProductTypeMFGProcess: TcxGridDBColumn
          Caption = 'MFG Process'
          DataBinding.FieldName = 'MFGProcess'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 132
        end
        object tvProductTypeProductSizeType: TcxGridDBColumn
          Caption = 'Product Size Type'
          DataBinding.FieldName = 'ProductSizeType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 124
        end
        object tvProductTypeUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 44
        end
        object tvProductTypeProductTypeComments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'ProductTypeComments'
          PropertiesClassName = 'TcxMemoProperties'
          Width = 390
        end
      end
      object lvProductType: TcxGridLevel
        GridView = tvProductType
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 823
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 224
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
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductType
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductType
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductType
      end
      object btnExpand: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductType
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 180
        Top = 0
        Hint = 'New Product Type'
        Caption = 'New Product Type'
        ImageIndex = 2
        OnClick = btnNewClick
      end
    end
  end
  object qryProductType: TADODataSet
    Active = True
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductType'
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dsProductType: TDataSource
    DataSet = qryProductType
    Left = 128
    Top = 144
  end
end
