object frmPurchasingManufacturers: TfrmPurchasingManufacturers
  Left = 0
  Top = 0
  Caption = 'Manufacturers'
  ClientHeight = 783
  ClientWidth = 754
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 754
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPurchasingItems.ButtonImageList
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
    end
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 754
    Height = 742
    Align = alClient
    Buttons = []
    Caption = 'Manufacturers'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdManufacturers: TcxGrid
      Left = 1
      Top = 24
      Width = 746
      Height = 711
      Align = alClient
      TabOrder = 0
      object tvManufacturers: TcxGridDBTableView
        DataController.DataSource = dsManufacturers
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvManufacturersDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Manufacturer'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmPurchasingItems.styOddRow
        object tvManufacturersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvManufacturersDescription: TcxGridDBColumn
          Caption = 'Manufacturer Name'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 360
        end
        object tvManufacturersWebSite: TcxGridDBColumn
          DataBinding.FieldName = 'WebSite'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
      end
      object lvManufacturers: TcxGridLevel
        Caption = 'Type'
        GridView = tvManufacturers
      end
    end
  end
  object alDB: TActionList
    Images = dmPurchasingItems.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 128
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
  end
  object datManufacturers: TFDQuery
    BeforePost = datManufacturersBeforePost
    Connection = dmPurchasingItems.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM MTOItemsManufacturers'
      ''
      '')
    Left = 56
    Top = 193
  end
  object dsManufacturers: TDataSource
    DataSet = datManufacturers
    Left = 120
    Top = 201
  end
end
