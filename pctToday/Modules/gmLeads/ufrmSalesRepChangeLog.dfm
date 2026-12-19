object frmSalesRepChangeLog: TfrmSalesRepChangeLog
  Left = 2019
  Top = 263
  Caption = 'Sales Rep Change Log'
  ClientHeight = 415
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
    Height = 374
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
      OptionsBehavior.IncSearch = True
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
      end
      object tvChangeContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
      end
      object tvChangeLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Styles.Content = cxReadOnly
        Width = 64
      end
      object tvChangeLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
        Width = 65
      end
      object tvChangeProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Styles.Content = cxReadOnly
        Styles.OnGetContentStyle = tvChangeProductLineStylesGetContentStyle
        Width = 100
      end
      object tvChangeSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSalesReps
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
      end
      object tvChangeReason: TcxGridDBColumn
        Caption = 'Reason for Change'
        DataBinding.FieldName = 'Reason'
        DataBinding.IsNullValueType = True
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
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmLeads.imgLstNavButtons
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
    object pnlProductLine: TPanel
      Left = 360
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Counter/Floor'
      Color = 33603839
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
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
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',ContractorID'#13#10#9',ProductLine'#13#10#9',SalesRep'#13#10#9',Logge' +
      'dBy'#13#10#9',LoggedDate'#13#10#9',Reason'#13#10'FROM Changelog_SalesRep'#13#10'WHERE Cont' +
      'ractorID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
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
    Top = 264
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 272
    Top = 160
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updContractorSaleRep: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @PRODUCTLINE ' +
      'VARCHAR(50) = :ProductLine'#13#10'DECLARE @SALESREP VARCHAR(50) = :Sal' +
      'esRep'#13#10#13#10'BEGIN TRY'#13#10#9'INSERT INTO ContractorProductLine (Contract' +
      'orID, ProductLine, SalesRep) VALUES (@CONTRACTORID, @PRODUCTLINE' +
      ', @SALESREP)'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'UPDATE ContractorProductLin' +
      'e SET SalesRep = @SALESREP WHERE ContractorID = @CONTRACTORID AN' +
      'D ProductLine = @PRODUCTLINE'#13#10'END CATCH'#13#10#13#10'IF @PRODUCTLINE = '#39'Ca' +
      'binets'#39#13#10'BEGIN'#13#10#9'UPDATE Contractor SET Sales_Person = @SALESREP ' +
      'WHERE ID = @CONTRACTORID'#13#10'END'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 280
    Top = 320
  end
  object qryAppSalesReps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsApp = 1'
    Parameters = <>
    Left = 48
    Top = 140
  end
  object dsSalesReps: TDataSource
    DataSet = qryAppSalesReps
    Left = 152
    Top = 252
  end
  object qryDSSalesReps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsDS = 1'
    Parameters = <>
    Left = 48
    Top = 242
  end
  object qryWCSalesReps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsWC = 1'
    Parameters = <>
    Left = 49
    Top = 295
  end
  object qryCabSalesReps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsCab = 1'
    Parameters = <>
    Left = 49
    Top = 191
  end
  object updContractorProductLine: TADOCommand
    CommandText = 
      'DECLARE @ID INT  = :ID'#13#10'DECLARE @PRODUCTLINE VARCHAR(50) = :Prod' +
      'uctLine'#13#10'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @SAL' +
      'ESREP VARCHAR(10) = :SalesRep'#13#10#13#10'IF (@PRODUCTLINE = '#39'Tile'#39') OR (' +
      '@PRODUCTLINE = '#39'Wood'#39') OR (@PRODUCTLINE = '#39'Carpet'#39') OR (@PRODUCT' +
      'LINE = '#39'Solid Surface'#39')'#13#10'BEGIN'#13#10#9'SET @PRODUCTLINE = '#39'CF'#39#13#10'END'#13#10#13 +
      #10'BEGIN TRY'#13#10#9'INSERT INTO ContractorProductLine (ContractorID, Pr' +
      'oductLine, SalesRep) VALUES (@CONTRACTORID, @PRODUCTLINE, @SALES' +
      'REP)'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'UPDATE ContractorProductLine SET Sa' +
      'lesRep = @SALESREP WHERE ContractorID = @CONTRACTORID AND Produc' +
      'tLine = @PRODUCTLINE'#13#10'END CATCH'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 296
    Top = 240
  end
  object srProductLines: TcxStyleRepository
    Left = 365
    Top = 152
    PixelsPerInch = 96
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object qryCFSalesReps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE IsCF = 1'
    Parameters = <>
    Left = 49
    Top = 343
  end
  object qryLastAssigned: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1'#13#10#9'ContractorID'#13#10#9',SalesRep'#13#10#9',LoggedDate'#13#10'FROM Chan' +
      'gelog_SalesRep'#13#10'WHERE ContractorID = :ContractorID'#13#10'ORDER BY Log' +
      'gedDate DESC'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 184
    Top = 176
  end
  object updLastAssigned: TADOCommand
    CommandText = 
      'UPDATE Contractor'#13#10#9'SET Sales_Person_Last_Assigned = :SalesRep'#13#10 +
      #9',Sales_Person_Last_Assigned_DT = :LastDate'#13#10'WHERE ID  = :Contra' +
      'ctorID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'SalesRep'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'LastDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 176
    Top = 336
  end
end
