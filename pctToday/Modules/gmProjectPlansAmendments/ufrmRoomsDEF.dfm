object frmRoomsDEF: TfrmRoomsDEF
  Left = 0
  Top = 0
  Caption = 'Company Rooms DEF'
  ClientHeight = 414
  ClientWidth = 415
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
    Width = 415
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmCompanyOptions.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acPost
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
    object btnRoomTypes: TcxButton
      Left = 296
      Top = 10
      Width = 81
      Height = 25
      Caption = 'Room Types'
      TabOrder = 1
      OnClick = btnRoomTypesClick
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 415
    Height = 373
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 298
    object grdProjectRooms: TcxGrid
      Left = 1
      Top = 1
      Width = 413
      Height = 371
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 296
      object tvProjectRooms: TcxGridDBTableView
        DataController.DataSource = dsRooms
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProjectRoomsDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Room Name'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCompanyOptions.styOddRow
        Styles.Header = dmCompanyOptions.styBold
        OnCustomDrawColumnHeader = tvProjectRoomsCustomDrawColumnHeader
        object tvProjectRoomsID: TcxGridDBColumn
          Caption = 'Location ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvProjectRoomsDescription: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 262
        end
        object tvProjectRoomsRoomTypeID: TcxGridDBColumn
          Caption = 'Room Type'
          DataBinding.FieldName = 'RoomTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsRoomTypes
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
      end
      object lvProjectRooms: TcxGridLevel
        GridView = tvProjectRooms
      end
    end
  end
  object alDB: TActionList
    Images = dmCompanyOptions.imgList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 120
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acPost: TAction
      Category = 'DBAction'
      Caption = '&Post'
      Hint = 'Post all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 11
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsRooms: TDataSource
    DataSet = datRooms
    Left = 152
    Top = 248
  end
  object datRooms: TFDQuery
    BeforePost = datRoomsBeforePost
    Connection = dmCompanyOptions.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      #9',RoomTypeID'
      'FROM CompanyOptions.dbo.Rooms'
      'ORDER BY Description')
    Left = 152
    Top = 193
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS RoomCount '
      'FROM CompanyOptions.dbo.Rooms'
      'WHERE Description = :Description')
    Left = 88
    Top = 153
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRoomTypes: TFDQuery
    Connection = dmCompanyOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM CompanyOptions.dbo.RoomTypes'
      'ORDER BY Description')
    Left = 280
    Top = 161
  end
  object dsRoomTypes: TDataSource
    DataSet = qryRoomTypes
    Left = 280
    Top = 217
  end
end
