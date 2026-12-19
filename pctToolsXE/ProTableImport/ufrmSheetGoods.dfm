object frmSheetGoods: TfrmSheetGoods
  Left = 514
  Top = 229
  Caption = 'Sheet Goods'
  ClientHeight = 472
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlParts: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 339
    Height = 433
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxGrid1: TcxGrid
      Left = 1
      Top = 23
      Width = 331
      Height = 403
      Align = alClient
      TabOrder = 0
      object gvSheetGoods: TcxGridDBTableView
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = gvSheetGoodsMaterial
          end
          item
            Format = '0.00'
            Kind = skSum
            Position = spFooter
            Column = gvSheetGoodsQty
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvSheetGoodsMaterial
          end
          item
            Format = '0.00'
            Kind = skSum
            Column = gvSheetGoodsQty
          end>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object gvSheetGoodsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object gvSheetGoodsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object gvSheetGoodsItem: TcxGridDBColumn
          Caption = 'Material Type'
          DataBinding.FieldName = 'Item'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object gvSheetGoodsMaterial: TcxGridDBColumn
          DataBinding.FieldName = 'Material'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 218
        end
        object gvSheetGoodsQty: TcxGridDBColumn
          Caption = 'Sheet Count'
          DataBinding.FieldName = 'SheetCount'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvSheetGoods
      end
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 339
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMain.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 30
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object edJobNum: TEdit
      Left = 30
      Top = 0
      Width = 121
      Height = 38
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object ToolButton3: TToolButton
      Left = 151
      Top = 0
      Width = 30
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object Label2: TLabel
      Left = 181
      Top = 0
      Width = 102
      Height = 16
      Caption = '  Sheet Goods:  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object btnSheetGoods: TToolButton
      Left = 283
      Top = 0
      Caption = 'Sheet Goods'
      ImageIndex = 20
      ParentShowHint = False
      ShowHint = False
      OnClick = btnSheetGoodsClick
    end
    object ToolButton2: TToolButton
      Left = 322
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
end
