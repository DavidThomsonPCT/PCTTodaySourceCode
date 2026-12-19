object frmYellowList: TfrmYellowList
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Yellow'
  ClientHeight = 502
  ClientWidth = 387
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 387
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 437
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPartsQtyDataEntry.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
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
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object grdYellow: TcxGrid
    Left = 0
    Top = 41
    Width = 387
    Height = 461
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 24
    ExplicitTop = 56
    ExplicitWidth = 377
    ExplicitHeight = 409
    object tvYellow: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsYellowList
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvYellowDescription
        end>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to add a new Yellow'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
      object tvYellowID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvYellowDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object lvYellow: TcxGridLevel
      GridView = tvYellow
    end
  end
  object alDB: TActionList
    Images = dmPartsQtyDataEntry.imgList
    OnUpdate = alDBUpdate
    Left = 76
    Top = 60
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
  object datYellowList: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM _MfgYellowList'
    Parameters = <>
    Left = 72
    Top = 120
  end
  object dsYellowList: TDataSource
    DataSet = datYellowList
    Left = 72
    Top = 152
  end
end
