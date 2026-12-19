object frmContractorJobActivity: TfrmContractorJobActivity
  Left = 0
  Top = 0
  Caption = 'Contractor Job Activity Form'
  ClientHeight = 708
  ClientWidth = 1654
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object GroupBox2: TGroupBox
    Left = 0
    Top = 0
    Width = 1654
    Height = 708
    Align = alClient
    Caption = 'Activity Information'
    TabOrder = 0
    object cxTabControl1: TcxTabControl
      Left = 2
      Top = 54
      Width = 1650
      Height = 25
      Align = alTop
      TabOrder = 0
      Properties.CustomButtons.Buttons = <>
      Properties.TabIndex = 2
      Properties.Tabs.Strings = (
        'Open Activities'
        '3-Year Activity'
        'Activity History')
      OnChange = cxTabControl1Change
      ClientRectBottom = 25
      ClientRectRight = 1650
      ClientRectTop = 24
    end
    object grdActivities: TcxGrid
      Left = 2
      Top = 79
      Width = 1650
      Height = 627
      Align = alClient
      TabOrder = 1
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvActivities: TcxGridDBTableView
        OnDblClick = tvActivitiesDblClick
        DataController.DataSource = dsActivities
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = tvActivitiesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvActivitiesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvActivitiesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvActivitiesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvActivitiesLFbid
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvActivitiesLF_SIZE
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvActivitiesLF_Size_Final
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = tvActivitiesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvActivitiesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvActivitiesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvActivitiesFinalized_Sales_Amount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvActivitiesLFbid
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvActivitiesLF_SIZE
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvActivitiesLF_Size_Final
          end>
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
        Styles.ContentEven = dmLeads.styOddRowColor
        Styles.Inactive = dmLeads.cxStyle1
        object tvActivitiesProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvActivitiesProductLineStylesGetContentStyle
        end
        object tvActivitiesJobStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 75
        end
        object tvActivitiesNewStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'NewStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActivitiesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActivitiesDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActivitiesArchitect: TcxGridDBColumn
          DataBinding.FieldName = 'Architect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActivitiesctjobid: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActivitiesJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvActivitiesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvActivitiesbidtype: TcxGridDBColumn
          Caption = 'Market'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvActivitiesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvActivitiesJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvActivitiesCustomer_Expected_Delivery: TcxGridDBColumn
          Caption = 'Customer Expected Delivery Date'
          DataBinding.FieldName = 'Customer_Expected_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 70
        end
        object tvActivitiesnextfollowupdate: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'nextfollowupdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesbidsubmitted: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'Bid_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesbidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'Bid_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActivitiesLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActivitiesApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Sold_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sold_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActivitiesLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActivitiesFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActivitiesLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvActivitiesCommitted_Delivery_Date: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesShipped: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'Shipped'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActivitiesbidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'Lost_Bid_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActivitiesLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sale_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActivitiesbidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'Lost_Bid_Reason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvActivitiesClose_Detail_ID: TcxGridDBColumn
          Caption = 'Lost Bid Detail'
          DataBinding.FieldName = 'Lost_Bid_Detail'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvActivitiesawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'Lost_Bid_Awarded_To'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object tvActivitiesawardreason: TcxGridDBColumn
          Caption = 'Lost Comments'
          DataBinding.FieldName = 'Lost_Bid_Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvActivities: TcxGridLevel
        GridView = tvActivities
      end
    end
    object ToolBar2: TToolBar
      Left = 2
      Top = 15
      Width = 1650
      Height = 39
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 2
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdActivities
      end
      object btnResetFilters: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdActivities
        FileLocation = '\\pctshare\pcti$\Applications\File Streams\gmLeads\'
        StoredLocation = soFile
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdActivities
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdActivities
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object qryActivities: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobStage AS Stage'#13#10#9',CASE WHEN JobStage IN ('#39'08 - Job Com' +
      'plete'#39','#39'07 - Delivered'#39','#39'08 - Install Start'#39') THEN '#39'07 - Shipped' +
      #39' ELSE JobStage END AS NewStage'#13#10#9',Contractor'#13#10#9',Designer'#13#10#9',Arc' +
      'hitect'#13#10#9',ctjobid AS JobID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Job_Name'#13#10#9',Job_' +
      'Location'#13#10#9',Sales_Initial AS SalesRep'#13#10#9',Sales_Class'#13#10#9',Customer' +
      '_Expected_Delivery'#13#10#9',Site_Ready_Date'#13#10#9',nextfollowupdate AS Nex' +
      'tFollowUpDate'#13#10#9',bidsubmitted AS Bid_Date'#13#10#9',bidamount AS Bid_Am' +
      'ount'#13#10#9',LFbid'#13#10#9',Approved_Sales AS Sold_Date'#13#10#9',Sales_Amount AS ' +
      'Sold_Amount'#13#10#9',LF_SIZE'#13#10#9',Finalized_Sales AS Finalized_Date'#13#10#9',F' +
      'inalized_Sales_Amount AS Finalized_Amount'#13#10#9',LF_Size_Final'#13#10#9',bi' +
      'dtype AS BidType'#13#10#9',bidresultdate AS Lost_Bid_Date'#13#10#9',Lost_Sales' +
      '_Date AS Lost_Sale_Date'#13#10#9',bidresult AS Lost_Bid_Reason'#13#10#9',BidCl' +
      'oseDetail.Detail AS Lost_Bid_Detail'#13#10#9',Awardedto AS Lost_Bid_Awa' +
      'rded_To'#13#10#9',AwardReason AS Lost_Bid_Comments'#13#10#9','#39'Cabinets'#39' AS Pro' +
      'ductLine'#13#10#9',Committed_Delivery_Date'#13#10#9',Shipped'#13#10'FROM vSalesRepor' +
      'ts_Contractor_View'#13#10#9'LEFT OUTER JOIN BidCloseDetail ON BidCloseD' +
      'etail.ID = close_detail_ID'#13#10'WHERE BusinessID = 535'#13#10#9'AND (Lost_S' +
      'ales_Date IS NULL)'#13#10#9'AND (BidResultDate IS NULL)'#13#10#9'AND (Sales_Cl' +
      'ass <> '#39'CC'#39')'#13#10#9'AND (JobStage IN ('#39'01 - Qualified'#39','#39'02 - Bid'#39','#39'03' +
      ' - Sold'#39'))'#13#10
    Parameters = <>
    Left = 640
    Top = 296
  end
  object dsActivities: TDataSource
    DataSet = qryActivities
    Left = 640
    Top = 352
  end
end
