object frmFieldMeasureRequired: TfrmFieldMeasureRequired
  Left = 0
  Top = 0
  Caption = 'Field Measure Required'
  ClientHeight = 345
  ClientWidth = 345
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 345
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmProdSchedule.imgList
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
    Width = 345
    Height = 304
    Align = alClient
    Buttons = []
    Caption = 'Field Measure Required'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdFieldMeasure: TcxGrid
      Left = 1
      Top = 24
      Width = 337
      Height = 273
      Align = alClient
      TabOrder = 0
      object tvFieldMeasure: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsFieldMeasure
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Field Measure Required Type'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        object tvFieldMeasureID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvFieldMeasureDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 298
        end
      end
      object lvFieldMeasure: TcxGridLevel
        GridView = tvFieldMeasure
      end
    end
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 8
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
  object dsFieldMeasure: TDataSource
    DataSet = datFieldMeasure
    Left = 248
    Top = 136
  end
  object datFieldMeasure: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM ProductFieldMeasureRequired'
    Parameters = <>
    Left = 144
    Top = 145
  end
end
