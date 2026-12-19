inherited frmMTO: TfrmMTO
  Left = 1930
  Top = 5
  Caption = 'Materials To Order'
  ClientHeight = 805
  ClientWidth = 1561
  Menu = JvMainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 786
    Width = 1561
  end
  object grdMTO: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1561
    Height = 745
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdMTOActiveTabChanged
    ExplicitWidth = 658
    ExplicitHeight = 278
    object tvMTO: TcxGridDBTableView
      OnDblClick = tvMTODblClick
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
      OnCellClick = tvMTOCellClick
      OnEditing = tvMTOEditing
      DataController.DataSource = dsMTOs
      DataController.DetailKeyFieldNames = 'JobID'
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvMTOID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvMTOID
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMTO.styOddRow
      OnCustomDrawColumnHeader = tvMTOCustomDrawColumnHeader
      object tvMTOMTO_Stage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'MTO_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvMTOID: TcxGridDBColumn
        Caption = 'MTO #'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soDescending
        Width = 60
      end
      object tvMTOJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMTOJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMTOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvMTOwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMTOContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMTOJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvMTODept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvMTOMTO_LoggedInDate: TcxGridDBColumn
        Caption = 'Order Logged In'
        DataBinding.FieldName = 'MTO_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'MTO_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Complete_Date: TcxGridDBColumn
        Caption = 'Order Entry Complete'
        DataBinding.FieldName = 'MTO_Complete_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Complete_By: TcxGridDBColumn
        Caption = 'Order Entry Complete By'
        DataBinding.FieldName = 'MTO_Complete_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Checked_Date: TcxGridDBColumn
        Caption = 'Orders Checked'
        DataBinding.FieldName = 'MTO_Checked_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Checked_By: TcxGridDBColumn
        Caption = 'Checked By'
        DataBinding.FieldName = 'MTO_Checked_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Started_Date: TcxGridDBColumn
        Caption = 'Order Started'
        DataBinding.FieldName = 'MTO_Started_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Started_By: TcxGridDBColumn
        Caption = 'Order Started By'
        DataBinding.FieldName = 'MTO_Started_By'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOMTO_Ordered_Date: TcxGridDBColumn
        Caption = 'All Orders Placed'
        DataBinding.FieldName = 'MTO_Ordered_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Ordered_By: TcxGridDBColumn
        Caption = 'Ordered By'
        DataBinding.FieldName = 'MTO_Ordered_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Received_Date: TcxGridDBColumn
        Caption = 'All Orders Received'
        DataBinding.FieldName = 'MTO_Received_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOMTO_Received_By: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'MTO_Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvMTOLinkToMTO: TcxGridDBColumn
        Caption = 'Related Docs'
        DataBinding.FieldName = 'LinkToMTO'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = tvMTOLinkToMTOGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvMTOMTO_Notes: TcxGridDBColumn
        Caption = 'Order Notes'
        DataBinding.FieldName = 'MTO_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvMTOKPOrder: TcxGridDBColumn
        Caption = 'Knobs & Pulls'
        DataBinding.FieldName = 'KPOrder'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOTwo_Week_Call: TcxGridDBColumn
        Caption = '2 Week Call'
        DataBinding.FieldName = 'Two_Week_Call'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOOne_Week_Call: TcxGridDBColumn
        Caption = '1 Week Call'
        DataBinding.FieldName = 'One_Week_Call'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOTwo_Day_Call: TcxGridDBColumn
        Caption = '2 Day Call'
        DataBinding.FieldName = 'Two_Day_Call'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvMTOMfg_StartStylesGetContentStyle
        Width = 75
      end
      object tvMTOOrderMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start when Ordered'
        DataBinding.FieldName = 'OrderMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOItemCount: TcxGridDBColumn
        Caption = 'No. of Items'
        DataBinding.FieldName = 'ItemCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMTOGLAccounts: TcxGridDBColumn
        Caption = 'GL Accounts'
        DataBinding.FieldName = 'GLAccount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object tvOutstandingPOs: TcxGridDBTableView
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
      OnEditing = tvOutstandingPOsEditing
      DataController.DataSource = dsOutstandingPOs
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOutstandingPOsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOutstandingPOsJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new order'
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      OnCustomDrawColumnHeader = tvOutstandingPOsCustomDrawColumnHeader
      object tvOutstandingPOsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 75
      end
      object tvOutstandingPOsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Visible = False
        Width = 75
      end
      object tvOutstandingPOsMTO_ID: TcxGridDBColumn
        DataBinding.FieldName = 'MTO_ID'
        Visible = False
        Width = 75
      end
      object tvOutstandingPOsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOutstandingPOsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvOutstandingPOswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvOutstandingPOsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvOutstandingPOsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvOutstandingPOsDept: TcxGridDBColumn
        DataBinding.FieldName = 'Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvOutstandingPOsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsOrderMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start when Ordered'
        DataBinding.FieldName = 'OrderMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvOutstandingPOsQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvOutstandingPOsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvOutstandingPOsPartDescription: TcxGridDBColumn
        Caption = 'Item Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvOutstandingPOsMaterial: TcxGridDBColumn
        DataBinding.FieldName = 'Material'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOutstandingPOsManuf: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'Manuf'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvOutstandingPOsLink: TcxGridDBColumn
        DataBinding.FieldName = 'Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOutstandingPOsNotes: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOutstandingPOsSpecial: TcxGridDBColumn
        Caption = 'Special Order'
        DataBinding.FieldName = 'Special'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvOutstandingPOsDist: TcxGridDBColumn
        Caption = 'Distributor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOutstandingPOsDistStock: TcxGridDBColumn
        Caption = 'Dist Stock Item'
        DataBinding.FieldName = 'DistStock'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 44
      end
      object tvOutstandingPOsOrder_Date: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsOrder_By: TcxGridDBColumn
        Caption = 'Ordered By'
        DataBinding.FieldName = 'Order_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsExpected_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Expected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvOutstandingPOsExpected_DateStylesGetContentStyle
        Width = 75
      end
      object tvOutstandingPOsPONum: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 75
      end
      object tvOutstandingPOsReceived_Date: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'Received_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = tvOutstandingPOsReceived_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsReceived_By: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsOrder_LoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Order_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsOrder_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Order_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOutstandingPOsAcct_Notes: TcxGridDBColumn
        Caption = 'Notes'
        DataBinding.FieldName = 'Acct_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 176
      end
    end
    object tvMTOItems: TcxGridDBTableView
      OnDblClick = tvMTOItemsDblClick
      DataController.DataSource = dsMTOItems
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'GridID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvMTOItemsID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvMTOItemsID
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      OnCustomDrawColumnHeader = tvMTOItemsCustomDrawColumnHeader
      object tvMTOItemsGridID: TcxGridDBColumn
        DataBinding.FieldName = 'GridID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOItemsMTO_Stage: TcxGridDBColumn
        Caption = 'MTO Stage'
        DataBinding.FieldName = 'MTO_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMTOItemsID: TcxGridDBColumn
        Caption = 'MTO #'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvMTOItemsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvMTOItemsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 163
      end
      object tvMTOItemsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 171
      end
      object tvMTOItemsMTO_LoggedInDate: TcxGridDBColumn
        Caption = 'Order Logged In'
        DataBinding.FieldName = 'MTO_LoggedInDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsMTO_LoggedInBy: TcxGridDBColumn
        Caption = 'Order Logged By'
        DataBinding.FieldName = 'MTO_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 142
      end
      object tvMTOItemsOrder_LoggedInBy: TcxGridDBColumn
        Caption = 'Item Logged By'
        DataBinding.FieldName = 'Order_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvMTOItemsDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvMTOItemsOrder_LoggedInDate: TcxGridDBColumn
        Caption = 'Item Logged In'
        DataBinding.FieldName = 'Order_LoggedInDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Complete_Date: TcxGridDBColumn
        Caption = 'Order Entry Complete'
        DataBinding.FieldName = 'MTO_Complete_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Complete_By: TcxGridDBColumn
        Caption = 'Order Entry Complete By'
        DataBinding.FieldName = 'MTO_Complete_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvMTOItemsMTO_Checked_Date: TcxGridDBColumn
        Caption = 'Orders Checked'
        DataBinding.FieldName = 'MTO_Checked_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Checked_By: TcxGridDBColumn
        Caption = 'Order Checked By'
        DataBinding.FieldName = 'MTO_Checked_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 121
      end
      object tvMTOItemsMTO_Started_Date: TcxGridDBColumn
        Caption = 'Order Started'
        DataBinding.FieldName = 'MTO_Started_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Ordered_Date: TcxGridDBColumn
        Caption = 'Order Ordered Date'
        DataBinding.FieldName = 'MTO_Ordered_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsOrder_Date: TcxGridDBColumn
        Caption = 'Item Order Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Ordered_By: TcxGridDBColumn
        Caption = 'All Orders Placed'
        DataBinding.FieldName = 'MTO_Ordered_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Received_Date: TcxGridDBColumn
        Caption = 'All Orders Received'
        DataBinding.FieldName = 'MTO_Received_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Received_By: TcxGridDBColumn
        Caption = 'Order Received By'
        DataBinding.FieldName = 'MTO_Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvMTOItemsReceived_Date: TcxGridDBColumn
        Caption = 'Item Received Date'
        DataBinding.FieldName = 'Received_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsReceived_By: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOItemsLinkToMTO: TcxGridDBColumn
        Caption = 'Related Docs'
        DataBinding.FieldName = 'LinkToMTO'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = 'file://'
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvMTOItemsMTO_Notes: TcxGridDBColumn
        Caption = 'Order Notes'
        DataBinding.FieldName = 'MTO_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvMTOItemsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object tvMTOItemsItemStage: TcxGridDBColumn
        Caption = 'Item Stage'
        DataBinding.FieldName = 'ItemStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvMTOItemsKPOrder: TcxGridDBColumn
        Caption = 'Knobs & Pulls'
        DataBinding.FieldName = 'KPOrder'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvMTOItemsMfg_StartStylesGetContentStyle
        Width = 80
      end
      object tvMTOItemsOrderMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start when Ordered'
        DataBinding.FieldName = 'OrderMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvMTOItemsNo_Orders: TcxGridDBColumn
        Caption = 'No Orders'
        DataBinding.FieldName = 'No_Orders'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvMTOItemsMTO_Started_By: TcxGridDBColumn
        Caption = 'Order Started By'
        DataBinding.FieldName = 'MTO_Started_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvMTOItemsMTO_Cancelled_Date: TcxGridDBColumn
        Caption = 'Order Cancelled Date'
        DataBinding.FieldName = 'MTO_Cancelled_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsMTO_Cancelled_By: TcxGridDBColumn
        Caption = 'Order Cancelled By'
        DataBinding.FieldName = 'MTO_Cancelled_By'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvMTOItemsApproveMgr: TcxGridDBColumn
        Caption = 'Approve Mgr'
        DataBinding.FieldName = 'ApproveMgr'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvMTOItemsTwo_Week_Call: TcxGridDBColumn
        Caption = '2 Week Call'
        DataBinding.FieldName = 'Two_Week_Call'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsOne_Week_Call: TcxGridDBColumn
        Caption = '1 Week Call'
        DataBinding.FieldName = 'One_Week_Call'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsTwo_Day_Call: TcxGridDBColumn
        Caption = '2 Day Call'
        DataBinding.FieldName = 'Two_Day_Call'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvMTOItemsPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMTOItemsQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOItemsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object tvMTOItemsDist: TcxGridDBColumn
        Caption = 'Dist/Vendor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvMTOItemsParts_CancelledDate: TcxGridDBColumn
        Caption = 'Item Cancelled Date'
        DataBinding.FieldName = 'Parts_CancelledDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMTOItemsOrder_By: TcxGridDBColumn
        Caption = 'Item Order By'
        DataBinding.FieldName = 'Order_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
    end
    object tvExpectedPOs: TcxGridDBTableView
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
      DataController.DataSource = dsExpectedPOs
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvExpectedPOsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvExpectedPOsJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new order'
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.GroupSummaryLayout = gslAlignWithColumns
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      object tvExpectedPOsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 75
      end
      object tvExpectedPOsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Visible = False
        Width = 75
      end
      object tvExpectedPOsMTO_ID: TcxGridDBColumn
        DataBinding.FieldName = 'MTO_ID'
        Visible = False
        Width = 75
      end
      object tvExpectedPOsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvExpectedPOsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvExpectedPOswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvExpectedPOsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvExpectedPOsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvExpectedPOsDept: TcxGridDBColumn
        DataBinding.FieldName = 'Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvExpectedPOsMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvExpectedPOsMfg_StartStylesGetContentStyle
        Width = 75
      end
      object tvExpectedPOsOrderMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start when Ordered'
        DataBinding.FieldName = 'OrderMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvExpectedPOsQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvExpectedPOsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvExpectedPOsPartDescription: TcxGridDBColumn
        Caption = 'Item Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 182
      end
      object tvExpectedPOsMaterial: TcxGridDBColumn
        DataBinding.FieldName = 'Material'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvExpectedPOsManuf: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'Manuf'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvExpectedPOsLink: TcxGridDBColumn
        DataBinding.FieldName = 'Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExpectedPOsNotes: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExpectedPOsSpecial: TcxGridDBColumn
        Caption = 'Special Order'
        DataBinding.FieldName = 'Special'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvExpectedPOsDist: TcxGridDBColumn
        Caption = 'Distributor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 87
      end
      object tvExpectedPOsDistStock: TcxGridDBColumn
        Caption = 'Dist Stock Item'
        DataBinding.FieldName = 'DistStock'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvExpectedPOsOrder_Date: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsOrder_By: TcxGridDBColumn
        Caption = 'Ordered By'
        DataBinding.FieldName = 'Order_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsExpected_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Expected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object tvExpectedPOsPONum: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 68
      end
      object tvExpectedPOsReceived_Date: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'Received_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = tvExpectedPOsReceived_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsReceived_By: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsOrder_LoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Order_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsOrder_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Order_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExpectedPOsAcct_Notes: TcxGridDBColumn
        Caption = 'Notes'
        DataBinding.FieldName = 'Acct_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object tvToBeOrdered: TcxGridDBTableView
      PopupMenu = pmToBeOrdered
      OnDblClick = tvToBeOrderedDblClick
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
      OnEditing = tvToBeOrderedEditing
      DataController.DataSource = dsToBeOrdered
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvToBeOrderedJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvToBeOrderedJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new order'
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.GroupSummaryLayout = gslAlignWithColumns
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      object tvToBeOrderedID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 75
      end
      object tvToBeOrderedJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 75
      end
      object tvToBeOrderedMTO_ID: TcxGridDBColumn
        Caption = 'MTO #'
        DataBinding.FieldName = 'MTO_ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvToBeOrderedJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 55
      end
      object tvToBeOrderedItemSourceID: TcxGridDBColumn
        Caption = 'PreOrder Item'
        DataBinding.FieldName = 'ItemSourceID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvToBeOrderedPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvToBeOrderedwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvToBeOrderedContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvToBeOrderedJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvToBeOrderedMTO_Notes: TcxGridDBColumn
        Caption = 'Order Notes'
        DataBinding.FieldName = 'MTO_Notes'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvToBeOrderedDept: TcxGridDBColumn
        DataBinding.FieldName = 'Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvToBeOrderedReadyToOrderDate: TcxGridDBColumn
        Caption = 'Ready To Order Date'
        DataBinding.FieldName = 'ReadyToOrderDate'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedReadyToOrderBy: TcxGridDBColumn
        Caption = 'Ready To Order By'
        DataBinding.FieldName = 'ReadyToOrderBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedToBeOrderedByDate: TcxGridDBColumn
        Caption = 'To Be Ordered By Date'
        DataBinding.FieldName = 'ToBeOrderedByDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 76
      end
      object tvToBeOrderedMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvToBeOrderedMfg_StartStylesGetContentStyle
        Width = 75
      end
      object tvToBeOrderedOrderMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start when Ordered'
        DataBinding.FieldName = 'OrderMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedLeadDays: TcxGridDBColumn
        Caption = 'Lead Days'
        DataBinding.FieldName = 'LeadDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 45
      end
      object tvToBeOrderedPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvToBeOrderedQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvToBeOrderedUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvToBeOrderedPartDescription: TcxGridDBColumn
        Caption = 'Item Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 182
      end
      object tvToBeOrderedMaterial: TcxGridDBColumn
        DataBinding.FieldName = 'Material'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvToBeOrderedManuf: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'Manuf'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvToBeOrderedLink: TcxGridDBColumn
        DataBinding.FieldName = 'Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvToBeOrderedNotes: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvToBeOrderedSpecial: TcxGridDBColumn
        Caption = 'Special Order'
        DataBinding.FieldName = 'Special'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 48
      end
      object tvToBeOrderedDist: TcxGridDBColumn
        Caption = 'Distributor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.Header = dmMTO.styMoney
        Width = 87
      end
      object tvToBeOrderedDistStock: TcxGridDBColumn
        Caption = 'Dist Stock Item'
        DataBinding.FieldName = 'DistStock'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 53
      end
      object tvToBeOrderedPreOrderedDate: TcxGridDBColumn
        Caption = 'Pre Ordered Date'
        DataBinding.FieldName = 'PreOrderedDate'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvToBeOrderedPreOrderedBy: TcxGridDBColumn
        Caption = 'Pre Ordered By'
        DataBinding.FieldName = 'PreOrderedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvToBeOrderedOrder_Date: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvToBeOrderedOrder_By: TcxGridDBColumn
        Caption = 'Ordered By'
        DataBinding.FieldName = 'Order_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedExpected_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Expected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvToBeOrderedPONum: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 68
      end
      object tvToBeOrderedReceived_Date: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'Received_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvToBeOrderedPONotes: TcxGridDBColumn
        Caption = 'PO/Receiver Notes'
        DataBinding.FieldName = 'PONotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 180
      end
      object tvToBeOrderedAcct_Notes: TcxGridDBColumn
        Caption = 'Purchasing Notes'
        DataBinding.FieldName = 'Acct_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 180
      end
      object tvToBeOrderedReceived_By: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedOrder_LoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Order_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedOrder_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Order_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvToBeOrderedInStock: TcxGridDBColumn
        Caption = 'In Stock'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'In Stock'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        Properties.OnButtonClick = tvToBeOrderedInStockPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        Options.ShowEditButtons = isebAlways
      end
    end
    object tvPreOrders: TcxGridDBTableView
      OnDblClick = tvPreOrdersDblClick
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
      OnEditing = tvPreOrdersEditing
      DataController.DataSource = dsPreOrders
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPreOrdersJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPreOrdersJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new order'
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.GroupSummaryLayout = gslAlignWithColumns
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      object tvPreOrdersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        Width = 75
      end
      object tvPreOrdersJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 4
        SortOrder = soAscending
        Width = 75
      end
      object tvPreOrdersMTO_ID: TcxGridDBColumn
        Caption = 'MTO#'
        DataBinding.FieldName = 'MTO_ID'
        Visible = False
        Width = 55
      end
      object tvPreOrdersJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreOrdersItemSourceID: TcxGridDBColumn
        Caption = 'PreOrder Item'
        DataBinding.FieldName = 'ItemSourceID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvPreOrdersPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object tvPreOrderswonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPreOrdersContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPreOrdersJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPreOrdersDept: TcxGridDBColumn
        DataBinding.FieldName = 'Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPreOrdersDaysToMfgStart: TcxGridDBColumn
        Caption = 'Lead Days'
        DataBinding.FieldName = 'DaysToMfgStart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
      end
      object tvPreOrdersReadyToOrderDate: TcxGridDBColumn
        Caption = 'Ready To Order Date'
        DataBinding.FieldName = 'ReadyToOrderDate'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersReadyToOrderBy: TcxGridDBColumn
        Caption = 'Ready To Order By'
        DataBinding.FieldName = 'ReadyToOrderBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPreOrdersMfg_StartStylesGetContentStyle
        Width = 75
      end
      object tvPreOrdersOrderMfgStart: TcxGridDBColumn
        Caption = 'Mfg Start when Ordered'
        DataBinding.FieldName = 'OrderMfgStart'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvPreOrdersQty: TcxGridDBColumn
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvPreOrdersUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvPreOrdersPartDescription: TcxGridDBColumn
        Caption = 'Item Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 182
      end
      object tvPreOrdersMaterial: TcxGridDBColumn
        DataBinding.FieldName = 'Material'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPreOrdersManuf: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'Manuf'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 88
      end
      object tvPreOrdersLink: TcxGridDBColumn
        DataBinding.FieldName = 'Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreOrdersNotes: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPreOrdersSpecial: TcxGridDBColumn
        Caption = 'Special Order'
        DataBinding.FieldName = 'Special'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 48
      end
      object tvPreOrdersDist: TcxGridDBColumn
        Caption = 'Distributor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Styles.Header = dmMTO.styMoney
        Width = 87
      end
      object tvPreOrdersDistStock: TcxGridDBColumn
        Caption = 'Dist Stock Item'
        DataBinding.FieldName = 'DistStock'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 53
      end
      object tvPreOrdersPreOrderedQty: TcxGridDBColumn
        Caption = 'Pre Ordered Qty'
        DataBinding.FieldName = 'PreOrderedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;-,0'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
      end
      object tvPreOrdersPreOrderedDate: TcxGridDBColumn
        Caption = 'Pre Ordered Date'
        DataBinding.FieldName = 'PreOrderedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvPreOrdersPreOrderedBy: TcxGridDBColumn
        Caption = 'Pre Ordered By'
        DataBinding.FieldName = 'PreOrderedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvPreOrdersEarliestAvailableDate: TcxGridDBColumn
        Caption = 'Earliest Available Date'
        DataBinding.FieldName = 'EarliestAvailableDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvPreOrdersConfirmAvailableDate: TcxGridDBColumn
        Caption = 'Confirm Available Date'
        DataBinding.FieldName = 'ConfirmAvailableDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersOrder_Date: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvPreOrdersOrder_By: TcxGridDBColumn
        Caption = 'Ordered By'
        DataBinding.FieldName = 'Order_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersExpected_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Expected_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvPreOrdersPONum: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'PONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Styles.Header = dmMTO.styMoney
        Width = 68
      end
      object tvPreOrdersReceived_Date: TcxGridDBColumn
        Caption = 'Received Date'
        DataBinding.FieldName = 'Received_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 75
      end
      object tvPreOrdersPONotes: TcxGridDBColumn
        Caption = 'PO/Receiver Notes'
        DataBinding.FieldName = 'PONotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 180
      end
      object tvPreOrdersAcct_Notes: TcxGridDBColumn
        Caption = 'Purchasing Notes'
        DataBinding.FieldName = 'Acct_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMTO.styMoney
        Width = 180
      end
      object tvPreOrdersReceived_By: TcxGridDBColumn
        Caption = 'Received By'
        DataBinding.FieldName = 'Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersOrder_LoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'Order_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersOrder_LoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Order_LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPreOrdersPreOrderStatus: TcxGridDBColumn
        Caption = 'PreOrder Status'
        DataBinding.FieldName = 'PreOrderStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
    end
    object tvScanned: TcxGridDBTableView
      DataController.DataSource = dsScanned
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'MTOOrderID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvScannedQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvScannedArrivedQty
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvScannedJobNumPart
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvScannedQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvScannedArrivedQty
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvScannedJobNumPart
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupSummaryLayout = gslAlignWithColumns
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      object tvScannedMTOID: TcxGridDBColumn
        Caption = 'MTO#'
        DataBinding.FieldName = 'MTOID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvScannedID: TcxGridDBColumn
        Caption = 'MTO Order ID / Barcode'
        DataBinding.FieldName = 'MTOOrderID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvScannedJobNumPart: TcxGridDBColumn
        Caption = 'Job#/Part'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvScannedPONum: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvScannedOrder_Date: TcxGridDBColumn
        Caption = 'Order Date'
        DataBinding.FieldName = 'Order_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvScannedExpected_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Expected_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvScannedPartNum: TcxGridDBColumn
        Caption = 'Part#'
        DataBinding.FieldName = 'PartNum'
        Width = 150
      end
      object tvScannedPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        Width = 295
      end
      object tvScannedRoomCabinets: TcxGridDBColumn
        Caption = 'Room/ Cabinets'
        DataBinding.FieldName = 'RoomCabinets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 107
      end
      object tvScannedQty: TcxGridDBColumn
        Caption = 'Ordered Qty'
        DataBinding.FieldName = 'Qty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvScannedArrivedQty: TcxGridDBColumn
        Caption = 'Arrived Qty'
        DataBinding.FieldName = 'ArrivedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvScannedArrivedDate: TcxGridDBColumn
        Caption = 'Arrived Date'
        DataBinding.FieldName = 'ArrivedDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvScannedDist: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'Dist'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvScannedDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
      object tvScannedMTOScannedComment: TcxGridDBColumn
        Caption = 'Comment'
        DataBinding.FieldName = 'MTOScannedComment'
        PropertiesClassName = 'TcxBlobEditProperties'
        Properties.BlobEditKind = bekMemo
        Properties.BlobPaintStyle = bpsText
        Properties.PopupWidth = 350
        Width = 350
      end
    end
    object lvMTO: TcxGridLevel
      Caption = 'Materials to Order'
      GridView = tvMTO
    end
    object lvOutstandingPOs: TcxGridLevel
      Caption = 'Outstanding POs'
      GridView = tvOutstandingPOs
    end
    object lvMTOItems: TcxGridLevel
      Caption = 'MTO Showing Items'
      GridView = tvMTOItems
    end
    object lvExpectedPOs: TcxGridLevel
      Caption = 'ExpectedPOs'
      GridView = tvExpectedPOs
    end
    object lvToBeOrdered: TcxGridLevel
      Caption = 'To Be Ordered'
      GridView = tvToBeOrdered
    end
    object lvPreOrders: TcxGridLevel
      Caption = 'Pre Orders'
      GridView = tvPreOrders
    end
  end
  object pnlTop: TPanel [2]
    Left = 0
    Top = 0
    Width = 1561
    Height = 41
    Align = alTop
    Color = clMenuBar
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 485
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      Images = dmMTO.imgList
      ParentColor = False
      TabOrder = 0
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
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTRefreshButton1Click
        GridLink = grdMTO
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMTO
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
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
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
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
        PopupMenu = pmDeleteGrid
        ShowHint = True
        GridLink = grdMTO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        PopupMenu = pmDeleteGrid
        ShowHint = True
        GridLink = grdMTO
      end
      object ToolButton7: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 15
        OnClick = btnAddNewClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 352
        Top = 0
        Caption = 'ToolButton2'
        ImageIndex = 20
        OnClick = ToolButton2Click
      end
      object ToolButton6: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnLoadAllPOs: TToolButton
        Left = 399
        Top = 0
        Caption = 'Load All POs'
        ImageIndex = 2
        OnClick = btnLoadAllPOsClick
      end
      object btnMfgStartView: TToolButton
        Left = 438
        Top = 0
        Hint = 'Mfg Start View'
        Caption = 'Mfg Start View'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMfgStartViewClick
      end
      object ToolButton8: TToolButton
        Left = 477
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
    object gbPOSearch: TGroupBox
      Left = 697
      Top = 1
      Width = 211
      Height = 39
      Align = alLeft
      Caption = 'PO Search'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      object edtPOSearch: TEdit
        Left = 9
        Top = 12
        Width = 168
        Height = 21
        TabOrder = 0
        OnKeyDown = edtPOSearchKeyDown
      end
      object btnClearPOSearch: TJvXPToolButton
        Left = 185
        Top = 14
        ImageIndex = 0
        OnClick = btnClearPOSearchClick
      end
    end
    object rgPreOrders: TRadioGroup
      Left = 908
      Top = 1
      Width = 598
      Height = 39
      Align = alLeft
      Caption = 'Pre Orders'
      Columns = 4
      ItemIndex = 0
      Items.Strings = (
        'Ready to Place'
        'Ready to Confirm'
        'Confirm Available Date'
        'All Pre Orders')
      TabOrder = 2
      OnClick = rgPreOrdersClick
    end
    object gbMTOSearch: TGroupBox
      Left = 486
      Top = 1
      Width = 211
      Height = 39
      Align = alLeft
      Caption = 'MTO Search'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 3
      object edtMTOSearch: TEdit
        Left = 9
        Top = 12
        Width = 168
        Height = 21
        Hint = 'MTO ID, Item ID, Job ID, Job#, Part Decription'
        TabOrder = 0
        OnKeyDown = edtMTOSearchKeyDown
      end
      object btnClearMTOSearch: TJvXPToolButton
        Left = 185
        Top = 14
        ImageIndex = 0
        OnClick = btnClearMTOSearchClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 458
    Top = 306
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 552
    Top = 306
  end
  inherited tmrCheckUpdate: TTimer
    Left = 362
    Top = 306
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 164
    Top = 416
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 250
    Top = 306
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdMTO
      PageNumberFormat = pnfNumeral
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
        '[Date & Time Printed]')
      PrinterPage.PageFooter.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -16
      PrinterPage.PageFooter.Font.Name = 'Tahoma'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Materials To Order')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45741.509314456020000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = grdMTO
    PopupMenus = <>
    Left = 649
    Top = 306
  end
  object SaveDialog2: TSaveDialog
    Left = 138
    Top = 306
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 50
    Top = 183
    object Reports1: TMenuItem
      Caption = 'Reports'
      object PartsOrderedReport1: TMenuItem
        Caption = 'Parts Ordered Report'
        OnClick = PartsOrderedReport1Click
      end
      object POVendors1: TMenuItem
        Caption = 'PO Vendors'
        OnClick = POVendors1Click
      end
      object MTOInventoryAudit1: TMenuItem
        Caption = 'MTO Inventory Audit'
        OnClick = MTOInventoryAudit1Click
      end
    end
    object ScanUtils1: TMenuItem
      Caption = 'Scan Utils'
      object ReceiptLabels2: TMenuItem
        Caption = 'Receipt Labels'
        OnClick = ReceiptLabels2Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
    end
  end
  object dsMTOItems: TDataSource
    DataSet = qryMTOItems
    Left = 352
    Top = 528
  end
  object dsExpectedPOs: TDataSource
    DataSet = qryExpectedPOs
    Left = 458
    Top = 528
  end
  object pmDeleteGrid: TPopupMenu
    Left = 48
    Top = 344
    object RemoveWindowsRegistryGridSettings1: TMenuItem
      Caption = 'Remove Windows Registry Grid Settings'
      OnClick = RemoveWindowsRegistryGridSettings1Click
    end
  end
  object dsToBeOrdered: TDataSource
    DataSet = datToBeOrdered
    Left = 557
    Top = 528
  end
  object dsPreOrders: TDataSource
    DataSet = datPreOrders
    Left = 672
    Top = 528
  end
  object dsScanned: TDataSource
    DataSet = qryScanned
    Left = 808
    Top = 536
  end
  object pmToBeOrdered: TPopupMenu
    Left = 48
    Top = 416
    object ConciseView1: TMenuItem
      Caption = 'Concise View'
      OnClick = ConciseView1Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 736
    Top = 232
  end
  object qryMTOs: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MTO_View')
    Left = 128
    Top = 528
  end
  object dsMTOs: TDataSource
    DataSet = qryMTOs
    Left = 160
    Top = 528
  end
  object datOutstandingPOs: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT MO.ID'
      #9',MO.MTO_ID'
      #9',MO.Qty'
      #9',MO.UOM'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',MO.Material'
      #9',MO.Manuf'
      #9',MO.Dist'
      #9',MO.DistStock'
      #9',MO.Order_By'
      #9',MO.Order_Date'
      #9',MO.Expected_Date'
      #9',MO.PONum'
      #9',MO.Notes'
      #9',MO.Special'
      #9',MO.Order_LoggedInDate'
      #9',MO.Order_LoggedInBy'
      #9',MO.Received_By'
      #9',MO.Received_Date'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',M.Dept'
      #9',JD.Mfg_Start'
      #9',M.JobID'
      #9',M.wonum'
      #9',MO.Link'
      #9',MO.KnobsPulls'
      #9',JD.Committed_Delivery_Date'
      #9',MO.Parts_CancelledDate'
      #9',M.MTO_Cancelled_Date'
      #9',MO.Acct_Notes'
      #9',M.Mfg_Start AS OrderMfgStart'
      'FROM dbo.MTO_Orders AS MO'
      'INNER JOIN dbo.MTO AS M ON M.ID = MO.MTO_ID'
      'INNER JOIN dbo.PCJobData AS JD ON JD.ID = M.JobID'
      
        'WHERE (ISNULL(MO.Parts_CancelledDate, M.MTO_Cancelled_Date) IS N' +
        'ULL)'
      #9'AND (MO.Order_Date IS NOT NULL)'
      #9'AND (MO.Received_Date IS NULL)')
    Left = 224
    Top = 528
  end
  object dsOutstandingPOs: TDataSource
    DataSet = datOutstandingPOs
    Left = 256
    Top = 528
  end
  object qryMTOItems: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM vMTO_Items')
    Left = 320
    Top = 528
  end
  object qryExpectedPOs: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM vMTO_OutstandingPOs '
      'WHERE Received_Date IS NULL')
    Left = 424
    Top = 528
  end
  object datToBeOrdered: TFDQuery
    BeforePost = datToBeOrderedBeforePost
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT MO.ID'
      #9',MO.MTO_ID'
      #9',MO.Qty'
      #9',MO.UOM'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',MO.Material'
      #9',MO.Manuf'
      #9',MO.Dist'
      #9',MO.DistStock'
      #9',MO.Order_By'
      #9',MO.Order_Date'
      #9',MO.Expected_Date'
      #9',MO.PONum'
      #9',MO.Notes'
      #9',MO.Special'
      #9',MO.Order_LoggedInDate'
      #9',MO.Order_LoggedInBy'
      #9',MO.Received_By'
      #9',MO.Received_Date'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',M.Dept'
      #9',JD.Mfg_Start'
      #9',M.JobID'
      #9',M.wonum'
      #9',MO.Link'
      #9',MO.KnobsPulls'
      #9',JD.Committed_Delivery_Date'
      #9',MO.Parts_CancelledDate'
      #9',M.MTO_Cancelled_Date'
      #9',MO.Acct_Notes'
      
        #9',ISNULL(DATEDIFF(dd, GETDATE(), JD.Mfg_Start), 0) AS DaysToMfgS' +
        'tart'
      #9',MO.ReadyToOrderDate'
      #9',MO.ReadyToOrderBy'
      #9',MO.PreOrderedDate'
      #9',MO.PreOrderedBy'
      #9',MO.ItemSourceID'
      #9',CASE '
      #9#9'WHEN ISNULL(MO.LeadDays, 0) > 0'
      #9#9#9'THEN ('
      #9#9#9#9#9'SELECT MIN(CalendarDays) AS CalendarDays'
      #9#9#9#9#9'FROM ('
      #9#9#9#9#9#9'SELECT TOP (ISNULL(MO.LeadDays, 0)) CalendarDays'
      #9#9#9#9#9#9'FROM dbo.Calendar'
      #9#9#9#9#9#9'WHERE (CalendarDays < JD.Mfg_Start)'
      #9#9#9#9#9#9#9'AND (OfficeWorkdays = '#39'Workday'#39')'
      #9#9#9#9#9#9'ORDER BY CalendarDays DESC'
      #9#9#9#9#9#9') AS CL'
      #9#9#9#9#9')'
      #9#9'ELSE ('
      #9#9#9#9'SELECT MAX(CalendarDays) AS CalendarDays'
      #9#9#9#9'FROM ('
      #9#9#9#9#9'SELECT TOP (ISNULL(ABS(MO.LeadDays), 0)) CalendarDays'
      #9#9#9#9#9'FROM dbo.Calendar'
      #9#9#9#9#9'WHERE (CalendarDays > JD.Mfg_Start)'
      #9#9#9#9#9#9'AND (OfficeWorkdays = '#39'Workday'#39')'
      #9#9#9#9#9'ORDER BY CalendarDays'
      #9#9#9#9#9') AS CL'
      #9#9#9#9')'
      #9#9'END AS ToBeOrderedByDate'
      #9',MO.LeadDays'
      #9',M.Mfg_Start AS OrderMfgStart'
      #9',M.MTO_Notes'
      #9',MO.PONotes'
      'FROM dbo.MTO_Orders AS MO'
      'INNER JOIN dbo.MTO AS M ON M.ID = MO.MTO_ID'
      'INNER JOIN dbo.PCJobData AS JD ON JD.ID = M.JobID'
      
        'WHERE (ISNULL(MO.Parts_CancelledDate, M.MTO_Cancelled_Date) IS N' +
        'ULL)'
      #9'AND (MO.Order_Date IS NULL)'
      #9'AND (ISNULL(M.No_Orders, 0) = 0)'
      
        #9'AND (ISNULL(MO.ReadyToOrderDate, M.MTO_Checked_Date) IS NOT NUL' +
        'L)'
      '')
    Left = 528
    Top = 528
  end
  object datPreOrders: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT MO.ID'
      #9',MO.MTO_ID'
      #9',MO.Qty'
      #9',MO.UOM'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',MO.Material'
      #9',MO.Manuf'
      #9',MO.Dist'
      #9',MO.DistStock'
      #9',MO.Order_By'
      #9',MO.Order_Date'
      #9',MO.Expected_Date'
      #9',MO.PONum'
      #9',MO.Notes'
      #9',MO.Special'
      #9',MO.Order_LoggedInDate'
      #9',MO.Order_LoggedInBy'
      #9',MO.Received_By'
      #9',MO.Received_Date'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',M.Dept'
      #9',JD.Mfg_Start'
      #9',M.JobID'
      #9',M.wonum'
      #9',MO.Link'
      #9',MO.KnobsPulls'
      #9',JD.Committed_Delivery_Date'
      #9',MO.Parts_CancelledDate'
      #9',M.MTO_Cancelled_Date'
      #9',MO.Acct_Notes'
      
        #9',ISNULL(DATEDIFF(dd, GETDATE(), JD.Mfg_Start), 0) AS DaysToMfgS' +
        'tart'
      #9',MO.ReadyToOrderDate'
      #9',MO.ReadyToOrderBy'
      #9',MO.PreOrderedDate'
      #9',MO.PreOrderedBy'
      #9',MO.ItemSourceID'
      #9',MO.PreOrderedQty'
      #9',MO.EarliestAvailableDate'
      #9',CASE '
      #9#9'WHEN MO.Order_Date IS NOT NULL'
      #9#9#9'THEN '#39'Ordered'#39
      #9#9'WHEN MO.EarliestAvailableDate IS NOT NULL'
      #9#9#9'AND MO.Order_Date IS NULL'
      #9#9#9'THEN '#39'Confirmed'#39
      #9#9'WHEN MO.PreOrderedDate IS NOT NULL'
      #9#9#9'AND MO.EarliestAvailableDate IS NULL'
      #9#9#9'AND MO.Order_Date IS NULL'
      #9#9#9'THEN '#39'Ready To Confirm'#39
      #9#9'WHEN MO.ReadyToPreOrderDate IS NOT NULL'
      #9#9#9'AND MO.PreOrderedDate IS NULL'
      #9#9#9'AND MO.EarliestAvailableDate IS NULL'
      #9#9#9'AND MO.Order_Date IS NULL'
      #9#9#9'THEN '#39'Ready To PreOrder'#39
      #9#9'ELSE '#39'Not Ready'#39
      #9#9'END AS PreOrderStatus'
      #9',('
      #9#9'SELECT TOP (1) CalendarDays'
      #9#9'FROM dbo.Calendar'
      
        #9#9'WHERE (CalendarDays >= DATEADD(dd, 1, MO.EarliestAvailableDate' +
        '))'
      #9#9#9'AND (WorkorderDays = '#39'Workday'#39')'
      #9#9') AS ConfirmAvailableDate'
      #9',MO.ReadyToPreOrderDate'
      #9',MO.ReadyToPreOrderBy'
      #9',M.Mfg_Start AS OrderMfgStart'
      #9',MO.PONotes'
      'FROM dbo.MTO_Orders AS MO'
      'INNER JOIN dbo.MTO AS M ON M.ID = MO.MTO_ID'
      'INNER JOIN dbo.PCJobData AS JD ON JD.ID = M.JobID'
      
        'WHERE (ISNULL(MO.Parts_CancelledDate, M.MTO_Cancelled_Date) IS N' +
        'ULL)'
      #9'AND (ISNULL(M.No_Orders, 0) = 0)'
      #9'AND (MO.ItemSourceID = '#39'Y'#39')'
      #9'AND (MO.PreOrderedDate IS NULL)'
      #9'AND (MO.Received_Date IS NULL)'
      '')
    Left = 640
    Top = 528
  end
  object qryScanned: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATEFROM DATETIME = :DateFrom'
      'DECLARE @DATETO DATETIME = :DateTo'
      ''
      'SELECT '
      #9' M.ID AS MTOID'
      #9',MO.ID AS MTOOrderID'
      
        #9',CASE WHEN LEN(JD.Part) > 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        '+ '#39'-'#39'+JD.Part ELSE CAST(JD.JobNum AS VARCHAR(10)) END AS JobNumP' +
        'art'
      #9',MO.PONum'
      #9',MO.Order_Date'
      #9',MO.Expected_Date'
      #9',MO.Received_Date'
      #9',MO.Qty'
      #9',MO.PartNum'
      
        #9',CASE WHEN LEN(Room_Cabinets) > 0 THEN '#39'['#39'+Room_Cabinets+'#39']'#39' EL' +
        'SE NULL END AS RoomCabinets'
      #9',LEFT(MO.PartDescription, 66) AS PartDescription'
      #9',MA.ArrivedQty, MA.ArrivedDate'
      #9',MO.Dist '
      #9',MO.Department'
      #9',SC.MTOScannedComment'
      'FROM MTO_Orders MO'
      #9'INNER JOIN MTO M ON M.ID = MO.MTO_ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = M.JobID'
      
        #9'LEFT OUTER JOIN (SELECT MTOOrderID, SUM(ArrivedQty) AS ArrivedQ' +
        'ty, MAX(ArrivedDate) AS ArrivedDate FROM MTO_Arrived GROUP BY MT' +
        'OOrderID) MA ON MA.MTOOrderID = MO.ID'
      #9'LEFT OUTER JOIN MTO_Scanned_Comment SC ON SC.MTOOrderID = MO.ID'
      'WHERE ISNULL(MO.PONum,'#39#39') <> '#39'in-stock'#39
      #9'AND MO.Order_Date BETWEEN @DATEFROM AND @DATETO '
      'ORDER BY MO.Order_Date DESC')
    Left = 768
    Top = 536
    ParamData = <
      item
        Name = 'DATEFROM'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATETO'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object spUpdateMTODatesandStage: TFDStoredProc
    Connection = dmMTO.conMPCS
    StoredProcName = 'mpcs.dbo.spUpdateMTODatesandStage'
    Left = 216
    Top = 184
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end>
  end
end
