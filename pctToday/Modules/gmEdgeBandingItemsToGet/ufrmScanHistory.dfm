object frmScanHistory: TfrmScanHistory
  Left = 0
  Top = 0
  Caption = 'Scan History'
  ClientHeight = 289
  ClientWidth = 311
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 311
    Height = 57
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Item'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 16
      Top = 24
      Caption = 'Barcode:'
      TabOrder = 0
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 72
      Top = 23
      DataBinding.DataField = 'ItemID'
      DataBinding.DataSource = dsHistory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 57
    end
  end
  object grdHistory: TcxGrid
    Left = 0
    Top = 57
    Width = 311
    Height = 232
    Align = alClient
    TabOrder = 1
    object tvHistory: TcxGridDBTableView
      DataController.DataSource = dsHistory
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvHistoryScanType
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Column = tvHistoryQty
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEdgeBandingItemsToGet.styOdd
      object tvHistoryScanType: TcxGridDBColumn
        Caption = 'Scan Type'
        DataBinding.FieldName = 'ScanType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHistoryQty: TcxGridDBColumn
        Caption = 'Scan Qty'
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;,-0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHistoryLoggedDate: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 137
      end
      object tvHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvHistoryLocationCode: TcxGridDBColumn
        DataBinding.FieldName = 'LocationCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvHistoryItemID: TcxGridDBColumn
        DataBinding.FieldName = 'ItemID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvHistoryLoggedBy: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvHistoryPutGetMove: TcxGridDBColumn
        DataBinding.FieldName = 'PutGetMove'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvHistoryMaterialID: TcxGridDBColumn
        DataBinding.FieldName = 'MaterialID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object lvHistory: TcxGridLevel
      GridView = tvHistory
    end
  end
  object qryHistory: TFDQuery
    Connection = dmEdgeBandingItemsToGet.conMPCS
    SQL.Strings = (
      'SELECT *'
      #9',CASE '
      #9#9'WHEN PutGetMove = '#39'Put'#39' THEN '#39'Scan In'#39' '
      #9#9'WHEN PutGetMove = '#39'Get'#39' THEN '#39'Scan Out'#39' '
      #9'END AS ScanType'
      'FROM EdgeBandingLocationAudit'
      'WHERE ItemID = :ItemID')
    Left = 184
    Top = 120
    ParamData = <
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 96649
      end>
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 224
    Top = 120
  end
end
