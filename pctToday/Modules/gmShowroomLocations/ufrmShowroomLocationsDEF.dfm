object frmShowroomLocationsDEF: TfrmShowroomLocationsDEF
  Left = 2104
  Top = 53
  Caption = 'Location DEF'
  ClientHeight = 572
  ClientWidth = 857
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
    Width = 857
    Height = 41
    Align = alTop
    TabOrder = 0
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlShowroomLocations: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 857
    Height = 531
    Align = alClient
    Buttons = []
    Caption = 'Manage Locations'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdLocations: TcxGrid
      Left = 1
      Top = 24
      Width = 849
      Height = 500
      Align = alClient
      TabOrder = 0
      object tvLocations: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsLocations
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLocationsID
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLocationsRoomID
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLocationsSectionID
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLocationsSlotID
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLocationsWallID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationsID
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationsRoomID
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationsWallID
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationsSectionID
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationsSlotID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Location'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmShowroomLocations.styOddRow
        object tvLocationsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLocationsRoomID: TcxGridDBColumn
          Caption = 'Room'
          DataBinding.FieldName = 'RoomID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Room'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsRooms
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvLocationsWallID: TcxGridDBColumn
          Caption = 'Wall'
          DataBinding.FieldName = 'WallID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Wall'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWalls
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvLocationsSectionID: TcxGridDBColumn
          Caption = 'Section'
          DataBinding.FieldName = 'SectionID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Section'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSection
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvLocationsSlotID: TcxGridDBColumn
          Caption = 'Slot'
          DataBinding.FieldName = 'SlotID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Slot'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSlots
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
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
    Left = 48
    Top = 112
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
  object dsLocations: TDataSource
    DataSet = datLocations
    Left = 232
    Top = 232
  end
  object datLocations: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',RoomID'
      #9',WallID'
      #9',SectionID'
      #9',SlotID'
      'FROM ShowroomLocation')
    Left = 192
    Top = 233
  end
  object qryRooms: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ROM.ID'
      
        #9',ISNULL(ROM.Description,'#39#39')+'#39' - '#39'+ISNULL(RT.Description,'#39#39') AS ' +
        'Room'
      'FROM ShowroomRoom ROM'
      #9'LEFT OUTER JOIN ShowroomRoomType RT ON RT.ID = ROM.RoomTypeID')
    Left = 472
    Top = 225
  end
  object qryWalls: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT WAL.ID'
      #9',ISNULL(WAL.Name,'#39#39') + '#39' - '#39'+ ISNULL(SD.Description,'#39#39') AS Wall'
      'FROM ShowroomWall WAL'
      #9'LEFT OUTER JOIN ShowroomDirection SD ON SD.ID = WAL.DirectionID')
    Left = 480
    Top = 281
  end
  object qrySections: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SEC.ID'
      
        #9',ISNULL(SD.Description,'#39#39') +'#39' - '#39'+ ISNULL(CAST(SEC.Description ' +
        'AS VARCHAR(10)),'#39#39') +'#39' - '#39'+'
      #9'  ISNULL(CAST(ST.Description AS VARCHAR(10)),'#39#39') AS Section'
      'FROM ShowroomSection SEC'
      
        #9'LEFT OUTER JOIN ShowroomSectionType ST ON ST.ID = SEC.SectionTy' +
        'peID'
      
        #9'LEFT OUTER JOIN ShowroomDesignation SD ON SD.ID = SEC.Designati' +
        'onID')
    Left = 488
    Top = 337
  end
  object qrySlots: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Description AS Slot'
      'FROM ShowroomSlot')
    Left = 488
    Top = 385
  end
  object dsRooms: TDataSource
    DataSet = qryRooms
    Left = 520
    Top = 233
  end
  object dsWalls: TDataSource
    DataSet = qryWalls
    Left = 520
    Top = 281
  end
  object dsSection: TDataSource
    DataSet = qrySections
    Left = 520
    Top = 337
  end
  object dsSlots: TDataSource
    DataSet = qrySlots
    Left = 520
    Top = 385
  end
end
