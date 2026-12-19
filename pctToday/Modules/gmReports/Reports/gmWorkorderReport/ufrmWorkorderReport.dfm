inherited frmWorkorderReport: TfrmWorkorderReport
  Left = 901
  Top = 19
  Caption = 'Workorder Turned In Report'
  WindowState = wsMaximized
  TextHeight = 13
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWorkorderReport.imgList
    TabOrder = 1
    ExplicitWidth = 1577
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'Refresh Grid'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'Reset Grid'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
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
      ImageIndex = 0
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
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton5: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object ToolButton6: TToolButton
      Left = 344
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 12
      Style = tbsSeparator
    end
    object btnDateRange: TToolButton
      Left = 352
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object ToolButton2: TToolButton
      Left = 391
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 399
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
      Height = 38
      Width = 117
      AnchorX = 458
      AnchorY = 19
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 658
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
      '')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1577
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 654
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 63
    Width = 658
    Height = 276
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 1577
    ExplicitHeight = 919
    object gvWorkorderReport: TcxGridDBTableView
      OnEditing = gvWorkorderReportEditing
      DataController.DataSource = dmWorkorderReport.dsWorkorderReport
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvWorkorderReportwonum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvWorkorderReportwonum
        end>
      DataController.OnCompare = gvReleaseHistoryReportDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmWorkorderReport.styOddRow
      OnCustomDrawColumnHeader = gvWorkorderReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvWorkorderReportCustomDrawGroupCell
      object gvWorkorderReportSort: TcxGridDBColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object gvWorkorderReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportwoJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'woJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportpart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWorkorderReportSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvWorkorderReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvWorkorderReportJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkorderReportSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWorkorderReportStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvWorkorderReportSuitePOBox: TcxGridDBColumn
        Caption = 'PO Box / Suite #'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvWorkorderReportLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportQuantityParts: TcxGridDBColumn
        Caption = 'Quantity & Parts Info'
        DataBinding.FieldName = 'wodescription'
        PropertiesClassName = 'TcxRichEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWorkorderReportwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWorkorderReportwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvWorkorderReportTurnedInDate: TcxGridDBColumn
        Caption = 'Turned In Date'
        DataBinding.FieldName = 'TurnedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkorderReportwologgedin: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoNextFollowupDate: TcxGridDBColumn
        Caption = 'Followup Date'
        DataBinding.FieldName = 'woNextFollowupDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 70
      end
      object gvWorkorderReportFUCount: TcxGridDBColumn
        Caption = '# of Followups'
        DataBinding.FieldName = 'FUCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkorderReportworeinstateddate: TcxGridDBColumn
        Caption = 'Reinstate Date'
        DataBinding.FieldName = 'woreinstateddate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportMTO_Started_Date: TcxGridDBColumn
        Caption = 'MTO Started'
        DataBinding.FieldName = 'MTO_Started_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportMTO_Checked_Date: TcxGridDBColumn
        Caption = 'MTO Checked'
        DataBinding.FieldName = 'MTO_Checked_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportMTO_Expected_Date: TcxGridDBColumn
        Caption = 'MTO Expected'
        DataBinding.FieldName = 'MTO_Expected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoTargetedShopComplete: TcxGridDBColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'woTargetedShopComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object gvWorkorderReportwoReceived: TcxGridDBColumn
        Caption = 'WO Received'
        DataBinding.FieldName = 'woReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkorderReportwoEngineered: TcxGridDBColumn
        Caption = 'Engineered'
        DataBinding.FieldName = 'woEngineered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvWorkorderReportwoManufactured: TcxGridDBColumn
        Caption = 'Manufactured'
        DataBinding.FieldName = 'woManufactured'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvWorkorderReportwoFinished: TcxGridDBColumn
        Caption = 'Finished'
        DataBinding.FieldName = 'woFinished'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvWorkorderReportwoappt_completedate: TcxGridDBColumn
        Caption = 'Completed'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object gvWorkorderReportwobinnum: TcxGridDBColumn
        Caption = 'Bin #'
        DataBinding.FieldName = 'wobinnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvWorkorderReportwoshippedby: TcxGridDBColumn
        Caption = 'Scheduled By'
        DataBinding.FieldName = 'woshippedby'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoappt_commitdate: TcxGridDBColumn
        Caption = 'Committed Date'
        DataBinding.FieldName = 'woappt_commitdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoapptdate: TcxGridDBColumn
        Caption = 'Appt. Date'
        DataBinding.FieldName = 'woapptdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkorderReportwoby: TcxGridDBColumn
        Caption = 'By'
        DataBinding.FieldName = 'woby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvWorkorderReportStop_Num: TcxGridDBColumn
        Caption = 'Stop #'
        DataBinding.FieldName = 'Stop_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportArrival_Time: TcxGridDBColumn
        Caption = 'Arrival Time'
        DataBinding.FieldName = 'Arrival_Time'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportLength_Appt: TcxGridDBColumn
        Caption = 'Appt. Length'
        DataBinding.FieldName = 'Length_Appt'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoContactName2: TcxGridDBColumn
        Caption = 'Contact Name'
        DataBinding.FieldName = 'woContactName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoContactPhone2: TcxGridDBColumn
        Caption = 'Contact Phone'
        DataBinding.FieldName = 'woContactOfficePhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvWorkorderReportwoLinktoPDF: TcxGridDBColumn
        Caption = 'Work Order PDF'
        DataBinding.FieldName = 'woLinktoPDF'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvWorkorderReportGreenFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderReportGreenFolderLink: TcxGridDBColumn
        Caption = 'Green Folder PDF'
        DataBinding.FieldName = 'GreenFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvWorkorderReportGreenFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderReportwoLinktoRFA: TcxGridDBColumn
        Caption = 'RFA PDF'
        DataBinding.FieldName = 'woLinktoRFA'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkorderReportwoErrorsComplete: TcxGridDBColumn
        Caption = 'Errors Complete'
        DataBinding.FieldName = 'woErrorsComplete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoErrorCount: TcxGridDBColumn
        Caption = 'Error Count'
        DataBinding.FieldName = 'woErrorCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportwoErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'woErrorCost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvWorkorderReportWho_Requested: TcxGridDBColumn
        Caption = 'Who Requested'
        DataBinding.FieldName = 'Who_Requested'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportProblem_Arrises: TcxGridDBColumn
        Caption = 'Problem Arises'
        DataBinding.FieldName = 'Problem_Arrises'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportRequest_Turned_In: TcxGridDBColumn
        Caption = 'Request Turned In'
        DataBinding.FieldName = 'Request_Turned_In'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportDocs_Complete: TcxGridDBColumn
        Caption = 'Docs Complete'
        DataBinding.FieldName = 'Docs_Complete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkorderReportStage_1_Complete_DT: TcxGridDBColumn
        Caption = 'Stage 1 Complete'
        DataBinding.FieldName = 'Stage_1_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkorderReportStage_2_Complete_DT: TcxGridDBColumn
        Caption = 'Stage 2 Complete'
        DataBinding.FieldName = 'Stage_2_Complete_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkorderReportwoCreatedBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'woCreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoFinalizedDate: TcxGridDBColumn
        Caption = 'WO Finalized Date'
        DataBinding.FieldName = 'woFinalizedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoFinalizedAmount: TcxGridDBColumn
        Caption = 'WO Finalized Amount'
        DataBinding.FieldName = 'woFinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoPaymentReceived: TcxGridDBColumn
        Caption = 'WO Payment Received'
        DataBinding.FieldName = 'woPaymentReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportpd_FieldManager: TcxGridDBColumn
        Caption = 'Field Manager'
        DataBinding.FieldName = 'pd_FieldManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvWorkorderReportwoCancel: TcxGridDBColumn
        Caption = 'WO Cancelled'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportwoappt_loggedindate: TcxGridDBColumn
        Caption = 'WO Scored Date'
        DataBinding.FieldName = 'woappt_loggedindate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvWorkorderReportStage_5_Complete_DT: TcxGridDBColumn
        Caption = 'WO Complete Date'
        DataBinding.FieldName = 'woCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object Level1: TcxGridLevel
      GridView = gvWorkorderReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 574
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 606
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 542
    Top = 6
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 694
    Top = 6
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 787
    Top = 5
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 884
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
        '[Date & Time Printed]'
        '[Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Manufacturing Complete Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 42356.382231111120000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 976
    Top = 6
  end
end
