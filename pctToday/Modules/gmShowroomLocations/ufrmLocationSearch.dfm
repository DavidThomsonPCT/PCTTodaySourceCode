object frmLocationSearch: TfrmLocationSearch
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Search for Location'
  ClientHeight = 738
  ClientWidth = 570
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  Scaled = False
  TextHeight = 13
  object plTop: TPanel
    Left = 0
    Top = 0
    Width = 570
    Height = 41
    Align = alTop
    TabOrder = 0
    object edtSearch: TEdit
      Left = 15
      Top = 8
      Width = 105
      Height = 21
      TabOrder = 0
      OnChange = edtSearchChange
    end
  end
  object plMain: TPanel
    Left = 0
    Top = 41
    Width = 570
    Height = 656
    Align = alClient
    TabOrder = 1
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 568
      Height = 654
      Align = alClient
      TabOrder = 0
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsSearch
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.StyleSheet = GridTableViewStyleSheetDevExpress
        object tvID: TcxGridDBColumn
          Caption = 'Location ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRoomID: TcxGridDBColumn
          DataBinding.FieldName = 'RoomID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvWallID: TcxGridDBColumn
          DataBinding.FieldName = 'WallID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWallName: TcxGridDBColumn
          Caption = 'Wall Direction'
          DataBinding.FieldName = 'WallDirection'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSectionID: TcxGridDBColumn
          DataBinding.FieldName = 'SectionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSectionName: TcxGridDBColumn
          Caption = 'Section Name'
          DataBinding.FieldName = 'SectionName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSlotID: TcxGridDBColumn
          DataBinding.FieldName = 'SlotID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSlotName: TcxGridDBColumn
          Caption = 'Slot Name'
          DataBinding.FieldName = 'SlotName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAssign: TcxGridDBColumn
          DataBinding.FieldName = 'Assign'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 63
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object plBottom: TPanel
    Left = 0
    Top = 697
    Width = 570
    Height = 41
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      570
      41)
    object btnSelect: TButton
      Left = 9
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Assign'
      ImageIndex = 0
      ModalResult = 1
      TabOrder = 0
      OnClick = btnSelectClick
    end
    object btnCancel: TButton
      Left = 472
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Cancel'
      ImageIndex = 0
      ModalResult = 2
      TabOrder = 1
    end
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    OnStateChange = dsSearchStateChange
    Left = 80
    Top = 137
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 176
    Top = 96
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 16247513
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16247513
      TextColor = clBlack
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16247513
      TextColor = clBlack
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 14811135
      TextColor = clBlack
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clNavy
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor]
      Color = 14872561
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 4707838
      TextColor = clBlack
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 12937777
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clWhite
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle11: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 4707838
      TextColor = clBlack
    end
    object cxStyle12: TcxStyle
      AssignedValues = [svColor]
      Color = 15451300
    end
    object cxStyle13: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clNavy
    end
    object cxStyle14: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 12937777
      TextColor = clWhite
    end
    object GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet
      Caption = 'DevExpress'
      Styles.Background = cxStyle1
      Styles.Content = cxStyle2
      Styles.ContentEven = cxStyle3
      Styles.ContentOdd = cxStyle4
      Styles.FilterBox = cxStyle5
      Styles.IncSearch = cxStyle11
      Styles.Footer = cxStyle6
      Styles.Group = cxStyle7
      Styles.GroupByBox = cxStyle8
      Styles.Header = cxStyle9
      Styles.Inactive = cxStyle10
      Styles.Indicator = cxStyle12
      Styles.Preview = cxStyle13
      Styles.Selection = cxStyle14
      BuiltIn = True
    end
  end
  object qrySearch: TFDQuery
    CachedUpdates = True
    Connection = dmShowroomLocations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @LOCATION VARCHAR(20) = :Location'
      ''
      'SET @LOCATION = '#39'%'#39'+@LOCATION+'#39'%'#39
      ''
      'SELECT L.ID'
      #9',L.RoomID, R.Description AS RoomName'
      #9',L.WallID, W.Name AS WallName'
      #9',W.DirectionID, D.Description AS WallDirection'
      #9',L.SectionID, S.Description AS SectionName'
      #9',L.SlotID, SL.Description AS SlotName'
      'FROM ShowroomLocation L'
      #9'LEFT OUTER JOIN ShowroomRoom R ON R.ID = L.RoomID'
      #9'LEFT OUTER JOIN ShowroomWall W ON W.ID = L.WallID'
      #9'LEFT OUTER JOIN ShowroomSection S ON S.ID = L.SectionID'
      #9'LEFT OUTER JOIN ShowroomSlot SL ON SL.ID = L.SlotID'
      #9'LEFT OUTER JOIN ShowroomDirection D ON D.ID = W.DirectionID'
      'WHERE (R.Description LIKE @LOCATION'
      #9'OR W.Name LIKE @LOCATION'
      #9'OR S.Description LIKE @LOCATION'
      #9'OR SL.Description LIKE @LOCATION)'
      '')
    Left = 48
    Top = 137
    ParamData = <
      item
        Name = 'LOCATION'
        DataType = ftString
        ParamType = ptInput
        Value = ''
      end>
    object qrySearchID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object qrySearchRoomID: TIntegerField
      FieldName = 'RoomID'
      Origin = 'RoomID'
      ReadOnly = True
    end
    object qrySearchRoomName: TStringField
      FieldName = 'RoomName'
      Origin = 'RoomName'
      ReadOnly = True
      Size = 50
    end
    object qrySearchWallID: TIntegerField
      FieldName = 'WallID'
      Origin = 'WallID'
      ReadOnly = True
    end
    object qrySearchWallName: TStringField
      FieldName = 'WallName'
      Origin = 'WallName'
      ReadOnly = True
      Size = 150
    end
    object qrySearchDirectionID: TIntegerField
      FieldName = 'DirectionID'
      Origin = 'DirectionID'
      ReadOnly = True
    end
    object qrySearchWallDirection: TStringField
      FieldName = 'WallDirection'
      Origin = 'WallDirection'
      ReadOnly = True
      Size = 150
    end
    object qrySearchSectionID: TIntegerField
      FieldName = 'SectionID'
      Origin = 'SectionID'
      ReadOnly = True
    end
    object qrySearchSectionName: TIntegerField
      FieldName = 'SectionName'
      Origin = 'SectionName'
      ReadOnly = True
    end
    object qrySearchSlotID: TIntegerField
      FieldName = 'SlotID'
      Origin = 'SlotID'
      ReadOnly = True
    end
    object qrySearchSlotName: TBCDField
      FieldName = 'SlotName'
      Origin = 'SlotName'
      ReadOnly = True
      Precision = 10
      Size = 1
    end
    object qrySearchAssign: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Assign'
      ProviderFlags = []
    end
  end
  object cmdAssign: TFDCommand
    Connection = dmShowroomLocations.conMPCS
    Left = 190
    Top = 218
  end
end
