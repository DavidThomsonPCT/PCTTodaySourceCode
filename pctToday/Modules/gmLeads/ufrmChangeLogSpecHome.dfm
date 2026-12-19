object frmChangeLogSpecHome: TfrmChangeLogSpecHome
  Left = 2019
  Top = 263
  Caption = 'Contractor Job Status Changelog'
  ClientHeight = 413
  ClientWidth = 858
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
    Width = 858
    Height = 372
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvChange: TcxGridDBTableView
      OnKeyDown = tvChangeKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvChangeCanFocusRecord
      OnEditing = tvChangeEditing
      OnEditKeyDown = tvChangeEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = styOddRow
      OnColumnHeaderClick = tvChangeColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeCustomDrawColumnHeader
      object tvChangeID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeProductLineID: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProductLine'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProductLine
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvChangeProductLineIDStylesGetContentStyle
        Width = 95
      end
      object tvChangeSpecHomeID: TcxGridDBColumn
        Caption = 'Spec Home / Buyer'
        DataBinding.FieldName = 'SpecHomeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSpecHome
        HeaderAlignmentHorz = taCenter
        Width = 135
      end
      object tvChangeComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 414
      end
      object tvChangeLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvChangeLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 88
      end
    end
    object lvChange: TcxGridLevel
      GridView = tvChange
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 858
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmProductLines.imgLstNavButtons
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
  object cxStyleRepository1: TcxStyleRepository
    Left = 174
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 'SELECT  *'#13#10'FROM Changelog_SpecHome'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 464
    Top = 192
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 464
    Top = 248
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 88
    Top = 224
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updProductLineSpecHome: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @SPECHOMEID INT = :SpecHome' +
      'ID'#13#10'DECLARE @PRODUCTLINEID INT = :ProductLineID'#13#10#13#10'IF @PRODUCTLI' +
      'NEID = 1'#13#10'BEGIN'#13#10#9'UPDATE PCJobData SET SpecHomeID = @SPECHOMEID ' +
      'WHERE ID = @JOBID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 2'#13#10'BEGIN'#13#10#9'UPDATE ' +
      'Appliance_Jobs SET SpecHomeID = @SPECHOMEID WHERE JobID = @JOBID' +
      #13#10'END'#13#10'IF @PRODUCTLINEID = 3'#13#10'BEGIN'#13#10#9'UPDATE CounterTop_Jobs SET' +
      ' SpecHomeID = @SPECHOMEID WHERE JobID = @JOBID'#13#10'END'#13#10'IF @PRODUCT' +
      'LINEID = 4'#13#10'BEGIN'#13#10#9'UPDATE Floor_Jobs SET SpecHomeID = @SPECHOME' +
      'ID WHERE JobID = @JOBID'#13#10'END'#13#10'IF @PRODUCTLINEID = 5'#13#10'BEGIN'#13#10#9'UPD' +
      'ATE Tile_Jobs SET SpecHomeID = @SPECHOMEID WHERE JobID = @JOBID'#13 +
      #10'END'#13#10'IF @PRODUCTLINEID = 6'#13#10'BEGIN'#13#10#9'UPDATE Wood_Jobs SET SpecHo' +
      'meID = @SPECHOMEID WHERE JobID = @JOBID'#13#10'END'#13#10'IF @PRODUCTLINEID ' +
      '= 7'#13#10'BEGIN'#13#10#9'UPDATE Carpet_Jobs SET SpecHomeID = @SPECHOMEID WHE' +
      'RE JobID = @JOBID'#13#10'END'#13#10'IF @PRODUCTLINEID = 8'#13#10'BEGIN'#13#10#9'UPDATE Wi' +
      'ndow_Jobs SET SpecHomeID = @SPECHOMEID WHERE JobID = @JOBID'#13#10'END' +
      #13#10'IF @PRODUCTLINEID = 9'#13#10'BEGIN'#13#10#9'UPDATE Design_Jobs SET SpecHome' +
      'ID = @SPECHOMEID WHERE JobID = @JOBID'#13#10'END'#13#10#13#10#13#10#13#10#13#10
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'SpecHomeID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Size = -1
        Value = Null
      end>
    Left = 216
    Top = 240
  end
  object qrySpecHome: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM SpecHome'
    Parameters = <>
    Left = 144
    Top = 175
  end
  object dsSpecHome: TDataSource
    DataSet = qrySpecHome
    Left = 200
    Top = 175
  end
  object qryProductLine: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, ProductLine'#13#10'FROM ProductLine'
    Parameters = <>
    Left = 144
    Top = 311
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 200
    Top = 311
  end
end
