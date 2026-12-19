object frmAllocations: TfrmAllocations
  Left = 0
  Top = 0
  Caption = 'Allocations'
  ClientHeight = 457
  ClientWidth = 781
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 781
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 302
    Width = 781
    Height = 155
    Align = alBottom
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 48
      Top = 10
      Caption = 'Order Cost'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 109
    end
    object cxLabel2: TcxLabel
      Left = 26
      Top = 39
      Caption = 'Complete Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 109
    end
    object cxLabel3: TcxLabel
      Left = 37
      Top = 68
      Caption = 'Complete By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 109
    end
    object cxLabel4: TcxLabel
      Left = 31
      Top = 97
      Caption = 'Received Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 109
    end
    object cxLabel5: TcxLabel
      Left = 42
      Top = 126
      Caption = 'Received By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 109
    end
    object edtCost: TcxDBCurrencyEdit
      Left = 115
      Top = 9
      DataBinding.DataField = 'Cost'
      DataBinding.DataSource = dsOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 121
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 115
      Top = 38
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsOrder
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 6
      OnExit = edtCompleteDateExit
      Width = 121
    end
    object edtReceivedDate: TcxDBDateEdit
      Left = 115
      Top = 96
      DataBinding.DataField = 'ReceivedDate'
      DataBinding.DataSource = dsOrder
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 7
      OnExit = edtReceivedDateExit
      Width = 121
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 115
      Top = 67
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object edtReceivedBy: TcxDBTextEdit
      Left = 115
      Top = 125
      DataBinding.DataField = 'ReceivedBy'
      DataBinding.DataSource = dsOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
  end
  object grdAllocations: TcxGrid
    Left = 0
    Top = 42
    Width = 781
    Height = 260
    Align = alClient
    TabOrder = 2
    object btvAllocations: TcxGridDBBandedTableView
      OnEditing = btvAllocationsEditing
      DataController.DataSource = dsAllocations
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'OrderID;SKUID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
      Bands = <
        item
          Caption = 'SKU Order Qty'
        end
        item
          Caption = 'Location'
        end>
      object btvAllocationsOrderID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'OrderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAllocationsSKUID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'SKUID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAllocationsProduct: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Product'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAllocationsSize: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAllocationsColor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAllocationsOrderedQty: TcxGridDBBandedColumn
        Caption = 'Ordered Qty'
        DataBinding.FieldName = 'OrderedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 85
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvAllocationsAccounting: TcxGridDBBandedColumn
        Caption = 'Accounting Qty'
        DataBinding.FieldName = 'Accounting'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 105
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAllocationsHR: TcxGridDBBandedColumn
        Caption = 'HR Qty'
        DataBinding.FieldName = 'HR'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 105
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object lvAllocations: TcxGridLevel
      GridView = btvAllocations
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmPrecisionMerchandise.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 392
    Top = 8
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datOrder: TFDQuery
    BeforePost = datOrderBeforePost
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Orders'
      'WHERE ID = :OrderID')
    Left = 456
    Top = 344
    ParamData = <
      item
        Name = 'ORDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object dsOrder: TDataSource
    DataSet = datOrder
    Left = 536
    Top = 344
  end
  object datAllocations: TFDQuery
    CachedUpdates = True
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT I.OrderID'
      #9',I.SKUID'
      #9',P.Product'
      #9',P.Size'
      #9',P.Color'
      #9',I.OrderedQty'
      #9',SUM(CASE WHEN L.LocationID = 1 THEN L.Qty END) AS Accounting'
      #9',SUM(CASE WHEN L.LocationID = 2 THEN L.Qty END) AS HR'
      'FROM OrderItems I'
      #9'INNER JOIN vProducts P ON P.SKUID = I.SKUID'
      #9'LEFT OUTER JOIN SKULocations L ON L.SKUID = I.SKUID'
      'WHERE I.OrderID = :OrderID'
      'GROUP BY'
      #9'I.OrderID'
      #9',I.SKUID'
      #9',P.Product'
      #9',P.Size'
      #9',P.Color'
      #9',I.OrderedQty'
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 512
    Top = 216
    ParamData = <
      item
        Name = 'ORDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
    object datAllocationsOrderID: TIntegerField
      FieldName = 'OrderID'
    end
    object datAllocationsSKUID: TIntegerField
      FieldName = 'SKUID'
    end
    object datAllocationsProduct: TStringField
      FieldName = 'Product'
      Size = 250
    end
    object datAllocationsSize: TStringField
      FieldName = 'Size'
      Size = 250
    end
    object datAllocationsColor: TStringField
      FieldName = 'Color'
      Size = 250
    end
    object datAllocationsOrderedQty: TIntegerField
      FieldName = 'OrderedQty'
    end
    object datAllocationsAccounting: TIntegerField
      FieldName = 'Accounting'
    end
    object datAllocationsHR: TIntegerField
      FieldName = 'HR'
    end
  end
  object dsAllocations: TDataSource
    DataSet = datAllocations
    Left = 552
    Top = 216
  end
  object updAllocations: TFDCommand
    Connection = dmPrecisionMerchandise.conMerch
    CommandText.Strings = (
      'DECLARE @SKUID INT = :SKUID'
      'DECLARE @LOCATIONID INT = :LocationID'
      'DECLARE @QTY INT = :Qty'
      ''
      ';WITH periodSales AS ('
      #9'SELECT @SKUID AS SKUID ,@LOCATIONID'#9'AS LocationID, @QTY AS Qty'
      #9')'
      ''
      ' MERGE SKULocations su'
      ' USING periodsales sa'
      #9'ON su.SKUID = sa.SKUID AND su.LocationID = sa.LocationID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.Qty = sa.Qty'
      #9
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (SKUID, LocationID, qty)'
      #9'VALUES (sa.SKUID, sa.LocationID, sa.Qty);'
      '')
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOCATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'QTY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 288
    Top = 192
  end
end
