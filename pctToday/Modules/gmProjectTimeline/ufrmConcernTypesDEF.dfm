object frmConcernTypesDEF: TfrmConcernTypesDEF
  Left = 0
  Top = 0
  Caption = 'Concern Types DEF'
  ClientHeight = 508
  ClientWidth = 453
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
    Width = 453
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 528
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 451
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmOptionChoices.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 526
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
    Width = 453
    Height = 467
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 528
    object grdConcernTypes: TcxGrid
      Left = 1
      Top = 1
      Width = 451
      Height = 465
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 526
      object tvConcernTypes: TcxGridDBTableView
        DataController.DataSource = dsConcernTypes
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvConcernTypesDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Concern Type and Category'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = tvConcernTypesCustomDrawColumnHeader
        object tvConcernTypesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvConcernTypesDescription: TcxGridDBColumn
          Caption = 'Concern Type'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvConcernTypesCategoryID: TcxGridDBColumn
          Caption = 'Concern Category'
          DataBinding.FieldName = 'CategoryID'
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
          Properties.ListSource = dsCategories
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
      end
      object lvConcernTypes: TcxGridLevel
        GridView = tvConcernTypes
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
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
  object dsConcernTypes: TDataSource
    DataSet = datConcernTypes
    Left = 72
    Top = 184
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmOptionChoices.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM SiteIssueTypes'
      'WHERE Description = :Description'
      '')
    Left = 72
    Top = 249
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datConcernTypes: TFDQuery
    BeforePost = datConcernTypesBeforePost
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SiteIssueTypes')
    Left = 72
    Top = 129
  end
  object qryCategories: TFDQuery
    Connection = dmOptionChoices.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM SiteIssueCategories'
      'ORDER BY Description')
    Left = 248
    Top = 217
  end
  object dsCategories: TDataSource
    DataSet = qryCategories
    Left = 248
    Top = 273
  end
end
