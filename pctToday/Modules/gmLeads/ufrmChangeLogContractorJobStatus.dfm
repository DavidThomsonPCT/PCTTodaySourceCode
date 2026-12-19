object frmChangeLogContractorJobStatus: TfrmChangeLogContractorJobStatus
  Left = 2019
  Top = 263
  Caption = 'Contractor Job Status Changelog'
  ClientHeight = 415
  ClientWidth = 973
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
    Width = 973
    Height = 374
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 969
    ExplicitHeight = 373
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
      object tvChangeContractorJobStatus: TcxGridDBColumn
        Caption = 'Contractor Job Status'
        DataBinding.FieldName = 'ContractorJobStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Contractor Awarded'
          'Contractor Bidding'
          'Contractor Not Awared')
        HeaderAlignmentHorz = taCenter
        Width = 135
      end
      object tvChangeContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 112
      end
      object tvChangeSalesProbability: TcxGridDBColumn
        Caption = 'Contractor Sales Probability'
        DataBinding.FieldName = 'SalesProbability'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          '1-High'
          '2-Med'
          '3-Low')
        HeaderAlignmentHorz = taCenter
        Width = 90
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
    Width = 973
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 969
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
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',ContractorJobStatus'#13#10#9',Contact'#13#10#9',SalesPro' +
      'bability'#13#10#9',Comments'#13#10#9',LoggedBy'#13#10#9',LoggedDate'#13#10'FROM Changelog_C' +
      'ontractorJobStatus'#13#10'WHERE JobID = :JobID'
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
    Top = 264
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 88
    Top = 224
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
  object updPCJobDataCustomTeamLog: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONTRACTORJOBSTATUS VARCHA' +
      'R(50) = :ContractorJobStatus'#13#10'DECLARE @SALESPROBABILITY VARCHAR(' +
      '10) = :SalesProbability'#13#10#13#10'UPDATE PCJobData SET SalesProbability' +
      ' = @SALESPROBABILITY WHERE ID = @JOBID'#13#10'UPDATE CustomTeamLog SET' +
      ' CustomerJobStatus = @CONTRACTORJOBSTATUS WHERE jobnum = @JOBID'#13 +
      #10
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorJobStatus'
        Size = -1
        Value = Null
      end
      item
        Name = 'SalesProbability'
        Size = -1
        Value = Null
      end>
    Left = 216
    Top = 240
  end
end
