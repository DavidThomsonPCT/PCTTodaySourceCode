object frmSalesTerritories: TfrmSalesTerritories
  Left = 0
  Top = 0
  Caption = 'Sales Territories'
  ClientHeight = 785
  ClientWidth = 454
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
    Width = 454
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 854
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 452
      Height = 39
      Align = alClient
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmCities.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 852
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
    Width = 454
    Height = 744
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 854
    object grdSalesTerritories: TcxGrid
      Left = 1
      Top = 1
      Width = 452
      Height = 742
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 852
      object tvSalesTerritories: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSalesTerritories
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSalesTerritoriesSalesTerritory
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Sales Territory'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OnCustomDrawColumnHeader = tvSalesTerritoriesCustomDrawColumnHeader
        object tvSalesTerritoriesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvSalesTerritoriesSalesTerritory: TcxGridDBColumn
          Caption = 'Sales Territory'
          DataBinding.FieldName = 'SalesTerritory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 413
        end
      end
      object lvSalesTerritories: TcxGridLevel
        GridView = tvSalesTerritories
      end
    end
  end
  object alDB: TActionList
    Images = dmCities.ButtonImageList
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
  object dsSalesTerritories: TDataSource
    DataSet = datSalesTerritories
    Left = 72
    Top = 184
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmCities.conMPSC
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM SalesTerritories'
      'WHERE SalesTerritory = :SalesTerritory'
      '')
    Left = 72
    Top = 249
    ParamData = <
      item
        Name = 'SALESTERRITORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datSalesTerritories: TFDQuery
    BeforePost = datSalesTerritoriesBeforePost
    Connection = dmCities.conMPSC
    SQL.Strings = (
      'SELECT *'
      'FROM SalesTerritories')
    Left = 72
    Top = 129
  end
end
