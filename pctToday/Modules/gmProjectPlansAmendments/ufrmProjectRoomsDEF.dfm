object frmProjectRoomsDEF: TfrmProjectRoomsDEF
  Left = 0
  Top = 0
  Caption = 'Project Room Name'
  ClientHeight = 414
  ClientWidth = 563
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 563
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
      Images = dmProjectPlansAmendments.ButtonImageList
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
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 563
    Height = 373
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdProjectRooms: TcxGrid
      Left = 1
      Top = 1
      Width = 561
      Height = 371
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvProjectRooms: TcxGridDBTableView
        DataController.DataSource = dsProjectRooms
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
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        Styles.Header = dmProjectPlansAmendments.styBold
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
        object tvProjectRoomsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProjectRoomsDescription: TcxGridDBColumn
          Caption = 'Project Room Name'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 260
        end
        object tvProjectRoomsCompanyRoomID: TcxGridDBColumn
          Caption = 'Company Room Name'
          DataBinding.FieldName = 'CompanyRoomID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCompanyRooms
          HeaderAlignmentHorz = taCenter
          Width = 260
        end
      end
      object lvProjectRooms: TcxGridLevel
        GridView = tvProjectRooms
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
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
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsProjectRooms: TDataSource
    DataSet = datProjectRooms
    Left = 152
    Top = 248
  end
  object datProjectRooms: TFDQuery
    BeforePost = datProjectRoomsBeforePost
    OnNewRecord = datProjectRoomsNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.ProjectRooms'
      'WHERE ProjectID = :ProjectID'
      'ORDER BY Description ')
    Left = 152
    Top = 193
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS RoomCount '
      'FROM CompanyOptions.dbo.ProjectRooms'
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
  object qryCompanyRooms: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM CompanyOptions.dbo.Rooms'
      'ORDER BY Description')
    Left = 416
    Top = 217
  end
  object dsCompanyRooms: TDataSource
    DataSet = qryCompanyRooms
    Left = 416
    Top = 273
  end
  object MainMenu1: TMainMenu
    Left = 264
    Top = 129
    object Modules1: TMenuItem
      Caption = 'Modules'
      object RoomTypes1: TMenuItem
        Caption = 'Room Types'
        OnClick = RoomTypes1Click
      end
    end
  end
end
