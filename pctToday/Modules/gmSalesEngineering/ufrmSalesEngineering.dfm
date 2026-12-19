inherited frmSalesEngineering: TfrmSalesEngineering
  Left = 1916
  Top = -4
  Caption = 'Sales Engineering '
  Menu = JvMainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  object grdSalesEngineering: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 298
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdSalesEngineeringActiveTabChanged
    ExplicitWidth = 1841
    ExplicitHeight = 750
    object tvSalesEngineering: TcxGridDBTableView
      OnDblClick = tvSalesEngineeringDblClick
      OnMouseDown = tvSalesEngineeringMouseDown
      OnMouseMove = tvSalesEngineeringMouseMove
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
      FilterBox.Visible = fvAlways
      OnEditing = tvSalesEngineeringEditing
      DataController.DataModeController.SmartRefresh = True
      DataController.DataSource = dmSalesEngineering.dsSalesEngineering
      DataController.Filter.AutoDataSetFilter = True
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesEngineeringFinalizedSalesAmount
        end
        item
          Format = '0;(-0)'
          Kind = skSum
          Position = spFooter
          Column = tvSalesEngineeringLF_Final
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesEngineeringSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSalesEngineeringFinalizedSalesAmount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = tvSalesEngineeringJobNum
        end
        item
          Format = '0;(-0)'
          Kind = skSum
          Column = tvSalesEngineeringLF_Final
        end>
      DataController.OnCompare = tvSalesEngineeringDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseShortTimeFormat = False
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.DragDropText = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CellMultiSelect = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmSalesEngineering.styOddRow
      OnCustomDrawColumnHeader = tvSalesEngineeringCustomDrawColumnHeader
      object tvSalesEngineeringDBColumnID: TcxGridDBColumn
        Tag = 44
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvSalesEngineeringJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesEngineeringPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 40
      end
      object tvSalesEngineeringJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Styles.OnGetContentStyle = tvSalesEngineeringJobNumStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 40
      end
      object tvSalesEngineeringPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 35
      end
      object tvSalesEngineeringContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
      end
      object tvSalesEngineeringJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 144
      end
      object tvSalesEngineeringSales_Initial: TcxGridDBColumn
        Caption = 'Sales Person'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvSalesEngineeringStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSalesEngineeringJobSiteClosed: TcxGridDBColumn
        Caption = 'Job Shut-down'
        DataBinding.FieldName = 'JobSiteClosed'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringJobSiteClosedStylesGetContentStyle
        Width = 69
      end
      object tvSalesEngineeringSite_Ready_Date: TcxGridDBColumn
        Tag = 6
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringSite_Ready_DateStylesGetContentStyle
        Width = 68
      end
      object tvSalesEngineeringMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringMfg_StartStylesGetContentStyle
        Width = 68
      end
      object tvSalesEngineeringCustomer_Expected_Delivery: TcxGridDBColumn
        Tag = 7
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringCustomer_Expected_DeliveryStylesGetContentStyle
        Width = 68
      end
      object tvSalesEngineeringCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesEngineeringDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = Deposit_ReceivedStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringSales_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesEngineeringDesignerInitiated: TcxGridDBColumn
        Tag = 10
        Caption = 'Designer'
        DataBinding.FieldName = 'DesignerInitiated'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 33
      end
      object tvSalesEngineeringSales_Amount: TcxGridDBColumn
        Tag = 12
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvSalesEngineeringLF_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringLF_FinalStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 42
      end
      object tvSalesEngineeringFinalizedSalesAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvSalesEngineeringpd_POApproval: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesEngineeringDaysPOCOmpleteCommittedDelivery: TcxGridDBColumn
        Caption = 'Days between PO Complete  & Committed Delivery'
        DataBinding.FieldName = 'DaysPOCOmpleteCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvSalesEngineeringWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks from PO Complete Committed Delivery'
        DataBinding.FieldName = 'WeeksFromPOCompleteCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesEngineeringDaysBetween_GF_CDD: TcxGridDBColumn
        Caption = 'Between Committed and GFC'
        DataBinding.FieldName = 'DaysBetween_GF_CDD'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmSalesEngineering.cxStyle5
        Width = 60
      end
      object tvSalesEngineeringDaysBetweenGFCCommittedDelivery: TcxGridDBColumn
        Caption = 'Days Between GFC & CommittedDelivery'
        DataBinding.FieldName = 'DaysBetweenGFCCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvSalesEngineeringWeeksFromGFCCommittedDelivery: TcxGridDBColumn
        Caption = 'Weeks From GFC Committed Delivery'
        DataBinding.FieldName = 'WeeksFromGFCCommittedDelivery'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesEngineeringDBGreen_Folder_Completed: TcxGridDBColumn
        Caption = 'Grn Fldr Comp'
        DataBinding.FieldName = 'Green_Folder_Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringDBGreen_Folder_CompletedStylesGetContentStyle
        Width = 68
      end
      object tvSalesEngineeringDesign_Engineering: TcxGridDBColumn
        Caption = 'Pre Eng'
        DataBinding.FieldName = 'PreEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringDesign_EngineeringStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringConst_Engineering: TcxGridDBColumn
        Tag = 16
        Caption = 'Const Eng'
        DataBinding.FieldName = 'Const_Engineering'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSalesEngineeringPreEngineered: TcxGridDBColumn
        Tag = 17
        Caption = 'Design Eng'
        DataBinding.FieldName = 'Design_Engineering'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringPreEngineeredStylesGetContentStyle
        Width = 65
      end
      object tvSalesEngineeringConst_Design_Eng: TcxGridDBColumn
        Caption = 'Design & Construction Engineering'
        DataBinding.FieldName = 'DesConst'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringConst_Design_EngStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringSalesEngReview: TcxGridDBColumn
        Caption = 'Sales Eng Review'
        DataBinding.FieldName = 'SalesEngReview'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvSalesEngineeringSalesEngReviewGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringSalesEngReviewStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 67
      end
      object tvSalesEngineeringSalesIssuesAnsw: TcxGridDBColumn
        Caption = 'Sales Issues Answ.'
        DataBinding.FieldName = 'SalesIssuesAnsw'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringSalesIssuesAnswStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringImplement_Sales_Issues: TcxGridDBColumn
        Caption = 'Sales Issues Impl.'
        DataBinding.FieldName = 'SalesIssuesImpl'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringImplement_Sales_IssuesStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringPrepareJobForShopEng: TcxGridDBColumn
        Caption = 'Prepare Job For Shop Eng'
        DataBinding.FieldName = 'PrepEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringPrepareJobForShopEngStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringMTO_Started_Date: TcxGridDBColumn
        Caption = 'MTO'
        DataBinding.FieldName = 'MTO_LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringMTO_Started_DateStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 68
      end
      object tvSalesEngineeringMTO_Checked_Date: TcxGridDBColumn
        Caption = 'MTO Checked Date'
        DataBinding.FieldName = 'MTO_Checked_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object tvSalesEngineeringBrandPurchaseComplete: TcxGridDBColumn
        Caption = 'Brand Purchase Complete'
        DataBinding.FieldName = 'BrandPurchaseComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesEngineeringDBFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 68
      end
      object tvSalesEngineeringCAD: TcxGridDBColumn
        DataBinding.FieldName = 'CAD'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringCADStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 67
      end
      object tvSalesEngineeringCADTool: TcxGridDBColumn
        Caption = 'CAD Tool'
        DataBinding.FieldName = 'CADTool'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesEngineeringDesignComments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'DesignComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringDesignCommentsStylesGetContentStyle
        Styles.Header = cxStyle1
        Width = 175
      end
      object tvSalesEngineeringClosedBySalesEng: TcxGridDBColumn
        Caption = 'Closed By Sales Eng'
        DataBinding.FieldName = 'ClosedBySalesEng'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvSalesEngineeringCheckImplementation: TcxGridDBColumn
        Tag = 38
        Caption = 'Check Impl'
        DataBinding.FieldName = 'CheckImplementation'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvSalesEngineeringEngDesignReview: TcxGridDBColumn
        Tag = 39
        Caption = 'Eng Design Review'
        DataBinding.FieldName = 'EngDesignReview'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesEngineeringEngineeringComp: TcxGridDBColumn
        Tag = 40
        Caption = 'Eng Comp.'
        DataBinding.FieldName = 'Expr1'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSalesEngineeringJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'TestJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
      end
      object tvSalesEngineeringHighlight_JobNum: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_JobNum'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_DepositReceived: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_Deposit_Received'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_PreEng: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_PreEng'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_DesConstr: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_DesConst'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_SalesEngReview: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_SalesEngReview'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_SalesIssuesAnsw: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_SalesIssuesAnsw'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_SalesIssuesImpl: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_SalesIssuesImpl'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_PrepEng: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_PrepEng'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_CAD: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_CAD'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_MTO: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_MTO_Started_Date'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_EngLogLF: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_EngLogLF'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_DesignComments: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_DesignComments'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringHighlight_LF_Size_Final: TcxGridDBColumn
        DataBinding.FieldName = 'Highlight_LF_Size_Final'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringEngReview_AssignedEng: TcxGridDBColumn
        DataBinding.FieldName = 'EngReview_AssignedEng'
        Visible = False
        VisibleForCustomization = False
      end
      object tvSalesEngineeringLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSalesEngineeringLateChangeStatusStylesGetContentStyle
        Width = 65
      end
      object tvSalesEngineeringJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvSalesEngineeringJobFolderLinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvSalesEngineeringApplianceFinalizedDate: TcxGridDBColumn
        Caption = 'Appliance Finalized Date'
        DataBinding.FieldName = 'ApplianceFinalized_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvFieldMeasure: TcxGridDBTableView
      OnMouseDown = tvFieldMeasureMouseDown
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
      OnEditing = tvFieldMeasureEditing
      DataController.DataSource = dmSalesEngineering.dsFieldMeasure
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFieldMeasureJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFieldMeasureSales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(-,0)'
          Kind = skCount
          Column = tvFieldMeasureJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFieldMeasureSales_Amount
        end>
      DataController.OnCompare = tvInstallEstimateDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHiding = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmSalesEngineering.styOddRow
      OnCustomDrawGroupCell = tvInstallEstimateCustomDrawGroupCell
      object tvFieldMeasureID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFieldMeasureJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFieldMeasurePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Width = 35
      end
      object tvFieldMeasureSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFieldMeasureContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 114
      end
      object tvFieldMeasureBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object tvFieldMeasureOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvFieldMeasureJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 152
      end
      object tvFieldMeasureJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object tvFieldMeasureLF_SIZE: TcxGridDBColumn
        Caption = 'LF SIZE'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvFieldMeasureApproved_Sales: TcxGridDBColumn
        Caption = 'Approved Sales'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFieldMeasureSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvFieldMeasureSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFieldMeasureSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFieldMeasureScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled for Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object tvFieldMeasureCalcScheduledFieldMeasure: TcxGridDBColumn
        Caption = 'Scheduled Field Measure'
        DataBinding.FieldName = 'CalcScheduledFieldMeasure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFieldMeasureOne_time_measure: TcxGridDBColumn
        Caption = 'One Time Measure'
        DataBinding.FieldName = 'One_time_measure'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object tvFieldMeasureSales_Field_Measure: TcxGridDBColumn
        Caption = 'Sales Field Measure'
        DataBinding.FieldName = 'Sales_Field_Measure'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 60
      end
      object tvFieldMeasureFirstMeasureCompletedDate: TcxGridDBColumn
        Caption = 'First Measure Completed'
        DataBinding.FieldName = 'FirstMeasureCompletedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFieldMeasureFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFieldMeasureFinal_Field_MeasureStylesGetContentStyle
        VisibleForCustomization = False
        Width = 60
      end
      object tvFieldMeasureSecondMeasureCompletedDate: TcxGridDBColumn
        Caption = 'Second Measure Completed'
        DataBinding.FieldName = 'SecondMeasureCompletedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvFieldMeasureScheduled_Final_Measure: TcxGridDBColumn
        Caption = 'Scheduled for Final Measure'
        DataBinding.FieldName = 'Final_Field_Measure_Target'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFieldMeasureComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 189
      end
      object tvFieldMeasureStreet_Address: TcxGridDBColumn
        Caption = 'Street Address'
        DataBinding.FieldName = 'streetadress'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvFieldMeasureFlaggedGreen2: TcxGridDBColumn
        DataBinding.FieldName = 'FlaggedGreen2'
        Visible = False
        VisibleForCustomization = False
      end
      object tvFieldMeasureSales_Field_Measure_Notes: TcxGridDBColumn
        DataBinding.FieldName = 'Sales_Field_Measure_Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvFieldMeasureScheduled_For_Measure_Notes: TcxGridDBColumn
        DataBinding.FieldName = 'Scheduled_For_Measure_Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvFieldMeasureFinal_Field_Measure_Notes: TcxGridDBColumn
        DataBinding.FieldName = 'Final_Field_Measure_Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvFieldMeasureFinal_Field_Measure_Target_Notes: TcxGridDBColumn
        DataBinding.FieldName = 'Final_Field_Measure_Target_Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        VisibleForCustomization = False
        Width = 75
      end
      object tvFieldMeasureJobSiteComments: TcxGridDBColumn
        Caption = 'Job Site Comments'
        DataBinding.FieldName = 'JobSiteComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvFieldMeasureStreet_Num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFieldMeasureStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFieldMeasureState: TcxGridDBColumn
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFieldMeasureSuitePOBox: TcxGridDBColumn
        Caption = 'Suite / P.O. Box'
        DataBinding.FieldName = 'SuitePOBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFieldMeasureZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvFieldMeasureFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 75
      end
    end
    object tvInstallEstimate: TcxGridDBTableView
      PopupMenu = pmEstimateQtys
      OnDblClick = tvInstallEstimateDblClick
      OnMouseDown = tvInstallEstimateMouseDown
      OnEditing = tvInstallEstimateEditing
      DataController.DataSource = dsInstallEstimate
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvInstallEstimateJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateTaskCount
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateTotalEstTime
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateFieldNumOfCabs
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateBaseQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateUpperQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateFTCQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateMiscCabinetQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvInstallEstimateEstNoOfCabs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallEstimateJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallEstimateFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateLF_Size_Final
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateTaskCount
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvInstallEstimateTotalEstTime
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateFieldNumOfCabs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateBaseQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateUpperQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateFTCQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateMiscCabinetQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvInstallEstimateEstNoOfCabs
        end>
      DataController.OnCompare = tvInstallEstimateDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSalesEngineering.styOddRow
      OnCustomDrawGroupCell = tvInstallEstimateCustomDrawGroupCell
      object tvInstallEstimateID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimatePart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvInstallEstimateContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallEstimateJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallEstimateCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvInstallEstimateConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvInstallEstimateFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimatePlanned_Install_Date: TcxGridDBColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallEstimateLF_Size_Final: TcxGridDBColumn
        Caption = 'LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateEstimateCompleteDate: TcxGridDBColumn
        Caption = 'Estimate Complete Date'
        DataBinding.FieldName = 'EstimateCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvInstallEstimateEstimateCompleteBy: TcxGridDBColumn
        Caption = 'Est. Complete By'
        DataBinding.FieldName = 'EstimateCompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateFieldNumOfCabs: TcxGridDBColumn
        Caption = 'MFG # of Cabs'
        DataBinding.FieldName = '#ofCabs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateEstNoOfCabs: TcxGridDBColumn
        Caption = 'Estimated # of Cabs'
        DataBinding.FieldName = 'EstNoOfCabs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateBaseQty: TcxGridDBColumn
        Caption = 'Base Qty'
        DataBinding.FieldName = 'BaseQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateUpperQty: TcxGridDBColumn
        Caption = 'Upper Qty'
        DataBinding.FieldName = 'UpperQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateFTCQty: TcxGridDBColumn
        Caption = 'FTC Qty'
        DataBinding.FieldName = 'FTCQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateMiscCabinetQty: TcxGridDBColumn
        Caption = 'Misc Cabinet Qty'
        DataBinding.FieldName = 'MiscCabinetQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvInstallEstimateRoomCount: TcxGridDBColumn
        Caption = '# of Rooms'
        DataBinding.FieldName = 'RoomCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateTotalQty: TcxGridDBColumn
        Caption = 'Total Est Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvInstallEstimateTaskCount: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'TaskCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallEstimateTotalEstTime: TcxGridDBColumn
        Caption = 'Total Est. Time'
        DataBinding.FieldName = 'TotalEstTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallEstimateJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
    end
    object lvSalesEngineering: TcxGridLevel
      Caption = 'Sales Engineering Schedule'
      GridView = tvSalesEngineering
    end
    object lvFieldMeasure: TcxGridLevel
      Caption = 'Field Measure Schedule'
      GridView = tvFieldMeasure
    end
    object lvInstallEstimate: TcxGridLevel
      Caption = 'Install Estimate'
      GridView = tvInstallEstimate
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1841
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 461
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmSalesEngineering.imgList
      ParentColor = False
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesEngineering
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesEngineering
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnLoadAll: TToolButton
        Left = 86
        Top = 0
        Hint = 'Load All Records'
        Caption = 'btnLoadAll'
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnLoadAllClick
      end
      object ToolButton4: TToolButton
        Left = 125
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 133
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 172
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 211
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 258
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesEngineering
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 297
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSalesEngineering
      end
      object ToolButton3: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnMoveRecord: TToolButton
        Left = 344
        Top = 0
        Hint = 'Click to Unlock Records'
        Caption = 'btnMoveRecord'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnMoveRecordClick
      end
      object btnSalesIssues: TToolButton
        Left = 383
        Top = 0
        Hint = 'Sales Issues'
        Caption = 'Sales Issues'
        ImageIndex = 21
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSalesIssuesClick
      end
      object btnTaskTracking: TToolButton
        Left = 422
        Top = 0
        Hint = 'Open Custom Apps...'
        Caption = 'btnTaskTracking'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        OnClick = btnTaskTrackingClick
      end
    end
    object btnJobActionNeeded: TcxButton
      Left = 613
      Top = 9
      Width = 175
      Height = 25
      Caption = 'Job Action Needed (0)'
      LookAndFeel.NativeStyle = False
      TabOrder = 1
      OnClick = btnJobActionNeededClick
    end
    object btnErrorActionNeeded: TcxButton
      Left = 888
      Top = 9
      Width = 175
      Height = 25
      ParentCustomHint = False
      BiDiMode = bdLeftToRight
      Caption = 'Error Action Needed (0)'
      LookAndFeel.NativeStyle = False
      ParentBiDiMode = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      OnClick = btnErrorActionNeededClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 228
    Top = 306
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 228
    Top = 154
  end
  inherited tmrCheckUpdate: TTimer
    Left = 228
    Top = 250
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 228
    Top = 198
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSalesEngineering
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
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Engineering Log'
      ReportDocument.CreationDate = 45722.554467523150000000
      ReportDocument.IsCreatorAssigned = True
      ShrinkToPageWidth = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      OptionsSize.AutoWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 424
    Top = 282
    PixelsPerInch = 96
    object Yellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object Red: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 12713983
    end
    object cxStyle2: TcxStyle
    end
    object cxStyle3: TcxStyle
    end
    object styClosed: TcxStyle
      AssignedValues = [svColor]
      Color = 11777023
    end
    object styOpen: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 228
    Top = 355
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object SalesEngTaskReport1: TMenuItem
        Caption = 'Sales Eng Task Report'
        OnClick = SalesEngTaskReport1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object PickfromList1: TMenuItem
        Caption = 'Pick from List'
        object AppliancesandBrands1: TMenuItem
          Caption = 'Appliances and Brands'
          OnClick = AppliancesandBrands1Click
        end
      end
      object RoomTypes1: TMenuItem
        Caption = 'Room Types'
        OnClick = RoomTypes1Click
      end
      object asks1: TMenuItem
        Caption = 'Tasks'
        OnClick = asks1Click
      end
      object UOM1: TMenuItem
        Caption = 'UOM'
        OnClick = UOM1Click
      end
    end
  end
  object popColorCell: TPopupMenu
    Left = 422
    Top = 179
    object Highlight: TMenuItem
      Caption = 'Highlight Cell'
      OnClick = HighlightClick
    end
    object ClearHighlight: TMenuItem
      Caption = 'Clear Highlight'
      OnClick = ClearHighlightClick
    end
    object ViewSalesIssues1: TMenuItem
      Caption = 'View Sales Issues'
      OnClick = ViewSalesIssues1Click
    end
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -11
    HintStyle.CaptionFont.Name = 'Tahoma'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -11
    HintStyle.Font.Name = 'Tahoma'
    HintStyle.Font.Style = []
    HintStyle.IconType = cxhiInformation
    HintStyle.Rounded = True
    HintStyle.RoundRadius = 13
    HintStyle.Standard = True
    LookAndFeel.NativeStyle = False
    Left = 428
    Top = 230
  end
  object qryGetScheduleID: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 ScheduleID '#13#10'FROM DesEngSchedule '#13#10'WHERE JobID = :J' +
      'obID '#13#10#9'AND TaskID = :TaskID '#13#10#9'AND (CloseReason IS NULL OR Clos' +
      'eReason <> '#39'Wrong Task'#39')'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'TaskID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 336
    Top = 384
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 48
    Top = 303
  end
  object qryHasMTO: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID'#13#10'FROM MTO '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 80
    Top = 408
  end
  object qryInstallEstimate: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Contractor'#13 +
      #10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial AS CabSalesRep'#13#10#9',JD.Job_Loca' +
      'tion AS City'#13#10#9',JD.Finalized_Sales '#13#10#9',JD.Finalized_Sales_Amount' +
      #13#10#9',JD.LF_Size_Final'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD' +
      '.Committed_Delivery_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Constr' +
      'uction_Type'#13#10#9',JI.EstimateCompleteDate'#13#10#9',JI.EstimateCompleteBy'#13 +
      #10#9',(SELECT COUNT(*) FROM InstallJobRooms WHERE JobID = JD.ID) AS' +
      ' RoomCount'#13#10#9',(SELECT SUM(TaskQty) FROM InstallJobRooms R INNER ' +
      'JOIN InstallJobTasks T ON T.JobRoomID = R.ID WHERE R.JobID = JD.' +
      'ID) AS TotalQty'#13#10#9',(SELECT COUNT(T.TaskID) FROM InstallJobRooms ' +
      'R INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID WHERE R.Job' +
      'ID = JD.ID) AS TaskCount'#13#10#9',(SELECT (SUM(T.TaskQty * M.TimePerTa' +
      'sk) / 60.0)'#13#10#9'  FROM InstallJobRooms R '#13#10#9#9'INNER JOIN InstallJob' +
      'Tasks T ON T.JobRoomID = R.ID '#13#10#9#9'LEFT OUTER JOIN InstallTaskTim' +
      'es M ON M.TaskID = T.TaskID '#13#10#9'  WHERE R.JobID = JD.ID) AS Total' +
      'EstTime'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Services'#13#10#9',NC.#ofCabs'#13#10#9',(SEL' +
      'ECT SUM(J.TaskQty) '#13#10#9#9'FROM InstallJobRooms R'#13#10#9#9#9'INNER JOIN Ins' +
      'tallJobTasks J ON J.JobRoomID = R.ID'#13#10#9#9#9'INNER JOIN InstallTasks' +
      ' T ON T.ID = J.TaskID AND T.ID = 36 WHERE R.JobID = JD.ID) AS Ba' +
      'seQty'#13#10#9',(SELECT SUM(J.TaskQty) '#13#10#9#9'FROM InstallJobRooms R'#13#10#9#9#9'I' +
      'NNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'#13#10#9#9#9'INNER JOIN' +
      ' InstallTasks T ON T.ID = J.TaskID AND T.ID = 37 WHERE R.JobID =' +
      ' JD.ID) AS UpperQty'#13#10#9',(SELECT SUM(J.TaskQty) '#13#10#9#9'FROM InstallJo' +
      'bRooms R'#13#10#9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'#13 +
      #10#9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 38 W' +
      'HERE R.JobID = JD.ID) AS FTCQty'#13#10#9',(SELECT SUM(J.TaskQty) '#13#10#9#9'FR' +
      'OM InstallJobRooms R'#13#10#9#9#9'INNER JOIN InstallJobTasks J ON J.JobRo' +
      'omID = R.ID'#13#10#9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND' +
      ' T.ID = 49 WHERE R.JobID = JD.ID) AS MiscCabinetQty'#13#10#9',ISNULL((S' +
      'ELECT SUM(J.TaskQty) '#13#10#9#9'FROM InstallJobRooms R'#13#10#9#9#9'INNER JOIN I' +
      'nstallJobTasks J ON J.JobRoomID = R.ID'#13#10#9#9#9'INNER JOIN InstallTas' +
      'ks T ON T.ID = J.TaskID AND T.ID = 36 WHERE R.JobID = JD.ID),0)'#13 +
      #10#9'+ISNULL((SELECT SUM(J.TaskQty) '#13#10#9#9'FROM InstallJobRooms R'#13#10#9#9#9 +
      'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'#13#10#9#9#9'INNER JOI' +
      'N InstallTasks T ON T.ID = J.TaskID AND T.ID = 37 WHERE R.JobID ' +
      '= JD.ID),0) '#13#10#9'+ISNULL((SELECT SUM(J.TaskQty) '#13#10#9#9'FROM InstallJo' +
      'bRooms R'#13#10#9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'#13 +
      #10#9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 38 W' +
      'HERE R.JobID = JD.ID),0)'#13#10#9'+ISNULL((SELECT SUM(J.TaskQty) '#13#10#9#9'FR' +
      'OM InstallJobRooms R'#13#10#9#9#9'INNER JOIN InstallJobTasks J ON J.JobRo' +
      'omID = R.ID'#13#10#9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND' +
      ' T.ID = 49 WHERE R.JobID = JD.ID),0) AS EstNoOfCabs'#13#10'FROM PCJobD' +
      'ata JD'#13#10#9'LEFT OUTER JOIN InstallJobsInfo JI ON JI.JobID = JD.ID'#13 +
      #10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT ' +
      'OUTER JOIN dbo._vMfgNoOfCabs AS NC ON NC.JobID = JD.ID'#13#10'WHERE JD' +
      '.Finalized_Sales IS NOT NULL'#13#10#9'AND JD.Committed_Delivery_Date >=' +
      ' '#39'01/01/2024'#39#13#10#9'AND JD.Part NOT LIKE '#39'%CC%'#39#13#10#9'AND ISNULL(JD.Serv' +
      'ices,'#39#39') NOT IN ('#39'Delivery Only'#39','#39'Will Call'#39')'#13#10#9'AND JD.JobNum <>' +
      ' 999'#13#10#13#10
    Parameters = <>
    Left = 504
    Top = 400
  end
  object dsInstallEstimate: TDataSource
    DataSet = qryInstallEstimate
    Left = 504
    Top = 448
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSalesEngineering
    PopupMenus = <>
    Left = 232
    Top = 496
  end
  object pmPeriod: TPopupMenu
    Left = 96
    Top = 253
    object MenuItem1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = MenuItem1Click
    end
    object MenuItem2: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = MenuItem2Click
    end
    object MenuItem3: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = MenuItem3Click
    end
    object MenuItem4: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = MenuItem4Click
    end
    object MenuItem5: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = MenuItem5Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object Clear2: TMenuItem
      Caption = 'Clear'
      OnClick = Clear2Click
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 27787496
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object pmEstimateQtys: TPopupMenu
    Left = 88
    Top = 488
    object InstallQtys1: TMenuItem
      Caption = 'Install Qtys'
      OnClick = InstallQtys1Click
    end
  end
  object qryJobActionNeeded: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTION1 INT'#13#10'DECLARE @ACTION2 INT'#13#10#13#10'SELECT @ACTION1 = ' +
      'COUNT(*)'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.' +
      'ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN JobCosting JC ON JC.Exter' +
      'nalID = JD.ID'#13#10'WHERE JD.Finalized_Sales IS NOT NULL'#13#10#9'AND JD.Fin' +
      'alized_Sales_Amount > 1000'#13#10#9'AND JD.LF_Size_Final > 0'#13#10#9'AND (JD.' +
      'SplitPart LIKE '#39'%A%'#39' OR JD.SplitPart = '#39#39')'#13#10#9'AND JD.Finalized_Sa' +
      'les >= '#39'01/01/2026'#39#13#10#9'AND JC.JobMargin IS NULL'#13#10#13#10'SELECT @ACTION' +
      '2 = COUNT(*)'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN CompanyErrors ' +
      'CE ON CE.pcJobDataID = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ON C' +
      '.ID = JD.ContractorID'#13#10'WHERE JD.Part LIKE '#39'%R%'#39#13#10#9'AND CE.ErrorID' +
      ' IS NULL'#13#10#9'AND JD.Shipped IS NOT NULL'#13#10#9'AND JD.Finalized_Sales >' +
      '= '#39'01/01/2026'#39#13#10#13#10'SELECT FORMAT(ISNULL(@ACTION1,0) + ISNULL(@ACT' +
      'ION2,0),'#39'N0'#39') AS ActionNeeded'#13#10
    Parameters = <>
    Left = 952
    Top = 200
  end
  object qryErrorActionNeeded: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTION1 INT'#13#10'DECLARE @ACTION2 INT'#13#10#13#10'SELECT @ACTION1 = ' +
      'COUNT(*)'#13#10'FROM CompanyErrors CE'#13#10#9'INNER JOIN PCJobData JD ON JD.' +
      'ID = CE.pcJobDataID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.' +
      'ContractorID'#13#10'WHERE MainDept = 1'#13#10#9'AND ISNULL(SubDept,'#39#39') = '#39#39#13#10 +
      #9'AND CE.ErrorEntryCompleteDate >= '#39'01/01/2026'#39#13#10#13#10'SELECT @ACTION' +
      '2 = COUNT(*)'#13#10'FROM CompanyErrors CE'#13#10#9'INNER JOIN PCJobData JD ON' +
      ' JD.ID = CE.pcJobDataID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID =' +
      ' JD.ContractorID'#13#10'WHERE CE.ErrorStage = '#39' 0 - Pending Reassignme' +
      'nt'#39#13#10#9'AND CE.ErrorEntryCompleteDate >= '#39'01/01/2026'#39#13#10#13#10'SELECT FO' +
      'RMAT(ISNULL(@ACTION1,0) + ISNULL(@ACTION2,0),'#39'N0'#39') AS ActionNeed' +
      'ed'
    Parameters = <>
    Left = 952
    Top = 256
  end
end
