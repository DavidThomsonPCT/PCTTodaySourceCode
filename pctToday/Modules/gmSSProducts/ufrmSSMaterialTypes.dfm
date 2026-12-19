object frmSSMaterialTypes: TfrmSSMaterialTypes
  Left = 0
  Top = 0
  Caption = 'Solid Surface MaterialTypes'
  ClientHeight = 381
  ClientWidth = 712
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 712
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 618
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
      Images = dmSSProducts.ButtonImageList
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
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 712
    Height = 340
    Align = alClient
    Buttons = []
    Caption = 'Solid Surface MaterialTypes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 618
    ExplicitHeight = 339
    object grdLookups: TcxGrid
      Left = 1
      Top = 24
      Width = 704
      Height = 309
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 610
      ExplicitHeight = 308
      object tvLookups: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMaterialTypes
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLookupsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Material Type'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmSSProducts.styOddRow
        object tvLookupsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLookupsDescription: TcxGridDBColumn
          Caption = 'Material Type'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvLookupsMFGProcessID: TcxGridDBColumn
          Caption = 'MFG Process'
          DataBinding.FieldName = 'MFGProcessID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMFGProcess
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvLookupsDimensionID: TcxGridDBColumn
          Caption = 'Exact/Apprx.'
          DataBinding.FieldName = 'DimensionID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDimensions
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvLookupsPriceTypeID: TcxGridDBColumn
          Caption = 'Price Type'
          DataBinding.FieldName = 'PriceTypeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPriceTypes
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvLookupsBookMatchID: TcxGridDBColumn
          Caption = 'Book Match'
          DataBinding.FieldName = 'BookMatchID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBookMatch
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object lvLookups: TcxGridLevel
        Caption = 'Type'
        GridView = tvLookups
      end
    end
  end
  object alDB: TActionList
    Images = dmSSProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 128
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
  object datMaterialTypes: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM SSMaterialTypes')
    Left = 144
    Top = 137
  end
  object dsMaterialTypes: TDataSource
    DataSet = datMaterialTypes
    Left = 144
    Top = 169
  end
  object qryMFGProcess: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM SSMFGProcess')
    Left = 280
    Top = 137
  end
  object dsMFGProcess: TDataSource
    DataSet = qryMFGProcess
    Left = 280
    Top = 169
  end
  object qryDimensions: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM SSDimensions')
    Left = 360
    Top = 137
  end
  object dsDimensions: TDataSource
    DataSet = qryDimensions
    Left = 360
    Top = 169
  end
  object qryPriceTypes: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM SSPriceTypes')
    Left = 432
    Top = 145
  end
  object dsPriceTypes: TDataSource
    DataSet = qryPriceTypes
    Left = 432
    Top = 177
  end
  object qryBookMatch: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM SSBookMatches')
    Left = 512
    Top = 137
  end
  object dsBookMatch: TDataSource
    DataSet = qryBookMatch
    Left = 512
    Top = 169
  end
end
