object frmCustomerAllFollowUps: TfrmCustomerAllFollowUps
  Left = 0
  Top = 0
  Caption = 'All Customer Followups'
  ClientHeight = 765
  ClientWidth = 1375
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
    Width = 1375
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 360
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomerFollowups.imgLstButtonGlyphs
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object btnReset: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object btnSetupPage: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton5: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object btnExpandAll: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFollowUps
      end
      object ToolButton2: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 319
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportToExcelClick
      end
    end
  end
  object grdFollowUps: TcxGrid
    Left = 0
    Top = 129
    Width = 1375
    Height = 636
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    object tvFollowUps: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvFollowUpsEditing
      DataController.DataSource = dsFollowups
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFollowUpsEntryDate
        end
        item
          Format = 'AVG ,0'
          Kind = skSum
          Position = spFooter
          Column = tvFollowUpsDaysFromLastFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFollowUpsDaysCount
        end
        item
          Format = 'AVG ,0'
          Kind = skSum
          Position = spFooter
          Column = tvFollowUpsSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvFollowUpsBetweenCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFollowUpsEntryDate
        end
        item
          Format = 'AVG ,0'
          Kind = skSum
          Column = tvFollowUpsDaysFromLastFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFollowUpsDaysCount
        end
        item
          Format = 'AVG ,0'
          Kind = skSum
          Column = tvFollowUpsSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFollowUpsBetweenCount
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvFollowUpsDataControllerSummaryAfterSummary
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCustomerFollowups.styOddRow
      OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
      object tvFollowUpsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tvFollowUpsContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvFollowUpsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 178
      end
      object tvFollowUpsEntryDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'EntryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 72
      end
      object tvFollowUpsUserName: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'UserName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvFollowUpsFollowUpSource: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'FollowUpSource'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvFollowUpsContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvFollowUpsSales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 45
      end
      object tvFollowUpsActionTaken: TcxGridDBColumn
        Caption = 'Method of Contact'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'MethodOfContact'
          end>
        Properties.ListSource = dsContactMethod
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 402
      end
      object tvFollowUpsPurpose: TcxGridDBColumn
        Caption = 'Followup Purpose'
        DataBinding.FieldName = 'PurposeID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dsPurpose
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFollowUpsDaysFromLastFollowUp: TcxGridDBColumn
        Caption = 'Days From Last FollowUp'
        DataBinding.FieldName = 'DaysFromLastFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvFollowUpsDaysCount: TcxGridDBColumn
        Caption = 'Days Count'
        DataBinding.FieldName = 'DaysCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvFollowUpsNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow Up Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFollowUpsSchDaysBetweenFollowUp: TcxGridDBColumn
        Caption = 'Sch Days Between FollowUp'
        DataBinding.FieldName = 'SchDaysBetweenFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvFollowUpsBetweenCount: TcxGridDBColumn
        Caption = 'Between Count'
        DataBinding.FieldName = 'BetweenCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvFollowUpsPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvFollowUpsCustomer_Type: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvFollowUpsLast_Posted_Status: TcxGridDBColumn
        Caption = 'Last Posted Status'
        DataBinding.FieldName = 'Last_Posted_Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvFollowUpsAcctStatus: TcxGridDBColumn
        Caption = 'Customer Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvFollowUpsAcctStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'AcctStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvFollowUpsLast_Posted_Stage: TcxGridDBColumn
        Caption = 'Last Posted Stage'
        DataBinding.FieldName = 'Last_Posted_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvFollowUpsLast_Edit_Date: TcxGridDBColumn
        Caption = 'Last Edited Date'
        DataBinding.FieldName = 'Last_Edit_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvFollowUpsStatusDetail: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetail'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvFollowUpsTotal_Bid_Amount: TcxGridDBColumn
        Caption = 'Bid History'
        DataBinding.FieldName = 'Total_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFollowUpsTotal_Sales_Amount: TcxGridDBColumn
        Caption = 'Sales History'
        DataBinding.FieldName = 'Total_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFollowUpsTotal_Finalized_Sales: TcxGridDBColumn
        Caption = 'Total Finalized Sales'
        DataBinding.FieldName = 'Total_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvFollowUps: TcxGridLevel
      GridView = tvFollowUps
    end
  end
  object pnlContractorInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1375
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Customer Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Name: TLabel
      Left = 39
      Top = 28
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Name'
    end
    object Label2: TLabel
      Left = 35
      Top = 55
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'
    end
    object Label3: TLabel
      Left = 293
      Top = 28
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Acct. Status'
    end
    object Label6: TLabel
      Left = 284
      Top = 55
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Type'
    end
    object Label1: TLabel
      Left = 792
      Top = 28
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Business Folder'
    end
    object Label4: TLabel
      Left = 513
      Top = 28
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Rep'
    end
    object edtName: TcxDBTextEdit
      Left = 72
      Top = 25
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsCustomer
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtOwner: TcxDBTextEdit
      Left = 72
      Top = 52
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsCustomer
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtAcctStatus: TcxDBTextEdit
      Left = 358
      Top = 25
      DataBinding.DataField = 'AcctStatus'
      DataBinding.DataSource = dsCustomer
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtCustomerType: TcxDBTextEdit
      Left = 358
      Top = 52
      DataBinding.DataField = 'Customer_Type'
      DataBinding.DataSource = dsCustomer
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object btnBusinessLinkDocs: TButton
      Left = 872
      Top = 23
      Width = 125
      Height = 25
      Caption = 'Docs Available (0)'
      TabOrder = 4
      OnClick = btnBusinessLinkDocsClick
    end
    object edtSalesPerson: TcxDBTextEdit
      Left = 566
      Top = 25
      DataBinding.DataField = 'Sales_Person'
      DataBinding.DataSource = dsCustomer
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object btnSalesRepChangelog: TButton
      Left = 872
      Top = 50
      Width = 125
      Height = 25
      Caption = 'Sales Rep Changelog'
      TabOrder = 6
      OnClick = btnSalesRepChangelogClick
    end
    object btnActivity: TButton
      Left = 1030
      Top = 23
      Width = 140
      Height = 25
      Caption = 'Job Activity'
      TabOrder = 7
      TabStop = False
      OnClick = btnActivityClick
    end
    object Button1: TButton
      Left = 1208
      Top = 23
      Width = 140
      Height = 25
      Caption = 'Contractor Input Form'
      TabOrder = 8
      OnClick = Button1Click
    end
  end
  object qryFollowups: TADODataSet
    Connection = dmCustomerFollowups.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT F.ID'#13#10#9',F.ContractorID'#13#10#9',ISNULL(C.Name, F.Contractor) AS' +
      ' Contractor'#13#10#9',F.EntryDate'#13#10#9',F.UserName'#13#10#9',F.Contact'#13#10#9',F.Comme' +
      'nts'#13#10#9',F.ActionTaken'#13#10#9',F.NextFollowUp'#13#10#9',F.Priority'#13#10#9',F.Follow' +
      'UpSource'#13#10#9',(SELECT TOP 1 Last_Edit_Date FROM ContractorStatusSt' +
      'ageHistory WHERE ExternalID = F.ContractorID AND F.EntryDate > L' +
      'ast_Edit_Date ORDER BY Last_Edit_Date DESC) AS Last_Edit_Date'#13#10#9 +
      ',(SELECT TOP 1 New_Status FROM ContractorStatusStageHistory WHER' +
      'E ExternalID = F.ContractorID AND F.EntryDate > Last_Edit_Date O' +
      'RDER BY Last_Edit_Date DESC) AS Last_Posted_Status'#13#10#9',(SELECT TO' +
      'P 1 New_Stage FROM ContractorStatusStageHistory WHERE ExternalID' +
      ' = F.ContractorID AND F.EntryDate > Last_Edit_Date ORDER BY Last' +
      '_Edit_Date DESC) AS Last_Posted_Stage'#13#10#9',C.Sales_Person'#13#10#9',C.Acc' +
      'tStatus'#13#10#9',CSD.Name AS StatusDetail'#13#10#9',C.Total_Bid_Amount'#13#10#9',C.T' +
      'otal_Sales_Amount'#13#10#9',C.Total_Finalized_Sales'#13#10#9',C.AcctStage'#13#10#9',A' +
      'BS(DATEDIFF(dd, F.EntryDate, LF2.PreviousEntryDate)) AS DaysFrom' +
      'LastFollowUp'#13#10#9',CASE WHEN DATEDIFF(dd, F.EntryDate, LF2.Previous' +
      'EntryDate) IS NULL THEN 0 ELSE 1 END AS DaysCount'#13#10#9',DATEDIFF(dd' +
      ', F.EntryDate, F.NextFollowUp) AS SchDaysBetweenFollowUp'#13#10#9',CASE' +
      ' WHEN DATEDIFF(dd, F.EntryDate, F.NextFollowUp) IS NULL THEN 0 E' +
      'LSE 1 END AS BetweenCount'#13#10#9',C.Customer_Type'#13#10'FROM dbo.Leads_Fol' +
      'lowUP AS F'#13#10'INNER JOIN ('#13#10#9'SELECT ID'#13#10#9#9',Name'#13#10#9#9',Sales_Person'#13#10 +
      #9#9',AcctStatus'#13#10#9#9',Total_Bid_Amount'#13#10#9#9',Total_Sales_Amount'#13#10#9#9',To' +
      'tal_Finalized_Sales'#13#10#9#9',StatusDetail'#13#10#9#9',Customer_Type'#13#10#9#9',AcctS' +
      'tage'#13#10#9'FROM dbo.Contractor'#13#10#9') AS C ON F.ContractorID = C.ID'#13#10'LE' +
      'FT OUTER JOIN ('#13#10#9'SELECT LF1.ID'#13#10#9#9',LAG(UserName,1) OVER (ORDER ' +
      'BY ContractorID, ID) PreviousUserName '#13#10#9#9',LAG(LF1.EntryDate, 1)' +
      ' OVER (PARTITION BY LF1.ContractorID,LF1.UserName ORDER BY LF1.C' +
      'ontractorID,LF1.ID) AS PreviousEntryDate'#13#10#9'FROM Leads_FollowUP L' +
      'F1'#13#10#9') LF2 ON LF2.ID = F.ID'#13#10'LEFT OUTER JOIN dbo.ContractorStatu' +
      'sDetail AS CSD ON CSD.ID = C.StatusDetail'#13#10'WHERE F.ContractorID ' +
      '= :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 218
      end>
    Left = 464
    Top = 304
  end
  object dsFollowups: TDataSource
    DataSet = qryFollowups
    Left = 464
    Top = 360
  end
  object qryCustomer: TADODataSet
    Connection = dmCustomerFollowups.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryCustomerAfterOpen
    CommandText = 
      'SELECT C.*, SR.UserID'#13#10'FROM Contractor C'#13#10#9'INNER JOIN SalesReps ' +
      'SR ON SR.SalesRep = C.Sales_Person'#13#10'WHERE C.ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 58860000c
      end>
    Left = 104
    Top = 232
  end
  object dsCustomer: TDataSource
    DataSet = qryCustomer
    Left = 104
    Top = 288
  end
  object qryBusinessFolder: TADODataSet
    Connection = dmCustomerFollowups.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 BusinessFolderLink'#13#10'FROM gasBinder.dbo.gasBinderPre' +
      'fs'
    Parameters = <>
    Left = 272
    Top = 288
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 544
    Top = 81
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdFollowUps
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 384
    Top = 272
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdFollowUps
    PopupMenus = <>
    Left = 158
    Top = 458
  end
  object qryContactMethod: TADODataSet
    Connection = dmCustomerFollowups.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM MethodOfContactBusiness'#13#10
    Parameters = <>
    Left = 544
    Top = 304
  end
  object qryPurpose: TADODataSet
    Connection = dmCustomerFollowups.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM FollowupPurpose'
    Parameters = <>
    Left = 640
    Top = 304
  end
  object dsContactMethod: TDataSource
    DataSet = qryContactMethod
    Left = 544
    Top = 360
  end
  object dsPurpose: TDataSource
    DataSet = qryPurpose
    Left = 640
    Top = 360
  end
end
