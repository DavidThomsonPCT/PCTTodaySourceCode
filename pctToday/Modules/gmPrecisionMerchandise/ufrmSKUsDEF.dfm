object frmSKUsDEF: TfrmSKUsDEF
  Left = 2104
  Top = 53
  Caption = 'SKUs DEF'
  ClientHeight = 735
  ClientWidth = 798
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 798
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 397
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPrecisionMerchandise.ButtonImageList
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
  end
  object pnlPrecisionMerchandiseFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 798
    Height = 694
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'SKUs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 397
    ExplicitHeight = 551
    object grdSKUs: TcxGrid
      Left = 1
      Top = 24
      Width = 790
      Height = 663
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 389
      ExplicitHeight = 520
      object tvSKUs: TcxGridDBTableView
        DataController.DataSource = dsSKUs
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvSKUsProductID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSKUsProductID
          end>
        NewItemRow.InfoText = 'Click here to add a new Product'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
        object tvSKUsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSKUsProductID: TcxGridDBColumn
          Caption = 'Product'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProducts
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvSKUsSizeID: TcxGridDBColumn
          Caption = 'Size'
          DataBinding.FieldName = 'SizeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSizes
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvSKUsColorID: TcxGridDBColumn
          Caption = 'Color'
          DataBinding.FieldName = 'ColorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsColors
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvSKUs: TcxGridLevel
        GridView = tvSKUs
      end
    end
  end
  object alDB: TActionList
    Images = dmPrecisionMerchandise.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 80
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
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsSKUs: TDataSource
    DataSet = datSKUs
    Left = 120
    Top = 192
  end
  object datSKUs: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM SKUs'
      ' ')
    Left = 120
    Top = 129
  end
  object qryProducts: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Products'
      '')
    Left = 232
    Top = 201
  end
  object qrySizes: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Sizes')
    Left = 264
    Top = 201
  end
  object qryColors: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Colors')
    Left = 296
    Top = 201
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 232
    Top = 233
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 264
    Top = 233
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 296
    Top = 233
  end
end
