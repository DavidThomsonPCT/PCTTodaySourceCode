inherited frmLostFloorBidReport: TfrmLostFloorBidReport
  Left = 2174
  Top = 12
  Caption = 'Lost Flooring Bid Report'
  ClientHeight = 776
  ClientWidth = 1610
  Position = poMainFormCenter
  ExplicitWidth = 1628
  ExplicitHeight = 817
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 757
    Width = 1610
    ExplicitTop = 757
    ExplicitWidth = 1610
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1610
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
    ClientRectRight = 1610
    ClientRectTop = 24
  end
  object grdLostBid: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1610
    Height = 692
    Align = alClient
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object tvLostBid: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvLostBidEditing
      DataController.DataSource = dsLostBids
      DataController.KeyFieldNames = 'JobID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvLostBidbidamount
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
          Column = tvLostBidJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Sales_Amount'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'Finalized_Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_Size_Final'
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
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          FieldName = 'LF_SIZE'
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
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvLostBidbidamount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_SIZE'
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          FieldName = 'ctJobID'
          Column = tvLostBidJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          FieldName = 'Finalized_Sales_Amount'
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          FieldName = 'LF_Size_Final'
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
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'TotalTimeOnJobEng'
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvLostBidDataControllerCompare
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
      Styles.ContentOdd = dmLostFloorBidReport.styOddRow
      OnCustomDrawColumnHeader = grdLostBidCurrentWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvLostBidCustomDrawGroupCell
      object tvLostBidJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLostBidProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvLostBidProductLineStylesGetContentStyle
        Width = 75
      end
      object tvLostBidJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvLostBidPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object tvLostBidSales_Class: TcxGridDBColumn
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
      object tvLostBidBidtype: TcxGridDBColumn
        DataBinding.FieldName = 'Markets'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLostBidContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 155
      end
      object tvLostBidArchitectID: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvLostBidDesignerID: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvLostBidBuyer: TcxGridDBColumn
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
      object tvLostBidOwner: TcxGridDBColumn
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
      object tvLostBidJob_Name: TcxGridDBColumn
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
      object tvLostBidstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvLostBidstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostBidJob_Location: TcxGridDBColumn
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
      object tvLostBidZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLostBidCustomerJobStatus: TcxGridDBColumn
        Caption = 'Contractor Job Status'
        DataBinding.FieldName = 'CustomerJobStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvLostBidSSSalesRep: TcxGridDBColumn
        Caption = 'CF. Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLostBidBidSent_Date: TcxGridDBColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'BidSent_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLostBidbidamount: TcxGridDBColumn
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
        Width = 67
      end
      object tvLostBidLostBid_Date: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'LostBid_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLostBidClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'Closed_By'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvLostBidOldLostBidReason: TcxGridDBColumn
        Caption = 'Old Lost Bid Reason'
        DataBinding.FieldName = 'OldLostBidReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidOldLostBidDetail: TcxGridDBColumn
        Caption = 'Old Lost Bid Detail'
        DataBinding.FieldName = 'OldLostBidDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidOldAwardedTo: TcxGridDBColumn
        Caption = 'Old Awarded To'
        DataBinding.FieldName = 'OldAwardedTo'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidNewLostBidReason: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'NewLostBidReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidNewLostBidDetail: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'NewLostBidDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidCompetitor: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'Competitor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidLostBidReason: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'LostBidReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidLostBidDetail: TcxGridDBColumn
        Caption = 'Lost Bid Detail'
        DataBinding.FieldName = 'LostBidDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidAwardedTo: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'AwardedTo'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvLostBidLostBidComments: TcxGridDBColumn
        Caption = 'Lost Bid Comments'
        DataBinding.FieldName = 'LostbidComments'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvLostBidLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostBidSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object tvLostBidCabinetJobStage: TcxGridDBColumn
        Caption = 'Cab Current Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostBidCabinetJobStageDate: TcxGridDBColumn
        Caption = 'Cab Current Date'
        DataBinding.FieldName = 'CabinetJobStageDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'MM/DD/YY'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLostBidCabinetJobStageAmount: TcxGridDBColumn
        Caption = 'Cab Current Amount'
        DataBinding.FieldName = 'CabinetJobStageAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvLostBidCabLostBidDate: TcxGridDBColumn
        Caption = 'Cab Lost Bid Date'
        DataBinding.FieldName = 'CabLostBidDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'MM/DD/YY'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvLostBidCabLostBidReason: TcxGridDBColumn
        Caption = 'Cab Lost Bid Reason'
        DataBinding.FieldName = 'CabLostBidReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLostBidCabLostBidDetail: TcxGridDBColumn
        Caption = 'Cab Lost Bid Detail'
        DataBinding.FieldName = 'CabLostBidDetail'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLostBidCabLostBidAwardedTo: TcxGridDBColumn
        Caption = 'Cab Lost Bid Awarded To'
        DataBinding.FieldName = 'CabLostBidAwardedTo'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 164
      end
      object tvLostBidCabLostComments: TcxGridDBColumn
        Caption = 'Cab Lost Comments'
        DataBinding.FieldName = 'CabLostComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvLostBidLead_Type: TcxGridDBColumn
        Caption = 'Lead Type'
        DataBinding.FieldName = 'Lead_Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLostBidlead_category: TcxGridDBColumn
        Caption = 'Lead Category'
        DataBinding.FieldName = 'lead_category'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CatID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLostBidlead_source: TcxGridDBColumn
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
      object tvLostBidlead_provider: TcxGridDBColumn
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
    end
    object lvLostBid: TcxGridLevel
      GridView = tvLostBid
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1610
    Height = 41
    Align = alTop
    ParentBackground = False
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
      Images = dmLostFloorBidReport.imgList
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
        GridLink = grdLostBid
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLostBid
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
        GridLink = grdLostBid
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLostBid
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
      Left = 403
      Top = 6
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      Height = 28
      Width = 121
      AnchorY = 20
    end
    object Panel1: TPanel
      Left = 1359
      Top = 1
      Width = 250
      Height = 39
      Align = alRight
      Caption = 'Countertop/Flooring'
      Color = 33603839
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
    Grid = grdLostBid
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
      Component = grdLostBid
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
  object qryLostBids: TADODataSet
    Connection = dmLostFloorBidReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM vLostFloorBids'
    Parameters = <>
    Left = 88
    Top = 292
  end
  object dsLostBids: TDataSource
    AutoEdit = False
    DataSet = qryLostBids
    Left = 90
    Top = 348
  end
  object srProductLines: TcxStyleRepository
    Left = 48
    Top = 256
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
end
