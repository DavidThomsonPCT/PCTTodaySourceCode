object frmDoorStylesDEF: TfrmDoorStylesDEF
  Left = 0
  Top = 0
  Caption = 'Door Styles DEF'
  ClientHeight = 781
  ClientWidth = 1295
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1295
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.imgList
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1295
    Height = 740
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Door Styles'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdStyles: TcxGrid
      Left = 1
      Top = 24
      Width = 1287
      Height = 709
      Align = alClient
      TabOrder = 0
      object tvStyles: TcxGridDBTableView
        DataController.DataSource = dsDoorStyles
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'OPID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvStylesTerminology
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvStylesTerminology
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomFinishes.styOddRow
        object tvStylesOPID: TcxGridDBColumn
          DataBinding.FieldName = 'OPID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvStylesTerminology: TcxGridDBColumn
          Caption = 'Door'
          DataBinding.FieldName = 'Terminology'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvStylesDoorConstructionID: TcxGridDBColumn
          Caption = 'Door Construction'
          DataBinding.FieldName = 'DoorConstructionID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDCs
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesOutsideEdgeID: TcxGridDBColumn
          Caption = 'Outside Edge'
          DataBinding.FieldName = 'OutsideEdgeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsOE
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesInsideEdgeID: TcxGridDBColumn
          Caption = 'Inside Edge'
          DataBinding.FieldName = 'InsideEdgeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsIE
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesAppliedMoldingID: TcxGridDBColumn
          Caption = 'Applied Molding'
          DataBinding.FieldName = 'AppliedMoldingID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAM
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesPanelDetailID: TcxGridDBColumn
          Caption = 'Panel Detail'
          DataBinding.FieldName = 'PanelDetailID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPD
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesPanelEndID: TcxGridDBColumn
          Caption = 'Panel End'
          DataBinding.FieldName = 'PanelEndID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPE
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesVBBPanelID: TcxGridDBColumn
          Caption = 'V-Grove & Beadboard'
          DataBinding.FieldName = 'VBBPanelID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVB
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvStylesDiscontinued: TcxGridDBColumn
          DataBinding.FieldName = 'Discontinued'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
      end
      object lvStyles: TcxGridLevel
        GridView = tvStyles
      end
    end
  end
  object alDB: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 14
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object MainMenu1: TMainMenu
    Left = 96
    Top = 120
    object Modules1: TMenuItem
      Caption = 'Modules'
      object DoorCategories1: TMenuItem
        Caption = 'Door Categories'
        OnClick = DoorCategories1Click
      end
    end
  end
  object datDoorStyles: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      'SELECT DS.* '
      #9',OP.Terminology'
      #9',OP.Discontinued'
      'FROM DoorStyles DS'
      ' LEFT OUTER JOIN OptionsPricing OP ON OP.OPID = DS.OPID')
    Left = 368
    Top = 200
  end
  object dsDoorStyles: TDataSource
    DataSet = datDoorStyles
    Left = 400
    Top = 200
  end
  object qryDCs: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'Door Construction'#39
      'ORDER By Description')
    Left = 248
    Top = 320
  end
  object dsDCs: TDataSource
    DataSet = qryDCs
    Left = 288
    Top = 320
  end
  object qryOE: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'Outside Edges'#39
      'ORDER By Description')
    Left = 248
    Top = 376
  end
  object dsOE: TDataSource
    DataSet = qryOE
    Left = 288
    Top = 376
  end
  object qryIE: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'Inside Edges'#39
      'ORDER By Description')
    Left = 248
    Top = 432
  end
  object dsIE: TDataSource
    DataSet = qryIE
    Left = 288
    Top = 432
  end
  object qryAM: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'Applied Molding'#39
      'ORDER By Description')
    Left = 408
    Top = 320
  end
  object dsAM: TDataSource
    DataSet = qryAM
    Left = 448
    Top = 320
  end
  object qryPD: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'Panel Detail'#39
      'ORDER By Description')
    Left = 408
    Top = 368
  end
  object dsPD: TDataSource
    DataSet = qryPD
    Left = 448
    Top = 368
  end
  object qryPE: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'Panel End'#39
      'ORDER By Description')
    Left = 408
    Top = 432
  end
  object dsPE: TDataSource
    DataSet = qryPE
    Left = 448
    Top = 432
  end
  object qryVB: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DoorCategories'
      'WHERE DoorImageType = '#39'VBB Panel'#39
      'ORDER By Description')
    Left = 512
    Top = 320
  end
  object dsVB: TDataSource
    DataSet = qryVB
    Left = 552
    Top = 320
  end
end
