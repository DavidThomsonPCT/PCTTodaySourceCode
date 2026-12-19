object frmSSShowroomLocations: TfrmSSShowroomLocations
  Left = 0
  Top = 0
  Caption = 'Solid Surface Showroom Locations'
  ClientHeight = 303
  ClientWidth = 488
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlLocation: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 488
    Height = 303
    Align = alClient
    Buttons = []
    Caption = 'Showroom Location'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 484
    ExplicitHeight = 302
    object grdLocations: TcxGrid
      Left = 1
      Top = 24
      Width = 480
      Height = 272
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 476
      ExplicitHeight = 271
      object tvLocations: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsLocations
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmSSProducts.styOddRow
        object tvLocationsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLocationsRoom: TcxGridDBColumn
          DataBinding.FieldName = 'Room'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvLocationsWall: TcxGridDBColumn
          Caption = 'Wall'
          DataBinding.FieldName = 'WallDirection'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvLocationsSection: TcxGridDBColumn
          DataBinding.FieldName = 'Section'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvLocationsDesignation: TcxGridDBColumn
          DataBinding.FieldName = 'Designation'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvLocationsSlot: TcxGridDBColumn
          DataBinding.FieldName = 'Slot'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
      end
      object lvLocations: TcxGridLevel
        GridView = tvLocations
      end
    end
  end
  object qryLocations: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' SL.ID'
      #9',SR.Description AS Room'
      #9',SW.Name AS Wall'
      #9',SDR.Description AS WallDirection'
      #9',SS.Description AS Section'
      #9',SD.Description AS Designation'
      #9',SLT.Description AS Slot'
      'FROM SSProducts P'
      #9'INNER JOIN SSSKUs S ON S.ProductID = P.ID'
      
        #9'INNER JOIN PLSKULocation PLL ON PLL.SKUID = S.ID AND PLL.Produc' +
        'tLineID = 3'
      #9'LEFT OUTER JOIN ShowroomLocation SL ON SL.ID = PLL.LocationID'
      #9'LEFT OUTER JOIN ShowroomRoom SR ON SR.ID = SL.RoomID'
      #9'LEFT OUTER JOIN ShowroomWall SW ON SW.ID = SL.WallID'
      
        #9'LEFT OUTER JOIN ShowroomDirection SDR ON SDR.ID = SW.DirectionI' +
        'D'
      #9'LEFT OUTER JOIN ShowroomSection SS ON SS.ID = SL.SectionID'
      
        #9'LEFT OUTER JOIN ShowroomDesignation SD ON SD.ID = SS.Designatio' +
        'nID'
      #9'LEFT OUTER JOIN ShowroomSlot SLT ON SLT.ID = SL.SlotID'
      'WHERE P.ID = :ProductID')
    Left = 129
    Top = 97
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 129
    Top = 147
  end
end
