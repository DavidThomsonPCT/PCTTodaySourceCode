object frmSalesRepChangeLog: TfrmSalesRepChangeLog
  Left = 2019
  Top = 263
  Caption = 'Job Sales Rep Changelog'
  ClientHeight = 581
  ClientWidth = 578
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object grdChange: TcxGrid
    Left = 0
    Top = 41
    Width = 578
    Height = 540
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvChange: TcxGridDBTableView
      OnKeyDown = tvChangeKeyDown
      OnCanFocusRecord = tvChangeCanFocusRecord
      OnEditing = tvChangeEditing
      OnEditKeyDown = tvChangeEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = dmFrontDesk.styOddRow
      OnColumnHeaderClick = tvChangeColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeCustomDrawColumnHeader
      object tvChangeID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
      end
      object tvChangeContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
      end
      object tvChangeLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 64
      end
      object tvChangeLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangeSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSalesReps
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
      end
      object tvChangeReason: TcxGridDBColumn
        Caption = 'Reason for Change'
        DataBinding.FieldName = 'Reason'
        Width = 350
      end
    end
    object lvChange: TcxGridLevel
      GridView = tvChange
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 578
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmFrontDesk.ButtonImageList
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
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 464
    Top = 264
  end
  object alDB: TActionList
    Images = dmFrontDesk.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 272
    Top = 160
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
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 248
    Top = 428
  end
  object datChangeLog: TFDQuery
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Changelog_JobSalesRep'
      'WHERE JobID = :JobID')
    Left = 464
    Top = 208
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySalesReps: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM SalesReps'
      'WHERE ISNULL(IsCab,0) = 1 AND ISNULL(Active,0) = 1'
      'ORDER BY Name')
    Left = 176
    Top = 432
  end
  object updPCJobData: TFDCommand
    Connection = dmFrontDesk.conMPCS
    CommandText.Strings = (
      'UPDATE PCJobData'
      #9'SET Sales_Initial = :SalesRep'
      'WHERE ID  = :JobID')
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 136
    Top = 272
  end
end
