object frmRoomLocationsDEF: TfrmRoomLocationsDEF
  Left = 0
  Top = 0
  Caption = 'Room Location Types'
  ClientHeight = 414
  ClientWidth = 298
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
    Width = 298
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
    Width = 298
    Height = 373
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdRoomLocations: TcxGrid
      Left = 1
      Top = 1
      Width = 296
      Height = 371
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvRoomLocations: TcxGridDBTableView
        DataController.DataSource = dsRoomLocations
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvRoomLocationsDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Room Location'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
        Styles.Header = dmProjectPlansAmendments.styBold
        OnCustomDrawColumnHeader = tvRoomLocationsCustomDrawColumnHeader
        object tvRoomLocationsID: TcxGridDBColumn
          Caption = 'Location ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvRoomLocationsDescription: TcxGridDBColumn
          Caption = 'Room Locations'
          DataBinding.FieldName = 'Description'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 262
        end
      end
      object lvRoomLocations: TcxGridLevel
        GridView = tvRoomLocations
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
  object dsRoomLocations: TDataSource
    DataSet = datRoomLocations
    Left = 152
    Top = 256
  end
  object datRoomLocations: TFDQuery
    BeforePost = datRoomLocationsBeforePost
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM PlanRoomLocations'
      'ORDER BY Description ')
    Left = 152
    Top = 193
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS RoomCount '
      'FROM PlanRoomLocations'
      'WHERE Description = :Description')
    Left = 56
    Top = 121
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
