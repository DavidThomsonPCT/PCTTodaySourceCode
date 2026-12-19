object frmCalDoorPanelsDEF: TfrmCalDoorPanelsDEF
  Left = 0
  Top = 0
  Caption = 'Caldoor Panels'
  ClientHeight = 373
  ClientWidth = 276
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 276
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 10461087
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitWidth = 446
    ExplicitHeight = 23
  end
  object pnlCategories: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 276
    Height = 331
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Caldoor Panels'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 23
    ExplicitWidth = 446
    ExplicitHeight = 478
    object grdPanels: TcxGrid
      Left = 1
      Top = 24
      Width = 268
      Height = 300
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 438
      ExplicitHeight = 447
      object tvPanels: TcxGridDBTableView
        OnEditing = tvPanelsEditing
        DataController.DataSource = dsCalDoorPanels
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPanelsDescription
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Caldoor Panels'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCalDoorProfiles.styOddRow
        Styles.Header = dmCalDoorProfiles.styBold
        object tvPanelsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPanelsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 228
        end
      end
      object lvPanels: TcxGridLevel
        GridView = tvPanels
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmCalDoorProfiles.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 128
    Top = 248
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object dsCalDoorPanels: TDataSource
    DataSet = datCalDoorPanels
    Left = 64
    Top = 200
  end
  object datCalDoorPanels: TFDQuery
    BeforePost = datCalDoorPanelsBeforePost
    CachedUpdates = True
    Connection = dmCalDoorProfiles.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CalDoorPanels'
      'ORDER BY Description')
    Left = 64
    Top = 138
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCalDoorProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM CompanyOptions.dbo.OptionMainCategories'
      'WHERE  Description = :Category'
      '')
    Left = 184
    Top = 153
    ParamData = <
      item
        Name = 'CATEGORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
