object frmPermitAcctMgrChangeLog: TfrmPermitAcctMgrChangeLog
  Left = 2019
  Top = 263
  Caption = 'Account Manager Change Log'
  ClientHeight = 415
  ClientWidth = 659
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grdChange: TcxGrid
    Left = 0
    Top = 41
    Width = 659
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
      NewItemRow.InfoText = 'Click here to change Account Manager'
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmLeads.styOddRowColor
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
        DataBinding.FieldName = 'AssignedDate'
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
        DataBinding.FieldName = 'AssignedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 65
      end
      object tvChangeSalesRep: TcxGridDBColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'AccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 137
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
    Width = 659
    Height = 41
    Align = alTop
    TabOrder = 1
    object lbAdminCaption: TLabel
      Left = 120
      Top = 8
      Width = 53
      Height = 23
      Caption = 'Admin'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 113
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmJobLeads.imgLstButtonGlyphs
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
  object datChangeLog: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datChangeLogNewRecord
    CommandText = 'SELECT *'#13#10'FROM PermitAssignedTo'#13#10'WHERE PermitID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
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
    Images = dmJobLeads.imgLstButtonGlyphs
    OnUpdate = alDBUpdate
    Left = 240
    Top = 152
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 13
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
  object updContractorAcctManager: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @ACCOUNTMANAG' +
      'ERID INT = :AccountManagerID'#13#10#13#10'UPDATE Contractor SET AccountMan' +
      'agerID = @ACCOUNTMANAGERID WHERE ID = @CONTRACTORID'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'AccountManagerID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 336
    Top = 184
  end
  object dsAccountManagers: TDataSource
    DataSet = qryAccountManagers
    Left = 168
    Top = 276
  end
  object qryAccountManagers: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM AccountManagers'
    Parameters = <>
    Left = 169
    Top = 231
  end
end
