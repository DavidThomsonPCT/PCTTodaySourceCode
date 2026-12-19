inherited frmReviewClosedReason: TfrmReviewClosedReason
  Left = 2104
  Top = 53
  Caption = 'Not Awarded Review Reason'
  ClientHeight = 541
  ClientWidth = 348
  Position = poOwnerFormCenter
  ExplicitWidth = 366
  ExplicitHeight = 582
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 522
    Width = 348
    ExplicitTop = 522
    ExplicitWidth = 348
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 348
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmReviewClosedReason.ButtonImageList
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
  object grd: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 348
    Height = 481
    Align = alClient
    TabOrder = 2
    object tv: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsReviewReason
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReviewReason
        end>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      Styles.ContentOdd = dmReviewClosedReason.styOddRow
      object tvID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReviewReason: TcxGridDBColumn
        Caption = 'Review Reason'
        DataBinding.FieldName = 'ReviewReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 309
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 102
    Top = 240
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 102
    Top = 294
  end
  inherited tmrCheckUpdate: TTimer
    Left = 102
    Top = 204
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 52
    Top = 384
  end
  object alDB: TActionList
    Images = dmReviewClosedReason.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 192
    Top = 216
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
  object dsReviewReason: TDataSource
    DataSet = datReviewReason
    Left = 192
    Top = 344
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 200
    Top = 128
  end
  object datReviewReason: TFDQuery
    Connection = dmReviewClosedReason.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ReviewClosedReason'
      'ORDER BY ReviewReason')
    Left = 192
    Top = 296
  end
end
