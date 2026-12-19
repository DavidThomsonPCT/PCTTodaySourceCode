object frmMTOScanAudit: TfrmMTOScanAudit
  Left = 0
  Top = 0
  Caption = 'Scan Audit'
  ClientHeight = 398
  ClientWidth = 562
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
    Width = 562
    Height = 89
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Part Info'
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
      Left = 42
      Top = 24
      Caption = 'Part #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 77
    end
    object cxLabel2: TcxLabel
      Left = 13
      Top = 52
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 77
    end
    object cxLabel3: TcxLabel
      Left = 374
      Top = 24
      Caption = 'Order Qty'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 430
    end
    object edtPartNum: TcxDBTextEdit
      Left = 83
      Top = 23
      DataBinding.DataField = 'PartNum'
      DataBinding.DataSource = dsScans
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object edtPartDescription: TcxDBTextEdit
      Left = 83
      Top = 52
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsScans
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 426
    end
    object edtQty: TcxDBCurrencyEdit
      Left = 436
      Top = 23
      DataBinding.DataField = 'Qty'
      DataBinding.DataSource = dsScans
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 73
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 89
    Width = 562
    Height = 309
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Scan Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdScans: TcxGrid
      Left = 1
      Top = 24
      Width = 554
      Height = 278
      Align = alClient
      TabOrder = 0
      object tvScans: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsScans
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvScansLocationCode
          end
          item
            Format = ',0;(,0)'
            Kind = skSum
            Column = tvScansQty
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTO.styOddRow
        object tvScansID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScansLocationCode: TcxGridDBColumn
          Caption = 'Location Code'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvScansQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScansLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvScansLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScansPutGetMove: TcxGridDBColumn
          Caption = 'Put/Get/Move'
          DataBinding.FieldName = 'PutGetMove'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvScans: TcxGridLevel
        GridView = tvScans
      end
    end
  end
  object qryScans: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT MO.ID'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',Mo.Qty AS OrderedQty'
      #9',A.LocationCode'
      #9',A.Qty'
      #9',A.LoggedDate'
      #9',A.LoggedBy'
      #9',A.PutGetMove'
      'FROM MTO_Orders MO'
      #9'LEFT OUTER JOIN MTO_Location_Audit A ON A.ItemID = MO.ID'
      'WHERE MO.ID = :ItemID'
      'ORDER BY A.ID')
    Left = 168
    Top = 240
    ParamData = <
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 91492
      end>
  end
  object dsScans: TDataSource
    DataSet = qryScans
    Left = 208
    Top = 240
  end
end
