object frmCustomerAllFollowUpsNJA: TfrmCustomerAllFollowUpsNJA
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
  Position = poOwnerFormCenter
  OnShow = FormShow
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
    ExplicitLeft = 1
    ExplicitTop = 125
    object tvFollowUps: TcxGridDBTableView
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
      DataController.Summary.Options = [soNullIgnore]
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
      object tvFollowUpsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 402
      end
      object tvFollowUpsActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 102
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
    object Button1: TButton
      Left = 1048
      Top = 23
      Width = 125
      Height = 25
      Caption = 'Contractor Input Form'
      TabOrder = 7
      Visible = False
    end
  end
  object dsFollowups: TDataSource
    DataSet = qryFollowups
    Left = 320
    Top = 288
  end
  object dsCustomer: TDataSource
    DataSet = qryCustomer
    Left = 104
    Top = 288
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 688
    Top = 257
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
    Left = 720
    Top = 256
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdFollowUps
    PopupMenus = <>
    Left = 750
    Top = 258
  end
  object qryCustomer: TFDQuery
    Connection = dmCustomerFollowups.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.*, SR.UserID'
      'FROM Contractor C'
      #9'INNER JOIN SalesReps SR ON SR.SalesRep = C.Sales_Person'
      'WHERE C.ID = :ContractorID')
    Left = 104
    Top = 248
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBusinessFolder: TFDQuery
    Connection = dmCustomerFollowups.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 BusinessFolderLink'
      'FROM gasBinder.dbo.gasBinderPrefs')
    Left = 192
    Top = 288
  end
  object qryFollowups: TFDQuery
    Connection = dmCustomerFollowups.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @CONTRACTORID INT = :ContractorID'
      'DECLARE @CONTRACTORNAME VARCHAR(150) = :ContractorName'
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERE VARCHAR(MAX)'
      ''
      'SET @SQL = '
      #9#9#39'SELECT F.ID '#39'+'
      #9#9#39#9',F.ContractorID '#39'+'
      #9#9#39#9',ISNULL(C.Name, F.Contractor) AS Contractor '#39'+'
      #9#9#39#9',F.EntryDate '#39'+'
      #9#9#39#9',F.UserName '#39'+'
      #9#9#39#9',F.Contact '#39'+'
      #9#9#39#9',F.Comments '#39'+'
      #9#9#39#9',F.NextFollowUp '#39'+'
      #9#9#39#9',F.Priority '#39'+'
      #9#9#39#9',F.FollowUpSource '#39'+'
      
        #9#9#39#9',(SELECT TOP 1 Last_Edit_Date FROM ContractorStatusStageHist' +
        'ory WHERE ExternalID = F.ContractorID AND F.EntryDate > Last_Edi' +
        't_Date ORDER BY Last_Edit_Date DESC) AS Last_Edit_Date '#39'+'
      
        #9#9#39#9',(SELECT TOP 1 New_Status FROM ContractorStatusStageHistory ' +
        'WHERE ExternalID = F.ContractorID AND F.EntryDate > Last_Edit_Da' +
        'te ORDER BY Last_Edit_Date DESC) AS Last_Posted_Status '#39'+'
      
        #9#9#39#9',(SELECT TOP 1 New_Stage FROM ContractorStatusStageHistory W' +
        'HERE ExternalID = F.ContractorID AND F.EntryDate > Last_Edit_Dat' +
        'e ORDER BY Last_Edit_Date DESC) AS Last_Posted_Stage '#39'+'
      #9#9#39#9',C.Sales_Person '#39'+'
      #9#9#39#9',C.AcctStatus '#39'+'
      #9#9#39#9',CSD.Name AS StatusDetail '#39'+'
      #9#9#39#9',C.Total_Bid_Amount '#39'+'
      #9#9#39#9',C.Total_Sales_Amount '#39'+'
      #9#9#39#9',C.Total_Finalized_Sales '#39'+'
      #9#9#39#9',C.AcctStage '#39'+'
      
        #9#9#39#9',ABS(DATEDIFF(dd, F.EntryDate, LF2.PreviousEntryDate)) AS Da' +
        'ysFromLastFollowUp '#39'+'
      
        #9#9#39#9',CASE WHEN DATEDIFF(dd, F.EntryDate, LF2.PreviousEntryDate) ' +
        'IS NULL THEN 0 ELSE 1 END AS DaysCount '#39'+'
      
        #9#9#39#9',DATEDIFF(dd, F.EntryDate, F.NextFollowUp) AS SchDaysBetween' +
        'FollowUp '#39'+'
      
        #9#9#39#9',CASE WHEN DATEDIFF(dd, F.EntryDate, F.NextFollowUp) IS NULL' +
        ' THEN 0 ELSE 1 END AS BetweenCount '#39'+'
      #9#9#39#9',C.Customer_Type '#39'+'
      #9#9#39#9',FA.ActionTaken '#39'+'
      #9#9#39'FROM dbo.Leads_FollowUP AS F '#39'+'
      #9#9#39'LEFT OUTER JOIN ( '#39'+'
      #9#9#39#9'SELECT ID '#39'+'
      #9#9#39#9#9',Name '#39'+'
      #9#9#39#9#9',Sales_Person '#39'+'
      #9#9#39#9#9',AcctStatus '#39'+'
      #9#9#39#9#9',Total_Bid_Amount '#39'+'
      #9#9#39#9#9',Total_Sales_Amount '#39'+'
      #9#9#39#9#9',Total_Finalized_Sales '#39'+'
      #9#9#39#9#9',StatusDetail '#39'+'
      #9#9#39#9#9',Customer_Type '#39'+'
      #9#9#39#9#9',AcctStage '#39'+'
      #9#9#39#9'FROM dbo.Contractor '#39'+'
      #9#9#39#9') AS C ON F.ContractorID = C.ID '#39'+'
      #9#9#39'LEFT OUTER JOIN ( '#39'+'
      #9#9#39#9'SELECT LF1.ID '#39'+'
      
        #9#9#39#9#9',LAG(UserName,1) OVER (ORDER BY ContractorID, ID) PreviousU' +
        'serName  '#39'+'
      
        #9#9#39#9#9',LAG(LF1.EntryDate, 1) OVER (PARTITION BY LF1.ContractorID,' +
        'LF1.UserName ORDER BY LF1.ContractorID,LF1.ID) AS PreviousEntryD' +
        'ate '#39'+'
      #9#9#39#9'FROM Leads_FollowUP LF1 '#39'+'
      #9#9#39#9') LF2 ON LF2.ID = F.ID '#39'+'
      
        #9#9#39'LEFT OUTER JOIN dbo.ContractorStatusDetail AS CSD ON CSD.ID =' +
        ' C.StatusDetail '#39' +'
      #9#9#39'LEFT OUTER JOIN FollowupActions FA ON FA.ID = F.ActionTaken '#39
      ''
      'IF LEN(@CONTRACTORNAME) > 0'
      'BEGIN'
      #9'SET @WHERE = '#39' WHERE F.Contractor = '#39#39#39'+@CONTRACTORNAME+'#39#39#39#39
      'END'
      'ELSE'
      'BEGIN'
      
        #9'SET @WHERE = '#39' WHERE F.ContractorID = '#39'+CAST(@CONTRACTORID AS V' +
        'ARCHAR(10))'
      'END'
      'SET @SQL = @SQL + @WHERE'
      ''
      'EXEC (@SQL)'
      '')
    Left = 320
    Top = 248
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTORNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
