inherited frmCustomAppsMain: TfrmCustomAppsMain
  Left = 2126
  Top = 18
  Caption = 'Custom Applications'
  ClientHeight = 980
  ClientWidth = 1254
  Menu = MainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1272
  ExplicitHeight = 1041
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 961
    Width = 1254
    ExplicitTop = 961
    ExplicitWidth = 1254
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1254
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmCustomApps.imgList
    TabOrder = 1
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
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = PCTResetGrid1Click
      GridLink = cxGrid1
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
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
    object ToolButton3: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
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
    object ToolButton4: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnNewAdd: TToolButton
      Left = 305
      Top = 0
      Hint = 'Add New'
      Caption = 'btnNewAdd'
      ImageIndex = 15
      OnClick = btnNewAddClick
    end
    object ToolButton5: TToolButton
      Left = 344
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 16
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 352
      Top = 0
      Hint = 'Export to Excel'
      Caption = 'btnExport'
      ImageIndex = 19
      OnClick = btnExportClick
    end
    object ToolButton6: TToolButton
      Left = 391
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 20
      Style = tbsSeparator
    end
    object btnLoadAll: TToolButton
      Left = 399
      Top = 0
      Hint = 'Show All Records...'
      Caption = 'btnLoadAll'
      ImageIndex = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnLoadAllClick
    end
    object ToolButton7: TToolButton
      Left = 438
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object Panel1: TPanel
      Left = 446
      Top = 0
      Width = 163
      Height = 38
      BevelOuter = bvNone
      Color = clMenu
      ParentBackground = False
      TabOrder = 0
      object edSearchBox: TcxTextEdit
        Left = 6
        Top = 9
        Style.TextColor = clWindowText
        Style.TextStyle = []
        TabOrder = 0
        Text = 'Enter Search Keyword Here...'
        OnEnter = edSearchBoxEnter
        Width = 151
      end
    end
    object ToolButton8: TToolButton
      Left = 609
      Top = 0
      Hint = 'Search Custom Apps'
      Caption = 'Search Custom Apps'
      ImageIndex = 20
      ParentShowHint = False
      ShowHint = True
      OnClick = ToolButton8Click
    end
    object ToolButton11: TToolButton
      Left = 648
      Top = 0
      Width = 8
      Caption = 'ToolButton11'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object ToolButton10: TToolButton
      Left = 656
      Top = 0
      Caption = 'ToolButton10'
      ImageIndex = 21
      OnClick = ToolButton10Click
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 63
    Width = 1254
    Height = 898
    Align = alClient
    TabOrder = 2
    object gvCustomApps: TcxGridDBTableView
      OnDblClick = gvCustomAppsDblClick
      FilterBox.Visible = fvAlways
      OnEditing = gvCustomAppsEditing
      DataController.DataSource = dmCustomApps.dsGrid
      DataController.Filter.Options = [fcoCaseInsensitive, fcoShowOperatorDescription, fcoSoftCompare]
      DataController.KeyFieldNames = 'CAID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'CAID'
          Column = gvCustomAppsCAID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'CAID'
          Column = gvCustomAppsCAID
        end>
      DataController.OnCompare = gvCustomAppsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.Grouping = dtgByDate
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmCustomApps.styOddRow
      OnCustomDrawColumnHeader = gvCustomAppsCustomDrawColumnHeader
      object gvCustomAppsCAID: TcxGridDBColumn
        DataBinding.FieldName = 'CAID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 50
      end
      object gvCustomAppsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomAppsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvCustomAppsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvCustomAppsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvCustomAppsMainCatName: TcxGridDBColumn
        Caption = 'Main Category'
        DataBinding.FieldName = 'MainCatName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsSubCatName: TcxGridDBColumn
        Caption = 'Sub-Category'
        DataBinding.FieldName = 'SubCatName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsRoomName: TcxGridDBColumn
        Caption = 'Room Name'
        DataBinding.FieldName = 'RoomName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsRoomNum: TcxGridDBColumn
        Caption = 'Room #'
        DataBinding.FieldName = 'RoomNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvCustomAppsAPApplianceType: TcxGridDBColumn
        Caption = 'Appliance Panel Type'
        DataBinding.FieldName = 'APApplianceType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsAPApplianceMfg: TcxGridDBColumn
        Caption = 'Appliance Panel Mfg'
        DataBinding.FieldName = 'APApplianceMfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsAPApplianceModel: TcxGridDBColumn
        Caption = 'Appliance Panel Model #'
        DataBinding.FieldName = 'APApplianceModel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvCustomAppsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvCustomAppsLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Kind = ckDateTime
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object gvCustomAppsReceivedDate: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'ReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsPricedDate: TcxGridDBColumn
        Caption = 'Priced Date'
        DataBinding.FieldName = 'PricedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsPrice: TcxGridDBColumn
        DataBinding.FieldName = 'Price'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsPriceNotes: TcxGridDBColumn
        Caption = 'Price Notes'
        DataBinding.FieldName = 'PriceNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppspcJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'pcJobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomAppsStatusReason: TcxGridDBColumn
        Caption = 'Status Reason'
        DataBinding.FieldName = 'StatusReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsStatusDate: TcxGridDBColumn
        Caption = 'Status Date'
        DataBinding.FieldName = 'StatusDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsCustomAppLink: TcxGridDBColumn
        Caption = 'Custom App Link'
        DataBinding.FieldName = 'CustomAppLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvCustomAppsCustomAppLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCustomAppsbidsubmitted: TcxGridDBColumn
        Caption = 'Bid Submitted'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomAppsbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsLF_SIZE: TcxGridDBColumn
        Caption = 'LF Size'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomAppsLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsTarget_Finalized_DT: TcxGridDBColumn
        Caption = 'Target Finalized Date'
        DataBinding.FieldName = 'Target_Finalized_DT'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsLF_Size_Final: TcxGridDBColumn
        Caption = 'LF Size Final'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvCustomAppsPlanned_Shipped_Date: TcxGridDBColumn
        Caption = 'Planned Shipped Date'
        DataBinding.FieldName = 'Planned_Shipped_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsPlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 75
      end
      object gvCustomAppsShipped: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsPendingInfo: TcxGridDBColumn
        Caption = 'Pending Info Required'
        DataBinding.FieldName = 'PendingInfo'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsEst_Bid_Hours: TcxGridDBColumn
        Caption = 'Bid Hrs'
        DataBinding.FieldName = 'Est_Bid_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvCustomAppsEst_Final_Hours: TcxGridDBColumn
        Caption = 'Final Hrs'
        DataBinding.FieldName = 'Est_Final_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvCustomAppsEst_Eng_Hours: TcxGridDBColumn
        Caption = 'Eng Hrs'
        DataBinding.FieldName = 'Est_Eng_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvCustomAppsEst_Shop_Hours: TcxGridDBColumn
        Caption = 'Mfg Hrs'
        DataBinding.FieldName = 'Est_Shop_Hours'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvCustomAppsSort: TcxGridDBColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvCustomAppsReturnedToSales: TcxGridDBColumn
        Caption = 'Returned To Sales'
        DataBinding.FieldName = 'ReturnedToSales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCustomAppsReturnedReason: TcxGridDBColumn
        Caption = 'Returned To Sales Reason'
        DataBinding.FieldName = 'ReturnedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvCustomAppsReceivedFromSales: TcxGridDBColumn
        Caption = 'Received From Sales'
        DataBinding.FieldName = 'ReceivedFromSales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object gvCustomAppFinish: TcxGridDBBandedTableView
      PopupMenu = popColorCell
      OnEditing = gvCustomAppFinishEditing
      DataController.DataSource = dmCustomApps.dsFinish
      DataController.KeyFieldNames = 'CAID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvCustomAppFinishCAID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvCustomAppFinishCAID
        end>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmCustomApps.styOddRow
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmCustomApps.cxStyle1
        end
        item
          Caption = 'Office'
          Styles.Header = dmCustomApps.cxStyle1
        end
        item
          Caption = 'Manufacturing'
          Styles.Header = dmCustomApps.cxStyle1
        end
        item
          Caption = 'Customer'
          Styles.Header = dmCustomApps.cxStyle1
        end>
      object gvCustomAppFinishID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinishCAID: TcxGridDBBandedColumn
        Caption = 'CA #'
        DataBinding.FieldName = 'CAID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinishJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinishPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCustomAppFinishJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvCustomAppFinishSales_Initial: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvCustomAppFinishMaterial: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Material'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvCustomAppFinishFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvCustomAppFinishQuantity: TcxGridDBBandedColumn
        Caption = 'Qty'
        DataBinding.FieldName = 'Quantity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvCustomAppFinishApprox_LF: TcxGridDBBandedColumn
        Caption = 'Approx LF'
        DataBinding.FieldName = 'Approx_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvCustomAppFinishDoorStyle: TcxGridDBBandedColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvCustomAppFinishConstruction: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Construction'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvCustomAppFinishMainCat: TcxGridDBBandedColumn
        DataBinding.FieldName = 'MainCat'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvCustomAppFinishSubCat: TcxGridDBBandedColumn
        DataBinding.FieldName = 'SubCat'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvCustomAppFinishGlaze_Color: TcxGridDBBandedColumn
        Caption = 'Glaze Color'
        DataBinding.FieldName = 'Glaze_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvCustomAppFinishGlaze_Accented: TcxGridDBBandedColumn
        Caption = 'Accent'
        DataBinding.FieldName = 'Glaze_Accented'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvCustomAppFinishGlaze_Full: TcxGridDBBandedColumn
        Caption = 'Full'
        DataBinding.FieldName = 'Glaze_Full'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvCustomAppFinishDistress_WormHole: TcxGridDBBandedColumn
        Caption = 'Worm Hole'
        DataBinding.FieldName = 'Distress_WormHole'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvCustomAppFinishDistress_Gouge: TcxGridDBBandedColumn
        Caption = 'Gouge'
        DataBinding.FieldName = 'Distress_Gouge'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object gvCustomAppFinishDistress_Dent: TcxGridDBBandedColumn
        Caption = 'Dent'
        DataBinding.FieldName = 'Distress_Dent'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object gvCustomAppFinishDistress_Rub: TcxGridDBBandedColumn
        Caption = 'Rub'
        DataBinding.FieldName = 'Distress_Rub'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.DisplayGrayed = 'False'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 20
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_CustomColor: TcxGridDBBandedColumn
        Caption = 'Custom Color #'
        DataBinding.FieldName = 'Int_CustomColor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
      object gvCustomAppFinishPrice: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Price'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 22
        Position.RowIndex = 0
      end
      object gvCustomAppFinishPriceNotes: TcxGridDBBandedColumn
        Caption = 'Price Notes'
        DataBinding.FieldName = 'PriceNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 23
        Position.RowIndex = 0
      end
      object gvCustomAppFinishLoggedInBy: TcxGridDBBandedColumn
        Caption = 'Request By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 24
        Position.RowIndex = 0
      end
      object gvCustomAppFinishLoggedInDate: TcxGridDBBandedColumn
        Caption = 'Requested Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 25
        Position.RowIndex = 0
      end
      object gvCustomAppFinishSort: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 29
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_PrelimSample: TcxGridDBBandedColumn
        Caption = 'Prelim Sample'
        DataBinding.FieldName = 'Int_PrelimSample'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_PrelimSampleApproved: TcxGridDBBandedColumn
        Caption = 'Prelim Sample Approved'
        DataBinding.FieldName = 'Int_PrelimSampleApproved'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_DoorOrdered: TcxGridDBBandedColumn
        Caption = 'Door Ordered'
        DataBinding.FieldName = 'Int_DoorOrdered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_DoorReceived: TcxGridDBBandedColumn
        Caption = 'Door Received'
        DataBinding.FieldName = 'Int_DoorReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_GivenToMfg: TcxGridDBBandedColumn
        Caption = 'Given to Mfg'
        DataBinding.FieldName = 'Int_GivenToMfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_NeedBy: TcxGridDBBandedColumn
        Caption = 'Need By'
        DataBinding.FieldName = 'Int_NeedBy'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvCustomAppFinishInt_NeedByStylesGetContentStyle
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_StartedOn: TcxGridDBBandedColumn
        Caption = 'Started On'
        DataBinding.FieldName = 'Int_StartedOn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_DeliverToOffice: TcxGridDBBandedColumn
        Caption = 'Delivered to Office'
        DataBinding.FieldName = 'Int_DeliverToOffice'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_SentToCustomer: TcxGridDBBandedColumn
        Caption = 'Sent to Sales Rep'
        DataBinding.FieldName = 'Int_SentToCustomer'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_ApprovedByCustomer: TcxGridDBBandedColumn
        Caption = 'Approved by Custom Apps'
        DataBinding.FieldName = 'Int_ApprovedByCustomer'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinishInt_CancelledByCustomer: TcxGridDBBandedColumn
        Caption = 'Cancelled By Customer'
        DataBinding.FieldName = 'Int_CancelledByCustomer'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinishHighlight_Red: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Highlight_Red'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 26
        Position.RowIndex = 0
      end
      object gvCustomAppFinishHighlight_Yellow: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Highlight_Yellow'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 27
        Position.RowIndex = 0
      end
      object gvCustomAppFinishStage: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 28
        Position.RowIndex = 0
      end
    end
    object gvCustomAppFinish2: TcxGridDBBandedTableView
      OnEditing = gvCustomAppFinish2Editing
      DataController.DataSource = dmCustomApps.dsFinish
      DataController.KeyFieldNames = 'CAID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvCustomAppFinish2CAID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvCustomAppFinish2CAID
        end>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmCustomApps.styOddRow
      Bands = <
        item
          Caption = 'Job Information'
          Styles.Header = dmCustomApps.cxStyle1
        end
        item
          Caption = 'Office'
          Styles.Header = dmCustomApps.cxStyle1
        end
        item
          Caption = 'Customer'
          Styles.Header = dmCustomApps.cxStyle1
        end>
      object gvCustomAppFinish2ID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2CAID: TcxGridDBBandedColumn
        Caption = 'CA #'
        DataBinding.FieldName = 'CAID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2JobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Part: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Job_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Sales_Initial: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Material: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Material'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Finish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Quantity: TcxGridDBBandedColumn
        Caption = 'Qty'
        DataBinding.FieldName = 'Quantity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Approx_LF: TcxGridDBBandedColumn
        Caption = 'Approx LF'
        DataBinding.FieldName = 'Approx_LF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2DoorStyle: TcxGridDBBandedColumn
        Caption = 'Door Style'
        DataBinding.FieldName = 'DoorStyle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2MainCat: TcxGridDBBandedColumn
        DataBinding.FieldName = 'MainCat'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2SubCat: TcxGridDBBandedColumn
        DataBinding.FieldName = 'SubCat'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Construction: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Construction'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Supplier: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Supplier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Int_CustomColor: TcxGridDBBandedColumn
        Caption = 'Custom Color #'
        DataBinding.FieldName = 'Int_CustomColor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Price: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Price'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2PriceNotes: TcxGridDBBandedColumn
        Caption = 'Price Notes'
        DataBinding.FieldName = 'PriceNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2LoggedInBy: TcxGridDBBandedColumn
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2LoggedInDate: TcxGridDBBandedColumn
        Caption = 'Requested Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Sort: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_RequestDate: TcxGridDBBandedColumn
        Caption = 'Request Date'
        DataBinding.FieldName = 'Ext_RequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_ExistingColor: TcxGridDBBandedColumn
        Caption = 'Existing Color'
        DataBinding.FieldName = 'Ext_ExistingColor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_EmailSent: TcxGridDBBandedColumn
        Caption = 'Email Sent'
        DataBinding.FieldName = 'Ext_EmailSent'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_SampleReceived: TcxGridDBBandedColumn
        Caption = 'Sample Received'
        DataBinding.FieldName = 'Ext_SampleReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_ColorChecked: TcxGridDBBandedColumn
        Caption = 'Color Checked'
        DataBinding.FieldName = 'Ext_ColorChecked'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_SamplesToSales: TcxGridDBBandedColumn
        Caption = 'Sample to Sales'
        DataBinding.FieldName = 'Ext_SamplesToSales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_SentToCustomer: TcxGridDBBandedColumn
        Caption = 'Sent to Customer'
        DataBinding.FieldName = 'Ext_SentToCustomer'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_ApprovedByCustomer: TcxGridDBBandedColumn
        Caption = 'Approved by Customer'
        DataBinding.FieldName = 'Ext_ApprovedByCustomer'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Ext_CancelledByCustomer: TcxGridDBBandedColumn
        Caption = 'Cancelled By Customer'
        DataBinding.FieldName = 'Ext_CancelledByCustomer'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvCustomAppFinish2Stage: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 85
        Position.BandIndex = 0
        Position.ColIndex = 20
        Position.RowIndex = 0
      end
    end
    object Level1: TcxGridLevel
      GridView = gvCustomApps
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 1254
    Height = 24
    Align = alTop
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Process View'
      'Waiting to Price'
      'Waiting to Finalize'
      'Waiting to Manufacture'
      'Waiting to Ship / Install'
      'Waiting to Complete'
      'Internal Finish'
      'External Finish')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1254
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 688
    Top = 262
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 734
    Top = 262
  end
  inherited tmrCheckUpdate: TTimer
    Left = 642
    Top = 262
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 780
    Top = 262
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Work In Process'
    Version = 0
    Left = 827
    Top = 262
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Custom Applications')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process Report'
      ReportDocument.CreationDate = 40234.535560254630000000
      ReportDocument.Creator = 'PCT'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object dxComponentPrinter1Link2: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Finish Sample Requests')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Finish Sample Requests'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object MainMenu1: TMainMenu
    Left = 873
    Top = 262
    object Reports1: TMenuItem
      Caption = 'Reports'
      object CustomAppsReport1: TMenuItem
        Caption = 'Custom Apps Report'
        OnClick = CustomAppsReport1Click
      end
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 919
    Top = 262
  end
  object popColorCell: TPopupMenu
    Left = 966
    Top = 262
    object ColorCellRed: TMenuItem
      Caption = 'Today (red)'
      OnClick = ColorCellRedClick
    end
    object ColorCellYellow: TMenuItem
      Caption = 'Tomorrow (yellow)'
      OnClick = ColorCellYellowClick
    end
    object ClearHighlights1: TMenuItem
      Caption = 'Clear Highlights'
      OnClick = ClearHighlights1Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 184
    Top = 248
  end
end
