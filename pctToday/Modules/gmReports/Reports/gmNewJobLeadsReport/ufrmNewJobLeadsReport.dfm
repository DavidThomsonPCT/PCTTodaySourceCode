inherited frmNewJobLeadsReport: TfrmNewJobLeadsReport
  Left = 1939
  Top = 1
  Caption = 'New Job Leads Report'
  ClientHeight = 1042
  ClientWidth = 1800
  Color = clMenuBar
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 1023
    Width = 1800
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1800
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmNewJobLeadsReport.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnRefresh: TToolButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRefreshClick
    end
    object btnResetFilters: TToolButton
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default Settings'
      Caption = 'btnResetFilters'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnResetFiltersClick
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton4: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 219
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = grdReport
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdReport
    end
    object ToolButton2: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Hint = 'Export to Excel...'
      Caption = 'btnExport'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object ToolButton5: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 0
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 0
      Height = 39
      Width = 117
      AnchorX = 450
      AnchorY = 20
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1800
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year'
      'Date Range - By Markets')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1800
    ClientRectTop = 24
  end
  object grdReport: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 1800
    Height = 960
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvReport: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dsNewJobLeads
      DataController.KeyFieldNames = 'Lead_Number'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportLogin_Date
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportbidamount
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportSales_Amount
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportLogin_Date
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Column = tvReportbidamount
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Column = tvReportSales_Amount
        end
        item
          Format = '$,0;(-$,0)'
          Kind = skSum
          Column = tvReportFinalized_Sales_Amount
        end>
      DataController.OnCompare = tvReportDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.Grouping = dtgByDate
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmNewJobLeadsReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportLogin_Date: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'Login_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvReportLead_Number: TcxGridDBColumn
        Caption = 'Lead #'
        DataBinding.FieldName = 'Lead_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 58
      end
      object tvReportScopeofWork: TcxGridDBColumn
        Caption = 'Scope of Work'
        DataBinding.FieldName = 'ScopeofWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportCustomer_Name: TcxGridDBColumn
        Caption = 'Customer Name'
        DataBinding.FieldName = 'Customer_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 163
      end
      object tvReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 147
      end
      object tvReportNext_Follow_Up: TcxGridDBColumn
        Caption = 'Lead Next Follow Up'
        DataBinding.FieldName = 'Next_Follow_Up'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportNextFollowupDate: TcxGridDBColumn
        Caption = 'Bid Next Followup Date'
        DataBinding.FieldName = 'NextFollowupDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportAssigned_Sales_Person: TcxGridDBColumn
        Caption = 'Sales Person'
        DataBinding.FieldName = 'Assigned_Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvReportDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportLogged_In_By: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Logged_In_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvReportCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvReportLast_Changed_On: TcxGridDBColumn
        Caption = 'Last Changed On'
        DataBinding.FieldName = 'Last_Changed_On'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportLast_Changed_By: TcxGridDBColumn
        Caption = 'Last Changed By'
        DataBinding.FieldName = 'Last_Changed_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvReportComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 354
      end
      object tvReportProject_Type: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'Project_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object tvReportCustomerType: TcxGridDBColumn
        Caption = 'Customer Type'
        DataBinding.FieldName = 'CustomerType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportSize: TcxGridDBColumn
        DataBinding.FieldName = 'Size'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportLead_Provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'Lead_Provider'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvReportLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvReportLead_Category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'Lead_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 101
      end
      object tvReportLead_Source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'Lead_Source'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 106
      end
      object tvReportJob_Number_Assigned: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'Job_Number_Assigned'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvReportTotalFinal: TcxGridDBColumn
        Caption = 'Total Job Finalized Amount'
        DataBinding.FieldName = 'TotalFinal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportJob_Number_Assigned_Date: TcxGridDBColumn
        Caption = 'Job Number Assigned Date'
        DataBinding.FieldName = 'Job_Number_Assigned_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportLead_Closed_Date: TcxGridDBColumn
        Caption = 'Lead Closed Date'
        DataBinding.FieldName = 'Lead_Closed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportLead_Closed_Reason: TcxGridDBColumn
        Caption = 'Lead Closed Reason'
        DataBinding.FieldName = 'Lead_Closed_Reason'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Close_Reason_ID'
        Properties.ListColumns = <
          item
            FieldName = 'Close_Reason'
          end>
        Properties.ListSource = dmNewJobLeadsReport.dsLeadCloseReasons
        HeaderAlignmentHorz = taCenter
      end
      object tvReportLead_Closed_By: TcxGridDBColumn
        Caption = 'Lead Closed By'
        DataBinding.FieldName = 'Lead_Closed_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportJob_Address: TcxGridDBColumn
        Caption = 'Job Address'
        DataBinding.FieldName = 'Job_Address'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvReportbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object tvReportApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvReportJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'JobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 670
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 702
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 638
    Top = 4
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 782
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 850
    Top = 5
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdReport
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Page #][Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'New Job Leads Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 570
    Top = 4
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 472
    Top = 288
  end
  object qryNewJobLeads: TADODataSet
    Connection = dmNewJobLeadsReport.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = '#39'01/01/2025'#39' --:StartDate'#13#10'DECLARE' +
      ' @ENDDATE DATETIME = '#39'12/31/2025'#39' --:EndDate'#13#10#13#10'SELECT NJL.Lead_' +
      'Number'#13#10#9',NJL.Login_Date'#13#10#9',NJL.Logged_In_By'#13#10#9',NJL.Customer_Nam' +
      'e'#13#10#9',NJL.Contractor'#13#10#9',NJL.Job_Name'#13#10#9',NJL.Job_Address'#13#10#9',NJL.Ci' +
      'ty'#13#10#9',NJL.Next_Follow_Up'#13#10#9',NJL.Last_Changed_On'#13#10#9',NJL.Last_Chan' +
      'ged_By'#13#10#9',NJL.Comments'#13#10#9',NJL.Assigned_Sales_Person'#13#10#9',NJL.Proje' +
      'ct_Type'#13#10#9',NJL.Lead_Provider'#13#10#9',NJL.Lead_Type'#13#10#9',NJL.Lead_Catego' +
      'ry'#13#10#9',NJL.Lead_Source'#13#10#9',NJL.Lead_Closed_Date'#13#10#9',NJL.Lead_Closed' +
      '_Reason'#13#10#9',NJL.Lead_Closed_By'#13#10#9',NJL.Job_Number_Assigned'#13#10#9',NJL.' +
      'Job_Number_Assigned_Date'#13#10#9',NJL.JobID'#13#10#9',NJL.JobID AS ctJobID'#13#10#9 +
      ',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.bidresultdate'#13#10#9',CTL.b' +
      'idresult'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Part'#13#10#9',JD.Sales_Amount'#13#10#9',J' +
      'D.Finalized_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',CTL.NextFollow' +
      'upDate'#13#10#9',JD.Department'#13#10#9',CS.CabinetJobStage AS JobStage'#13#10#9',NJL' +
      '.CustomerType'#13#10#9',NJL.Size'#13#10#9',NJL.ScopeofWork'#13#10'FROM Leads_NewJobL' +
      'eads NJL'#13#10#9'LEFT OUTER JOIN PCJobData JD ON JD.ID =  NJL.JobID'#13#10#9 +
      'LEFT OUTER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT O' +
      'UTER JOIN vCabinetStage CS ON CS.ID = JD.ID'#13#10'WHERE CAST(NJL.Logi' +
      'n_Date AS DATE) BETWEEN  CAST(@STARTDATE AS DATE) AND  CAST(@END' +
      'DATE AS DATE)'
    Parameters = <
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 704
    Top = 296
  end
  object dsNewJobLeads: TDataSource
    DataSet = qryNewJobLeads
    Left = 704
    Top = 344
  end
end
