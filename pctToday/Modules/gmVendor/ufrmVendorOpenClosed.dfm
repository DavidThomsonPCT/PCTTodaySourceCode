object frmVendorOpenClosed: TfrmVendorOpenClosed
  Left = 0
  Top = 0
  Caption = 'Vendor Status History'
  ClientHeight = 441
  ClientWidth = 602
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
    Width = 602
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 82
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmVendor.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
    end
  end
  object grdStatus: TcxGrid
    Left = 0
    Top = 41
    Width = 602
    Height = 400
    Align = alClient
    TabOrder = 1
    object tvStatus: TcxGridDBTableView
      OnKeyDown = tvStatusKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvStatusCanFocusRecord
      OnEditing = tvStatusEditing
      OnEditKeyDown = tvStatusEditKeyDown
      DataController.DataSource = dsStatus
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to add a new Status'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmVendor.styOddRow
      OnColumnHeaderClick = tvStatusColumnHeaderClick
      OnCustomDrawColumnHeader = tvStatusCustomDrawColumnHeader
      object tvStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvStatusVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvStatusLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvStatusLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvStatusStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Open'
          'Closed')
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvStatusReason: TcxGridDBColumn
        DataBinding.FieldName = 'Reason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
    end
    object lvStatus: TcxGridLevel
      GridView = tvStatus
    end
  end
  object ActionList1: TActionList
    Images = dmVendor.imgList
    OnUpdate = ActionList1Update
    Left = 272
    Top = 64
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 12
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      OnExecute = acCancelExecute
    end
  end
  object datStatus: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    BeforePost = datStatusBeforePost
    OnNewRecord = datStatusNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM VendorStatusHistory'#13#10'WHERE VendorID = :VendorID'#13#10 +
      'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 272
    Top = 200
  end
  object dsStatus: TDataSource
    DataSet = datStatus
    Left = 272
    Top = 256
  end
end
