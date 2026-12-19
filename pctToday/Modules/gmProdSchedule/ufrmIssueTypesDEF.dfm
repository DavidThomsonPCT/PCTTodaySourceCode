object frmIssueTypesDEF: TfrmIssueTypesDEF
  Left = 0
  Top = 0
  Caption = 'Concern Types DEF'
  ClientHeight = 508
  ClientWidth = 410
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
    Width = 410
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 408
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmProductionSiteIssues.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acPost
        ImageIndex = 11
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
        ImageIndex = 12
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
    Width = 410
    Height = 467
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdIssueTypes: TcxGrid
      Left = 1
      Top = 1
      Width = 408
      Height = 465
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvIssueTypes: TcxGridDBTableView
        DataController.DataSource = dsIssueTypes
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvIssueTypesDescription
          end>
        NewItemRow.InfoText = 'Click here to add a new Concern Type'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionChoices.styOddRow
        OnCustomDrawColumnHeader = tvIssueTypesCustomDrawColumnHeader
        object tvIssueTypesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvIssueTypesDescription: TcxGridDBColumn
          Caption = 'Concern Types'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 234
        end
      end
      object lvIssueTypes: TcxGridLevel
        GridView = tvIssueTypes
      end
    end
  end
  object alDB: TActionList
    Images = dmProductionSiteIssues.imgList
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
  object dsIssueTypes: TDataSource
    DataSet = datIssueTypes
    Left = 72
    Top = 184
  end
  object datIssueTypes: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SiteIssueTypes')
    Left = 72
    Top = 137
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM SiteIssueTypes'
      'WHERE Description = :Description')
    Left = 112
    Top = 305
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
