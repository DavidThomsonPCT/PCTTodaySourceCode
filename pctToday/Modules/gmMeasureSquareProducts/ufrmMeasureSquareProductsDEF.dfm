object frmMeasureSquareProductsDEF: TfrmMeasureSquareProductsDEF
  Left = 2104
  Top = 53
  Caption = 'Measure Square Product Data Entry'
  ClientHeight = 821
  ClientWidth = 821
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
    Width = 821
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 817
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
      Images = dmMeasureSquareProducts.ButtonImageList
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
  object pnlProducts: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 821
    Height = 488
    Align = alTop
    Buttons = []
    Caption = 'Product'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 817
    object Label2: TLabel
      Left = 59
      Top = 27
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object Label3: TLabel
      Left = 13
      Top = 54
      Width = 105
      Height = 13
      Alignment = taRightJustify
      Caption = 'Measure Square Type'
    end
    object Label4: TLabel
      Left = 22
      Top = 81
      Width = 96
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Name / SKU'
      FocusControl = edtSKU
    end
    object Label5: TLabel
      Left = 93
      Top = 108
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Color'
    end
    object Label6: TLabel
      Left = 53
      Top = 162
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Material Type'
    end
    object Label7: TLabel
      Left = 301
      Top = 27
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label9: TLabel
      Left = 42
      Top = 216
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Unit of Measure'
    end
    object Label10: TLabel
      Left = 55
      Top = 243
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Calc. Method'
    end
    object Label11: TLabel
      Left = 88
      Top = 270
      Width = 30
      Height = 13
      Alignment = taRightJustify
      Caption = 'Shape'
    end
    object Label12: TLabel
      Left = 53
      Top = 297
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Waste Addon'
    end
    object Label13: TLabel
      Left = 90
      Top = 324
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Width'
    end
    object Label14: TLabel
      Left = 85
      Top = 351
      Width = 33
      Height = 13
      Alignment = taRightJustify
      Caption = 'Length'
    end
    object Label15: TLabel
      Left = 87
      Top = 378
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Height'
    end
    object Label16: TLabel
      Left = 57
      Top = 405
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Piece Length'
    end
    object Label17: TLabel
      Left = 72
      Top = 432
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'Thickness'
    end
    object Label18: TLabel
      Left = 290
      Top = 189
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Units per Box'
    end
    object Label19: TLabel
      Left = 320
      Top = 243
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor'
    end
    object Label20: TLabel
      Left = 297
      Top = 270
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor SKU'
      FocusControl = edtVendorSKU
    end
    object Label21: TLabel
      Left = 289
      Top = 297
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Manufacturer'
    end
    object Label27: TLabel
      Left = 694
      Top = 54
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
      FocusControl = edtLoggedBy
    end
    object Label28: TLabel
      Left = 645
      Top = 27
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
      FocusControl = edtLoggedDate
    end
    object Label1: TLabel
      Left = 301
      Top = 163
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sell by Box'
    end
    object Label29: TLabel
      Left = 311
      Top = 216
      Width = 43
      Height = 13
      Alignment = taRightJustify
      Caption = 'Is Addon'
    end
    object lbClosedDate: TLabel
      Left = 551
      Top = 384
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Closed Date'
      FocusControl = edtLoggedDate
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbClosedBy: TLabel
      Left = 604
      Top = 411
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
      FocusControl = edtClosedBy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 90
      Top = 189
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Trade'
    end
    object Label35: TLabel
      Left = 96
      Top = 460
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Path'
      FocusControl = edtPath
    end
    object Label37: TLabel
      Left = 91
      Top = 135
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Finish'
    end
    object Label38: TLabel
      Left = 299
      Top = 135
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'Price Group'
    end
    object edtSKU: TcxDBTextEdit
      Left = 124
      Top = 78
      DataBinding.DataField = 'SKU'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 145
    end
    object edtVendorSKU: TcxDBTextEdit
      Left = 360
      Top = 267
      DataBinding.DataField = 'VendorSKU'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      TabOrder = 23
      Width = 145
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 712
      Top = 51
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 32
      Width = 89
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 712
      Top = 24
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 31
      Width = 89
    end
    object cbProductLineID: TcxDBLookupComboBox
      Left = 124
      Top = 24
      DataBinding.DataField = 'ProductLineID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      Properties.OnChange = cbProductLineIDPropertiesChange
      TabOrder = 0
      Width = 145
    end
    object cbMeasureSquareTypeID: TcxDBLookupComboBox
      Left = 124
      Top = 51
      DataBinding.DataField = 'MeasureSquareTypeID'
      DataBinding.DataSource = dsProduct
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsType
      Properties.OnChange = cbMeasureSquareTypeIDPropertiesChange
      TabOrder = 1
      Width = 145
    end
    object cbMaterialTypeID: TcxDBLookupComboBox
      Left = 124
      Top = 159
      DataBinding.DataField = 'MaterialTypeID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMaterialType
      TabOrder = 6
      Width = 145
    end
    object cbUOMID: TcxDBLookupComboBox
      Left = 124
      Top = 213
      DataBinding.DataField = 'UOMID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUOM
      TabOrder = 8
      Width = 145
    end
    object cbCalcMethodID: TcxDBLookupComboBox
      Left = 124
      Top = 240
      DataBinding.DataField = 'CalcMethodID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCalcMethod
      TabOrder = 9
      Width = 145
    end
    object cbVendorID: TcxDBLookupComboBox
      Left = 360
      Top = 240
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVendor
      TabOrder = 22
      Width = 145
    end
    object cbShapeID: TcxDBLookupComboBox
      Left = 124
      Top = 267
      DataBinding.DataField = 'ShapeID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsShape
      TabOrder = 10
      Width = 145
    end
    object edtWasteAddon: TcxDBCurrencyEdit
      Left = 124
      Top = 294
      DataBinding.DataField = 'WasteAddon'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00 %;(,0.00) %'
      TabOrder = 11
      Width = 95
    end
    object edtWidth: TcxDBCurrencyEdit
      Left = 124
      Top = 321
      DataBinding.DataField = 'Width'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000'
      TabOrder = 12
      Width = 95
    end
    object edtLength: TcxDBCurrencyEdit
      Left = 124
      Top = 348
      DataBinding.DataField = 'Length'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000'
      TabOrder = 13
      Width = 95
    end
    object edtHeight: TcxDBCurrencyEdit
      Left = 124
      Top = 375
      DataBinding.DataField = 'Height'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000'
      TabOrder = 14
      Width = 95
    end
    object edtPieceLength: TcxDBCurrencyEdit
      Left = 124
      Top = 402
      DataBinding.DataField = 'PieceLength'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000'
      TabOrder = 15
      Width = 95
    end
    object edtThickness: TcxDBCurrencyEdit
      Left = 124
      Top = 429
      DataBinding.DataField = 'Thickness'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 4
      Properties.DisplayFormat = ',0.0000'
      TabOrder = 16
      Width = 95
    end
    object mDescription: TcxDBMemo
      Left = 360
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProduct
      TabOrder = 17
      Height = 102
      Width = 265
    end
    object cbManufacturerID: TcxDBLookupComboBox
      Left = 360
      Top = 294
      DataBinding.DataField = 'ManufacturerID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsManufacturer
      TabOrder = 24
      Width = 145
    end
    object cbSellByBox: TcxDBImageComboBox
      Left = 360
      Top = 159
      DataBinding.DataField = 'SellByBox'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 19
      Width = 95
    end
    object cbIsAddon: TcxDBImageComboBox
      Left = 360
      Top = 212
      DataBinding.DataField = 'IsAddon'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 21
      Width = 95
    end
    object edtUnitsPerBox: TcxDBCurrencyEdit
      Left = 360
      Top = 186
      DataBinding.DataField = 'UnitsPerBox'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 20
      Width = 95
    end
    object gbCarpet: TGroupBox
      Left = 243
      Top = 322
      Width = 280
      Height = 128
      Caption = 'Carpet Only - Inches'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 25
      object Label22: TLabel
        Left = 36
        Top = 19
        Width = 86
        Height = 13
        Alignment = taRightJustify
        Caption = 'Horizontal Repeat'
      end
      object Label23: TLabel
        Left = 48
        Top = 46
        Width = 74
        Height = 13
        Alignment = taRightJustify
        Caption = 'Horizontal Drop'
      end
      object Label24: TLabel
        Left = 49
        Top = 73
        Width = 73
        Height = 13
        Alignment = taRightJustify
        Caption = 'Vertical Repeat'
      end
      object Label25: TLabel
        Left = 61
        Top = 100
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Vertical Drop'
      end
      object edtHorizontalRepeat: TcxDBCurrencyEdit
        Left = 128
        Top = 16
        DataBinding.DataField = 'HorizontalRepeat'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        TabOrder = 0
        Width = 121
      end
      object edtHorizontalDrop: TcxDBCurrencyEdit
        Left = 128
        Top = 43
        DataBinding.DataField = 'HorizontalDrop'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        TabOrder = 1
        Width = 121
      end
      object edtVerticalRepeat: TcxDBCurrencyEdit
        Left = 128
        Top = 70
        DataBinding.DataField = 'VerticalRepeat'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        TabOrder = 2
        Width = 121
      end
      object edtVerticalDrop: TcxDBCurrencyEdit
        Left = 128
        Top = 97
        DataBinding.DataField = 'VerticalDrop'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        TabOrder = 3
        Width = 121
      end
    end
    object gbLocation: TGroupBox
      Left = 542
      Top = 132
      Width = 244
      Height = 156
      Caption = 'Showroom Location'
      TabOrder = 26
      object Label26: TLabel
        Left = 45
        Top = 24
        Width = 27
        Height = 13
        Alignment = taRightJustify
        Caption = 'Room'
      end
      object Label30: TLabel
        Left = 52
        Top = 51
        Width = 20
        Height = 13
        Alignment = taRightJustify
        Caption = 'Wall'
      end
      object Label31: TLabel
        Left = 37
        Top = 105
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Section'
      end
      object Label32: TLabel
        Left = 54
        Top = 132
        Width = 18
        Height = 13
        Alignment = taRightJustify
        Caption = 'Slot'
      end
      object Label36: TLabel
        Left = 16
        Top = 78
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Designation'
      end
      object cbShowroomRoomID: TcxDBLookupComboBox
        Left = 78
        Top = 21
        DataBinding.DataField = 'ShowroomRoomID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsRoom
        TabOrder = 0
        Width = 145
      end
      object cbShowroomWallID: TcxDBLookupComboBox
        Left = 78
        Top = 48
        DataBinding.DataField = 'ShowroomWallID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsWall
        TabOrder = 1
        Width = 145
      end
      object cbShowroomSectionID: TcxDBLookupComboBox
        Left = 78
        Top = 102
        DataBinding.DataField = 'ShowroomSectionID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSection
        TabOrder = 2
        Width = 145
      end
      object cbShowroomSlotID: TcxDBLookupComboBox
        Left = 78
        Top = 129
        DataBinding.DataField = 'ShowroomSlotID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSlot
        TabOrder = 3
        Width = 145
      end
      object cbShowroomDesignationID: TcxDBLookupComboBox
        Left = 78
        Top = 75
        DataBinding.DataField = 'ShowroomDesignationID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDesignation
        TabOrder = 4
        Width = 145
      end
    end
    object gbWood: TGroupBox
      Left = 542
      Top = 300
      Width = 244
      Height = 75
      Caption = 'Wood Only - Inches'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 27
      object Label33: TLabel
        Left = 11
        Top = 46
        Width = 60
        Height = 13
        Alignment = taRightJustify
        Caption = 'Max. Length'
      end
      object Label34: TLabel
        Left = 15
        Top = 19
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Min. Length'
      end
      object edtMaxLength: TcxDBCurrencyEdit
        Left = 77
        Top = 43
        DataBinding.DataField = 'MaxLength'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        TabOrder = 1
        Width = 95
      end
      object edtMinLength: TcxDBCurrencyEdit
        Left = 77
        Top = 16
        DataBinding.DataField = 'MinLength'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        TabOrder = 0
        Width = 95
      end
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 624
      Top = 381
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 28
      Width = 89
    end
    object edtClosedBy: TcxDBTextEdit
      Left = 624
      Top = 408
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 29
      Width = 89
    end
    object btnClose: TButton
      Left = 719
      Top = 394
      Width = 82
      Height = 25
      Caption = 'Close Product'
      TabOrder = 30
      OnClick = btnCloseClick
    end
    object cbTradeID: TcxDBLookupComboBox
      Left = 124
      Top = 186
      DataBinding.DataField = 'TradeID'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTrade
      TabOrder = 7
      Width = 145
    end
    object edtPath: TcxDBTextEdit
      Left = 124
      Top = 457
      DataBinding.DataField = 'Path'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 33
      Width = 399
    end
    object edtColor: TcxTextEdit
      Left = 124
      Top = 105
      Enabled = False
      TabOrder = 3
      Visible = False
      Width = 61
    end
    object edtProductColor: TcxDBTextEdit
      Left = 124
      Top = 105
      DataBinding.DataField = 'ProductColor'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 145
    end
    object edtFinish: TcxDBTextEdit
      Left = 124
      Top = 132
      DataBinding.DataField = 'Finish'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 145
    end
    object edtPriceGroup: TcxDBTextEdit
      Left = 360
      Top = 132
      DataBinding.DataField = 'PriceGroup'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      TabOrder = 18
      Width = 145
    end
  end
  object pnlCost: TJvCaptionPanel
    Left = 0
    Top = 529
    Width = 821
    Height = 292
    Align = alClient
    Buttons = []
    Caption = 'Cost History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 817
    ExplicitHeight = 291
    object grdCost: TcxGrid
      Left = 1
      Top = 24
      Width = 813
      Height = 261
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 809
      ExplicitHeight = 260
      object tvCost: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvCostEditing
        DataController.DataSource = dsCost
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCostSalesPrice
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Cost'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMeasureSquareProducts.styOddRow
        OnCustomDrawColumnHeader = tvCostCustomDrawColumnHeader
        object tvCostID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCostProductID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCostSalesPrice: TcxGridDBColumn
          Caption = 'Sales Price'
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvCostCostPrice: TcxGridDBColumn
          Caption = 'Cost Price'
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvCostBoxSalesPrice: TcxGridDBColumn
          Caption = 'Box Sales Price'
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvCostBoxCostPrice: TcxGridDBColumn
          Caption = 'Box Cost Price'
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvCostCostExpiration: TcxGridDBColumn
          Caption = 'Cost Expiration'
          DataBinding.FieldName = 'CostExpiration'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvCostLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvCostLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
      end
      object lvCost: TcxGridLevel
        GridView = tvCost
      end
    end
  end
  object alDB: TActionList
    Images = dmMeasureSquareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
    Top = 8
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
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 32
    Top = 368
  end
  object datProduct: TFDQuery
    AfterOpen = datProductAfterOpen
    BeforePost = datProductBeforePost
    AfterPost = datProductAfterPost
    OnNewRecord = datProductNewRecord
    Connection = dmMeasureSquareProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareProducts'
      'WHERE ID = :ProductID')
    Left = 32
    Top = 337
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProductLine: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, ProductLine '
      'FROM ProductLine'
      'WHERE ID IN (3,5,6,7)'
      'ORDER BY SortOrder')
    Left = 440
    Top = 89
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 440
    Top = 121
  end
  object qryVendor: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT VendorID, CompanyName'
      'FROM Vendor'
      'ORDER BY CompanyName')
    Left = 472
    Top = 89
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 472
    Top = 121
  end
  object qryManufacturer: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareManufacturer'
      'ORDER BY Description')
    Left = 504
    Top = 89
  end
  object dsManufacturer: TDataSource
    DataSet = qryManufacturer
    Left = 504
    Top = 121
  end
  object qryMaterialType: TFDQuery
    MasterSource = dsType
    MasterFields = 'ID'
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareMaterialType'
      'WHERE MeasureSquareTypeID = :ID'
      'ORDER BY Description')
    Left = 536
    Top = 89
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9
      end>
  end
  object dsMaterialType: TDataSource
    DataSet = qryMaterialType
    Left = 536
    Top = 121
  end
  object qryType: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareType'
      'ORDER BY Description')
    Left = 568
    Top = 89
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 568
    Top = 121
  end
  object qryUOM: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareUOM'
      'ORDER BY Description')
    Left = 200
    Top = 569
  end
  object dsUOM: TDataSource
    DataSet = qryUOM
    Left = 200
    Top = 601
  end
  object qryCalcMethod: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareCalcMethod'
      'ORDER BY Description')
    Left = 232
    Top = 569
  end
  object dsCalcMethod: TDataSource
    DataSet = qryCalcMethod
    Left = 232
    Top = 601
  end
  object qryShape: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareShape'
      'ORDER BY Description')
    Left = 264
    Top = 569
  end
  object dsShape: TDataSource
    DataSet = qryShape
    Left = 264
    Top = 601
  end
  object qryTrade: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareTrade'
      'ORDER BY Description')
    Left = 296
    Top = 569
  end
  object dsTrade: TDataSource
    DataSet = qryTrade
    Left = 296
    Top = 601
  end
  object datCost: TFDQuery
    OnNewRecord = datCostNewRecord
    Connection = dmMeasureSquareProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MeasureSquareProductCost'
      'WHERE ProductID = :ProductID')
    Left = 72
    Top = 553
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCost: TDataSource
    DataSet = datCost
    Left = 72
    Top = 608
  end
  object qryRoom: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ShowroomRoom'
      'ORDER BY Description ')
    Left = 496
    Top = 561
  end
  object qryWall: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ShowroomWall'
      'ORDER BY Description ')
    Left = 528
    Top = 561
  end
  object qrySection: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ShowroomSection'
      'ORDER BY ID ')
    Left = 560
    Top = 561
  end
  object qrySlot: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ShowroomSlot'
      'ORDER BY ID ')
    Left = 592
    Top = 561
  end
  object dsRoom: TDataSource
    DataSet = qryRoom
    Left = 496
    Top = 592
  end
  object dsWall: TDataSource
    DataSet = qryWall
    Left = 528
    Top = 593
  end
  object dsSection: TDataSource
    DataSet = qrySection
    Left = 560
    Top = 593
  end
  object dsSlot: TDataSource
    DataSet = qrySlot
    Left = 592
    Top = 592
  end
  object qryGetColor: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT HexColor '
      'FROM Productline '
      'WHERE ProductLine = :ProductLine')
    Left = 688
    Top = 582
    ParamData = <
      item
        Name = 'PRODUCTLINE'
        DataType = ftString
        ParamType = ptInput
        Value = 'Tile'
      end>
  end
  object qryPath: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID,PL.ProductLine+'#39'/'#39'+T.Description AS Path'
      'FROM MeasureSquareProducts P'
      #9'INNER JOIN PRoductLine PL ON PL.ID = P.ProductLineID'
      #9'INNER JOIN MeasureSquareTrade T ON T.ID = P.TradeID'
      'WHERE P.ID = :ProductID')
    Left = 392
    Top = 614
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 40
      end>
  end
  object qryDesignation: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ShowroomDesignation'
      'ORDER BY Description ')
    Left = 624
    Top = 561
  end
  object dsDesignation: TDataSource
    DataSet = qryDesignation
    Left = 624
    Top = 592
  end
end
