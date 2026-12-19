object frmLocationEdit: TfrmLocationEdit
  Left = 0
  Top = 0
  Caption = 'Hotspot Location Edit'
  ClientHeight = 441
  ClientWidth = 667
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
    Width = 667
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitTop = -6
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
      Images = dmShowroomLocations.ButtonImageList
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
  object pnlHotSpot: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 667
    Height = 58
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Hotspot'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 14
      Top = 24
      Caption = 'Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 50
    end
    object cxLabel2: TcxLabel
      Left = 257
      Top = 24
      Caption = 'X'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 268
    end
    object cxLabel3: TcxLabel
      Left = 339
      Top = 23
      Caption = 'Y'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 350
    end
    object cxLabel4: TcxLabel
      Left = 425
      Top = 24
      Caption = 'Width'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 461
    end
    object cxLabel5: TcxLabel
      Left = 539
      Top = 24
      Caption = 'Height'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 579
    end
    object edtName: TcxDBTextEdit
      Left = 56
      Top = 23
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsHotSpot
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 185
    end
    object edtX: TcxDBCurrencyEdit
      Left = 274
      Top = 23
      DataBinding.DataField = 'X'
      DataBinding.DataSource = dsHotSpot
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 6
      Width = 50
    end
    object edtY: TcxDBCurrencyEdit
      Left = 356
      Top = 23
      DataBinding.DataField = 'Y'
      DataBinding.DataSource = dsHotSpot
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 7
      Width = 50
    end
    object edtWidth: TcxDBCurrencyEdit
      Left = 467
      Top = 23
      DataBinding.DataField = 'Width'
      DataBinding.DataSource = dsHotSpot
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 8
      Width = 50
    end
    object edtHeight: TcxDBCurrencyEdit
      Left = 585
      Top = 23
      DataBinding.DataField = 'Height'
      DataBinding.DataSource = dsHotSpot
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 9
      Width = 50
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 99
    Width = 667
    Height = 342
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Locations'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdLocations: TcxGrid
      Left = 1
      Top = 24
      Width = 659
      Height = 311
      Align = alClient
      TabOrder = 0
      object tvLocations: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsLocations
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'HotSpotID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationsShowroomLocationID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmShowroomLocations.styOddRow
        object tvLocationsHotSpotID: TcxGridDBColumn
          Caption = 'Hot Spot ID'
          DataBinding.FieldName = 'HotSpotID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvLocationsShowroomLocationID: TcxGridDBColumn
          Caption = 'Showroom Location ID'
          DataBinding.FieldName = 'ShowroomLocationID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvLocationsRoom: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'Room'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvLocationsWallDirection: TcxGridDBColumn
          Caption = 'Wall Direction'
          DataBinding.FieldName = 'WallDirection'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvLocationsSection: TcxGridDBColumn
          Caption = 'Section Name'
          DataBinding.FieldName = 'Section'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvLocationsSlot: TcxGridDBColumn
          Caption = 'Slot Name'
          DataBinding.FieldName = 'Slot'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvLocations: TcxGridLevel
        GridView = tvLocations
      end
    end
  end
  object alDB: TActionList
    Images = dmShowroomLocations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 192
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
  end
  object datHotSpot: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ShowroomHotSpot'
      'WHERE HotSpotID = :HotSpotID')
    Left = 192
    Top = 184
    ParamData = <
      item
        Name = 'HOTSPOTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsHotSpot: TDataSource
    DataSet = datHotSpot
    Left = 192
    Top = 240
  end
  object qryLocations: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT HS.*'
      #9',R.Description AS Room'
      #9',D.Description AS WallDirection'
      #9',SS.Description AS Section'
      #9',SLT.Description AS Slot'
      'FROM ShowroomLocationHotSpot HS'
      
        #9'LEFT OUTER JOIN ShowroomLocation SL ON SL.ID = HS.ShowroomLocat' +
        'ionID'
      #9'LEFT OUTER JOIN ShowroomRoom R ON R.ID = SL.RoomID'
      #9'LEFT OUTER JOIN ShowroomWall W ON W.ID = SL.WallID'
      #9'LEFT OUTER JOIN ShowroomDirection D ON D.ID = W.DirectionID'
      #9'LEFT OUTER JOIN ShowroomSection SS ON SS.ID = SL.SectionID'
      #9'LEFT OUTER JOIN ShowroomSlot SLT ON SLT.ID = SL.SlotID'
      'WHERE HS.HotSpotID = :HotSpotID'
      #9'AND HS.ShowroomLocationID <> 0')
    Left = 272
    Top = 184
    ParamData = <
      item
        Name = 'HOTSPOTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 272
    Top = 240
  end
end
