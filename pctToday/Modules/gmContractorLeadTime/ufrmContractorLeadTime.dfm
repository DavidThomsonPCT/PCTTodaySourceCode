inherited frmContractorLeadTime: TfrmContractorLeadTime
  Left = 2104
  Top = 53
  Caption = 'Contractor Ranking based on Finalized Sales'
  ClientHeight = 282
  ClientWidth = 633
  Position = poOwnerFormCenter
  ExplicitWidth = 651
  ExplicitHeight = 323
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 263
    Width = 633
    ExplicitTop = 263
    ExplicitWidth = 633
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 633
    Height = 41
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 214
      Top = 14
      Width = 281
      Height = 13
      Caption = 'Note: Rank 3 Applies to Contractor like "Owner%"'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmContractorLeadTime.ButtonImageList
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
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 633
    Height = 222
    Align = alClient
    Buttons = []
    Caption = 'Contractor Lead Time Ranking'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdLeadTime: TcxGrid
      Left = 1
      Top = 24
      Width = 625
      Height = 191
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      RootLevelOptions.DetailTabsPosition = dtpTop
      object btvLeadTime: TcxGridDBBandedTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsLeadTime
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new rank'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmContractorLeadTime.styOddRow
        Bands = <
          item
          end
          item
            Caption = 'Past 3 yrs Finalized Range'
          end
          item
            Caption = 'Lead Time Range'
          end>
        object btvLeadTimeID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvLeadTimeRank: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Rank'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvLeadTimeFinalizedFrom: TcxGridDBBandedColumn
          Caption = 'From'
          DataBinding.FieldName = 'FinalizedFrom'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0'
          HeaderAlignmentHorz = taCenter
          Width = 130
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvLeadTimeFinalizedTo: TcxGridDBBandedColumn
          Caption = 'To'
          DataBinding.FieldName = 'FinalizedTo'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0'
          HeaderAlignmentHorz = taCenter
          Width = 130
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvLeadTimeLeadTimeFrom: TcxGridDBBandedColumn
          Caption = 'From'
          DataBinding.FieldName = 'LeadTimeFrom'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0 wks'
          HeaderAlignmentHorz = taCenter
          Width = 90
          Position.BandIndex = 2
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvLeadTimeLeadTimeTo: TcxGridDBBandedColumn
          Caption = 'To'
          DataBinding.FieldName = 'LeadTimeTo'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0 wks'
          HeaderAlignmentHorz = taCenter
          Width = 90
          Position.BandIndex = 2
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
      end
      object btvChangeLog: TcxGridDBBandedTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = btvChangeLogEditing
        DataController.DataSource = dsChangeLog
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new rank'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmContractorLeadTime.styOddRow
        Bands = <
          item
          end
          item
            Caption = 'Past 3 Yrs Finalized Range'
          end
          item
            Caption = 'Lead-Time Range'
          end
          item
            Caption = 'Logged'
          end>
        object btvChangeLogID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvChangeLogLeadTimeID: TcxGridDBBandedColumn
          Caption = 'Lead Time ID'
          DataBinding.FieldName = 'LeadTimeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvChangeLogRank: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Rank'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 45
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvChangeLogFinalizedFrom: TcxGridDBBandedColumn
          Caption = 'From'
          DataBinding.FieldName = 'FinalizedFrom'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0'
          HeaderAlignmentHorz = taCenter
          Width = 90
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvChangeLogFinalizedTo: TcxGridDBBandedColumn
          Caption = 'To'
          DataBinding.FieldName = 'FinalizedTo'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0'
          HeaderAlignmentHorz = taCenter
          Width = 90
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvChangeLogLeadTimeFrom: TcxGridDBBandedColumn
          Caption = 'From'
          DataBinding.FieldName = 'LeadTimeFrom'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0 wks'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 2
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvChangeLogLeadTimeTo: TcxGridDBBandedColumn
          Caption = 'To'
          DataBinding.FieldName = 'LeadTimeTo'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0 wks'
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 2
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvChangeLogLoggedBy: TcxGridDBBandedColumn
          Caption = 'By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 81
          Position.BandIndex = 3
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvChangeLogLoggedDate: TcxGridDBBandedColumn
          Caption = 'Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
          Position.BandIndex = 3
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
      end
      object lvLeadTime: TcxGridLevel
        Caption = 'Lead Time'
        GridView = btvLeadTime
      end
      object lvChangeLog: TcxGridLevel
        Caption = 'Changelog'
        GridView = btvChangeLog
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 38
    Top = 136
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 38
    Top = 182
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 124
    Top = 160
  end
  object alDB: TActionList
    Images = dmContractorLeadTime.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 176
    Top = 152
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datLeadTime: TADODataSet
    Connection = dmContractorLeadTime.conMPCS
    CursorType = ctStatic
    BeforePost = datLeadTimeBeforePost
    AfterPost = datLeadTimeAfterPost
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',Rank'#13#10#9',FinalizedFrom'#13#10#9',FinalizedTo'#13#10#9',LeadTime' +
      'From'#13#10#9',LeadTimeTo'#13#10'FROM ContractorLeadTime'
    Parameters = <>
    Left = 248
    Top = 176
    object datLeadTimeID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datLeadTimeRank: TIntegerField
      FieldName = 'Rank'
    end
    object datLeadTimeFinalizedFrom: TBCDField
      FieldName = 'FinalizedFrom'
      Precision = 19
    end
    object datLeadTimeFinalizedTo: TBCDField
      FieldName = 'FinalizedTo'
      Precision = 19
    end
    object datLeadTimeLeadTimeFrom: TIntegerField
      FieldName = 'LeadTimeFrom'
    end
    object datLeadTimeLeadTimeTo: TIntegerField
      FieldName = 'LeadTimeTo'
    end
  end
  object dsLeadTime: TDataSource
    DataSet = datLeadTime
    Left = 328
    Top = 160
  end
  object updChanglog: TADOCommand
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @ID INT = :RankID' +
      #13#10'DECLARE @RANK INT = :Rank'#13#10'DECLARE @FINALIZEDFROM MONEY = :Fin' +
      'alFrom'#13#10'DECLARE @FINALIZEDTO MONEY = :FinalTo'#13#10'DECLARE @LEADTIME' +
      'FROM INT = :LeadFrom'#13#10'DECLARE @LEADTIMETO INT = :LeadTo'#13#10#13#10'INSER' +
      'T INTO Changelog_ContractorLeadTime '#13#10#9'VALUES ('#13#10#9#9'@ID,'#13#10#9#9'@RANK' +
      ','#13#10#9#9'@FINALIZEDFROM,'#13#10#9#9'@FINALIZEDTO,'#13#10#9#9'@LEADTIMEFROM,'#13#10#9#9'@LEAD' +
      'TIMETO,'#13#10#9#9'@USERID,'#13#10#9#9'GETDATE())'#13#10
    Connection = dmContractorLeadTime.conMPCS
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'RankID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Rank'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'FinalFrom'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'FinalTo'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'LeadFrom'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LeadTo'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 384
    Top = 145
  end
  object qryChangeLog: TADODataSet
    Connection = dmContractorLeadTime.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Changelog_ContractorLeadTime'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 80
    Top = 217
  end
  object dsChangeLog: TDataSource
    DataSet = qryChangeLog
    Left = 168
    Top = 217
  end
  object qryDupRank: TADODataSet
    Connection = dmContractorLeadTime.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(Rank) AS RankCount'#13#10'FROM ContractorLeadTime '#13#10'WHERE' +
      ' Rank = :Rank'
    Parameters = <
      item
        Name = 'Rank'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 320
    Top = 209
  end
  object updContractorLeadTime: TADOCommand
    CommandText = 
      'UPDATE Contractor SET LeadTimeRank = ISNULL(CLT.Rank,3)'#13#10'FROM Co' +
      'ntractor C'#13#10#9'LEFT OUTER JOIN ContractorLeadTime CLT ON C.Last_36' +
      '_Mo_Finalized_Sales >= CLT.FinalizedFrom '#13#10#9#9'AND C.Last_36_Mo_Fi' +
      'nalized_Sales < CLT.FinalizedTo AND Name NOT LIKE '#39'%owner%'#39#13#10'WHE' +
      'RE ISNULL(C.LeadTimeRank,-1) <> ISNULL(CLT.Rank,3) AND SpecialLe' +
      'adTimeRank IS NULL'
    Connection = dmContractorLeadTime.conMPCS
    Parameters = <>
    Left = 544
    Top = 105
  end
  object cmdRanks: TADOCommand
    CommandText = 
      'DECLARE @ALLOWED INT'#13#10'DECLARE @HAVE INT'#13#10'DECLARE @NEXTRANK INT'#13#10 +
      #13#10'SET @ALLOWED ='#13#10#9'(SELECT Value FROM SystemValues WHERE Name = ' +
      #39'FinalizedLeadTime'#39')'#13#10#13#10'SET @HAVE ='#13#10#9'(SELECT COUNT(*) FROM Cont' +
      'ractorLeadTime)'#13#10#13#10'WHILE @HAVE < @ALLOWED'#13#10'BEGIN'#13#10#9'SET @NEXTRANK' +
      ' = (SELECT MAX(Rank) FROM ContractorLeadTime) + 1'#13#10#9'INSERT INTO ' +
      'ContractorLeadTime (Rank) VALUES (@NEXTRANK)'#13#10#13#10#9'SET @HAVE ='#13#10#9#9 +
      '(SELECT COUNT(*) FROM ContractorLeadTime)'#13#10'END'
    Connection = dmContractorLeadTime.conMPCS
    Parameters = <>
    Left = 376
    Top = 201
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    ScrollbarMode = sbmClassic
    Left = 288
    Top = 137
  end
end
