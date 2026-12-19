inherited frmLostCabinetBidsReport: TfrmLostCabinetBidsReport
  Left = 2174
  Top = 12
  Caption = 'Cabinets Lost Bid Report'
  ClientHeight = 778
  ClientWidth = 1178
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1196
  ExplicitHeight = 819
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 759
    Width = 1178
    ExplicitTop = 759
    ExplicitWidth = 1178
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1178
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1178
    ClientRectTop = 24
  end
  object grdLost: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1178
    Height = 694
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvLost: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvLostEditing
      DataController.DataSource = dsLost
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvLostNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvLostLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvLostbidamount
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'ctJobID'
          Column = tvLostJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
          Column = tvLostSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
          Column = tvLostFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
          Column = tvLostLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJob'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Number_Of_Units'
          Column = tvLostNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
          Column = tvLostLF_SIZE
        end
        item
          Kind = skSum
          Position = spFooter
          FieldName = 'TotalTimeOnJobEng'
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvLostBidPerLF
        end
        item
          Format = '0.00'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = 'Avg ,0'
          Kind = skAverage
          Position = spFooter
          Column = tvLostCabBidToLostWks
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvLostTotalDesignEngHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvLostTotalSalesEngHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvLostNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvLostLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvLostbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
          Column = tvLostSales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
          Column = tvLostLF_SIZE
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvLostFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvLostLF_Size_Final
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'ctJobID'
          Column = tvLostJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
          Column = tvLostFinalized_Sales_Amount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
          Column = tvLostLF_Size_Final
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJob'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'Number_Of_Units'
          Column = tvLostNumber_Of_Units
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvLostBidPerLF
        end
        item
          Format = '0.00'
          Kind = skSum
        end
        item
          Format = 'Avg ,0'
          Kind = skAverage
          Column = tvLostCabBidToLostWks
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvLostTotalDesignEngHours
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvLostTotalSalesEngHours
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.Options = [soNullIgnore]
      DataController.OnCompare = tvLostDataControllerCompare
      DateTimeHandling.DateFormat = 'mm/dd/yy'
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
      OptionsView.ShowColumnFilterButtons = sfbWhenSelected
      Styles.ContentOdd = dmLostCabinetBidsReport.styOddRow
      OnCustomDrawColumnHeader = grdLostCurrentWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvLostCustomDrawGroupCell
      object tvLostctJobID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ctJobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLostJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 48
      end
      object tvLostPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvLostSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvLostBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLostContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 155
      end
      object tvLostArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvLostDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvLostBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvLostOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object tvLostJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 131
      end
      object tvLoststreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLoststreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 125
      end
      object tvLostSMBD: TcxGridDBColumn
        Caption = 'Shwrm Mtg before Decision'
        DataBinding.FieldName = 'SMBD'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLostAccountManager: TcxGridDBColumn
        Caption = 'AM Job Rep'
        DataBinding.FieldName = 'AccountManager'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLostZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLostSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object tvLostDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvLostbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLostbidsubmitted: TcxGridDBColumn
        Tag = 1
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 63
      end
      object tvLostbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 95
      end
      object tvLostLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object tvLostNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvLostApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostLF_Size_Final: TcxGridDBColumn
        Caption = 'Finalized LF'
        DataBinding.FieldName = 'LF_Size_Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostFactor: TcxGridDBColumn
        Caption = 'Cabinet Margin'
        DataBinding.FieldName = 'Factor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLostJobMargin: TcxGridDBColumn
        Caption = 'Job Margin'
        DataBinding.FieldName = 'JobMargin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLostBidPerLF: TcxGridDBColumn
        Caption = 'Bid Price/LF'
        DataBinding.FieldName = 'BidPerLF'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 67
      end
      object tvLostCabBidToLostWks: TcxGridDBColumn
        Caption = 'Bid To Lost Wks'
        DataBinding.FieldName = 'CabBidToLostWks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLostTotalDesignEngHours: TcxGridDBColumn
        Caption = 'Total Design Engineering Hours'
        DataBinding.FieldName = 'TotalDesignEngHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLostTotalSalesEngHours: TcxGridDBColumn
        Caption = 'Total Sales Engineering Hours'
        DataBinding.FieldName = 'TotalSalesEngHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLostbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'BidClosedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostClose_Detail_ID: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'BidClosedDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostCompetitorName: TcxGridDBColumn
        Caption = 'Competitor Name'
        DataBinding.FieldName = 'CompetitorName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostAwardedTo: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostCustomerJobStatus: TcxGridDBColumn
        Caption = 'Contractor Job Status'
        DataBinding.FieldName = 'CustomerJobStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLostJobStatus: TcxGridDBColumn
        Caption = 'Job Status'
        DataBinding.FieldName = 'JobStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvLostShowroomLastVisit: TcxGridDBColumn
        Caption = 'Showroom Last Visit'
        DataBinding.FieldName = 'ShowroomLastVisit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLostawardreason: TcxGridDBColumn
        Caption = 'Lost Comments'
        DataBinding.FieldName = 'awardreason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvLostStaticStatus: TcxGridDBColumn
        Caption = 'Lost Status'
        DataBinding.FieldName = 'StaticStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostStaticStatusDetail: TcxGridDBColumn
        Caption = 'Lost Stage'
        DataBinding.FieldName = 'StaticStatusDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmLostCabinetBidsReport.dsLostStage
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostSite_Ready_Date: TcxGridDBColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostCity_Region: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'City_Region'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLostSub_Region: TcxGridDBColumn
        Caption = 'Sub Region'
        DataBinding.FieldName = 'Sub_Region'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLostCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostlead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLostlead_source: TcxGridDBColumn
        Caption = 'Lead Source'
        DataBinding.FieldName = 'lead_source'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLostlead_provider: TcxGridDBColumn
        Caption = 'Lead Provider'
        DataBinding.FieldName = 'lead_provider'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLostDeposit_Invoiced: TcxGridDBColumn
        Caption = 'Deposit Invoiced'
        DataBinding.FieldName = 'Deposit_Invoiced'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostDeposit_Received: TcxGridDBColumn
        Caption = 'Deposit Received'
        DataBinding.FieldName = 'Deposit_Received'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostCut_Job: TcxGridDBColumn
        Caption = 'Cut Date'
        DataBinding.FieldName = 'Cut_Job'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostShipped: TcxGridDBColumn
        Caption = 'Ship Date'
        DataBinding.FieldName = 'Shipped'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'AcctStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvLostAcctStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'AcctStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 58
      end
      object tvLostActive_Bid_Amount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'Active_Bid_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvLostActive_Sales_Amount: TcxGridDBColumn
        Caption = 'Active Sales Amount'
        DataBinding.FieldName = 'Active_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvLostFirst_Finalized_Sale_DT: TcxGridDBColumn
        Caption = '1st Finalized Sales Date'
        DataBinding.FieldName = 'First_Finalized_Sale_DT'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLostTotal_Bid_Amount: TcxGridDBColumn
        Caption = 'Bid History'
        DataBinding.FieldName = 'Total_Bid_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvLostTotal_Sales_Amount: TcxGridDBColumn
        Caption = 'Sales History'
        DataBinding.FieldName = 'Total_Sales_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvLostTotal_Finalized_Amount: TcxGridDBColumn
        Caption = 'Total Finalized'
        DataBinding.FieldName = 'Total_Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvLostLost_Bid_Status: TcxGridDBColumn
        Caption = 'Lost Bid Status'
        DataBinding.FieldName = 'Lost_Bid_Status'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvLostLost_Bid_Stage: TcxGridDBColumn
        Caption = 'Lost Bid Stage'
        DataBinding.FieldName = 'Lost_Bid_Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvLostJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object tvLostBusinessFolderLink: TcxGridDBColumn
        Caption = 'Business Folder Link'
        DataBinding.FieldName = 'BusinessFolderLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object tvLostContractorStage: TcxGridDBColumn
        Caption = 'Contractor Stage'
        DataBinding.FieldName = 'ContractorStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostContractorStatus: TcxGridDBColumn
        Caption = 'Contractor Status'
        DataBinding.FieldName = 'ContractorStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
    end
    object lvLost: TcxGridLevel
      GridView = tvLost
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1178
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmLostCabinetBidsReport.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 11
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
        GridLink = grdLost
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLost
      end
      object Separator1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 9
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
      object Separator2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'Separator2'
        ImageIndex = 9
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
        GridLink = grdLost
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLost
      end
      object Separator3: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'Separator3'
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
    end
    object lblDateRange: TcxLabel
      Left = 404
      Top = 5
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 14
    end
    object Panel1: TPanel
      Left = 960
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Cabinets'
      Color = clSkyBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 876
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 908
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 844
    Top = 4
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdLost
    PopupMenus = <>
    Left = 614
    Top = 2
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 718
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdLost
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Lost Bids Report')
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
    Left = 1010
    Top = 10
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 320
    Top = 288
  end
  object dsLost: TDataSource
    DataSet = qryLost
    Left = 176
    Top = 288
  end
  object qryLost: TADODataSet
    Connection = dmLostCabinetBidsReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT TOP (100) PERCENT JD.JobNum'#13#10#9',JD.Contr' +
      'actor'#13#10#9',JD.Sales_Class'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.OWNER'#13#10 +
      #9',JD.Part'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Sales_In' +
      'itial'#13#10#9',JD.LF_SIZE'#13#10#9',JD.Job_Location'#13#10#9',JD.Finalized_Sales'#13#10#9',' +
      'JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',('#13#10#9#9'SELECT SUM' +
      '(dbo.DesEngTime.TimeOnTask) AS Expr1'#13#10#9#9'FROM dbo.DesEngTime'#13#10#9#9'I' +
      'NNER JOIN dbo.DesEngSchedule ON dbo.DesEngTime.ScheduleID = dbo.' +
      'DesEngSchedule.ScheduleID'#13#10#9#9'WHERE (dbo.DesEngSchedule.Departmen' +
      'tID = 7)'#13#10#9#9#9'AND (dbo.DesEngSchedule.JobID = JD.ID)'#13#10#9#9') AS Tota' +
      'lTimeonJob'#13#10#9',JD.TotalTimeOnJobEng'#13#10#9',JD.Department'#13#10#9',CTL.Stree' +
      't_Name'#13#10#9',CTL.Street_Num'#13#10#9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL' +
      '.bidamount'#13#10#9',CTL.bidresult'#13#10#9',CTL.Number_Of_Units'#13#10#9',CAST(CONVE' +
      'RT(VARCHAR(10),CTL.bidresultdate,120) AS DATETIME) AS bidresultd' +
      'ate'#13#10#9',CTL.awardedto'#13#10#9',CTL.awardreason'#13#10#9',CTL.Lost_Sales_Date'#13#10 +
      #9',LT.Name AS Lead_Type'#13#10#9',LC.Name AS Lead_Category'#13#10#9',CTL.Lead_S' +
      'ource'#13#10#9',CTL.Lead_Provider'#13#10#9',CTL.Close_Detail_ID'#13#10#9',BCD.Reason ' +
      'AS BidClosedReason'#13#10#9',BCD.Detail AS BidClosedDetail'#13#10#9',CTL.team'#13 +
      #10#9',CTL.bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',JD.ID AS ctjobid'#13#10#9',CTL.next' +
      'followupdate'#13#10#9',CTL.loggedin'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Region'#13 +
      #10#9',CT.County'#13#10#9',R.[Desc] AS City_Region'#13#10#9',CT.Sub_Region'#13#10#9',CASE' +
      ' '#13#10#9#9'WHEN JD.Finalized_Sales IS NOT NULL'#13#10#9#9#9'THEN JC.JobMargin'#13#10 +
      #9#9'ELSE 0'#13#10#9#9'END AS JobMargin'#13#10#9',JC.Factor'#13#10#9',CTL.StaticStatus'#13#10#9 +
      ',CTL.StaticStatusDetail'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Deposit_Inv' +
      'oiced'#13#10#9',JD.Cut_Job'#13#10#9',JD.Shipped'#13#10#9',JC.CabinetCost'#13#10#9',JC.Comput' +
      'erCost'#13#10#9',JC.TotalCost'#13#10#9',JD.AmountPerTime'#13#10#9',JD.Customer_Expect' +
      'ed_Delivery'#13#10#9',CTL.LoggedInBy'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',J' +
      'D.Qualifying_Close_Date'#13#10#9',JD.Qualifying_Close_Comments'#13#10#9',JD.Qu' +
      'alifying_Close_Reason'#13#10#9',JD.Percent_Complete_of_Job'#13#10#9',JD.MfgJob' +
      'CompleteAmount'#13#10#9',JD.MfgJobCompleteLF'#13#10#9',JD.MfgJobCompleteDate'#13#10 +
      #9',JD.JobStage'#13#10#9',JD.Orders'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Percent_Complet' +
      'e_Nailing'#13#10#9',JD.Percent_Complete_Finish'#13#10#9',JD.Planned_Shipped_Da' +
      'te'#13#10#9',JD.Planned_Install_Date'#13#10#9',JD.Design_Deposit_Received'#13#10#9',J' +
      'D.Construction_Type'#13#10#9',JD.Finalized_Sales_Amount_Gross'#13#10#9',JD.Tot' +
      'alTime_Calc_Final_DesEng'#13#10#9',JC.TrueJobMargin'#13#10#9',JC.MarkupAmount'#13 +
      #10#9',JC.CabinetsCost'#13#10#9',JC.OptionsCost'#13#10#9',JC.FinishCost'#13#10#9',JC.Deli' +
      'veryCost'#13#10#9',JC.InstallCost'#13#10#9',JC.TouchUpCost'#13#10#9',JC.ReferralCost'#13 +
      #10#9',JC.ExternalID'#13#10#9',JD.Green_Folder_Completed'#13#10#9',JD.Total_SalesI' +
      'ssues'#13#10#9',JD.Pending_SalesIssues'#13#10#9',JD.pd_SelectionsStage'#13#10#9',CTL.' +
      'Zip'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',COALESCE(CTL.b' +
      'idamount / NULLIF(CTL.LFbid, 0), 0) AS BidPerLF'#13#10#9',COALESCE(JD.S' +
      'ales_Amount / NULLIF(JD.LF_SIZE, 0), 0) AS SalesPerLF'#13#10#9',COALESC' +
      'E(JD.Finalized_Sales_Amount / NULLIF(JD.LF_Size_Final, 0), 0) AS' +
      ' FinalPerLF'#13#10#9',C.AcctStage'#13#10#9',C.Active_Bid_Amount'#13#10#9',C.Active_Sa' +
      'les_Amount'#13#10#9',C.Total_Bid_Amount'#13#10#9',C.Total_Sales_Amount'#13#10#9',C.To' +
      'tal_Finalized_Sales'#13#10#9',C.AcctStatus'#13#10#9',CTL.Lost_Bid_Status'#13#10#9',CT' +
      'L.Lost_Bid_Stage'#13#10#9',C.ID AS ContractorID'#13#10#9',C.ID AS BusinessID'#13#10 +
      #9',JD.DesignAgreementDate'#13#10#9',JD.DesignAgreementAmount'#13#10#9',CTL.comm' +
      'ents'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, CTL.bidresultdate) AS Bid' +
      'ToLostDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.Approved_Sales) ' +
      'AS BidToSalesDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sales, CTL.Lost_S' +
      'ales_Date) AS SoldToLostSalesDays'#13#10#9',DATEDIFF(dd, JD.Approved_Sa' +
      'les, JD.Green_Folder_Completed) AS SoldToGreenDays'#13#10#9',DATEDIFF(d' +
      'd, JD.Green_Folder_Completed, JD.Finalized_Sales) AS GreenToFina' +
      'lDays'#13#10#9',DATEDIFF(dd, JD.Finalized_Sales, JD.Shipped) AS FinalTo' +
      'ShipDays'#13#10#9',DATEDIFF(dd, CTL.bidsubmitted, JD.Shipped) AS BidToS' +
      'hipDays'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, CTL.bidresultdate) AS ' +
      'BidToLostWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD.Approved_Sales' +
      ') AS BidToSalesWks'#13#10#9',DATEDIFF(wk, JD.Finalized_Sales, CTL.Lost_' +
      'Sales_Date) AS SoldToLostSalesWks'#13#10#9',DATEDIFF(wk, JD.Finalized_S' +
      'ales, JD.Mfg_Start) AS FinalToMfgStartWks'#13#10#9',DATEDIFF(wk, JD.App' +
      'roved_Sales, JD.Green_Folder_Completed) AS SoldToGreenWks'#13#10#9',DAT' +
      'EDIFF(wk, JD.Green_Folder_Completed, JD.Finalized_Sales) AS Gree' +
      'nToFinalWks'#13#10#9',DATEDIFF(wk, JD.Mfg_Start, JD.Shipped) AS MfgStar' +
      'tToShipWks'#13#10#9',DATEDIFF(wk, CTL.bidsubmitted, JD.Shipped) AS BidT' +
      'oShipWks'#13#10#9',YEAR(JD.Finalized_Sales) AS TimelineYear'#13#10#9',A.Name A' +
      'S Architect'#13#10#9',D.Name AS Designer'#13#10#9',JD.JobStatus'#13#10#9',JD.CabinetB' +
      'udget'#13#10#9',JD.ShowroomLastVisit'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.St' +
      'reetNum'#13#10#9',JD.Wood_Type_Final'#13#10#9',JD.Finish_Type'#13#10#9',P.ReportDate'#13 +
      #10#9',P.ID AS PermitID'#13#10#9',JD.JobFolderLink'#13#10#9',C.BusinessFolderLink'#13 +
      #10#9',NA.NoApplianceBidReason AS ReasonForNoApplianceBid'#13#10#9',PLB.Req' +
      'uestApplianceBid'#13#10#9',JD.Closed_by_payment AS CabClosedByPayment'#13#10 +
      #9',JD.ClosedByPaymentUser AS CabClosedByPaymentUser'#13#10#9',JD.ClosedB' +
      'yPaymentDate AS CabClosedByPaymentDate'#13#10#9',CASE '#13#10#9#9'WHEN AJ.App_J' +
      'ob_ID IS NULL THEN '#39'No Appliance Bid'#39#13#10#9#9'WHEN AJ.LostBid_Date IS' +
      ' NOT NULL OR AJ.LostSale_Date IS NOT NULL THEN '#39'No Action - Lost' +
      #39#13#10#9#9'WHEN PLB.RequestApplianceBid = 0'#13#10#9#9#9'THEN '#39'No Appliance Bid' +
      ' - '#39' + ('#13#10#9#9#9#9#9'SELECT ISNULL(NoApplianceBidReason, '#39'No Reason'#39')'#13 +
      #10#9#9#9#9#9'FROM NoApplianceBidReasons'#13#10#9#9#9#9#9'WHERE ID = PLB.NoApplianc' +
      'eBidReasonID'#13#10#9#9#9#9#9')'#13#10#9#9'WHEN AJ.Requested_Date IS NULL THEN '#39'Req' +
      'uest Bid'#39#13#10#9#9'WHEN AJ.Requested_Date IS NOT NULL AND AJ.Bid_Date ' +
      'IS NULL THEN '#39'Complete Bid'#39#13#10#9#9'WHEN AJ.Bid_Date IS NOT NULL AND ' +
      'AJ.BidSent_Date IS NULL THEN '#39'Send Bid'#39#13#10#9#9'WHEN AJ.BidSent_Date ' +
      'IS NOT NULL AND AJ.Sold_Date IS NULL THEN '#39'Bid Follow-Up'#39#13#10#9#9'WHE' +
      'N AJ.Sold_Date IS NOT NULL AND AJ.Finalized_Date IS NULL THEN '#39'S' +
      'ales Follow'#39#13#10#9#9'WHEN AJ.Finalized_Date IS NOT NULL THEN '#39'Finaliz' +
      'ed Sales'#39#13#10#9#9'END AS ActionNeeded'#13#10#9',AJ.LoggedIn_Date AS Applianc' +
      'eLogginDate'#13#10#9',AJ.Requested_Date AS ApplianceRequestDate'#13#10#9',AJ.B' +
      'idSent_Date AS ApplianceBidDate'#13#10#9',AJ.BidSent_Amount AS Applianc' +
      'eBidAmount'#13#10#9',AJ.Stage AS ApplianceStage'#13#10#9',CASE '#13#10#9#9'WHEN AJ.App' +
      '_Job_ID IS NULL THEN '#39'No Appliance Bid'#39#13#10#9#9'WHEN AJ.LostBid_Date ' +
      'IS NOT NULL OR AJ.LostSale_Date IS NOT NULL THEN '#39'No Action - Lo' +
      'st'#39#13#10#9#9'WHEN PLB.RequestApplianceBid = 0'#13#10#9#9#9'THEN '#39'No Appliance B' +
      'id - '#39' + ('#13#10#9#9#9#9#9'SELECT ISNULL(NoApplianceBidReason, '#39'No Reason'#39 +
      ')'#13#10#9#9#9#9#9'FROM NoApplianceBidReasons'#13#10#9#9#9#9#9'WHERE ID = PLB.NoApplia' +
      'nceBidReasonID'#13#10#9#9#9#9#9')'#13#10#9#9'WHEN AJ.Requested_Date IS NULL THEN '#39'R' +
      'equest Bid'#39#13#10#9#9'WHEN AJ.Requested_Date IS NOT NULL AND AJ.Bid_Dat' +
      'e IS NULL THEN '#39'Complete Bid'#39#13#10#9#9'WHEN AJ.Bid_Date IS NOT NULL AN' +
      'D AJ.BidSent_Date IS NULL THEN '#39'Send Bid'#39#13#10#9#9'WHEN AJ.BidSent_Dat' +
      'e IS NOT NULL AND AJ.Sold_Date IS NULL THEN '#39'Bid Follow-Up'#39#13#10#9#9'W' +
      'HEN AJ.Sold_Date IS NOT NULL AND AJ.Finalized_Date IS NULL THEN ' +
      #39'Sales Follow'#39#13#10#9#9'WHEN AJ.Finalized_Date IS NOT NULL THEN '#39'Final' +
      'ized Sales'#39#13#10#9#9'END AS ApplianceActionNeeded'#13#10#9',CASE '#13#10#9#9'WHEN AJ.' +
      'Finalized_Amount IS NOT NULL THEN AJ.Finalized_Amount'#13#10#9#9'WHEN AJ' +
      '.Sold_Amount IS NOT NULL THEN AJ.Sold_Amount'#13#10#9#9'WHEN AJ.BidSent_' +
      'Amount IS NOT NULL THEN AJ.BidSent_Amount'#13#10#9#9'END AS ApplicationC' +
      'urrentPrice'#13#10#9',CASE '#13#10#9#9'WHEN AJ.Finalized_Date IS NOT NULL THEN ' +
      'AJ.Finalized_Date'#13#10#9#9'WHEN AJ.Sold_Date IS NOT NULL THEN AJ.Sold_' +
      'Date'#13#10#9#9'WHEN AJ.BidSent_Date IS NOT NULL THEN AJ.BidSent_Date'#13#10#9 +
      #9'END AS ApplicationCurrentDate'#13#10#9',AJ.Closed_By_Payment AS AppClo' +
      'sedByPayment'#13#10#9',AJ.ClosedByPaymentUser AS AppClosedByPaymentUser' +
      #13#10#9',AJ.ClosedByPaymentDate AS AppClosedByPaymentDate'#13#10#9',CJ.Logge' +
      'dIn_Date AS CounterTopLogginDate'#13#10#9',CJ.Requested_Date AS Counter' +
      'TopRequestDate'#13#10#9',CJ.BidSent_Date AS CounterTopBidDate'#13#10#9',CJ.Bid' +
      'Sent_Amount AS CounterTopBidAmount'#13#10#9',CJ.Stage AS CounterTopStag' +
      'e'#13#10#9',CASE '#13#10#9#9'WHEN CJ.JobID IS NULL'#13#10#9#9#9'THEN '#39'No CounterTop Bid'#39 +
      #13#10#9#9'WHEN CJ.LostBid_Date IS NOT NULL'#13#10#9#9#9'OR CJ.LostSale_Date IS ' +
      'NOT NULL'#13#10#9#9#9'THEN '#39'No Action - Lost'#39#13#10#9#9'WHEN PLB.RequestCounterT' +
      'opBid = 0'#13#10#9#9#9'THEN '#39'No CounterTop Bid - '#39' + ('#13#10#9#9#9#9#9'SELECT ISNUL' +
      'L(NoCounterTopBidReason, '#39'No Reason'#39')'#13#10#9#9#9#9#9'FROM NoCounterTopBid' +
      'Reasons'#13#10#9#9#9#9#9'WHERE ID = PLB.NoCounterTopBidReasonID'#13#10#9#9#9#9#9')'#13#10#9#9 +
      'WHEN CJ.Requested_Date IS NULL'#13#10#9#9#9'THEN '#39'Request Bid'#39#13#10#9#9'WHEN CJ' +
      '.Requested_Date IS NOT NULL'#13#10#9#9#9'AND CJ.Bid_Date IS NULL'#13#10#9#9#9'THEN' +
      ' '#39'Complete Bid'#39#13#10#9#9'WHEN CJ.Bid_Date IS NOT NULL'#13#10#9#9#9'AND CJ.BidSe' +
      'nt_Date IS NULL'#13#10#9#9#9'THEN '#39'Send Bid'#39#13#10#9#9'WHEN CJ.BidSent_Date IS N' +
      'OT NULL'#13#10#9#9#9'AND CJ.Sold_Date IS NULL'#13#10#9#9#9'THEN '#39'Bid Follow-Up'#39#13#10#9 +
      #9'WHEN CJ.Sold_Date IS NOT NULL'#13#10#9#9#9'AND CJ.Finalized_Date IS NULL' +
      #13#10#9#9#9'THEN '#39'Sales Follow'#39#13#10#9#9'WHEN CJ.Finalized_Date IS NOT NULL'#13#10 +
      #9#9#9'THEN '#39'Finalized Sales'#39#13#10#9#9'END AS CounterTopActionNeeded'#13#10#9',CA' +
      'SE '#13#10#9#9'WHEN CJ.Finalized_Amount IS NOT NULL'#13#10#9#9#9'THEN CJ.Finalize' +
      'd_Amount'#13#10#9#9'WHEN CJ.Sold_Amount IS NOT NULL'#13#10#9#9#9'THEN CJ.Sold_Amo' +
      'unt'#13#10#9#9'WHEN CJ.BidSent_Amount IS NOT NULL'#13#10#9#9#9'THEN CJ.BidSent_Am' +
      'ount'#13#10#9#9'END AS CounterTopCurrentPrice'#13#10#9',CASE '#13#10#9#9'WHEN CJ.Finali' +
      'zed_Date IS NOT NULL'#13#10#9#9#9'THEN CJ.Finalized_Date'#13#10#9#9'WHEN CJ.Sold_' +
      'Date IS NOT NULL'#13#10#9#9#9'THEN CJ.Sold_Date'#13#10#9#9'WHEN CJ.BidSent_Date I' +
      'S NOT NULL'#13#10#9#9#9'THEN CJ.BidSent_Date'#13#10#9#9'END AS CounterTopCurrentD' +
      'ate'#13#10#9',CJ.Closed_By_Payment AS CttClosedByPayment'#13#10#9',CJ.ClosedBy' +
      'PaymentUser AS CttClosedByPaymentUser'#13#10#9',CJ.ClosedByPaymentDate ' +
      'AS CttClosedByPaymentDate'#13#10#9',CTL.GreenFolderLink'#13#10#9',JD.AccountMa' +
      'nagerID'#13#10#9',CTL.CompetitorID'#13#10#9',CP.CompanyName AS CompetitorName'#13 +
      #10#9',CASE '#13#10#9#9'WHEN SM.Appointment_Start IS NULL THEN '#39'N/A'#39#13#10#9#9'WHEN' +
      ' SM.Appointment_Start > JD.Approved_Sales OR SM.Appointment_Star' +
      't > CTL.bidresultdate THEN '#39'No'#39' '#13#10#9#9'ELSE '#39'Yes'#39' '#13#10#9' END AS SMBD'#13#10 +
      #9',(SELECT UserID FROM AccountManagers WHERE ID = JD.AccountManag' +
      'erID) AS AccountManager'#13#10#9',((DATEDIFF(DD,bidsubmitted,DATEADD(dd' +
      ',1,COALESCE(Lost_Sales_Date,bidresultdate)))) / 7) + 1 AS CabBid' +
      'ToLostWks'#13#10#9',OC.STATUS AS ContractorOpenClosed'#13#10#13#10#9',FB.BidDate, ' +
      'CTL.bidresultdate'#13#10#9',CASE '#13#10#9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC' +
      '.STATUS,'#39#39')) > 0 AND FB.BidDate IS NULL THEN '#39'Closed Prospect'#39' '#13 +
      #10#9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND FB.Bid' +
      'Date IS NULL THEN '#39'Prospect'#39' '#13#10#9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL' +
      '(OC.STATUS,'#39#39')) > 0 AND CTL.bidresultdate < FB.BidDate THEN '#39'Clo' +
      'sed Prospect'#39' '#13#10#9#9'WHEN CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39'))' +
      ' = 0 AND CTL.bidresultdate < FB.BidDate THEN '#39'Prospect'#39' '#13#10#9#9'WHEN' +
      ' CHARINDEX('#39'closed'#39', ISNULL(OC.STATUS,'#39#39')) > 0 AND CTL.bidresult' +
      'date >= FB.BidDate THEN '#39'Closed Customer'#39' '#13#10#9#9'WHEN CHARINDEX('#39'cl' +
      'osed'#39', ISNULL(OC.STATUS,'#39#39')) = 0 AND CTL.bidresultdate >= FB.Bid' +
      'Date THEN '#39'Customer'#39' '#13#10#9'END AS ContractorStatus'#13#10#9',CASE '#13#10#9#9'WHEN' +
      ' ROUND(((DATEDIFF(DD, FB.FinalizedDate, CTL.bidresultdate)) / 36' +
      '5.0), 1, 1) < 1 THEN '#39'New'#39#13#10#9#9'WHEN ROUND(((DATEDIFF(DD, FB.BidDa' +
      'te, CTL.bidresultdate)) / 365.0), 1, 1) < 1 THEN '#39'New'#39#13#10#9'ELSE'#13#10#9 +
      #9#39'Active'#39#13#10#9'END AS ContractorStage'#13#10#9',('#13#10#9#9'SELECT SUM(dbo.DesEng' +
      'Time.TimeOnTask) AS Expr1'#13#10#9#9'FROM dbo.DesEngTime'#13#10#9#9'INNER JOIN d' +
      'bo.DesEngSchedule ON dbo.DesEngTime.ScheduleID = dbo.DesEngSched' +
      'ule.ScheduleID'#13#10#9#9'WHERE (dbo.DesEngSchedule.DepartmentID = 7) AN' +
      'D (dbo.DesEngSchedule.JobID = JD.ID)'#13#10#9#9') AS TotalDesignEngHours' +
      #13#10#9',('#13#10#9#9'SELECT SUM(dbo.DesEngTime.TimeOnTask) AS Expr1'#13#10#9#9'FROM ' +
      'dbo.DesEngTime'#13#10#9#9'INNER JOIN dbo.DesEngSchedule ON dbo.DesEngTim' +
      'e.ScheduleID = dbo.DesEngSchedule.ScheduleID'#13#10#9#9'WHERE (dbo.DesEn' +
      'gSchedule.DepartmentID = 10) AND (dbo.DesEngSchedule.JobID = JD.' +
      'ID)'#13#10#9#9') AS TotalSalesEngHours'#13#10'FROM dbo.PCJobData AS JD'#13#10#9'INNER' +
      ' JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'#13#10#9'LEFT OUTE' +
      'R JOIN ContractorFirstBidSoldFinal FB ON FB.ContractorID = JD.Co' +
      'ntractorID'#13#10#9'LEFT OUTER JOIN dbo.ProductLineBids AS PLB ON PLB.J' +
      'obID = JD.ID'#13#10#9'LEFT OUTER JOIN dbo.NoApplianceBidReasons AS NA O' +
      'N NA.ID = PLB.NoApplianceBidReasonID'#13#10#9'LEFT OUTER JOIN dbo.Appli' +
      'ance_Jobs AS AJ ON AJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN dbo.Counte' +
      'rTop_Jobs AS CJ ON CJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN dbo.Contra' +
      'ctor AS C ON JD.ContractorID = C.ID'#13#10#9'LEFT OUTER JOIN dbo.Contra' +
      'ctor AS A ON JD.ArchitectID = A.ID'#13#10#9'LEFT OUTER JOIN dbo.Contrac' +
      'tor AS D ON JD.DesignerID = D.ID'#13#10#9'LEFT OUTER JOIN dbo.JobCostin' +
      'g AS JC ON JD.ID = JC.ExternalID'#13#10#9'LEFT OUTER JOIN dbo.Cities AS' +
      ' CT ON JD.Job_Location = CT.City'#13#10#9'LEFT OUTER JOIN dbo.Regions A' +
      'S R ON R.RegionID = CT.Region'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT Link' +
      'edJobID'#13#10#9#9#9',MAX(ReportDate) AS ReportDate'#13#10#9#9#9',MAX(ID) AS ID'#13#10#9 +
      #9'FROM JobLeads.dbo.Permits'#13#10#9#9'GROUP BY LinkedJobID'#13#10#9#9') AS P ON ' +
      'JD.ID = P.LinkedJobID'#13#10#9'LEFT OUTER JOIN Competitors.dbo.Competit' +
      'ors AS CP ON CP.ID = CTL.CompetitorID'#13#10#9'LEFT OUTER JOIN dbo.BidC' +
      'loseDetail AS BCD ON BCD.ID = CTL.Close_Detail_ID'#13#10#9'LEFT OUTER J' +
      'OIN dbo.ContractorOpenClosedReason AS OC ON OC.ID = C.OpenClosed' +
      'ID'#13#10#9'LEFT OUTER JOIN Lead_Types LT ON LT.TypeID = CTL.Lead_Type'#13 +
      #10#9'LEFT OUTER JOIN Lead_Categories LC ON LC.CatID = CTL.Lead_Cate' +
      'gory'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT ShowroomMeetingID'#13#10#9#9#9',Appoin' +
      'tment_Start'#13#10#9#9#9',JobID'#13#10#9#9'FROM dbo.ShowroomMeeting AS CLG'#13#10#9#9'WHE' +
      'RE ('#13#10#9#9#9#9'ShowroomMeetingID IN ('#13#10#9#9#9#9#9'SELECT MIN(ShowroomMeetin' +
      'gID) AS MinID'#13#10#9#9#9#9#9'FROM dbo.ShowroomMeeting AS CL2'#13#10#9#9#9#9#9'WHERE ' +
      '(CLG.JobID = JobID)'#13#10#9#9#9#9#9#9'AND (CancelledDate IS NULL)'#13#10#9#9#9#9#9'GRO' +
      'UP BY JobID'#13#10#9#9#9#9#9')'#13#10#9#9#9#9')'#13#10#9#9') AS SM ON SM.JobID = JD.ID '#13#10'WHER' +
      'E (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'#13#10#9'AND CONVERT(' +
      'VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVERT(VARCHAR(10),@' +
      'STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44562d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44926d
      end>
    Left = 176
    Top = 232
  end
end
