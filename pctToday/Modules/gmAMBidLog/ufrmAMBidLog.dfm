inherited frmAMBidLog: TfrmAMBidLog
  Left = 2104
  Top = 53
  Caption = 'Product Line AM Bid log'
  ClientHeight = 782
  ClientWidth = 1576
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1594
  ExplicitHeight = 823
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 763
    Width = 1576
    ExplicitTop = 763
    ExplicitWidth = 1576
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1576
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 184
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmAMBidLog.ButtonImageList
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object btnReset: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 25
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 19
        Style = tbsSeparator
      end
    end
  end
  object grdAudit: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1576
    Height = 722
    Align = alClient
    TabOrder = 2
    object btvAudit: TcxGridDBBandedTableView
      OnEditing = btvAuditEditing
      DataController.DataSource = dsAudit
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = btvAuditJobNum
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = btvAuditAppBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = btvAuditCabBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = btvAuditDSBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = btvAuditFLBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = btvAuditSSBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Position = spFooter
          Column = btvAuditWCBidAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvAuditJobNum
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = btvAuditAppBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = btvAuditCabBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = btvAuditDSBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = btvAuditFLBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = btvAuditSSBidAmount
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = btvAuditWCBidAmount
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.BandsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAMBidLog.styOddRow
      Styles.BandHeader = dmAMBidLog.styBold
      OnCustomDrawColumnHeader = btvAuditCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job'
          Options.HoldOwnColumnsOnly = True
        end
        item
          Caption = 'Cabinets'
          Options.HoldOwnColumnsOnly = True
          Styles.Header = styCabinets
          Width = 442
        end
        item
          Caption = 'Appliance'
          Options.HoldOwnColumnsOnly = True
          Styles.Header = styAppliances
        end
        item
          Caption = 'Solid Surface'
          Options.HoldOwnColumnsOnly = True
          Styles.Header = stySolidSurface
        end
        item
          Caption = 'Floor'
          Options.HoldOwnColumnsOnly = True
          Styles.Header = styTile
        end
        item
          Caption = 'Design'
          Options.HoldOwnColumnsOnly = True
          Styles.Header = styDesignService
        end
        item
          Caption = 'Windows'
          Options.HoldOwnColumnsOnly = True
          Styles.Header = styWindow
        end>
      object btvAuditID: TcxGridDBBandedColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditJob_Name: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditJob_Location: TcxGridDBBandedColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvAuditCabSalesRep: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditJobAccountManagerID: TcxGridDBBandedColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'JobAccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditCabBidDate: TcxGridDBBandedColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'CabBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditCabBidAmount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'CabBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditCabStage: TcxGridDBBandedColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'CabStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 165
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditAppAccountManagerID: TcxGridDBBandedColumn
        Caption = 'App Account Manager'
        DataBinding.FieldName = 'AppAccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        Styles.Header = styAppliances
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditAppRep: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'AppRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styAppliances
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditAppRequestDate: TcxGridDBBandedColumn
        Caption = 'Bid Request Date'
        DataBinding.FieldName = 'AppRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styAppliances
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditAppBidDate: TcxGridDBBandedColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'AppBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styAppliances
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditAppBidAmount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'AppBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styAppliances
        Width = 80
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditApplianceStage: TcxGridDBBandedColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'ApplianceStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styAppliances
        Width = 165
        Position.BandIndex = 2
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvAuditSSAccountManagerID: TcxGridDBBandedColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'SSAccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        Styles.Header = stySolidSurface
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditSSRep: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SSRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = stySolidSurface
        Width = 55
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditSSRequestDate: TcxGridDBBandedColumn
        Caption = 'Bid Request Date'
        DataBinding.FieldName = 'SSRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = stySolidSurface
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditSSBidDate: TcxGridDBBandedColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'SSBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = stySolidSurface
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditSSBidAmount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'SSBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = stySolidSurface
        Width = 80
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditCounterTopStage: TcxGridDBBandedColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'CounterTopStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = stySolidSurface
        Width = 165
        Position.BandIndex = 3
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvAuditFLAccountManagerID: TcxGridDBBandedColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'FLAccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        Styles.Header = styTile
        Width = 65
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditFLRep: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'FLRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styTile
        Width = 55
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditFLRequestDate: TcxGridDBBandedColumn
        Caption = 'Bid Request Date'
        DataBinding.FieldName = 'FLRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styTile
        Width = 65
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditFLBidDate: TcxGridDBBandedColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'FLBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styTile
        Width = 65
        Position.BandIndex = 4
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditFLBidAmount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'FLBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styTile
        Width = 80
        Position.BandIndex = 4
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditFloorStage: TcxGridDBBandedColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FloorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styTile
        Width = 165
        Position.BandIndex = 4
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvAuditDSAccountManagerID: TcxGridDBBandedColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'DSAccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        Styles.Header = styDesignService
        Width = 65
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditDSRep: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'DSRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styDesignService
        Width = 55
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditDSRequestDate: TcxGridDBBandedColumn
        Caption = 'Bid Request Date'
        DataBinding.FieldName = 'DSRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styDesignService
        Width = 65
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditDSBidDate: TcxGridDBBandedColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'DSBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styDesignService
        Width = 65
        Position.BandIndex = 5
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditDSBidAmount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'DSBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styDesignService
        Width = 80
        Position.BandIndex = 5
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditDesignStage: TcxGridDBBandedColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'DesignStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styDesignService
        Width = 165
        Position.BandIndex = 5
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvAuditWCAccountManagerID: TcxGridDBBandedColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'WCAccountManagerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListSource = dsAccountManagers
        HeaderAlignmentHorz = taCenter
        Styles.Header = styWindow
        Width = 65
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvAuditWCRep: TcxGridDBBandedColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'WCRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styWindow
        Width = 55
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvAuditWCRequestDate: TcxGridDBBandedColumn
        Caption = 'Bid Request Date'
        DataBinding.FieldName = 'WCRequestDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styWindow
        Width = 65
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvAuditWCBidDate: TcxGridDBBandedColumn
        Caption = 'Bid Date'
        DataBinding.FieldName = 'WCBidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Header = styWindow
        Width = 65
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvAuditWCBidAmount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'WCBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styWindow
        Width = 80
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvAuditWindowStage: TcxGridDBBandedColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'WindowStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styWindow
        Width = 165
        Position.BandIndex = 6
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
    end
    object lvAudit: TcxGridLevel
      GridView = btvAudit
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 102
    Top = 104
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 102
    Top = 158
  end
  inherited tmrCheckUpdate: TTimer
    Left = 110
    Top = 52
  end
  object qryAudit: TADODataSet
    Connection = dmAMBidLog.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contractor'#13#10#9',JD.Job_' +
      'Name'#13#10#9',JD.Job_Location'#13#10#9',CTL.loggedin'#13#10#13#10#9',JD.AccountManagerID' +
      ' AS JobAccountManagerID'#13#10#9',JD.Sales_Initial AS CabSalesRep'#13#10#9',CT' +
      'L.bidsubmitted AS CabBidDate'#13#10#9',CTL.bidamount AS CabBidAmount'#13#10#9 +
      ',CS.CabinetJobStage AS CabStage'#13#10#13#10#9',AJ.AccountManagerID AS AppA' +
      'ccountManagerID'#13#10#9',AJ.SalesRep AS AppRep'#13#10#9',AJ.Requested_Date AS' +
      ' AppRequestDate'#13#10#9',AJ.BidSent_Date AS AppBidDate'#13#10#9',AJ.BidSent_A' +
      'mount AS AppBidAmount'#13#10#9',AAS.ApplianceStage'#13#10#13#10#9',CJ.AccountManag' +
      'erID AS SSAccountManagerID'#13#10#9',CJ.SalesRep AS SSRep'#13#10#9',CJ.Request' +
      'ed_Date AS SSRequestDate'#13#10#9',CJ.BidSent_Date AS SSBidDate'#13#10#9',CJ.B' +
      'idSent_Amount AS SSBidAmount'#13#10#9',CAS.CounterTopStage AS SSStage'#13#10 +
      #13#10#9',FJ.AccountManagerID AS FLAccountManagerID'#13#10#9',FJ.SalesRep AS ' +
      'FLRep'#13#10#9',FJ.Requested_Date AS FLRequestDate'#13#10#9',FJ.BidSent_Date A' +
      'S FLBidDate'#13#10#9',FJ.BidSent_Amount AS FLBidAmount'#13#10#9',FAS.FloorStag' +
      'e'#13#10#13#10#9',DJ.AccountManagerID AS DSAccountManagerID'#13#10#9',DJ.SalesRep ' +
      'AS DSRep'#13#10#9',DJ.Requested_Date AS DSRequestDate'#13#10#9',DJ.BidSent_Dat' +
      'e AS DSBidDate'#13#10#9',DJ.BidSent_Amount AS DSBidAmount'#13#10#9',DAS.Design' +
      'Stage'#13#10#13#10#9',WJ.AccountManagerID AS WCAccountManagerID'#13#10#9',WJ.Sales' +
      'Rep AS WCRep'#13#10#9',WJ.Requested_Date AS WCRequestDate'#13#10#9',WJ.BidSent' +
      '_Date AS WCBidDate'#13#10#9',WJ.BidSent_Amount AS WCBidAmount'#13#10#9',WAS.Wi' +
      'ndowStage'#13#10#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON' +
      ' CTL.jobnum = JD.ID'#13#10#9'INNER JOIN vCabinetStage CS ON CS.ID = JD.' +
      'ID'#13#10#9'LEFT OUTER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'LEF' +
      'T OUTER JOIN vApplianceStage AAS ON AAS.App_Job_ID = AJ.App_Job_' +
      'ID'#13#10#9'LEFT OUTER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID'#13#10#9'LE' +
      'FT OUTER JOIN vCounterTopStage CAS ON CAS.ID = CJ.ID'#13#10#9'LEFT OUTE' +
      'R JOIN Floor_Jobs FJ ON FJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vFloo' +
      'rStage FAS ON FAS.ID = FJ.ID'#13#10#9'LEFT OUTER JOIN Design_Jobs DJ ON' +
      ' DJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vDesignStage DAS ON DAS.ID =' +
      ' DJ.ID'#13#10#9'LEFT OUTER JOIN Window_Jobs WJ ON WJ.JobID = JD.ID'#13#10#9'LE' +
      'FT OUTER JOIN vWindowStage WAS ON WAS.ID = WJ.ID'#13#10'ORDER BY CTL.L' +
      'oggedIn DESC'#13#10#13#10#13#10
    Parameters = <>
    Left = 400
    Top = 184
  end
  object qryAccountManagers: TADODataSet
    Connection = dmAMBidLog.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM AccountManagers'
    Parameters = <>
    Left = 400
    Top = 240
  end
  object dsAudit: TDataSource
    DataSet = qryAudit
    Left = 464
    Top = 184
  end
  object dsAccountManagers: TDataSource
    DataSet = qryAccountManagers
    Left = 464
    Top = 240
  end
  object srProductLines: TcxStyleRepository
    Left = 288
    Top = 160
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
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 152
    Top = 312
  end
end
