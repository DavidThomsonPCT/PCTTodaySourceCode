inherited frmFinishes: TfrmFinishes
  Left = 2149
  Top = 209
  Caption = 'Finishes'
  ClientHeight = 785
  ClientWidth = 787
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 766
    Width = 787
  end
  object pnlTop: TPanel [1]
    Left = 0
    Top = 0
    Width = 787
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clMenuBar
      DrawingStyle = dsGradient
      Images = dmFinishes.ButtonImageList
      ParentColor = False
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
        Action = acPost
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object btnWoodTypes: TButton
      Left = 112
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Wood Types'
      TabOrder = 1
      OnClick = btnWoodTypesClick
    end
    object btnFinishTypes: TButton
      Left = 220
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Finish Types'
      TabOrder = 2
      OnClick = btnFinishTypesClick
    end
    object Button1: TButton
      Left = 328
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Finish Colors'
      TabOrder = 3
      OnClick = Button1Click
    end
  end
  object pnlMain: TPanel [2]
    Left = 0
    Top = 41
    Width = 787
    Height = 725
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object grdFinishes: TcxGrid
      Left = 1
      Top = 1
      Width = 785
      Height = 723
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFinishes: TcxGridDBTableView
        DataController.DataSource = dsFinishes
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'FinishColorID'
            Column = tvFinishesFinishColor
          end
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'FinishTypeID'
            Column = tvFinishesFinishType
          end
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'WoodTypeID'
            Column = tvFinishesWoodType
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFinishesWoodType
          end>
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmFinishes.styOdd
        Styles.Header = dmFinishes.styBold
        OnCustomDrawColumnHeader = tvFinishesCustomDrawColumnHeader
        object tvFinishesFinishesID: TcxGridDBColumn
          DataBinding.FieldName = 'FinishesID'
          Visible = False
        end
        object tvFinishesWoodTypeID: TcxGridDBColumn
          Caption = 'Wood Type ID'
          DataBinding.FieldName = 'WoodTypeID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFinishesFinishTypeID: TcxGridDBColumn
          Caption = 'Finish Type ID'
          DataBinding.FieldName = 'FinishTypeID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFinishesFinishColorID: TcxGridDBColumn
          Caption = 'Finish Color ID'
          DataBinding.FieldName = 'FinishColorID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFinishesWoodType: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'WoodTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'WoodTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWoodType
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 250
        end
        object tvFinishesFinishType: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'FinishTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'FinishTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishType
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 250
        end
        object tvFinishesFinishColor: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'FinishColorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'FinishColorID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishColor
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 250
        end
      end
      object lvFinishes: TcxGridLevel
        GridView = tvFinishes
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 462
    Top = 208
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 462
    Top = 278
  end
  inherited tmrCheckUpdate: TTimer
    Left = 462
    Top = 148
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 460
    Top = 352
  end
  object dsFinishes: TDataSource
    DataSet = datFinishes
    Left = 48
    Top = 224
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 48
    Top = 304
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
    object acDelete: TAction
      Category = 'DBAction'
      Caption = '&Delete'
      Hint = 'Delete Finish Type'
    end
  end
  object pmFinishes: TPopupMenu
    Left = 48
    Top = 385
    object WoodType1: TMenuItem
      Caption = 'Wood Type'
    end
    object FinishType1: TMenuItem
      Caption = 'Finish Type'
    end
    object FinishColor1: TMenuItem
      Caption = 'Finish Color'
    end
  end
  object dsFinishType: TDataSource
    DataSet = qryFinishType
    Left = 250
    Top = 224
  end
  object dsFinishColor: TDataSource
    DataSet = qryFinishColor
    Left = 352
    Top = 224
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 149
    Top = 224
  end
  object qryWoodType: TFDQuery
    Connection = dmFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM _MfgWoodType'
      'ORDER BY Description')
    Left = 149
    Top = 161
  end
  object qryFinishType: TFDQuery
    Connection = dmFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM _MfgFinishType '
      'ORDER BY Description')
    Left = 250
    Top = 161
  end
  object qryFinishColor: TFDQuery
    Connection = dmFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM _MfgFinishColor'
      'ORDER BY Description')
    Left = 352
    Top = 161
  end
  object datFinishes: TFDQuery
    Connection = dmFinishes.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM _MfgFinishes')
    Left = 48
    Top = 161
  end
end
