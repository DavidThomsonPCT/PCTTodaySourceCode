object frmBrandsDEF: TfrmBrandsDEF
  Left = 0
  Top = 0
  Caption = 'Brands'
  ClientHeight = 456
  ClientWidth = 264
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 264
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 96
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmApplianceBrands.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitLeft = 0
      ExplicitTop = 2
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
  end
  object pnlBrands: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 264
    Height = 415
    Align = alClient
    Buttons = []
    Caption = 'Brands'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object grdBrands: TcxGrid
      Left = 1
      Top = 26
      Width = 248
      Height = 374
      Align = alClient
      TabOrder = 0
      object tvBrands: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsBrands
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Appliance'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceBrands.styOddRow
        OnCustomDrawColumnHeader = tvBrandsCustomDrawColumnHeader
        object tvBrandsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 34
        end
        object tvBrandsAppliances: TcxGridDBColumn
          Caption = 'Brand'
          DataBinding.FieldName = 'BrandName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object lvBrands: TcxGridLevel
        GridView = tvBrands
      end
    end
  end
  object alDB: TActionList
    Images = dmApplianceBrands.imgList
    OnUpdate = alDBUpdate
    Left = 144
    Top = 48
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datBrands: TADODataSet
    Connection = dmApplianceBrands.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM ApplianceBrand '#13#10'ORDER BY BrandName'
    Parameters = <>
    Left = 176
    Top = 136
  end
  object dsBrands: TDataSource
    DataSet = cdsBrands
    Left = 176
    Top = 296
  end
  object dspBrands: TDataSetProvider
    DataSet = datBrands
    Left = 176
    Top = 185
  end
  object cdsBrands: TClientDataSet
    Active = True
    Aggregates = <>
    Params = <>
    ProviderName = 'dspBrands'
    Left = 176
    Top = 241
  end
end
