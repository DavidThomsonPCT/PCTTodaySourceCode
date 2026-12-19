object frmDoorProfilesDEF: TfrmDoorProfilesDEF
  Left = 0
  Top = 0
  Caption = 'Door Profiles DEF'
  ClientHeight = 827
  ClientWidth = 1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1084
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.imgList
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
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1084
    Height = 786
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
    ExplicitHeight = 747
    object Label1: TLabel
      Left = 80
      Top = 56
      Width = 135
      Height = 15
      Alignment = taRightJustify
      Caption = 'Production Door Number'
      FocusControl = cxDBTextEdit1
    end
    object Label2: TLabel
      Left = 168
      Top = 85
      Width = 47
      Height = 15
      Alignment = taRightJustify
      Caption = 'Group ID'
    end
    object Label3: TLabel
      Left = 154
      Top = 114
      Width = 61
      Height = 15
      Alignment = taRightJustify
      Caption = 'Door Name'
      FocusControl = cxDBTextEdit2
    end
    object Label4: TLabel
      Left = 155
      Top = 142
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Style Width'
      FocusControl = cxDBTextEdit3
    end
    object Label5: TLabel
      Left = 155
      Top = 172
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Inside Edge'
      FocusControl = cxDBTextEdit4
    end
    object Label6: TLabel
      Left = 145
      Top = 201
      Width = 70
      Height = 15
      Alignment = taRightJustify
      Caption = 'Outside Edge'
      FocusControl = cxDBTextEdit5
    end
    object Label7: TLabel
      Left = 159
      Top = 230
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Panel Type'
      FocusControl = cxDBTextEdit6
    end
    object Label8: TLabel
      Left = 162
      Top = 259
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'Door Type'
      FocusControl = cxDBTextEdit7
    end
    object Label9: TLabel
      Left = 52
      Top = 288
      Width = 163
      Height = 15
      Alignment = taRightJustify
      Caption = 'Standard Overlay Outside Edge'
      FocusControl = cxDBTextEdit8
    end
    object Label10: TLabel
      Left = 25
      Top = 315
      Width = 190
      Height = 15
      Alignment = taRightJustify
      Caption = 'Full Overlay Frameless Outside Edge'
      FocusControl = cxDBTextEdit9
    end
    object Label11: TLabel
      Left = 117
      Top = 346
      Width = 98
      Height = 15
      Alignment = taRightJustify
      Caption = 'Inset Outside Edge'
      FocusControl = cxDBTextEdit10
    end
    object Label12: TLabel
      Left = 573
      Top = 56
      Width = 140
      Height = 15
      Alignment = taRightJustify
      Caption = 'Beaded Inset Outside Edge'
      FocusControl = cxDBTextEdit11
    end
    object Label13: TLabel
      Left = 596
      Top = 85
      Width = 117
      Height = 15
      Alignment = taRightJustify
      Caption = 'G Series Door Number'
      FocusControl = cxDBTextEdit12
    end
    object Label14: TLabel
      Left = 648
      Top = 114
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Drawer Style'
      FocusControl = cxDBTextEdit13
    end
    object Label15: TLabel
      Left = 585
      Top = 143
      Width = 128
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum Door Size WH'
      FocusControl = cxDBTextEdit14
    end
    object Label16: TLabel
      Left = 514
      Top = 172
      Width = 199
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum Solid Drawer Front Size WH'
      FocusControl = cxDBTextEdit15
    end
    object Label17: TLabel
      Left = 478
      Top = 201
      Width = 235
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum DB1 Routed Drawer Front Size WH'
      FocusControl = cxDBTextEdit16
    end
    object Label18: TLabel
      Left = 478
      Top = 230
      Width = 235
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum DB3 Routed Drawer Front Size WH'
      FocusControl = cxDBTextEdit17
    end
    object Label19: TLabel
      Left = 503
      Top = 259
      Width = 210
      Height = 15
      Alignment = taRightJustify
      Caption = 'Minimum 5 Piece Drawer Front Size WH'
      FocusControl = cxDBTextEdit18
    end
    object Label20: TLabel
      Left = 624
      Top = 288
      Width = 89
      Height = 15
      Alignment = taRightJustify
      Caption = 'Changes Actions'
      FocusControl = cxDBTextEdit19
    end
    object Label21: TLabel
      Left = 670
      Top = 317
      Width = 43
      Height = 15
      Alignment = taRightJustify
      Caption = 'Material'
      FocusControl = cxDBTextEdit20
    end
    object Label22: TLabel
      Left = 682
      Top = 346
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Finish'
      FocusControl = cxDBTextEdit21
    end
    object Label23: TLabel
      Left = 181
      Top = 374
      Width = 34
      Height = 15
      Alignment = taRightJustify
      Caption = 'Profile'
    end
    object Label24: TLabel
      Left = 133
      Top = 28
      Width = 82
      Height = 15
      Alignment = taRightJustify
      Caption = 'Door Link Value'
      FocusControl = cxDBTextEdit1
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 221
      Top = 53
      DataBinding.DataField = 'ProductionDoorNumber'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 75
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 221
      Top = 111
      DataBinding.DataField = 'DoorName'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 1
      Width = 150
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 221
      Top = 140
      DataBinding.DataField = 'StyleWidth'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 75
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 221
      Top = 169
      DataBinding.DataField = 'InsideEdge'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 75
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 221
      Top = 198
      DataBinding.DataField = 'OutsideEdge'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 75
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 221
      Top = 227
      DataBinding.DataField = 'PanelType'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 5
      Width = 150
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 221
      Top = 256
      DataBinding.DataField = 'DoorType'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 6
      Width = 150
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 221
      Top = 285
      DataBinding.DataField = 'StandardOverlayOutsideEdge'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 75
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 221
      Top = 314
      DataBinding.DataField = 'FullOverlayFramelessOutsideEdge'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 75
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 221
      Top = 343
      DataBinding.DataField = 'InsetOutsideEdge'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 75
    end
    object cxDBTextEdit11: TcxDBTextEdit
      Left = 719
      Top = 53
      DataBinding.DataField = 'BeadedInsetOutsideEdge'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 75
    end
    object cxDBTextEdit12: TcxDBTextEdit
      Left = 719
      Top = 82
      DataBinding.DataField = 'GSeriesDoorNumber'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 75
    end
    object cxDBTextEdit13: TcxDBTextEdit
      Left = 719
      Top = 111
      DataBinding.DataField = 'DrawerStyle'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 12
      Width = 121
    end
    object cxDBTextEdit14: TcxDBTextEdit
      Left = 719
      Top = 140
      DataBinding.DataField = 'MinimumDoorSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 75
    end
    object cxDBTextEdit15: TcxDBTextEdit
      Left = 719
      Top = 169
      DataBinding.DataField = 'MinimumSolidDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 75
    end
    object cxDBTextEdit16: TcxDBTextEdit
      Left = 719
      Top = 198
      DataBinding.DataField = 'MinimumDB1RoutedDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 75
    end
    object cxDBTextEdit17: TcxDBTextEdit
      Left = 719
      Top = 227
      DataBinding.DataField = 'MinimumDB3RoutedDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 16
      Width = 75
    end
    object cxDBTextEdit18: TcxDBTextEdit
      Left = 719
      Top = 256
      DataBinding.DataField = 'Minimum5PieceDrawerFrontSizeWH'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      TabOrder = 17
      Width = 75
    end
    object cxDBTextEdit19: TcxDBTextEdit
      Left = 719
      Top = 285
      DataBinding.DataField = 'ChangesActions'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 18
      Width = 121
    end
    object cxDBTextEdit20: TcxDBTextEdit
      Left = 719
      Top = 314
      DataBinding.DataField = 'Material'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 19
      Width = 150
    end
    object cxDBTextEdit21: TcxDBTextEdit
      Left = 719
      Top = 343
      DataBinding.DataField = 'Finish'
      DataBinding.DataSource = dsDoorProfile
      TabOrder = 20
      Width = 150
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 221
      Top = 82
      DataBinding.DataField = 'GroupID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 21
      Width = 75
    end
    object cxDBImage1: TcxDBImage
      Left = 221
      Top = 372
      DataBinding.DataField = 'Profile'
      DataBinding.DataSource = dsDoorProfile
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 22
      ZoomingOptions.ShowZoomTrackBar = True
      Height = 376
      Width = 648
    end
    object cbCabwareDoorNumberID: TcxDBLookupComboBox
      Left = 221
      Top = 24
      Hint = 'Options Pricing Door Link Value'
      DataBinding.DataField = 'CabwareDoorNumberID'
      DataBinding.DataSource = dsDoorProfile
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'DoorLinkValue'
      Properties.ListColumns = <
        item
          FieldName = 'Terminology'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsOPDoors
      TabOrder = 23
      Width = 145
    end
  end
  object alDB: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = alDBUpdate
    Left = 320
    Top = 24
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Hint = 'New Door Profile'
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Category = 'DBAction'
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsDoorProfile: TDataSource
    DataSet = datDoorProfile
    Left = 472
    Top = 88
  end
  object datDoorProfile: TFDQuery
    BeforePost = datDoorProfileBeforePost
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CustomFinishesDoorsProfiles'
      'WHERE CabwareDoorNumberID = :CabwareDoorNumberID')
    Left = 440
    Top = 88
    ParamData = <
      item
        Name = 'CABWAREDOORNUMBERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datDoorProfileCabwareDoorNumberID: TIntegerField
      FieldName = 'CabwareDoorNumberID'
      Origin = 'CabwareDoorNumberID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datDoorProfileProductionDoorNumber: TWideStringField
      FieldName = 'ProductionDoorNumber'
      Origin = 'ProductionDoorNumber'
      Size = 50
    end
    object datDoorProfileGroupID: TIntegerField
      FieldName = 'GroupID'
      Origin = 'GroupID'
    end
    object datDoorProfileDoorName: TWideStringField
      FieldName = 'DoorName'
      Origin = 'DoorName'
      Size = 50
    end
    object datDoorProfileStyleWidth: TWideStringField
      FieldName = 'StyleWidth'
      Origin = 'StyleWidth'
      Size = 50
    end
    object datDoorProfileInsideEdge: TWideStringField
      FieldName = 'InsideEdge'
      Origin = 'InsideEdge'
      Size = 50
    end
    object datDoorProfileOutsideEdge: TWideStringField
      FieldName = 'OutsideEdge'
      Origin = 'OutsideEdge'
      Size = 50
    end
    object datDoorProfilePanelType: TWideStringField
      FieldName = 'PanelType'
      Origin = 'PanelType'
      Size = 50
    end
    object datDoorProfileDoorType: TWideStringField
      FieldName = 'DoorType'
      Origin = 'DoorType'
      Size = 50
    end
    object datDoorProfileStandardOverlayOutsideEdge: TWideStringField
      FieldName = 'StandardOverlayoutsideEdge'
      Origin = 'StandardOverlayoutsideEdge'
      Size = 50
    end
    object datDoorProfileFullOverlayFramelessoutsideEdge: TWideStringField
      FieldName = 'FullOverlayFramelessoutsideEdge'
      Origin = 'FullOverlayFramelessoutsideEdge'
      Size = 50
    end
    object datDoorProfileInsetoutsideEdge: TWideStringField
      FieldName = 'InsetoutsideEdge'
      Origin = 'InsetoutsideEdge'
      Size = 50
    end
    object datDoorProfileBeadedInsetoutsideEdge: TWideStringField
      FieldName = 'BeadedInsetoutsideEdge'
      Origin = 'BeadedInsetoutsideEdge'
      Size = 50
    end
    object datDoorProfileGSeriesDoorNumber: TWideStringField
      FieldName = 'GSeriesDoorNumber'
      Origin = 'GSeriesDoorNumber'
      Size = 50
    end
    object datDoorProfileDrawerStyle: TWideStringField
      FieldName = 'DrawerStyle'
      Origin = 'DrawerStyle'
      Size = 50
    end
    object datDoorProfileMinimumDoorSizeWH: TWideStringField
      FieldName = 'MinimumDoorSizeWH'
      Origin = 'MinimumDoorSizeWH'
      Size = 50
    end
    object datDoorProfileMinimumSolidDrawerFrontSizeWH: TWideStringField
      FieldName = 'MinimumSolidDrawerFrontSizeWH'
      Origin = 'MinimumSolidDrawerFrontSizeWH'
      Size = 50
    end
    object datDoorProfileMinimumDB1RoutedDrawerFrontSizeWH: TWideStringField
      FieldName = 'MinimumDB1RoutedDrawerFrontSizeWH'
      Origin = 'MinimumDB1RoutedDrawerFrontSizeWH'
      Size = 50
    end
    object datDoorProfileMinimumDB3RoutedDrawerFrontSizeWH: TWideStringField
      FieldName = 'MinimumDB3RoutedDrawerFrontSizeWH'
      Origin = 'MinimumDB3RoutedDrawerFrontSizeWH'
      Size = 50
    end
    object datDoorProfileMinimum5PieceDrawerFrontSizeWH: TWideStringField
      FieldName = 'Minimum5PieceDrawerFrontSizeWH'
      Origin = 'Minimum5PieceDrawerFrontSizeWH'
      Size = 50
    end
    object datDoorProfileChangesActions: TWideStringField
      FieldName = 'ChangesActions'
      Origin = 'ChangesActions'
      Size = 150
    end
    object datDoorProfileMaterial: TWideStringField
      FieldName = 'Material'
      Origin = 'Material'
      Size = 50
    end
    object datDoorProfileFinish: TWideStringField
      FieldName = 'Finish'
      Origin = 'Finish'
      Size = 50
    end
    object datDoorProfileProfile: TBlobField
      FieldName = 'Profile'
      Origin = 'Profile'
      Size = 2147483647
    end
  end
  object qryOPDoors: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      'SELECT  *'
      'FROM OptionsPricing'
      'WHERE DoorLinkValue IS NOT NULL')
    Left = 480
    Top = 529
  end
  object dsOPDoors: TDataSource
    DataSet = qryOPDoors
    Left = 528
    Top = 529
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      'SELECT COUNT(*) AS FoundCount'
      'FROM CustomFinishesDoorsProfiles'
      'WHERE CabwareDoorNumberID = :DoorLinkValue')
    Left = 432
    Top = 161
    ParamData = <
      item
        Name = 'DOORLINKVALUE'
        ParamType = ptInput
      end>
  end
end
