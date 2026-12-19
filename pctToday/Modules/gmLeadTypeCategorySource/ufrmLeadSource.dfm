object frmLeadSource: TfrmLeadSource
  Left = 0
  Top = 0
  Caption = 'Lead Source'
  ClientHeight = 735
  ClientWidth = 728
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 728
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 635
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
      Images = dmLeadTypeCategorySource.ButtonImageList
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
  object pnlSources: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 728
    Height = 694
    Align = alClient
    Buttons = []
    Caption = 'Lead Type :'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 72
    ExplicitTop = 383
    ExplicitWidth = 689
    ExplicitHeight = 154
    object grdSources: TcxGrid
      Left = 1
      Top = 24
      Width = 720
      Height = 663
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 24
      ExplicitTop = 80
      ExplicitWidth = 825
      ExplicitHeight = 297
      object tvSources: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSources
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'SrcID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvSourcesCatID
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvSourcesUsedCount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSourcesCatID
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvSourcesUsedCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Lead Source'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmLeadTypeCategorySource.styOddRow
        OnCustomDrawColumnHeader = tvSourcesCustomDrawColumnHeader
        object tvSourcesSrcID: TcxGridDBColumn
          Caption = 'Source ID'
          DataBinding.FieldName = 'SrcID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object tvSourcesCatID: TcxGridDBColumn
          Caption = 'Lead Category'
          DataBinding.FieldName = 'CatID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'CatID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCategories
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvSourcesName: TcxGridDBColumn
          Caption = 'Lead Source'
          DataBinding.FieldName = 'Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvSourcesUsedCount: TcxGridDBColumn
          Caption = 'Used Count'
          DataBinding.FieldName = 'UsedCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvSources: TcxGridLevel
        GridView = tvSources
      end
    end
  end
  object alDB: TActionList
    Images = dmLeadTypeCategorySource.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 192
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
  object datSources: TFDQuery
    OnNewRecord = datSourcesNewRecord
    Connection = dmLeadTypeCategorySource.conMPCS
    SQL.Strings = (
      'SELECT LS.* '
      
        #9',(SELECT COUNT(ID) FROM customteamlog WHERE Lead_Source = LS.Na' +
        'me AND Lead_Category = LS.CatID) AS UsedCount'
      'FROM Lead_Sources LS'
      'WHERE LS.CatID = :CatID')
    Left = 112
    Top = 240
    ParamData = <
      item
        Name = 'CATID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSources: TDataSource
    DataSet = datSources
    Left = 112
    Top = 288
  end
  object qryCategories: TFDQuery
    MasterSource = dsTypes
    Connection = dmLeadTypeCategorySource.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Lead_Categories'
      'WHERE TypeID = :TypeID'
      'ORDER BY Name')
    Left = 144
    Top = 240
    ParamData = <
      item
        Name = 'TYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 144
    Top = 288
  end
  object qryTypes: TFDQuery
    Connection = dmLeadTypeCategorySource.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Lead_Types'
      'WHERE TypeID = :TypeID')
    Left = 176
    Top = 240
    ParamData = <
      item
        Name = 'TYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTypes: TDataSource
    DataSet = qryTypes
    Left = 176
    Top = 288
  end
end
