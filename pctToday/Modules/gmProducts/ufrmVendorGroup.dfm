object frmVendorGroup: TfrmVendorGroup
  Left = 0
  Top = 0
  Caption = 'Vendor Group'
  ClientHeight = 568
  ClientWidth = 427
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 427
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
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
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 427
    Height = 529
    Align = alClient
    Buttons = []
    Caption = 'Vendor Group'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object grdVendorGroup: TcxGrid
      Left = 1
      Top = 26
      Width = 411
      Height = 488
      Align = alClient
      TabOrder = 0
      object tvVendorGroup: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsVendorGroup
        DataController.KeyFieldNames = 'VendorGroupID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Vendor Group'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        object tvVendorGroupVendorGroupID: TcxGridDBColumn
          Caption = 'Vendor Group ID'
          DataBinding.FieldName = 'VendorGroupID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvVendorGroupVendorID: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'VendorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'VendorID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListSource = dsVendor
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvVendorGroupVendorGroupName: TcxGridDBColumn
          Caption = 'Vendor Group Name'
          DataBinding.FieldName = 'VendorGroupName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 200
        end
        object tvVendorGroupSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvVendorGroup: TcxGridLevel
        GridView = tvVendorGroup
      end
    end
  end
  object datVendorGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM VendorGroup'
    Parameters = <>
    Left = 240
    Top = 256
  end
  object dspVendorGroup: TDataSetProvider
    DataSet = datVendorGroup
    Left = 240
    Top = 304
  end
  object cdsVendorGroup: TClientDataSet
    Active = True
    Aggregates = <>
    Params = <>
    ProviderName = 'dspVendorGroup'
    Left = 240
    Top = 352
  end
  object dsVendorGroup: TDataSource
    DataSet = cdsVendorGroup
    Left = 240
    Top = 400
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 104
    Top = 264
    object acSave: TAction
      Caption = '&Save'
      Hint = 'Save changes'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryVendor: TADODataSet
    Active = True
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'VendorID'#13#10#9',CompanyName'#13#10'FROM mpcs.dbo.Vendor'#13#10'ORDER B' +
      'Y CompanyName'
    Parameters = <>
    Left = 200
    Top = 173
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 200
    Top = 221
  end
end
