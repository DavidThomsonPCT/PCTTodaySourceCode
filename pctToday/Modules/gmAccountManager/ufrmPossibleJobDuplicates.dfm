object frmPossibleJobDuplicates: TfrmPossibleJobDuplicates
  Left = 0
  Top = 0
  Caption = 'Possible Job Duplicates'
  ClientHeight = 812
  ClientWidth = 1822
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 386
    Width = 1822
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 169
    ExplicitWidth = 643
  end
  object Splitter2: TSplitter
    Left = 0
    Top = 169
    Width = 1822
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitLeft = 16
    ExplicitTop = 143
  end
  object Splitter3: TSplitter
    Left = 0
    Top = 593
    Width = 1822
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 538
    ExplicitWidth = 274
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1822
    Height = 41
    Align = alTop
    TabOrder = 0
    object btnLink: TcxButton
      Left = 488
      Top = 10
      Width = 125
      Height = 25
      Caption = 'Link Jobs'
      Colors.Default = clMoneyGreen
      TabOrder = 0
      OnClick = btnLinkClick
    end
    object btnNotPossible: TcxButton
      Left = 847
      Top = 10
      Width = 125
      Height = 25
      Caption = 'Mark as Not Dups'
      Colors.Default = clYellow
      TabOrder = 1
      OnClick = btnNotPossibleClick
    end
    object btnUnlink: TcxButton
      Left = 667
      Top = 10
      Width = 125
      Height = 25
      Caption = 'UnLink Job'
      Colors.Default = 33603839
      TabOrder = 2
      OnClick = btnUnlinkClick
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmAccountManager.imgLstNavButtons
      TabOrder = 3
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refreash Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1822
    Height = 128
    Align = alTop
    Buttons = []
    Caption = 'Job to Compare Matches'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdJobInfo: TcxGrid
      Left = 1
      Top = 24
      Width = 1814
      Height = 97
      Align = alClient
      TabOrder = 0
      object tvJobInfo: TcxGridDBTableView
        PopupMenu = pmJobInfo
        OnCellClick = tvJobInfoCellClick
        OnEditing = tvJobInfoEditing
        DataController.DataSource = dsJobInfo
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvJobInfoJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobInfoCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobInfoBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobInfoSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobInfoFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobInfoGrossFinalizedAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvJobInfoJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobInfoCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobInfoBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobInfoSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobInfoFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobInfoGrossFinalizedAmount
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnColumnPosChanged = tvJobInfoColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvJobInfoJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobInfoJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobInfoPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object tvJobInfoContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobInfoCustomerJobStatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'CustomerJobStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCustomerJobStatusStylesGetContentStyle
          Width = 89
        end
        object tvJobInfoDescription: TcxGridDBColumn
          Caption = 'Cab. Job Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvJobInfoJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvJobInfoStreet_Num: TcxGridDBColumn
          Caption = 'Str#'
          DataBinding.FieldName = 'Street_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobInfoStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmAccountManager.styBold
          Width = 125
        end
        object tvJobInfoContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 160
        end
        object tvJobInfoArchitectID: TcxGridDBColumn
          Caption = 'Architect ID'
          DataBinding.FieldName = 'ArchitectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobInfoDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobInfoArcitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'Arcitect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobInfoDesignerID: TcxGridDBColumn
          Caption = 'Designer ID'
          DataBinding.FieldName = 'DesignerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobInfoJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobInfoAccountManagerID: TcxGridDBColumn
          Caption = 'Acct. Mgr. ID'
          DataBinding.FieldName = 'AccountManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoJobAcctManager: TcxGridDBColumn
          Caption = 'Job Acct. Manager'
          DataBinding.FieldName = 'JobAcctManager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvJobInfoSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobInfoProjectType: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'ProjectType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobInfoLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Styles.OnGetContentStyle = tvMatchesLoginDateStylesGetContentStyle
          Width = 60
        end
        object tvJobInfoBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvJobInfoBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvJobInfoBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobInfoSoldAmount: TcxGridDBColumn
          Caption = 'Sold Amount'
          DataBinding.FieldName = 'SoldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvJobInfoSoldLF: TcxGridDBColumn
          Caption = 'Sold FL'
          DataBinding.FieldName = 'SoldLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobInfoFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvJobInfoFinalizedFL: TcxGridDBColumn
          Caption = 'Finalized FL'
          DataBinding.FieldName = 'FinalizedFL'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoGrossFinalizedAmount: TcxGridDBColumn
          Caption = 'Gross Finalized Amount'
          DataBinding.FieldName = 'GrossFinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvJobInfoGrossFinalizedLF: TcxGridDBColumn
          Caption = 'Gross Finalized LF'
          DataBinding.FieldName = 'GrossFinalizedLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCabinetJobStageStylesGetContentStyle
          Width = 90
        end
        object tvJobInfoCurrentDate: TcxGridDBColumn
          Caption = 'Current Date'
          DataBinding.FieldName = 'CurrentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobInfoCurrentAmount: TcxGridDBColumn
          Caption = 'Current Amount'
          DataBinding.FieldName = 'CurrentAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvJobInfoCurrentLF: TcxGridDBColumn
          Caption = 'Current LF'
          DataBinding.FieldName = 'CurrentLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvJobInfoClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvJobInfoClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvJobInfoClosedDetail: TcxGridDBColumn
          Caption = 'Closed Detail'
          DataBinding.FieldName = 'ClosedDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvJobInfoClosedComments: TcxGridDBColumn
          Caption = 'Closed Comments'
          DataBinding.FieldName = 'ClosedComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvJobInfoMeetingCount: TcxGridDBColumn
          Caption = '# Showroom Meetings'
          DataBinding.FieldName = 'MeetingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoPermitLinked: TcxGridDBColumn
          Caption = 'Permit Linked'
          DataBinding.FieldName = 'PermitLink'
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
          Width = 55
        end
        object tvJobInfoPossibleMatches: TcxGridDBColumn
          Caption = 'Possible Job Dup. Matches'
          DataBinding.FieldName = 'PossibleMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobInfoLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Count'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoLinkedBy: TcxGridDBColumn
          Caption = 'Login Dup By'
          DataBinding.FieldName = 'LinkedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobInfoLinkedDate: TcxGridDBColumn
          Caption = 'Login Dup Date'
          DataBinding.FieldName = 'LinkedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
      end
      object lvJobInfo: TcxGridLevel
        GridView = tvJobInfo
      end
    end
  end
  object pnlPossible: TJvCaptionPanel
    Left = 0
    Top = 389
    Width = 1822
    Height = 204
    Align = alTop
    Buttons = []
    Caption = 'Possible Matches'
    CaptionColor = 33603839
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdMatches: TcxGrid
      Left = 1
      Top = 24
      Width = 1814
      Height = 173
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvMatches: TcxGridDBTableView
        PopupMenu = pmPossible
        OnCellClick = tvMatchesCellClick
        OnEditing = tvJobInfoEditing
        DataController.DataSource = dsPossibleDups
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvMatchesJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesGrossFinalizedAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMatchesJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvMatchesCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvMatchesBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvMatchesSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvMatchesFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvMatchesGrossFinalizedAmount
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnColumnPosChanged = tvMatchesColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvMatchesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvMatchesJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvMatchesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object tvMatchesContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMatchesCustomerJobStatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'CustomerJobStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCustomerJobStatusStylesGetContentStyle
          Width = 89
        end
        object tvMatchesDescription: TcxGridDBColumn
          Caption = 'Cab. Job Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvMatchesJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvMatchesStreet_Num: TcxGridDBColumn
          Caption = 'Str#'
          DataBinding.FieldName = 'Street_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvMatchesStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmAccountManager.styBold
          Styles.Header = dmAccountManager.styAddress
          Width = 125
        end
        object tvMatchesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 160
        end
        object tvMatchesArchitectID: TcxGridDBColumn
          Caption = 'Architect ID'
          DataBinding.FieldName = 'ArchitectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMatchesDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvMatchesArcitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'Arcitect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvMatchesDesignerID: TcxGridDBColumn
          Caption = 'Designer ID'
          DataBinding.FieldName = 'DesignerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMatchesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvMatchesAccountManagerID: TcxGridDBColumn
          Caption = 'Acct. Mgr. ID'
          DataBinding.FieldName = 'AccountManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesJobAcctManager: TcxGridDBColumn
          Caption = 'Job Acct. Manager'
          DataBinding.FieldName = 'JobAcctManager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvMatchesProjectType: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'ProjectType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMatchesLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Styles.OnGetContentStyle = tvMatchesLoginDateStylesGetContentStyle
          Width = 60
        end
        object tvMatchesBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMatchesBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvMatchesBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvMatchesSoldAmount: TcxGridDBColumn
          Caption = 'Sold Amount'
          DataBinding.FieldName = 'SoldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvMatchesSoldLF: TcxGridDBColumn
          Caption = 'Sold FL'
          DataBinding.FieldName = 'SoldLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvMatchesFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvMatchesFinalizedFL: TcxGridDBColumn
          Caption = 'Finalized FL'
          DataBinding.FieldName = 'FinalizedFL'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesGrossFinalizedAmount: TcxGridDBColumn
          Caption = 'Gross Finalized Amount'
          DataBinding.FieldName = 'GrossFinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvMatchesGrossFinalizedLF: TcxGridDBColumn
          Caption = 'Gross Finalized LF'
          DataBinding.FieldName = 'GrossFinalizedLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCabinetJobStageStylesGetContentStyle
          Width = 90
        end
        object tvMatchesCurrentDate: TcxGridDBColumn
          Caption = 'Current Date'
          DataBinding.FieldName = 'CurrentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvMatchesCurrentAmount: TcxGridDBColumn
          Caption = 'Current Amount'
          DataBinding.FieldName = 'CurrentAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvMatchesCurrentLF: TcxGridDBColumn
          Caption = 'Current LF'
          DataBinding.FieldName = 'CurrentLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvMatchesClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMatchesClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvMatchesClosedDetail: TcxGridDBColumn
          Caption = 'Closed Detail'
          DataBinding.FieldName = 'ClosedDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvMatchesClosedComments: TcxGridDBColumn
          Caption = 'Closed Comments'
          DataBinding.FieldName = 'ClosedComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvMatchesMeetingCount: TcxGridDBColumn
          Caption = '# Showroom Meetings'
          DataBinding.FieldName = 'MeetingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesPermitLinked: TcxGridDBColumn
          Caption = 'Permit Linked'
          DataBinding.FieldName = 'PermitLink'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'No'
              Value = '0'
            end
            item
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesPossibleMatches: TcxGridDBColumn
          Caption = 'Possible Job Dup. Matches'
          DataBinding.FieldName = 'PossibleMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMatchesLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Count'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvMatches: TcxGridLevel
        GridView = tvMatches
      end
    end
  end
  object pnlNotPossible: TJvCaptionPanel
    Left = 0
    Top = 596
    Width = 1822
    Height = 216
    Align = alClient
    Buttons = []
    Caption = 'Not Linked Jobs'
    CaptionColor = clYellow
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdNotMatches: TcxGrid
      Left = 1
      Top = 24
      Width = 1814
      Height = 185
      Align = alClient
      TabOrder = 0
      object tvNotMatches: TcxGridDBTableView
        PopupMenu = pmNotPossible
        OnCellClick = tvNotMatchesCellClick
        OnEditing = tvJobInfoEditing
        DataController.DataSource = dsNotDups
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvNotMatchesJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesGrossFinalizedAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvNotMatchesJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvNotMatchesCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvNotMatchesBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvNotMatchesSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvNotMatchesFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvNotMatchesGrossFinalizedAmount
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnColumnPosChanged = tvNotMatchesColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvNotMatchesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvNotMatchesJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvNotMatchesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object tvNotMatchesContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvNotMatchesCustomerJobStatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'CustomerJobStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCustomerJobStatusStylesGetContentStyle
          Width = 89
        end
        object tvNotMatchesDescription: TcxGridDBColumn
          Caption = 'Cab. Job Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvNotMatchesJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvNotMatchesStreet_Num: TcxGridDBColumn
          Caption = 'Str#'
          DataBinding.FieldName = 'Street_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvNotMatchesStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmAccountManager.styBold
          Width = 125
        end
        object tvNotMatchesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 160
        end
        object tvNotMatchesArchitectID: TcxGridDBColumn
          Caption = 'Architect ID'
          DataBinding.FieldName = 'ArchitectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvNotMatchesDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvNotMatchesArcitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'Arcitect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvNotMatchesDesignerID: TcxGridDBColumn
          Caption = 'Designer ID'
          DataBinding.FieldName = 'DesignerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvNotMatchesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvNotMatchesAccountManagerID: TcxGridDBColumn
          Caption = 'Acct. Mgr. ID'
          DataBinding.FieldName = 'AccountManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesJobAcctManager: TcxGridDBColumn
          Caption = 'Job Acct. Manager'
          DataBinding.FieldName = 'JobAcctManager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvNotMatchesProjectType: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'ProjectType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNotMatchesLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Styles.OnGetContentStyle = tvMatchesLoginDateStylesGetContentStyle
          Width = 60
        end
        object tvNotMatchesBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvNotMatchesBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvNotMatchesBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvNotMatchesSoldAmount: TcxGridDBColumn
          Caption = 'Sold Amount'
          DataBinding.FieldName = 'SoldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvNotMatchesSoldLF: TcxGridDBColumn
          Caption = 'Sold FL'
          DataBinding.FieldName = 'SoldLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvNotMatchesFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvNotMatchesFinalizedFL: TcxGridDBColumn
          Caption = 'Finalized FL'
          DataBinding.FieldName = 'FinalizedFL'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesGrossFinalizedAmount: TcxGridDBColumn
          Caption = 'Gross Finalized Amount'
          DataBinding.FieldName = 'GrossFinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvNotMatchesGrossFinalizedLF: TcxGridDBColumn
          Caption = 'Gross Finalized LF'
          DataBinding.FieldName = 'GrossFinalizedLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCabinetJobStageStylesGetContentStyle
          Width = 90
        end
        object tvNotMatchesCurrentDate: TcxGridDBColumn
          Caption = 'Current Date'
          DataBinding.FieldName = 'CurrentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvNotMatchesCurrentAmount: TcxGridDBColumn
          Caption = 'Current Amount'
          DataBinding.FieldName = 'CurrentAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvNotMatchesCurrentLF: TcxGridDBColumn
          Caption = 'Current LF'
          DataBinding.FieldName = 'CurrentLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvNotMatchesClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvNotMatchesClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvNotMatchesClosedDetail: TcxGridDBColumn
          Caption = 'Closed Detail'
          DataBinding.FieldName = 'ClosedDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvNotMatchesClosedComments: TcxGridDBColumn
          Caption = 'Closed Comments'
          DataBinding.FieldName = 'ClosedComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvNotMatchesMeetingCount: TcxGridDBColumn
          Caption = '# Showroom Meetings'
          DataBinding.FieldName = 'MeetingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesPermitLinked: TcxGridDBColumn
          Caption = 'Permit Linked'
          DataBinding.FieldName = 'PermitLink'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'No'
              Value = '0'
            end
            item
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesPossibleMatches: TcxGridDBColumn
          Caption = 'Possible Job Dup. Matches'
          DataBinding.FieldName = 'PossibleMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvNotMatchesLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Count'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvNotMatches: TcxGridLevel
        GridView = tvNotMatches
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 172
    Width = 1822
    Height = 214
    Align = alTop
    Buttons = []
    Caption = 'Linked Jobs'
    CaptionColor = clMoneyGreen
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object grdLinked: TcxGrid
      Left = 1
      Top = 24
      Width = 1814
      Height = 183
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvLinked: TcxGridDBTableView
        PopupMenu = pmLinked
        OnCellClick = tvLinkedCellClick
        OnEditing = tvJobInfoEditing
        DataController.DataSource = dsLinked
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLinkedJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedGrossFinalizedAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLinkedJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvLinkedCurrentAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvLinkedBidAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvLinkedSoldAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvLinkedFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvLinkedGrossFinalizedAmount
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnColumnPosChanged = tvLinkedColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvLinkedJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvLinkedJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvLinkedPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 37
        end
        object tvLinkedContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedCustomerJobStatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'CustomerJobStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCustomerJobStatusStylesGetContentStyle
          Width = 89
        end
        object tvLinkedDescription: TcxGridDBColumn
          Caption = 'Cab. Job Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvLinkedStreet_Num: TcxGridDBColumn
          Caption = 'Str#'
          DataBinding.FieldName = 'Street_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvLinkedStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmAccountManager.styBold
          Width = 125
        end
        object tvLinkedContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 160
        end
        object tvLinkedArchitectID: TcxGridDBColumn
          Caption = 'Architect ID'
          DataBinding.FieldName = 'ArchitectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLinkedArcitect: TcxGridDBColumn
          Caption = 'Architect'
          DataBinding.FieldName = 'Arcitect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLinkedDesignerID: TcxGridDBColumn
          Caption = 'Designer ID'
          DataBinding.FieldName = 'DesignerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLinkedAccountManagerID: TcxGridDBColumn
          Caption = 'Acct. Mgr. ID'
          DataBinding.FieldName = 'AccountManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedJobAcctManager: TcxGridDBColumn
          Caption = 'Job Acct. Manager'
          DataBinding.FieldName = 'JobAcctManager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvLinkedProjectType: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'ProjectType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLinkedLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Styles.OnGetContentStyle = tvMatchesLoginDateStylesGetContentStyle
          Width = 60
        end
        object tvLinkedBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvLinkedBidLF: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedSoldDate: TcxGridDBColumn
          Caption = 'Sold Date'
          DataBinding.FieldName = 'SoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvLinkedSoldAmount: TcxGridDBColumn
          Caption = 'Sold Amount'
          DataBinding.FieldName = 'SoldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvLinkedSoldLF: TcxGridDBColumn
          Caption = 'Sold FL'
          DataBinding.FieldName = 'SoldLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedFinalizedDate: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'FinalizedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvLinkedFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvLinkedFinalizedFL: TcxGridDBColumn
          Caption = 'Finalized FL'
          DataBinding.FieldName = 'FinalizedFL'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedGrossFinalizedAmount: TcxGridDBColumn
          Caption = 'Gross Finalized Amount'
          DataBinding.FieldName = 'GrossFinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvLinkedGrossFinalizedLF: TcxGridDBColumn
          Caption = 'Gross Finalized LF'
          DataBinding.FieldName = 'GrossFinalizedLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobInfoCabinetJobStageStylesGetContentStyle
          Width = 90
        end
        object tvLinkedCurrentDate: TcxGridDBColumn
          Caption = 'Current Date'
          DataBinding.FieldName = 'CurrentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLinkedCurrentAmount: TcxGridDBColumn
          Caption = 'Current Amount'
          DataBinding.FieldName = 'CurrentAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvLinkedCurrentLF: TcxGridDBColumn
          Caption = 'Current LF'
          DataBinding.FieldName = 'CurrentLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedPermitID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvLinkedClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvLinkedClosedDetail: TcxGridDBColumn
          Caption = 'Closed Detail'
          DataBinding.FieldName = 'ClosedDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvLinkedClosedComments: TcxGridDBColumn
          Caption = 'Closed Comments'
          DataBinding.FieldName = 'ClosedComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedMeetingCount: TcxGridDBColumn
          Caption = '# Showroom Meetings'
          DataBinding.FieldName = 'MeetingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedPermitLinked: TcxGridDBColumn
          Caption = 'Permit Linked'
          DataBinding.FieldName = 'PermitLink'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'No'
              Value = '0'
            end
            item
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedPossibleMatches: TcxGridDBColumn
          Caption = 'Possible Job Dup. Matches'
          DataBinding.FieldName = 'PossibleMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvLinkedLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Count'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedLinkedBy: TcxGridDBColumn
          Caption = 'Login Dup By'
          DataBinding.FieldName = 'LinkedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedLinkedDate: TcxGridDBColumn
          Caption = 'Login Dup Date'
          DataBinding.FieldName = 'LinkedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
      end
      object lvLinked: TcxGridLevel
        GridView = tvLinked
      end
    end
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 88
    Top = 120
  end
  object dsPossibleDups: TDataSource
    DataSet = qryPossibleDups
    Left = 80
    Top = 448
  end
  object dsNotDups: TDataSource
    DataSet = qryNotDups
    Left = 72
    Top = 680
  end
  object pmJobInfo: TPopupMenu
    OnPopup = pmJobInfoPopup
    Left = 128
    Top = 121
    object ProductInputForm1: TMenuItem
      Caption = 'Product Input Form'
      OnClick = ProductInputForm1Click
    end
    object PermitForm1: TMenuItem
      Caption = 'Permit Form'
      OnClick = PermitForm1Click
    end
  end
  object pmPossible: TPopupMenu
    OnPopup = pmPossiblePopup
    Left = 128
    Top = 449
    object ProductInputForm2: TMenuItem
      Caption = 'Product Input Form'
      OnClick = ProductInputForm2Click
    end
    object PermitForm2: TMenuItem
      Caption = 'Permit Form'
      OnClick = PermitForm2Click
    end
  end
  object pmNotPossible: TPopupMenu
    OnPopup = pmNotPossiblePopup
    Left = 128
    Top = 680
    object ProductInputForm3: TMenuItem
      Caption = 'Product Input Form'
      OnClick = ProductInputForm3Click
    end
    object PermitForm3: TMenuItem
      Caption = 'Permit Form'
      OnClick = PermitForm3Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object UnexcludetheseJobs2: TMenuItem
      Caption = 'Un-exclude these Jobs'
      Visible = False
      OnClick = UnexcludetheseJobs2Click
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 696
    Top = 305
    PixelsPerInch = 96
    object styGreen: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styOrange: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
  object dsLinked: TDataSource
    DataSet = qryLinked
    Left = 84
    Top = 257
  end
  object pmLinked: TPopupMenu
    OnPopup = pmLinkedPopup
    Left = 128
    Top = 257
    object ProductInputForm4: TMenuItem
      Caption = 'Product Input Form'
      OnClick = ProductInputForm4Click
    end
    object PermitForm4: TMenuItem
      Caption = 'Permit Form'
      OnClick = PermitForm4Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object UnlinkJob1: TMenuItem
      Caption = 'Unlink Job'
      Visible = False
      OnClick = UnlinkJob1Click
    end
  end
  object Timer1: TTimer
    Interval = 3000
    Left = 792
    Top = 292
  end
  object qryNotDups: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',A.Name As Arcitect'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.Job_Location'
      #9',JD.AccountManagerID'
      #9',AM.UserID AS JobAcctManager'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.PermitID'
      #9',CASE WHEN JD.PermitID IS NULL THEN 0 ELSE 1 END AS PermitLink'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',JD.LF_SIZE AS SoldLF'
      #9',JD.Finalized_Sales AS FinalizedDate'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.Finalized_Sales_Amount_Gross AS GrossFinalizedAmount'
      #9',JD.LF_Size_Final AS FinalFL'
      #9',JD.LF_Size_Final_Gross AS GrossFinalizedLF'
      #9',JD.Description'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.CustomerJobStatus'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.loggedin AS LoginDate'
      #9',CTL.bidresult AS ClosedReason'
      #9',CD.Detail AS ClosedDetail'
      #9',CTL.bidresultdate AS ClosedDate'
      #9',CTL.awardreason AS ClosedComments'
      #9',CTL.bidtype AS ProjectType'
      #9',CS.CabinetJobStage'
      #9',CS.CabinetJobStageDate AS CurrentDate'
      #9',CS.CabinetJobStageAmount AS CurrentAmount'
      #9',CS.CabinetJobStageLF AS CurrentLF'
      #9',(SELECT COUNT(*) '
      #9'  FROM PCJobData JDI'
      #9#9'INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID'
      #9'  WHERE JDI.ID <> JD.ID '
      #9#9'AND JDI.Part IN ('#39#39','#39'A'#39') '
      #9#9'AND JDI.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39') '
      #9#9'AND JDI.Job_Location = JD.Job_Location '
      #9#9'AND CTLI.Street_Num = CTL.Street_Num '
      #9#9'AND LEFT(CTLI.Street_Name,1) = LEFT(CTL.Street_Name,1)) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'JobID = JD.ID),0) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'LinkJobID = JD.ID),0) '
      #9' - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)),0) AS PossibleMatches'
      #9',(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'
      #9',(SELECT COUNT(SM.ShowroomMeetingID)'
      #9'  FROM ShowroomMeeting SM'
      #9'  WHERE SM.JobID = JD.ID)  AS MeetingCount'
      'FROM NotLinked NL'
      #9'INNER JOIN PCJobData JD ON JD.ID = NL.LinkJobID'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      
        #9'LEFT OUTER JOIN BidCloseDetail CD ON CD.ID = CTL.Close_Detail_I' +
        'D'
      
        #9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = JD.AccountManager' +
        'ID'
      'WHERE NL.JobID = @JOBID')
    Left = 40
    Top = 681
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',A.Name As Arcitect'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.Job_Location'
      #9',JD.AccountManagerID'
      #9',AM.UserID AS JobAcctManager'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.PermitID'
      
        #9',CAST(CASE WHEN JD.PermitID IS NULL THEN 0 ELSE 1 END as BIT) A' +
        'S PermitLink'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',JD.LF_SIZE AS SoldLF'
      #9',JD.Finalized_Sales AS FinalizedDate'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.Finalized_Sales_Amount_Gross AS GrossFinalizedAmount'
      #9',JD.LF_Size_Final AS FinalFL'
      #9',JD.LF_Size_Final_Gross AS GrossFinalizedLF'
      #9',JD.Description'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.CustomerJobStatus'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.loggedin AS LoginDate'
      #9',CTL.bidresult AS ClosedReason'
      #9',CD.Detail AS ClosedDetail'
      #9',CTL.bidresultdate AS ClosedDate'
      #9',CTL.awardreason AS ClosedComments'
      #9',CTL.bidtype AS ProjectType'
      #9',CS.CabinetJobStage'
      #9',CS.CabinetJobStageDate AS CurrentDate'
      #9',CS.CabinetJobStageAmount AS CurrentAmount'
      #9',CS.CabinetJobStageLF AS CurrentLF'
      #9',(SELECT COUNT(*) '
      #9'  FROM PCJobData JDI'
      #9#9'INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID'
      #9'  WHERE JDI.ID <> JD.ID '
      #9#9'AND JDI.Part IN ('#39#39','#39'A'#39') '
      #9#9'AND JDI.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39') '
      #9#9'AND JDI.Job_Location = JD.Job_Location '
      #9#9'AND CTLI.Street_Num = CTL.Street_Num '
      #9#9'AND LEFT(CTLI.Street_Name,1) = LEFT(CTL.Street_Name,1)) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'JobID = JD.ID),0) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'LinkJobID = JD.ID),0) '
      #9' - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)),0) AS PossibleMatches'
      #9',(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'
      #9',(SELECT COUNT(SM.ShowroomMeetingID)'
      #9'  FROM ShowroomMeeting SM'
      #9'  WHERE SM.JobID = JD.ID)  AS MeetingCount'
      #9',LJ.LinkID'
      #9',LJ.LinkedBy'
      #9',LJ.LinkedDate'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      
        #9'LEFT OUTER JOIN BidCloseDetail CD ON CD.ID = CTL.Close_Detail_I' +
        'D'
      
        #9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = JD.AccountManager' +
        'ID'
      #9'LEFT OUTER JOIN LinkedJobs LJ ON LJ.JobID = JD.ID'
      'WHERE JD.ID = :JobID'
      ''
      '')
    Left = 48
    Top = 121
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLinked: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',A.Name As Arcitect'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.Job_Location'
      #9',JD.AccountManagerID'
      #9',AM.UserID AS JobAcctManager'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.PermitID'
      #9',CASE WHEN JD.PermitID IS NULL THEN 0 ELSE 1 END AS PermitLink'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',JD.LF_SIZE AS SoldLF'
      #9',JD.Finalized_Sales AS FinalizedDate'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.Finalized_Sales_Amount_Gross AS GrossFinalizedAmount'
      #9',JD.LF_Size_Final AS FinalFL'
      #9',JD.LF_Size_Final_Gross AS GrossFinalizedLF'
      #9',JD.Description'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.CustomerJobStatus'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.loggedin AS LoginDate'
      #9',CTL.bidresult AS ClosedReason'
      #9',CD.Detail AS ClosedDetail'
      #9',CTL.bidresultdate AS ClosedDate'
      #9',CTL.awardreason AS ClosedComments'
      #9',CTL.bidtype AS ProjectType'
      #9',CS.CabinetJobStage'
      #9',CS.CabinetJobStageDate AS CurrentDate'
      #9',CS.CabinetJobStageAmount AS CurrentAmount'
      #9',CS.CabinetJobStageLF AS CurrentLF'
      #9',(SELECT COUNT(*) '
      #9'  FROM PCJobData JDI'
      #9#9'INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID'
      #9'  WHERE JDI.ID <> JD.ID '
      #9#9'AND JDI.Part IN ('#39#39','#39'A'#39') '
      #9#9'AND JDI.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39') '
      #9#9'AND JDI.Job_Location = JD.Job_Location '
      #9#9'AND CTLI.Street_Num = CTL.Street_Num '
      #9#9'AND LEFT(CTLI.Street_Name,1) = LEFT(CTL.Street_Name,1)) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'JobID = JD.ID),0) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'LinkJobID = JD.ID),0) '
      #9' - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)),0) AS PossibleMatches'
      #9',(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'
      #9',(SELECT COUNT(SM.ShowroomMeetingID)'
      #9'  FROM ShowroomMeeting SM'
      #9'  WHERE SM.JobID = JD.ID)  AS MeetingCount'
      #9',LJ.LinkID'
      #9',LJ.LinkedBy'
      #9',LJ.LinkedDate'
      'FROM (SELECT JobID '
      #9'  FROM LinkedJobs'
      
        #9'  WHERE LinkID IN (SELECT LinkID FROM LinkedJobs WHERE JobID = ' +
        '@JOBID)) LT'
      #9'INNER JOIN PCJobData JD ON JD.ID = LT.JobID'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      
        #9'LEFT OUTER JOIN BidCloseDetail CD ON CD.ID = CTL.Close_Detail_I' +
        'D'
      
        #9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = JD.AccountManager' +
        'ID'
      #9'LEFT OUTER JOIN LinkedJobs LJ ON LJ.JobID = JD.ID'
      'WHERE LT.JobID <> @JOBID')
    Left = 48
    Top = 257
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdUnLinkJob: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @LINKID INT '
      'DECLARE @LINKEDCOUNT INT = 0'
      ''
      
        'SET @LINKID = (SELECT LinkID FROM LinkedJobs WHERE JobID = @JOBI' +
        'D)'
      'DELETE FROM LinkedJobs WHERE JobID = @JOBID'
      ''
      
        'SET @LINKEDCOUNT = (SELECT COUNT(*) FROM LinkedJobs WHERE LinkID' +
        ' = @LINKID)'
      'IF @LINKEDCOUNT = 1'
      'BEGIN'
      #9'DELETE FROM LinkedJobs WHERE LinkID = @LINKID'
      'END')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 176
    Top = 260
  end
  object cmdUnExclude: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @LINKJOBID INT = :LinkJobID'
      ''
      'BEGIN TRY'
      
        #9'DELETE FROM NotLinked WHERE JobID = @JOBID AND LinkJobID = @LIN' +
        'KJOBID'
      ''
      #9'DELETE NL'
      #9'FROM NotLinked NL'
      #9#9'INNER JOIN LinkedJobs LJ ON LJ.JobID = NL.JobID'
      
        #9'WHERE LinkID IN (SELECT LinkID FROM LinkedJobs WHERE JobID = @J' +
        'OBID)'
      'END TRY'
      'BEGIN CATCH'
      #9'PRINT '#39'Does not Exist'#39
      'END CATCH')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINKJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 192
    Top = 680
  end
  object cmdExclude: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @UNLINKID INT = :LinkJobID'
      ''
      '--UnMatch from JobInfo'
      'BEGIN TRY'
      #9'--SELECT @JOBID, @UNLINKID'
      #9'--SELECT @UNLINKID, @JOBID'
      #9'INSERT INTO NotLinked VALUES (@JOBID, @UNLINKID)'
      #9'INSERT INTO NotLinked VALUES (@UNLINKID, @JOBID)'
      'END TRY'
      'BEGIN CATCH'
      #9'PRINT '#39'Already Exists'#39
      'END CATCH'
      ''
      '--UnMatch from JobInfo Linked Jobs'
      ''
      'DECLARE @LINKJOBID varchar(8)'
      ' '
      'DECLARE cursorTable CURSOR FOR'
      'SELECT JobID'
      'FROM LinkedJobs '
      
        'WHERE LinkID IN (SELECT LinkID FROM LinkedJobs WHERE JobID = @JO' +
        'BID)'
      #9'AND JobID <> @JOBID'
      ' '
      'OPEN cursorTable'
      ' '
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @LINKJOBID'
      ' '
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      ''
      #9'BEGIN TRY'
      #9#9'--SELECT @LINKJOBID, @UNLINKID'
      #9#9'--SELECT @UNLINKID, @LINKJOBID'
      #9#9'INSERT INTO NotLinked VALUES (@LINKJOBID, @UNLINKID)'
      #9#9'INSERT INTO NotLinked VALUES (@UNLINKID, @LINKJOBID)'
      #9'END TRY'
      #9'BEGIN CATCH'
      #9#9'PRINT '#39'Already Exists'#39
      #9'END CATCH'
      ' '
      #9'FETCH NEXT FROM cursorTable INTO @LINKJOBID'
      'END'
      ' '
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ''
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINKJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 192
    Top = 740
  end
  object cmdLinkJobs: TFDCommand
    Connection = dmAccountManager.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @LINKJOBID INT = :LinkJobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @LINKID INT'
      ''
      
        'SET @LINKID = (SELECT LinkID FROM LinkedJobs WHERE JobID = @JOBI' +
        'D)'
      ''
      'IF @LINKID IS NULL'
      'BEGIN'
      
        #9'SET @LINKID = (SELECT TOP 1 LinkID FROM LinkedJobs ORDER BY Lin' +
        'kID DESC) +1'
      'END'
      ''
      'BEGIN TRY'
      
        #9'INSERT INTO LinkedJobs VALUES (@LINKID, @LINKJOBID, @USERID, GE' +
        'TDATE())'
      
        #9'INSERT INTO LinkedJobs VALUES (@LINKID, @JOBID, @USERID, GETDAT' +
        'E())'
      'END TRY'
      'BEGIN CATCH'
      #9'PRINT '#39'Already Exists'#39
      'END CATCH')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LINKJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 192
    Top = 453
  end
  object qryPossibleDups: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @CITY VARCHAR(250) = :City'
      'DECLARE @STREETNUMBER VARCHAR(20) = :StreetNumber'
      'DECLARE @STREETINITIAL CHAR(1) = :StreetInitial'
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ContractorID'
      #9',C.Name AS Contractor'
      #9',JD.ArchitectID'
      #9',A.Name As Arcitect'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.Job_Location'
      #9',JD.AccountManagerID'
      #9',AM.UserID AS JobAcctManager'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',JD.PermitID'
      #9',CASE WHEN JD.PermitID IS NULL THEN 0 ELSE 1 END AS PermitLink'
      #9',JD.Approved_Sales AS SoldDate'
      #9',JD.Sales_Amount AS SoldAmount'
      #9',JD.LF_SIZE AS SoldLF'
      #9',JD.Finalized_Sales AS FinalizedDate'
      #9',JD.Finalized_Sales_Amount AS FinalizedAmount'
      #9',JD.Finalized_Sales_Amount_Gross AS GrossFinalizedAmount'
      #9',JD.LF_Size_Final AS FinalFL'
      #9',JD.LF_Size_Final_Gross AS GrossFinalizedLF'
      #9',JD.Description'
      #9',CTL.bidsubmitted AS BidDate'
      #9',CTL.bidamount AS BidAmount'
      #9',CTL.LFbid AS BidLF'
      #9',CTL.CustomerJobStatus'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.loggedin AS LoginDate'
      #9',CTL.bidresult AS ClosedReason'
      #9',CD.Detail AS ClosedDetail'
      #9',CTL.bidresultdate AS ClosedDate'
      #9',CTL.awardreason AS ClosedComments'
      #9',CTL.bidtype AS ProjectType'
      #9',CS.CabinetJobStage'
      #9',CS.CabinetJobStageDate AS CurrentDate'
      #9',CS.CabinetJobStageAmount AS CurrentAmount'
      #9',CS.CabinetJobStageLF AS CurrentLF'
      #9',(SELECT COUNT(*) '
      #9'  FROM PCJobData JDI'
      #9#9'INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID'
      #9'  WHERE JDI.ID <> JD.ID '
      #9#9'AND JDI.Part IN ('#39#39','#39'A'#39') '
      #9#9'AND JDI.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39') '
      #9#9'AND JDI.Job_Location = JD.Job_Location '
      #9#9'AND CTLI.Street_Num = CTL.Street_Num '
      #9#9'AND LEFT(CTLI.Street_Name,1) = LEFT(CTL.Street_Name,1)) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'JobID = JD.ID),0) '
      
        #9' - ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'LinkJobID = JD.ID),0) '
      #9' - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)),0) AS PossibleMatches'
      #9',(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'
      #9',(SELECT COUNT(SM.ShowroomMeetingID)'
      #9'  FROM ShowroomMeeting SM'
      #9'  WHERE SM.JobID = JD.ID)  AS MeetingCount'
      #9',LJ.LinkID'
      #9',LJ.LinkedBy'
      #9',LJ.LinkedDate'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      
        #9'LEFT OUTER JOIN BidCloseDetail CD ON CD.ID = CTL.Close_Detail_I' +
        'D'
      
        #9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = JD.AccountManager' +
        'ID'
      
        #9'LEFT OUTER JOIN LinkedJobs LJ ON LJ.JobID = JD.ID AND LJ.LinkID' +
        ' IN (SELECT LinkID FROM LinkedJobs WHERE JobID = @JOBID)'
      
        #9'LEFT OUTER JOIN NotLinked NL ON NL.JobID = @JOBID AND NL.LinkJo' +
        'bID = JD.ID'
      'WHERE '
      #9'JD.ID <> @JOBID'
      #9'AND LJ.JobID IS NULL'
      #9'AND NL.JobID IS NULL'
      #9'AND JD.Part IN ('#39#39','#39'A'#39') '
      #9'AND JD.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39')  '
      #9'AND JD.Job_Location = @CITY '
      #9'AND CTL.Street_Num = @STREETNUMBER'
      #9'AND CTL.Street_Name LIKE LTRIM(@STREETINITIAL)+'#39'%'#39' '
      '')
    Left = 48
    Top = 448
    ParamData = <
      item
        Name = 'CITY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STREETNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STREETINITIAL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
