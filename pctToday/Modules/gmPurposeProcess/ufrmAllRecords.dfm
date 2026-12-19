object frmAllRecords: TfrmAllRecords
  Left = 0
  Top = 0
  Caption = 'List All Purpose and Process Records'
  ClientHeight = 415
  ClientWidth = 1318
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1318
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 188
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      GradientEndColor = clBtnFace
      Images = dmPurposeProcess.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAll
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAll
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 90
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAll
      end
      object ToolButton3: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 139
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAll
      end
      object ToolButton2: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
  end
  object grdAll: TcxGrid
    Left = 0
    Top = 41
    Width = 1318
    Height = 374
    Align = alClient
    TabOrder = 1
    object tvAll: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsAll
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPurposeProcess.styOdd
      object tvAllID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAllAppID: TcxGridDBColumn
        DataBinding.FieldName = 'AppID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvAllFormID: TcxGridDBColumn
        DataBinding.FieldName = 'FormID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvAllPurpose: TcxGridDBColumn
        DataBinding.FieldName = 'Purpose'
        PropertiesClassName = 'TcxRichEditProperties'
        Width = 210
      end
      object tvAllProcess: TcxGridDBColumn
        DataBinding.FieldName = 'Process'
        PropertiesClassName = 'TcxRichEditProperties'
        Width = 210
      end
      object tvAllCreatedBy: TcxGridDBColumn
        Caption = 'Created By'
        DataBinding.FieldName = 'CreatedBy'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvAllCreatedDate: TcxGridDBColumn
        Caption = 'Created Date'
        DataBinding.FieldName = 'CreatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvAllReviewedBy: TcxGridDBColumn
        Caption = 'Reviewed By'
        DataBinding.FieldName = 'ReviewedBy'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvAllReviewedDate: TcxGridDBColumn
        Caption = 'Reviewed Date'
        DataBinding.FieldName = 'ReviewedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvAllLinkToDocs: TcxGridDBColumn
        DataBinding.FieldName = 'LinkToDocs'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 208
      end
    end
    object lvAll: TcxGridLevel
      GridView = tvAll
    end
  end
  object qryAll: TFDQuery
    Connection = dmPurposeProcess.conITAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',AppID'
      #9',FormID'
      #9',Purpose'
      #9',Process'
      #9',CreatedBy'
      #9',CreatedDate'
      #9',ReviewedBy'
      #9',ReviewedDate'
      #9',LinkToDocs'
      'FROM PurposeAndProcess')
    Left = 144
    Top = 136
  end
  object dsAll: TDataSource
    DataSet = qryAll
    Left = 144
    Top = 192
  end
end
