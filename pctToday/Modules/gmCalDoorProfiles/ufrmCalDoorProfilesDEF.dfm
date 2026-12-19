object frmCalDoorProfilesDEF: TfrmCalDoorProfilesDEF
  Left = 0
  Top = 0
  Caption = 'Door Profiles DEF'
  ClientHeight = 624
  ClientWidth = 1235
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1235
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 125
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmCalDoorProfiles.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 86
        Top = 0
        Action = acNew
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1235
    Height = 583
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Door Profile'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label3: TLabel
      Left = 54
      Top = 53
      Width = 61
      Height = 15
      Alignment = taRightJustify
      Caption = 'Door Name'
      FocusControl = edtDoorName
    end
    object Label4: TLabel
      Left = 62
      Top = 169
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'Style Sizes'
    end
    object Label5: TLabel
      Left = 475
      Top = 25
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Inside Edge'
    end
    object Label6: TLabel
      Left = 465
      Top = 54
      Width = 70
      Height = 15
      Alignment = taRightJustify
      Caption = 'Outside Edge'
    end
    object Label9: TLabel
      Left = 372
      Top = 83
      Width = 163
      Height = 15
      Alignment = taRightJustify
      Caption = 'Standard Overlay Outside Edge'
    end
    object Label10: TLabel
      Left = 345
      Top = 112
      Width = 190
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Overlay Frameless Outside Edge'
    end
    object Label11: TLabel
      Left = 437
      Top = 141
      Width = 98
      Height = 15
      Alignment = taRightJustify
      Caption = 'Inset Outside Edge'
    end
    object Label12: TLabel
      Left = 395
      Top = 170
      Width = 140
      Height = 15
      Alignment = taRightJustify
      Caption = 'Beaded Inset Outside Edge'
    end
    object Label13: TLabel
      Left = 900
      Top = 25
      Width = 117
      Height = 15
      Alignment = taRightJustify
      Caption = 'G Series Door Number'
      FocusControl = edtGSeriesDoorNumber
    end
    object Label14: TLabel
      Left = 952
      Top = 54
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Drawer Style'
      FocusControl = edtDrawerStyle
    end
    object Label15: TLabel
      Left = 889
      Top = 83
      Width = 128
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum Door Size WH'
      FocusControl = edtMinimumDoorSizeWH
    end
    object Label16: TLabel
      Left = 818
      Top = 112
      Width = 199
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum Solid Drawer Front Size WH'
      FocusControl = edtMinimumSolidDrawerFrontSizeWH
    end
    object Label17: TLabel
      Left = 782
      Top = 141
      Width = 235
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum DB1 Routed Drawer Front Size WH'
      FocusControl = edtMinimumDB1RoutedDrawerFrontSizeWH
    end
    object Label18: TLabel
      Left = 782
      Top = 170
      Width = 235
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum DB3 Routed Drawer Front Size WH'
      FocusControl = edtMinimumDB3RoutedDrawerFrontSizeWH
    end
    object Label19: TLabel
      Left = 807
      Top = 199
      Width = 210
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum 5 Piece Drawer Front Size WH'
      FocusControl = edtMinimum5PieceDrawerFrontSizeWH
    end
    object Label23: TLabel
      Left = 782
      Top = 249
      Width = 34
      Height = 15
      Alignment = taRightJustify
      Caption = 'Profile'
    end
    object Label1: TLabel
      Left = 46
      Top = 82
      Width = 69
      Height = 15
      Alignment = taRightJustify
      Caption = 'Construction'
      FocusControl = edtDoorName
    end
    object Label2: TLabel
      Left = 86
      Top = 111
      Width = 29
      Height = 15
      Alignment = taRightJustify
      Caption = 'Panel'
      FocusControl = edtDoorName
    end
    object Label20: TLabel
      Left = 53
      Top = 140
      Width = 62
      Height = 15
      Alignment = taRightJustify
      Caption = 'Panel Detail'
      FocusControl = edtDoorName
    end
    object Label7: TLabel
      Left = 21
      Top = 227
      Width = 94
      Height = 15
      Alignment = taRightJustify
      Caption = 'Applied Moldings'
    end
    object Label8: TLabel
      Left = 68
      Top = 197
      Width = 47
      Height = 15
      Alignment = taRightJustify
      Caption = 'Rail Sizes'
    end
    object Label21: TLabel
      Left = 42
      Top = 25
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Door Number'
    end
    object edtDoorName: TcxDBTextEdit
      Left = 121
      Top = 49
      DataBinding.DataField = 'DoorName'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 200
    end
    object edtGSeriesDoorNumber: TcxDBTextEdit
      Left = 1023
      Top = 22
      DataBinding.DataField = 'GSeriesDoorNumber'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 150
    end
    object edtDrawerStyle: TcxDBTextEdit
      Left = 1023
      Top = 51
      DataBinding.DataField = 'DrawerStyle'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 150
    end
    object edtMinimumDoorSizeWH: TcxDBTextEdit
      Left = 1023
      Top = 80
      DataBinding.DataField = 'MinimumDoorSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 150
    end
    object edtMinimumSolidDrawerFrontSizeWH: TcxDBTextEdit
      Left = 1023
      Top = 109
      DataBinding.DataField = 'MinimumSolidDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 150
    end
    object edtMinimumDB1RoutedDrawerFrontSizeWH: TcxDBTextEdit
      Left = 1023
      Top = 138
      DataBinding.DataField = 'MinimumDB1RoutedDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 150
    end
    object edtMinimumDB3RoutedDrawerFrontSizeWH: TcxDBTextEdit
      Left = 1023
      Top = 167
      DataBinding.DataField = 'MinimumDB3RoutedDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 150
    end
    object edtMinimum5PieceDrawerFrontSizeWH: TcxDBTextEdit
      Left = 1023
      Top = 196
      DataBinding.DataField = 'Minimum5PieceDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 150
    end
    object cxDBImage1: TcxDBImage
      Left = 782
      Top = 270
      DataBinding.DataField = 'Profile'
      DataBinding.DataSource = dsDoorProfile
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 9
      ZoomingOptions.ShowZoomTrackBar = True
      Height = 280
      Width = 280
    end
    object cbConstructionID: TcxDBLookupComboBox
      Left = 121
      Top = 78
      DataBinding.DataField = 'ConstructionID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsConstructions
      TabOrder = 10
      Width = 200
    end
    object cbPanelID: TcxDBLookupComboBox
      Left = 121
      Top = 107
      DataBinding.DataField = 'PanelID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPanels
      TabOrder = 11
      Width = 200
    end
    object cbPanelDetailID: TcxDBLookupComboBox
      Left = 121
      Top = 136
      DataBinding.DataField = 'PanelDetailID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPanelDetails
      TabOrder = 12
      Width = 200
    end
    object cbStyleSizeID: TcxDBLookupComboBox
      Left = 121
      Top = 165
      DataBinding.DataField = 'StyleSizeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStyleSizes
      TabOrder = 13
      Width = 200
    end
    object cbAppliedMoldingID: TcxDBLookupComboBox
      Left = 121
      Top = 223
      DataBinding.DataField = 'AppliedMoldingID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAppliedMoldings
      TabOrder = 15
      Width = 200
    end
    object cbInsideEdgeID: TcxDBLookupComboBox
      Left = 541
      Top = 21
      DataBinding.DataField = 'InsideEdgeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsInsideEdges
      TabOrder = 16
      Width = 200
    end
    object cbOutsideEdgeID: TcxDBLookupComboBox
      Left = 541
      Top = 50
      DataBinding.DataField = 'OutsideEdgeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOutsideEdges
      TabOrder = 17
      Width = 200
    end
    object cbStandardOverlayOutsideEdgeID: TcxDBLookupComboBox
      Left = 541
      Top = 79
      DataBinding.DataField = 'StandardOverlayOutsideEdgeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOutsideEdges
      TabOrder = 18
      Width = 200
    end
    object cbFullOverlayFramelessOutsideEdgeID: TcxDBLookupComboBox
      Left = 541
      Top = 108
      DataBinding.DataField = 'FullOverlayFramelessOutsideEdgeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOutsideEdges
      TabOrder = 19
      Width = 200
    end
    object cbInsetOutsideEdgeID: TcxDBLookupComboBox
      Left = 541
      Top = 137
      DataBinding.DataField = 'InsetOutsideEdgeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOutsideEdges
      TabOrder = 20
      Width = 200
    end
    object cbBeadedInsetOutsideEdgeID: TcxDBLookupComboBox
      Left = 541
      Top = 166
      DataBinding.DataField = 'BeadedInsetOutsideEdgeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOutsideEdges
      TabOrder = 21
      Width = 200
    end
    object grdPrices: TcxGrid
      Left = 212
      Top = 294
      Width = 279
      Height = 265
      TabOrder = 22
      object tvPrices: TcxGridDBTableView
        DataController.DataSource = dsPrices
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProfileID;WoodTypeID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        NewItemRow.InfoText = 'Click here to add a new Price'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCalDoorProfiles.styOddRow
        Styles.Header = dmCalDoorProfiles.styBold
        object tvPricesProfileID: TcxGridDBColumn
          DataBinding.FieldName = 'ProfileID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricesWoodTypeID: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'WoodTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWoodTypes
          HeaderAlignmentHorz = taCenter
          Width = 151
        end
        object tvPricesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object lvPrices: TcxGridLevel
        GridView = tvPrices
      end
    end
    object Panel1: TPanel
      Left = 211
      Top = 270
      Width = 280
      Height = 25
      BevelInner = bvLowered
      Caption = 'Caldoor Pricing   '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 23
    end
    object cbRailSizeID: TcxDBLookupComboBox
      Left = 121
      Top = 194
      DataBinding.DataField = 'RailSizeID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRailSizes
      TabOrder = 14
      Width = 200
    end
    object edtDoorNumber: TcxDBCurrencyEdit
      Left = 121
      Top = 21
      DataBinding.DataField = 'DoorNumber'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 0
      Width = 75
    end
  end
  object alDB: TActionList
    Images = dmCalDoorProfiles.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 8
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Hint = 'New Door Profile'
      ImageIndex = 2
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Category = 'DBAction'
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsDoorProfile: TDataSource
    DataSet = datDoorProfile
    Left = 48
    Top = 136
  end
  object datDoorProfile: TFDQuery
    AfterOpen = datDoorProfileAfterOpen
    Connection = dmCalDoorProfiles.conMPCS
    SQL.Strings = (
      'SELECT CDP.*'
      'FROM CalDoorProfiles CDP'
      'WHERE CDP.ID =  :ID'
      '')
    Left = 48
    Top = 80
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    SQL.Strings = (
      'SELECT COUNT(*) AS FoundCount'
      'FROM CustomFinishesDoorsProfiles'
      'WHERE CabwareDoorNumberID = :DoorLinkValue')
    Left = 512
    Top = 89
    ParamData = <
      item
        Name = 'DOORLINKVALUE'
        ParamType = ptInput
      end>
  end
  object qryConstructions: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorConstructions'
      'ORDER BY Description')
    Left = 528
    Top = 321
  end
  object dsConstructions: TDataSource
    DataSet = qryConstructions
    Left = 560
    Top = 321
  end
  object qryPanels: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorPanels'
      'ORDER BY Description')
    Left = 528
    Top = 377
  end
  object dsPanels: TDataSource
    DataSet = qryPanels
    Left = 560
    Top = 377
  end
  object qryPanelDetails: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorPanelDetails'
      'ORDER BY Description')
    Left = 528
    Top = 433
  end
  object dsPanelDetails: TDataSource
    DataSet = qryPanelDetails
    Left = 560
    Top = 433
  end
  object qryStyleSizes: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorStyleSizes'
      'ORDER BY Description')
    Left = 528
    Top = 489
  end
  object dsStyleSizes: TDataSource
    DataSet = qryStyleSizes
    Left = 560
    Top = 489
  end
  object qryAppliedMoldings: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorAppliedMoldings'
      'ORDER BY Description')
    Left = 528
    Top = 545
  end
  object dsAppliedMoldings: TDataSource
    DataSet = qryAppliedMoldings
    Left = 560
    Top = 545
  end
  object qryInsideEdges: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorInsideEdges'
      'ORDER BY Description')
    Left = 624
    Top = 513
  end
  object dsInsideEdges: TDataSource
    DataSet = qryInsideEdges
    Left = 656
    Top = 513
  end
  object qryOutsideEdges: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorOutsideEdges'
      'ORDER BY Description')
    Left = 632
    Top = 441
  end
  object dsOutsideEdges: TDataSource
    DataSet = qryOutsideEdges
    Left = 672
    Top = 441
  end
  object datPrices: TFDQuery
    OnNewRecord = datPricesNewRecord
    Connection = dmCalDoorProfiles.conMPCS
    SQL.Strings = (
      'SELECT ProfileID'
      '    ,WoodTypeID'
      '    ,Price'
      'FROM CalDoorProfilePrices'
      'WHERE ProfileID = :ID')
    Left = 152
    Top = 441
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPrices: TDataSource
    DataSet = datPrices
    Left = 184
    Top = 441
  end
  object qryWoodTypes: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM CalDoorWoodTypes'
      'ORDER BY Description'
      '')
    Left = 376
    Top = 441
  end
  object dsWoodTypes: TDataSource
    DataSet = qryWoodTypes
    Left = 408
    Top = 441
  end
  object qryRailSizes: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorRailSizes'
      'ORDER BY Description')
    Left = 648
    Top = 369
  end
  object dsRailSizes: TDataSource
    DataSet = qryRailSizes
    Left = 680
    Top = 369
  end
end
