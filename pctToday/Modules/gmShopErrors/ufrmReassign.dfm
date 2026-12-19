object frmReassign: TfrmReassign
  Left = 0
  Top = 0
  Caption = 'Reassign'
  ClientHeight = 464
  ClientWidth = 1099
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
    Width = 1099
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmShopErrors.ButtonImageList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 50
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 7
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object grdChangeLog: TcxGrid
    Left = 0
    Top = 41
    Width = 1099
    Height = 423
    Align = alClient
    TabOrder = 1
    object tvChangeLog: TcxGridDBTableView
      OnKeyDown = tvChangeLogKeyDown
      OnCanFocusRecord = tvChangeLogCanFocusRecord
      OnEditing = tvChangeLogEditing
      OnEditKeyDown = tvChangeLogEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      NewItemRow.InfoText = 'Click here to Reassign'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmShopErrors.styOddRow
      OnColumnHeaderClick = tvChangeLogColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeLogCustomDrawColumnHeader
      object tvChangeLogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeLogErrorID: TcxGridDBColumn
        DataBinding.FieldName = 'ErrorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeLogAssignedFrom: TcxGridDBColumn
        Caption = 'Assigned From'
        DataBinding.FieldName = 'AssignedFrom'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvChangeLogAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Custom'
          'Doors'
          'Engineering'
          'Face Frame'
          'Final Assembly'
          'Finishing'
          'Milling'
          'Molding'
          'Nailing'
          'Outside Service'
          'Sales'
          'Sanding'
          'Storage'
          'Vendor'
          'Workorder')
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvChangeLogNotes: TcxGridDBColumn
        Caption = 'Reassignment Notes'
        DataBinding.FieldName = 'Notes'
        HeaderAlignmentHorz = taCenter
        Width = 403
      end
      object tvChangeLogLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeLogLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object lvChangeLog: TcxGridLevel
      GridView = tvChangeLog
    end
  end
  object alDB: TActionList
    Images = dmShopErrors.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 40
    Top = 96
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
  object datChangeLog: TFDQuery
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    Connection = dmShopErrors.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ShopErrorsReassign'
      'WHERE ErrorID = :ErrorID')
    Left = 184
    Top = 144
    ParamData = <
      item
        Name = 'ERRORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 216
    Top = 144
  end
  object updShopErrors: TFDCommand
    Connection = dmShopErrors.conMPCS
    CommandText.Strings = (
      'UPDATE ShopErrors SET Department = :Department '
      'WHERE ID = :ErrorID ')
    ParamData = <
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ERRORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 200
    Top = 216
  end
end
