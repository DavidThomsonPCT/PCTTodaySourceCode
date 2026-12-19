object frmJobFollowUpHistory: TfrmJobFollowUpHistory
  Left = 0
  Top = 0
  Caption = 'Job Follow-Up History'
  ClientHeight = 814
  ClientWidth = 1129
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
    Width = 1129
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1375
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
    Top = 121
    Width = 1129
    Height = 693
    Align = alClient
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    ExplicitLeft = 50
    ExplicitTop = 224
    ExplicitWidth = 1025
    ExplicitHeight = 517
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
          Column = tvFollowUpsdatelogged
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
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
          Kind = skAverage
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
          Column = tvFollowUpsdatelogged
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Column = tvFollowUpsDaysFromLastFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFollowUpsDaysCount
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Column = tvFollowUpsSchDaysBetweenFollowUp
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvFollowUpsBetweenCount
        end>
      DataController.Summary.SummaryGroups = <>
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
      object tvFollowUpsJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID_New'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvFollowUpsdatelogged: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'datelogged'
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
      object tvFollowUpsuserlogged: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'userlogged'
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
      object tvFollowUpswhy: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'why'
        HeaderAlignmentHorz = taCenter
        Width = 402
      end
      object tvFollowUpsActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ActionTaken'
          end>
        Properties.ListSource = dsFollowupActions
        HeaderAlignmentHorz = taCenter
        Width = 82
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
        DataBinding.FieldName = 'changeto'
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
      object tvFollowUpsStage: TcxGridDBColumn
        Caption = 'Last Posted Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object lvFollowUps: TcxGridLevel
      GridView = tvFollowUps
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1129
    Height = 80
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1375
    DesignSize = (
      1123
      74)
    object lblJobnum: TcxLabel
      Left = 47
      Top = 23
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 158
      Top = 23
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 243
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 298
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 37
    end
    object lblContractor: TcxLabel
      Left = 23
      Top = 49
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 85
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 382
      Top = 23
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 439
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 366
      Top = 49
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 439
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object edJobNum: TcxDBTextEdit
      Left = 85
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 67
    end
    object btnJobFolderLink: TButton
      Left = 1006
      Top = 31
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 11
      OnClick = btnJobFolderLinkClick
      ExplicitLeft = 1252
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 188
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 49
    end
  end
  object qryFollowups: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CL.ID'#13#10#9',CL.JobID_New'#13#10#9',CL.datelogged'#13#10#9',CL.userlogged'#13#10 +
      #9',CL.Contact'#13#10#9',CL.why'#13#10#9',CL.ActionTaken'#13#10#9',CL.changeto'#13#10#9',CL.Fo' +
      'llowUpSource'#13#10#9'--,(SELECT TOP 1 New_Stage FROM ContractorStatusS' +
      'tageHistory WHERE ExternalID = F.ContractorID AND F.EntryDate > ' +
      'Last_Edit_Date ORDER BY Last_Edit_Date DESC) AS Last_Posted_Stag' +
      'e'#13#10#9',ABS(DATEDIFF(dd, CL.datelogged, LF2.PreviousEntryDate)) AS ' +
      'DaysFromLastFollowUp'#13#10#9',CASE WHEN DATEDIFF(dd, CL.datelogged, LF' +
      '2.PreviousEntryDate) IS NULL THEN 0 ELSE 1 END AS DaysCount'#13#10#9',D' +
      'ATEDIFF(dd, CL.datelogged, CL.changeto) AS SchDaysBetweenFollowU' +
      'p'#13#10#9',CASE WHEN DATEDIFF(dd, CL.datelogged, CL.changeto) IS NULL ' +
      'THEN 0 ELSE 1 END AS BetweenCount'#13#10#9',CASE '#13#10#9#9'WHEN CL.FollowUpSo' +
      'urce IN ('#39'Admin'#39','#39'Cab'#39') THEN'#13#10#9#9#9'CASE '#13#10#9#9#9#9'WHEN CONVERT(VARCHAR' +
      '(10),CL.datelogged,120) >= CTL.Lost_Sales_Date AND CTL.Lost_Sale' +
      's_Date IS NOT NULL'#9'THEN '#39'11 - Lost Sale'#39#13#10#9#9#9#9'WHEN CONVERT(VARCH' +
      'AR(10),CL.datelogged,120) >= CTL.BidResultDate AND CTL.BidResult' +
      'Date IS NOT NULL THEN '#39'10 - Lost Bid'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(' +
      '10),CL.datelogged,120) >= CTL.BidResultDate AND CTL.BidResultDat' +
      'e IS NOT NULL THEN '#39'09 - Lost Qualifying'#39#13#10#9#9#9#9'WHEN CONVERT(VARC' +
      'HAR(10),CL.datelogged,120) < ISNULL(CTL.bidsubmitted,'#39'2100-01-01' +
      #39')  THEN '#39'01 - Qualified'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.date' +
      'logged,120) >= ISNULL(CTL.bidsubmitted,'#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND C' +
      'ONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(JD.approved_Sales' +
      ','#39'2100-01-01'#39')'#9'THEN '#39'02 - Bid'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.' +
      'datelogged,120) >= ISNULL(JD.approved_Sales,'#39'1900-01-01'#39') '#13#10#9#9#9#9 +
      #9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(JD.Green_Fo' +
      'lder_Completed,'#39'2100-01-01'#39') THEN '#39'03 - Sold'#39#13#10#9#9#9#9'WHEN CONVERT(' +
      'VARCHAR(10),CL.datelogged,120) >= ISNULL(JD.Green_Folder_Complet' +
      'ed,'#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120' +
      ') < ISNULL(JD.Finalized_Sales,'#39'2100-01-01'#39') THEN '#39'04 - Sales Eng' +
      'ineering'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >=  I' +
      'SNULL(JD.Finalized_Sales,'#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR' +
      '(10),CL.datelogged,120) <  ISNULL(JD.Closed_by_Mfg,'#39'2100-01-01'#39')' +
      #9'THEN '#39'05 - Manufacturing'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.date' +
      'logged,120) >=  ISNULL(JD.Closed_by_Mfg,'#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND ' +
      'CONVERT(VARCHAR(10),CL.datelogged,120) <  ISNULL(JD.Shipped,'#39'210' +
      '0-01-01'#39') THEN '#39'06 - Storage'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.d' +
      'atelogged,120) >=  ISNULL(JD.Shipped,'#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CON' +
      'VERT(VARCHAR(10),CL.datelogged,120) < ISNULL(JD.Closed_By_CabIns' +
      'tall,'#39'2100-01-01'#39') THEN '#39'07 - Delivered'#39#13#10#9#9#9#9'WHEN CONVERT(VARCH' +
      'AR(10),CL.datelogged,120) >= ISNULL(JD.InstallScorecardDate,'#39'210' +
      '0-01-01'#39')'#9'THEN '#39'08 - Job Complete'#39#13#10#9#9#9'END'#13#10#9#9'WHEN CL.FollowUpSo' +
      'urce = '#39'App'#39' THEN'#13#10#9#9#9'CASE '#13#10#9#9#9#9'WHEN AJ.App_Job_ID IS NULL THEN' +
      ' '#39'No Appliances'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120' +
      ') >= AJ.LostSale_Date AND AJ.LostSale_Date IS NOT NULL THEN '#39'09 ' +
      '- Lost Sales'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >' +
      '= AJ.LostBid_Date AND AJ.LostBid_Date IS NOT NULL THEN '#39'08 - Los' +
      't Bid'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL' +
      '(AJ.LoggedIn_Date, '#39'1900-01-01'#39') '#13#10#9#9#9#9#9'AND AJ.LostBid_Date IS N' +
      'OT NULL AND AJ.BidSent_Date IS NULL THEN '#39'07 - Lost Qualifying'#39#13 +
      #10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(AJ.L' +
      'oggedIn_Date, '#39'2100-01-01'#39') OR AJ.BidSent_Date IS NULL THEN '#39'01 ' +
      '- Qualified'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.datelogged,120' +
      ') >= ISNULL(AJ.LoggedIn_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VA' +
      'RCHAR(10),CL.datelogged,120) < ISNULL(AJ.BidSent_Date,'#39'2100-01-0' +
      '1'#39')) OR AJ.Ordered_Date IS NULL THEN '#39'02 - Bid'#39#13#10#13#10#9#9#9#9'WHEN (CON' +
      'VERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(AJ.BidSent_Date, '#39 +
      '1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < ' +
      'ISNULL(AJ.Ordered_Date,'#39'2100-01-01'#39')) OR AJ.Sold_Date IS NULL TH' +
      'EN '#39'03 - Sold'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.datelogged,12' +
      '0) >= ISNULL(AJ.Ordered_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VA' +
      'RCHAR(10),CL.datelogged,120) < ISNULL(AJ.Sold_Date,'#39'2100-01-01'#39')' +
      ') OR AJ.DeliveryInstall_Complete IS NULL THEN '#39'04 - Ordered'#39#13#10#13#10 +
      #9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(AJ.Sol' +
      'd_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogge' +
      'd,120) < ISNULL(AJ.DeliveryInstall_Complete,'#39'2100-01-01'#39') THEN '#39 +
      '05 - Delivered'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,12' +
      '0) >= ISNULL(AJ.InstallInspected_Complete,'#39'1900-01-01'#39') THEN '#39'06' +
      ' - Job Complete'#39#13#10#9#9#9'END'#13#10#9#9'WHEN CL.FollowUpSource = '#39'SS'#39' THEN'#13#10 +
      #9#9#9'CASE '#13#10#9#9#9#9'WHEN CJ.ID IS NULL THEN '#39'No Solid Surfaces'#39#13#10#9#9#9#9'W' +
      'HEN CONVERT(VARCHAR(10),CL.datelogged,120) >= CJ.LostSale_Date A' +
      'ND CJ.LostSale_Date IS NOT NULL THEN '#39'09 - Lost Sales'#39#13#10#9#9#9#9'WHEN' +
      ' CONVERT(VARCHAR(10),CL.datelogged,120) >= CJ.LostBid_Date AND C' +
      'J.LostBid_Date IS NOT NULL THEN '#39'08 - Lost Bid'#39#13#10#9#9#9#9'WHEN CONVER' +
      'T(VARCHAR(10),CL.datelogged,120) < ISNULL(CJ.LoggedIn_Date, '#39'190' +
      '0-01-01'#39') '#13#10#9#9#9#9#9'AND CJ.LostBid_Date IS NOT NULL AND CJ.BidSent_' +
      'Date IS NULL THEN '#39'07 - Lost Qualifying'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VAR' +
      'CHAR(10),CL.datelogged,120) < ISNULL(CJ.LoggedIn_Date, '#39'2100-01-' +
      '01'#39') OR CJ.BidSent_Date IS NULL THEN '#39'01 - Qualified'#39#13#10#13#10#9#9#9#9'WH' +
      'EN (CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(CJ.LoggedIn' +
      '_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged' +
      ',120) < ISNULL(CJ.BidSent_Date,'#39'2100-01-01'#39')) OR CJ.Ordered_Date' +
      ' IS NULL THEN '#39'02 - Bid'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.dat' +
      'elogged,120) >= ISNULL(CJ.BidSent_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND ' +
      'CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(CJ.Ordered_Date,' +
      #39'2100-01-01'#39')) OR CJ.Sold_Date IS NULL THEN '#39'03 - Sold'#39#13#10#13#10#9#9#9#9'W' +
      'HEN (CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(CJ.Ordered' +
      '_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged' +
      ',120) < ISNULL(CJ.Sold_Date,'#39'2100-01-01'#39')) OR CJ.DeliveryInstall' +
      '_Complete IS NULL THEN '#39'04 - Ordered'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHA' +
      'R(10),CL.datelogged,120) >= ISNULL(CJ.Sold_Date, '#39'1900-01-01'#39')'#13#10 +
      #9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(CJ.Deli' +
      'veryInstall_Complete,'#39'2100-01-01'#39') THEN '#39'05 - Delivered'#39#13#10#13#10#9#9#9#9 +
      'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(CJ.Install' +
      'Inspected_Complete,'#39'1900-01-01'#39') THEN '#39'06 - Job Complete'#39#13#10#9#9#9'EN' +
      'D'#13#10#9#9'WHEN CL.FollowUpSource = '#39'FL'#39' THEN'#13#10#9#9#9'CASE '#13#10#9#9#9#9'WHEN FJ.I' +
      'D IS NULL THEN '#39'No Flooring'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.da' +
      'telogged,120) >= FJ.LostSale_Date AND FJ.LostSale_Date IS NOT NU' +
      'LL THEN '#39'09 - Lost Sales'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datel' +
      'ogged,120) >= FJ.LostBid_Date AND FJ.LostBid_Date IS NOT NULL TH' +
      'EN '#39'08 - Lost Bid'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,1' +
      '20) < ISNULL(FJ.LoggedIn_Date, '#39'1900-01-01'#39') '#13#10#9#9#9#9#9'AND FJ.LostB' +
      'id_Date IS NOT NULL AND FJ.BidSent_Date IS NULL THEN '#39'07 - Lost ' +
      'Qualifying'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) <' +
      ' ISNULL(FJ.LoggedIn_Date, '#39'2100-01-01'#39') OR FJ.BidSent_Date IS NU' +
      'LL THEN '#39'01 - Qualified'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.da' +
      'telogged,120) >= ISNULL(FJ.LoggedIn_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AN' +
      'D CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(FJ.BidSent_Dat' +
      'e,'#39'2100-01-01'#39')) OR FJ.Ordered_Date IS NULL THEN '#39'02 - Bid'#39#13#10#13#10#9 +
      #9#9#9'WHEN (CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(FJ.Bid' +
      'Sent_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelo' +
      'gged,120) < ISNULL(FJ.Ordered_Date,'#39'2100-01-01'#39')) OR FJ.Sold_Dat' +
      'e IS NULL THEN '#39'03 - Sold'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.d' +
      'atelogged,120) >= ISNULL(FJ.Ordered_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AN' +
      'D CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(FJ.Sold_Date,'#39 +
      '2100-01-01'#39')) OR FJ.DeliveryInstall_Complete IS NULL THEN '#39'04 - ' +
      'Ordered'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >= I' +
      'SNULL(FJ.Sold_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),' +
      'CL.datelogged,120) < ISNULL(FJ.DeliveryInstall_Complete,'#39'2100-01' +
      '-01'#39') THEN '#39'05 - Delivered'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.d' +
      'atelogged,120) >= ISNULL(FJ.InstallInspected_Complete,'#39'1900-01-0' +
      '1'#39') THEN '#39'06 - Job Complete'#39#13#10#9#9#9'END'#13#10#9#9'WHEN CL.FollowUpSource =' +
      ' '#39'DS'#39' THEN'#13#10#9#9#9'CASE '#13#10#9#9#9#9'WHEN DJ.ID IS NULL THEN '#39'No Design Ser' +
      'vices'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >= DJ.Lo' +
      'stSale_Date AND DJ.LostSale_Date IS NOT NULL THEN '#39'09 - Lost Sal' +
      'es'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >= DJ.LostB' +
      'id_Date AND DJ.LostBid_Date IS NOT NULL THEN '#39'08 - Lost Bid'#39#13#10#9#9 +
      #9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(DJ.Logged' +
      'In_Date, '#39'1900-01-01'#39') '#13#10#9#9#9#9#9'AND DJ.LostBid_Date IS NOT NULL AN' +
      'D DJ.BidSent_Date IS NULL THEN '#39'07 - Lost Qualifying'#39#13#10#13#10#9#9#9#9'WHE' +
      'N CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(DJ.LoggedIn_Da' +
      'te, '#39'2100-01-01'#39') OR DJ.BidSent_Date IS NULL THEN '#39'01 - Qualifyi' +
      'ng'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNUL' +
      'L(DJ.LoggedIn_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),' +
      'CL.datelogged,120) < ISNULL(DJ.BidSent_Date,'#39'2100-01-01'#39')) OR DJ' +
      '.Ordered_Date IS NULL THEN '#39'02 - Bid'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCH' +
      'AR(10),CL.datelogged,120) >= ISNULL(DJ.BidSent_Date, '#39'1900-01-01' +
      #39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(DJ.' +
      'Ordered_Date,'#39'2100-01-01'#39')) OR DJ.Sold_Date IS NULL THEN '#39'03 - S' +
      'old'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNU' +
      'LL(DJ.Ordered_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),' +
      'CL.datelogged,120) < ISNULL(DJ.Sold_Date,'#39'2100-01-01'#39')) OR DJ.De' +
      'liveryInstall_Complete IS NULL THEN '#39'04 - Ordered'#39#13#10#13#10#9#9#9#9'WHEN C' +
      'ONVERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(DJ.Sold_Date, '#39'1' +
      '900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < I' +
      'SNULL(DJ.DeliveryInstall_Complete,'#39'2100-01-01'#39') THEN '#39'05 - Deliv' +
      'ered'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL.datelogged,120) >= ISNU' +
      'LL(DJ.InstallInspected_Complete,'#39'1900-01-01'#39') THEN '#39'06 - Job Com' +
      'plete'#39#13#10#9#9#9'END'#13#10#9#9'WHEN CL.FollowUpSource = '#39'WC'#39' THEN'#13#10#9#9#9'CASE '#13#10 +
      #9#9#9#9'WHEN WJ.ID IS NULL THEN '#39'No Window Coverings'#39#13#10#9#9#9#9'WHEN CONV' +
      'ERT(VARCHAR(10),CL.datelogged,120) >= WJ.LostSale_Date AND WJ.Lo' +
      'stSale_Date IS NOT NULL THEN '#39'09 - Lost Sales'#39#13#10#9#9#9#9'WHEN CONVERT' +
      '(VARCHAR(10),CL.datelogged,120) >= WJ.LostBid_Date AND WJ.LostBi' +
      'd_Date IS NOT NULL THEN '#39'08 - Lost Bid'#39#13#10#9#9#9#9'WHEN CONVERT(VARCHA' +
      'R(10),CL.datelogged,120) < ISNULL(WJ.LoggedIn_Date, '#39'1900-01-01'#39 +
      ') '#13#10#9#9#9#9#9'AND WJ.LostBid_Date IS NOT NULL AND WJ.BidSent_Date IS ' +
      'NULL THEN '#39'07 - Lost Qualifying'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10)' +
      ',CL.datelogged,120) < ISNULL(WJ.LoggedIn_Date, '#39'2100-01-01'#39') OR ' +
      'WJ.BidSent_Date IS NULL THEN '#39'01 - Qualified'#39#13#10#13#10#9#9#9#9'WHEN (CONV' +
      'ERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(WJ.LoggedIn_Date, '#39 +
      '1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < ' +
      'ISNULL(WJ.BidSent_Date,'#39'2100-01-01'#39')) OR WJ.Ordered_Date IS NULL' +
      ' THEN '#39'02 - Bid'#39#13#10#13#10#9#9#9#9'WHEN (CONVERT(VARCHAR(10),CL.datelogged,' +
      '120) >= ISNULL(WJ.BidSent_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(' +
      'VARCHAR(10),CL.datelogged,120) < ISNULL(WJ.Ordered_Date,'#39'2100-01' +
      '-01'#39')) OR WJ.Sold_Date IS NULL THEN '#39'03 - Sold'#39#13#10#13#10#9#9#9#9'WHEN (CON' +
      'VERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(WJ.Ordered_Date, '#39 +
      '1900-01-01'#39')'#13#10#9#9#9#9#9'AND CONVERT(VARCHAR(10),CL.datelogged,120) < ' +
      'ISNULL(WJ.Sold_Date,'#39'2100-01-01'#39')) OR WJ.DeliveryInstall_Complet' +
      'e IS NULL THEN '#39'04 - Ordered'#39#13#10#13#10#9#9#9#9'WHEN CONVERT(VARCHAR(10),CL' +
      '.datelogged,120) >= ISNULL(WJ.Sold_Date, '#39'1900-01-01'#39')'#13#10#9#9#9#9#9'AND' +
      ' CONVERT(VARCHAR(10),CL.datelogged,120) < ISNULL(WJ.DeliveryInst' +
      'all_Complete,'#39'2100-01-01'#39') THEN '#39'05 - Delivered'#39#13#10#13#10#9#9#9#9'WHEN CON' +
      'VERT(VARCHAR(10),CL.datelogged,120) >= ISNULL(WJ.InstallInspecte' +
      'd_Complete,'#39'1900-01-01'#39') THEN '#39'06 - Job Complete'#39#13#10#9#9#9'END'#13#10#9#9'END' +
      ' AS Stage'#13#10'FROM dbo.ChangeLog AS CL'#13#10'INNER JOIN PCJobData JD ON ' +
      'CL.JobID_New = JD.ID'#13#10'INNER JOIN customteamlog CTL ON CL.JobID_N' +
      'ew = CTL.jobnum'#13#10#9'LEFT OUTER JOIN Appliance_Jobs AJ ON AJ.JobID ' +
      '= CL.JobID_New'#13#10#9'LEFT OUTER JOIN CounterTop_Jobs CJ ON CJ.JobID ' +
      '= CL.JobID_New'#13#10#9'LEFT OUTER JOIN Floor_Jobs FJ ON FJ.JobID = CL.' +
      'JobID_New'#13#10#9'LEFT OUTER JOIN Design_Jobs DJ ON DJ.JobID = CL.JobI' +
      'D_New'#13#10#9'LEFT OUTER JOIN Window_Jobs WJ ON WJ.JobID = CL.JobID_Ne' +
      'w'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT LF1.ID'#13#10#9#9',LAG(userlogged,1) OVER ' +
      '(ORDER BY JobID_New, ID) PreviousUserName '#13#10#9#9',LAG(LF1.datelogge' +
      'd, 1) OVER (PARTITION BY LF1.JobID_New,LF1.userlogged ORDER BY L' +
      'F1.JobID_New,LF1.ID) AS PreviousEntryDate'#13#10#9'FROM ChangeLog LF1'#13#10 +
      #9') LF2 ON LF2.ID = CL.ID'#13#10'WHERE CL.JobID_New = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 402532
      end>
    Left = 104
    Top = 344
  end
  object dsFollowups: TDataSource
    DataSet = qryFollowups
    Left = 104
    Top = 392
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 720
    Top = 73
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdFollowUps
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 360
    Top = 312
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdFollowUps
    PopupMenus = <>
    Left = 270
    Top = 338
  end
  object qryJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part' +
      ') = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS' +
      ' VARCHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',J' +
      'D.Job_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFol' +
      'derLink'#13#10'FROM  PCJobData JD '#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4025320000c
      end>
    Left = 120
    Top = 456
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 120
    Top = 504
  end
  object qryFollowupActions: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM FollowupActions'
    Parameters = <>
    Left = 368
    Top = 376
  end
  object dsFollowupActions: TDataSource
    DataSet = qryFollowupActions
    Left = 370
    Top = 424
  end
end
