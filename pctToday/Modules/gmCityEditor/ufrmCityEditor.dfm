object frmCityEditor: TfrmCityEditor
  Left = 926
  Top = 233
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'City Editor (Admin)'
  ClientHeight = 390
  ClientWidth = 450
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 450
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCities.ButtonImageList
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
      object ToolButton2: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlCity: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 450
    Height = 349
    Align = alClient
    Buttons = []
    Caption = 'City'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitHeight = 326
    object Label1: TLabel
      Left = 88
      Top = 26
      Width = 21
      Height = 15
      Caption = 'City'
    end
    object Label2: TLabel
      Left = 70
      Top = 53
      Width = 39
      Height = 15
      Caption = 'County'
    end
    object Label3: TLabel
      Left = 72
      Top = 80
      Width = 37
      Height = 15
      Caption = 'Region'
    end
    object Label4: TLabel
      Left = 49
      Top = 107
      Width = 60
      Height = 15
      Caption = 'Sub Region'
    end
    object Label5: TLabel
      Left = 22
      Top = 162
      Width = 87
      Height = 15
      Caption = 'Miles from Shop'
    end
    object Label6: TLabel
      Left = 27
      Top = 189
      Width = 82
      Height = 15
      Caption = 'Delivery Region'
    end
    object Label7: TLabel
      Left = 78
      Top = 248
      Width = 31
      Height = 15
      Caption = 'Notes'
    end
    object Label8: TLabel
      Left = 48
      Top = 135
      Width = 61
      Height = 15
      Caption = 'PDS Region'
    end
    object Label9: TLabel
      Left = 27
      Top = 219
      Width = 72
      Height = 15
      Caption = 'Sales Territory'
    end
    object edtCity: TcxDBTextEdit
      Left = 115
      Top = 23
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 200
    end
    object edtCounty: TcxDBTextEdit
      Left = 115
      Top = 52
      DataBinding.DataField = 'County'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 201
    end
    object edtSubRegion: TcxDBTextEdit
      Left = 115
      Top = 106
      DataBinding.DataField = 'Sub_Region'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 201
    end
    object edtPDSRegion: TcxDBCurrencyEdit
      Left = 115
      Top = 133
      DataBinding.DataField = 'PDSRegion'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 4
      Width = 65
    end
    object edtMilesFromShop: TcxDBCurrencyEdit
      Left = 115
      Top = 160
      DataBinding.DataField = 'Miles_From_Shop'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = '0.0'
      TabOrder = 5
      Width = 65
    end
    object edtDeliveryRegion: TcxDBCurrencyEdit
      Left = 115
      Top = 187
      DataBinding.DataField = 'Delivery_Region'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 6
      Width = 65
    end
    object mNotes: TcxDBMemo
      Left = 115
      Top = 245
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsCities
      TabOrder = 7
      Height = 89
      Width = 201
    end
    object cbRegion: TcxDBComboBox
      Left = 115
      Top = 81
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        ''
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7')
      TabOrder = 2
      Width = 65
    end
    object cbSalesTerritories: TcxDBLookupComboBox
      Left = 115
      Top = 216
      DataBinding.DataField = 'SalesTerritoryID'
      DataBinding.DataSource = dsCities
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SalesTerritory'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesTerritories
      TabOrder = 8
      Width = 201
    end
  end
  object dsCities: TDataSource
    DataSet = datCities
    Left = 260
    Top = 191
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 208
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
      Caption = 'New City'
      Hint = 'Add a New City'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object qryCityFound: TFDQuery
    Connection = dmCities.conMPSC
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS CityFound'
      'FROM Cities'
      'WHERE City = :City')
    Left = 376
    Top = 105
    ParamData = <
      item
        Name = 'CITY'
        ParamType = ptInput
      end>
  end
  object datCities: TFDQuery
    BeforePost = datCitiesBeforePost
    Connection = dmCities.conMPSC
    SQL.Strings = (
      'SELECT * '
      'FROM Cities'
      'WHERE City = :City')
    Left = 328
    Top = 201
    ParamData = <
      item
        Name = 'CITY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySalesTerritories: TFDQuery
    Connection = dmCities.conMPSC
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SalesTerritories'
      'ORDER BY SalesTerritory')
    Left = 360
    Top = 273
  end
  object dsSalesTerritories: TDataSource
    DataSet = qrySalesTerritories
    Left = 392
    Top = 273
  end
end
