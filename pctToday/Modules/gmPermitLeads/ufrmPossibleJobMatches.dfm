object frmPossibleJobMatches: TfrmPossibleJobMatches
  Left = 0
  Top = 0
  Caption = 'Link Jobs to Permit'
  ClientHeight = 815
  ClientWidth = 1560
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
    Top = 299
    Width = 1560
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 330
    ExplicitWidth = 485
  end
  object Splitter2: TSplitter
    Left = 0
    Top = 527
    Width = 1560
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 534
    ExplicitWidth = 281
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1560
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMatches
        FileLocation = '\\pctshare\pcti$\Applications\File Streams\gmLeads\'
        StoredLocation = soFile
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object btnLink: TcxButton
      Left = 800
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Link Job to Permit'
      Colors.Default = clActiveCaption
      TabOrder = 1
      OnClick = btnLinkClick
    end
    object btnUnlink: TcxButton
      Left = 1032
      Top = 8
      Width = 155
      Height = 25
      Caption = 'UnLink Job from Permit'
      Colors.Default = 33603839
      TabOrder = 2
      OnClick = btnUnlinkClick
    end
    object btnNotPossible: TcxButton
      Left = 1265
      Top = 8
      Width = 155
      Height = 25
      Caption = 'Mark as Not Possible Match'
      Colors.Default = clYellow
      TabOrder = 3
      OnClick = btnNotPossibleClick
    end
    object btnAddNewLead: TcxButton
      Left = 144
      Top = 8
      Width = 97
      Height = 25
      Caption = 'Add New Lead'
      TabOrder = 4
      OnClick = btnAddNewLeadClick
    end
  end
  object pnlPossible: TJvCaptionPanel
    Left = 0
    Top = 302
    Width = 1560
    Height = 225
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
    TabOrder = 1
    object grdMatches: TcxGrid
      Left = 1
      Top = 24
      Width = 1552
      Height = 194
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvMatches: TcxGridDBTableView
        PopupMenu = pmContractorProduct
        OnDblClick = tvMatchesDblClick
        OnCellClick = tvMatchesCellClick
        OnEditing = tvMatchesEditing
        DataController.DataSource = dsPossible
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = tvMatchesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvMatchesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvMatchesLFbid
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvMatchesLF_SIZE
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvMatchesLF_Size_Final
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = tvMatchesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvMatchesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvMatchesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvMatchesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Column = tvMatchesLFbid
          end
          item
            Kind = skSum
            Column = tvMatchesLF_SIZE
          end
          item
            Kind = skSum
            Column = tvMatchesLF_Size_Final
          end>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnPosChanged = tvMatchesColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvMatchesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvMatchesPermitID: TcxGridDBColumn
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMatchesJob_Location: TcxGridDBColumn
          Caption = 'Job Location (City)'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvMatchesStreet_Num: TcxGridDBColumn
          Caption = 'Street#'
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
          Width = 139
        end
        object tvMatchesbidtype: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvMatchesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvMatchesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvMatchesloggedin: TcxGridDBColumn
          Caption = 'Logged In'
          DataBinding.FieldName = 'loggedin'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMatchesloggedinStylesGetContentStyle
          Width = 76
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
          Width = 55
        end
        object tvMatchesOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvMatchesJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvMatchesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvMatchesSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvMatchesCustomer_Expected_Delivery: TcxGridDBColumn
          Caption = 'Customer Expected Delivery Date'
          DataBinding.FieldName = 'Customer_Expected_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 121
        end
        object tvMatchesnextfollowupdate: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'nextfollowupdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesbidsubmitted: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesbidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMatchesLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMatchesJobStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvMatchesCabinetJobStageDate: TcxGridDBColumn
          Caption = 'Current Cab. Stage Date'
          DataBinding.FieldName = 'CabinetJobStageDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvMatchesCabinetJobStageAmount: TcxGridDBColumn
          Caption = 'Current Cab. Amount'
          DataBinding.FieldName = 'CabinetJobStageAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMatchesLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMatchesFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMatchesFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMatchesLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMatchesbidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMatchesLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMatchesbidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'bidresult'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvMatchesClose_Detail_ID: TcxGridDBColumn
          Caption = 'Lost Bid Detail'
          DataBinding.FieldName = 'Close_Detail_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvMatchesawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object tvMatchesawardreason: TcxGridDBColumn
          Caption = 'Lost Comments'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvMatchesLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Bids'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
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
    Top = 530
    Width = 1560
    Height = 285
    Align = alClient
    Buttons = []
    Caption = 'Not Possible Matches'
    CaptionColor = clYellow
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdNotMatches: TcxGrid
      Left = 1
      Top = 24
      Width = 1552
      Height = 254
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvNotMatches: TcxGridDBTableView
        PopupMenu = pmContractorProduct
        OnDblClick = tvNotMatchesDblClick
        OnCellClick = tvNotMatchesCellClick
        OnEditing = tvMatchesEditing
        DataController.DataSource = dsNotPossible
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = tvNotMatchesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesLFbid
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesLF_SIZE
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvNotMatchesLF_Size_Final
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = tvNotMatchesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvNotMatchesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvNotMatchesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvNotMatchesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Column = tvNotMatchesLFbid
          end
          item
            Kind = skSum
            Column = tvNotMatchesLF_SIZE
          end
          item
            Kind = skSum
            Column = tvNotMatchesLF_Size_Final
          end>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnPosChanged = tvNotMatchesColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvNotMatchesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvNotMatchesPermitID: TcxGridDBColumn
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNotMatchesJob_Location: TcxGridDBColumn
          Caption = 'Job Location (City)'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvNotMatchesStreet_Num: TcxGridDBColumn
          Caption = 'Street#'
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
          Width = 139
        end
        object tvNotMatchesbidtype: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvNotMatchesContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvNotMatchesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvNotMatchesloggedin: TcxGridDBColumn
          Caption = 'Logged In'
          DataBinding.FieldName = 'loggedin'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMatchesloggedinStylesGetContentStyle
          Width = 76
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
          Width = 55
        end
        object tvNotMatchesOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvNotMatchesJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvNotMatchesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvNotMatchesSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvNotMatchesCustomer_Expected_Delivery: TcxGridDBColumn
          Caption = 'Customer Expected Delivery Date'
          DataBinding.FieldName = 'Customer_Expected_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 121
        end
        object tvNotMatchesnextfollowupdate: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'nextfollowupdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesbidsubmitted: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesbidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNotMatchesLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvNotMatchesJobStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvNotMatchesCabinetJobStageDate: TcxGridDBColumn
          Caption = 'Current Cab. Stage Date'
          DataBinding.FieldName = 'CabinetJobStageDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvNotMatchesCabinetJobStageAmount: TcxGridDBColumn
          Caption = 'Current Cab. Amount'
          DataBinding.FieldName = 'CabinetJobStageAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNotMatchesLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvNotMatchesFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNotMatchesFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNotMatchesLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvNotMatchesbidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNotMatchesLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNotMatchesbidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'bidresult'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvNotMatchesClose_Detail_ID: TcxGridDBColumn
          Caption = 'Lost Bid Detail'
          DataBinding.FieldName = 'Close_Detail_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvNotMatchesawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object tvNotMatchesawardreason: TcxGridDBColumn
          Caption = 'Lost Comments'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvNotMatchesLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Bids'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvNotMatches: TcxGridLevel
        GridView = tvNotMatches
      end
    end
  end
  object pnlPermitInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1560
    Height = 73
    Align = alTop
    Buttons = []
    Caption = 'Permit Info'
    CaptionColor = clMoneyGreen
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label5: TLabel
      Left = 898
      Top = 24
      Width = 59
      Height = 13
      Caption = 'Report Date'
    end
    object Label6: TLabel
      Left = 1015
      Top = 24
      Width = 62
      Height = 13
      Caption = 'Permt Status'
    end
    object Label7: TLabel
      Left = 131
      Top = 24
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object Label8: TLabel
      Left = 213
      Top = 24
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object Label9: TLabel
      Left = 58
      Top = 24
      Width = 19
      Height = 13
      Caption = 'City'
    end
    object Label3: TLabel
      Left = 325
      Top = 24
      Width = 72
      Height = 13
      Caption = 'New / Remodel'
    end
    object Label10: TLabel
      Left = 495
      Top = 24
      Width = 85
      Height = 13
      Caption = 'Permit Contractor'
    end
    object Label11: TLabel
      Left = 741
      Top = 24
      Width = 77
      Height = 13
      Caption = 'Property Owner'
    end
    object Label1: TLabel
      Left = 1115
      Top = 24
      Width = 58
      Height = 13
      Caption = 'Closed Date'
    end
    object Label2: TLabel
      Left = 1339
      Top = 24
      Width = 71
      Height = 13
      Caption = 'Closed Reason'
    end
    object Label4: TLabel
      Left = 1211
      Top = 24
      Width = 47
      Height = 13
      Caption = 'Closed By'
    end
    object edtPermitStatus: TcxDBTextEdit
      Left = 986
      Top = 41
      DataBinding.DataField = 'PermitStatus'
      DataBinding.DataSource = dsPermit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtSiteStreetNumber: TcxDBTextEdit
      Left = 124
      Top = 41
      DataBinding.DataField = 'SiteStreetNumber'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 53
    end
    object edtSiteStreetName: TcxDBTextEdit
      Left = 176
      Top = 41
      DataBinding.DataField = 'SiteStreetName'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 137
    end
    object edtSiteCity: TcxDBTextEdit
      Left = 8
      Top = 41
      DataBinding.DataField = 'SiteCity'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 117
    end
    object edtReportDate: TcxDBDateEdit
      Left = 892
      Top = 41
      DataBinding.DataField = 'ReportDate'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 80
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 313
      Top = 41
      DataBinding.DataField = 'NewRemodel'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 102
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 666
      Top = 41
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 226
    end
    object btnPermit: TButton
      Left = 1467
      Top = 39
      Width = 75
      Height = 25
      Caption = 'View Permit'
      TabOrder = 7
      OnClick = btnPermitClick
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 1284
      Top = 41
      DataBinding.DataField = 'ClosedReason'
      DataBinding.DataSource = dsPermit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 180
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 1110
      Top = 41
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 80
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 1196
      Top = 41
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsPermit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 82
    end
    object edtNotLinkedContractor: TcxDBTextEdit
      Left = 415
      Top = 41
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsPermit
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 251
    end
  end
  object pnlLinked: TJvCaptionPanel
    Left = 0
    Top = 114
    Width = 1560
    Height = 185
    Align = alTop
    Buttons = []
    Caption = 'Linked Jobs'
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
      Width = 1552
      Height = 154
      Align = alClient
      TabOrder = 0
      object tvLinked: TcxGridDBTableView
        PopupMenu = pmContractorProduct
        OnDblClick = tvLinkedDblClick
        OnCellClick = tvLinkedCellClick
        OnEditing = tvMatchesEditing
        DataController.DataSource = dsLinked
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = tvLinkedJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = tvLinkedFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvLinkedLFbid
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvLinkedLF_SIZE
          end
          item
            Kind = skSum
            Position = spFooter
            Column = tvLinkedLF_Size_Final
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = tvLinkedJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvLinkedbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvLinkedSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = tvLinkedFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Column = tvLinkedLFbid
          end
          item
            Kind = skSum
            Column = tvLinkedLF_SIZE
          end
          item
            Kind = skSum
            Column = tvLinkedLF_Size_Final
          end>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnPosChanged = tvLinkedColumnPosChanged
        OnCustomDrawColumnHeader = tvMatchesCustomDrawColumnHeader
        object tvLinkedJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvLinkedPermitID: TcxGridDBColumn
          DataBinding.FieldName = 'PermitID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLinkedJob_Location: TcxGridDBColumn
          Caption = 'Job Location (City)'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvLinkedStreet_Num: TcxGridDBColumn
          Caption = 'Street#'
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
          Width = 139
        end
        object tvLinkedbidtype: TcxGridDBColumn
          Caption = 'Project Type'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvLinkedContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvLinkedJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvLinkedloggedin: TcxGridDBColumn
          Caption = 'Logged In'
          DataBinding.FieldName = 'loggedin'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMatchesloggedinStylesGetContentStyle
          Width = 76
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
          Width = 55
        end
        object tvLinkedOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 185
        end
        object tvLinkedJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvLinkedPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvLinkedSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvLinkedCustomer_Expected_Delivery: TcxGridDBColumn
          Caption = 'Customer Expected Delivery Date'
          DataBinding.FieldName = 'Customer_Expected_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 121
        end
        object tvLinkednextfollowupdate: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'nextfollowupdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedbidsubmitted: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedbidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLinkedLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedJobStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvLinkedCabinetJobStageDate: TcxGridDBColumn
          Caption = 'Current Cab. Stage Date'
          DataBinding.FieldName = 'CabinetJobStageDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvLinkedCabinetJobStageAmount: TcxGridDBColumn
          Caption = 'Current Cab. Amount'
          DataBinding.FieldName = 'CabinetJobStageAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLinkedLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLinkedFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLinkedLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvLinkedbidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLinkedLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvLinkedbidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'bidresult'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvLinkedClose_Detail_ID: TcxGridDBColumn
          Caption = 'Lost Bid Detail'
          DataBinding.FieldName = 'Close_Detail_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvLinkedawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object tvLinkedawardreason: TcxGridDBColumn
          Caption = 'Lost Comments'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvLinkedLinkedCount: TcxGridDBColumn
          Caption = 'Dup. Bids'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvLinked: TcxGridLevel
        GridView = tvLinked
      end
    end
  end
  object qryPermitClosedReason: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM PermitClosedReason'
    Parameters = <>
    Left = 168
    Top = 313
  end
  object dsPermitClosedReason: TDataSource
    DataSet = qryPermitClosedReason
    Left = 168
    Top = 361
  end
  object qryPossible: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PERMITID INT = :PermitID'#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',' +
      'JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Customer_Expected' +
      '_Delivery'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Site_Ready_Dat' +
      'e'#13#10#9',JD.ContractorID AS ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',' +
      'C.Owner'#13#10#9',CL.changeto AS NextFollowUpDate'#13#10#9',CTL.bidsubmitted'#13#10 +
      #9',CTL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Am' +
      'ount'#13#10#9',JD.LF_SIZE'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalized_Sales_A' +
      'mount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.PermitID'#13#10#9',CTL.bidresultdate'#13#10#9 +
      ',CTL.Lost_Sales_Date'#13#10#9',CTL.loggedin'#13#10#9',CTL.bidtype'#13#10#9',CTL.bidre' +
      'sult'#13#10#9',CTL.close_detail_ID'#13#10#9',CTL.Awardedto'#13#10#9',CTL.AwardReason'#13 +
      #10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CS.CabinetJobStage AS Jo' +
      'bStage'#13#10#9',CS.CabinetJobStageAmount'#13#10#9',CS.CabinetJobStageDate'#13#10#9',' +
      '(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'#13#10#9#9'FROM Lin' +
      'kedJobs'#13#10#9#9'WHERE LinkID IN ('#13#10#9#9#9#9'SELECT LinkID'#13#10#9#9#9#9'FROM Linked' +
      'Jobs'#13#10#9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'#13#10'FROM PCJobData J' +
      'D'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'INNER J' +
      'OIN vCabinetStage CS ON CS.ID = JD.ID'#13#10#9'INNER JOIN Contractor C ' +
      'ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.NotPossible' +
      'Matches NPM ON NPM.JobID = JD.ID AND NPM.PermitID = @PERMITID'#13#10#9 +
      'LEFT OUTER JOIN'#13#10#9#9'(SELECT * '#13#10#9#9' FROM dbo.ChangeLog AS CL1 '#13#10#9#9 +
      ' WHERE (ID = '#13#10#9#9#9'(SELECT MAX(ID) AS MaxID '#13#10#9#9#9' FROM dbo.Change' +
      'Log AS CL2 '#13#10#9#9#9' WHERE (CL1.JobID_New = JobID_New) AND (CL2.Foll' +
      'owUpSource = '#39'Cab'#39')'#13#10#9#9#9' GROUP BY JobID_New))) AS CL ON JD.ID = ' +
      'CL.JobID_New'#13#10'WHERE JD.Part IN ('#39#39','#39'A'#39') AND (JD.Sales_Initial <>' +
      ' '#39'PD'#39' OR JD.ContractorID = 7655) AND'#13#10#9'ISNULL(JD.PermitID,0) <> ' +
      '@PERMITID AND'#13#10#9'ISNULL(NPM.PermitID,0) <> @PERMITID AND'#13#10#9'JD.Job' +
      '_Location =  :City AND'#13#10#9'CTL.Street_Num =  :StreetNumber '
    Parameters = <
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'City'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 125
        Value = Null
      end
      item
        Name = 'StreetNumber'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 24
    Top = 401
  end
  object dsPossible: TDataSource
    DataSet = qryPossible
    Left = 80
    Top = 401
  end
  object datNotMatches: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CommandText = 'SELECT *'#13#10'FROM NotPossibleMatches'
    Parameters = <>
    Left = 488
    Top = 385
  end
  object dsNotMatches: TDataSource
    DataSet = datNotMatches
    Left = 584
    Top = 385
  end
  object qryNotPossible: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_In' +
      'itial'#13#10#9',JD.Customer_Expected_Delivery'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_' +
      'Location'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS C' +
      'ontractor'#13#10#9',C.Owner'#13#10#9',CL.changeto AS NextFollowUpDate'#13#10#9',CTL.b' +
      'idsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',JD.Approved_Sales'#13#10 +
      #9',JD.Sales_Amount'#13#10#9',JD.LF_SIZE'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Fina' +
      'lized_Sales_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',CTL.bidresultdate'#13#10#9',C' +
      'TL.Lost_Sales_Date'#13#10#9',CTL.loggedin'#13#10#9',CTL.bidtype'#13#10#9',CTL.bidresu' +
      'lt'#13#10#9',CTL.close_detail_ID'#13#10#9',CTL.Awardedto'#13#10#9',CTL.AwardReason'#13#10#9 +
      ',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CS.CabinetJobStage AS JobS' +
      'tage'#13#10#9',CS.CabinetJobStageAmount'#13#10#9',CS.CabinetJobStageDate'#13#10#9',(S' +
      'ELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'#13#10#9#9'FROM Linke' +
      'dJobs'#13#10#9#9'WHERE LinkID IN ('#13#10#9#9#9#9'SELECT LinkID'#13#10#9#9#9#9'FROM LinkedJo' +
      'bs'#13#10#9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'#13#10'FROM PCJobData JD'#13 +
      #10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'INNER JOI' +
      'N vCabinetStage CS ON CS.ID = JD.ID'#13#10#9'INNER JOIN NotPossibleMatc' +
      'hes NPM ON NPM.JobID = JD.ID'#13#10#9'INNER JOIN Contractor C ON C.ID =' +
      ' JD.ContractorID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT * '#13#10#9#9' FROM dbo.Ch' +
      'angeLog AS CL1 '#13#10#9#9' WHERE (ID = '#13#10#9#9#9'(SELECT MAX(ID) AS MaxID '#13#10 +
      #9#9#9' FROM dbo.ChangeLog AS CL2 '#13#10#9#9#9' WHERE (CL1.JobID_New = JobID' +
      '_New) AND (CL2.FollowUpSource = '#39'Cab'#39')'#13#10#9#9#9' GROUP BY JobID_New))' +
      ') AS CL ON JD.ID = CL.JobID_New'#13#10'WHERE NPM.PermitID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 64
    Top = 601
  end
  object dsNotPossible: TDataSource
    DataSet = qryNotPossible
    Left = 112
    Top = 601
  end
  object cmdNotPossible: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PERMITID INT = :PermitID'#13#10 +
      'DECLARE @TABLE TABLE (JobID INT, PermitID INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE VALUES (@JOBID, @PERMITID);'#13#10#13#10'MERGE NotPossibleMatches su'#13 +
      #10'USING @TABLE sa'#13#10#9'ON su.JobID = sa.JobID AND su.PermitID = sa.P' +
      'ermitID'#13#10' '#13#10' WHEN NOT MATCHED BY TARGET THEN'#13#10#9'INSERT (JobID, Pe' +
      'rmitID)'#13#10#9'VALUES (sa.JobID, sa.PermitID);'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 80
    Top = 649
  end
  object updLinkPermit: TADOCommand
    CommandText = 'UPDATE PCJobData SET PermitID =  :PermitID'#13#10'WHERE ID = :JobID'#13#10
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 336
    Top = 200
  end
  object updUnLinkPermit: TADOCommand
    CommandText = 'UPDATE PCJobData SET PermitID = NULL'#13#10'WHERE ID = :JobID'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 384
    Top = 384
  end
  object qryLinked: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PERMITID INT = :PermitID'#13#10#13#10'SELECT '#13#10#9' JD.ID AS JobID'#13#10 +
      #9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Customer_Expect' +
      'ed_Delivery'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Site_Ready_D' +
      'ate'#13#10#9',JD.ContractorID AS ContractorID'#13#10#9',C.Name AS Contractor'#13#10 +
      #9',C.Owner'#13#10#9',CL.changeto AS NextFollowUpDate'#13#10#9',CTL.bidsubmitted' +
      #13#10#9',CTL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_' +
      'Amount'#13#10#9',JD.LF_SIZE'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalized_Sales' +
      '_Amount'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.PermitID'#13#10#9',CTL.bidresultdate'#13 +
      #10#9',CTL.Lost_Sales_Date'#13#10#9',CTL.loggedin'#13#10#9',CTL.bidtype'#13#10#9',CTL.bid' +
      'result'#13#10#9',CTL.close_detail_ID'#13#10#9',CTL.Awardedto'#13#10#9',CTL.AwardReaso' +
      'n'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CS.CabinetJobStage AS ' +
      'JobStage'#13#10#9',CS.CabinetJobStageAmount'#13#10#9',CS.CabinetJobStageDate'#13#10 +
      #9',(SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'#13#10#9#9'FROM L' +
      'inkedJobs'#13#10#9#9'WHERE LinkID IN ('#13#10#9#9#9#9'SELECT LinkID'#13#10#9#9#9#9'FROM Link' +
      'edJobs'#13#10#9#9#9#9'WHERE JobID = JD.ID)) AS LinkedCount'#13#10'FROM PCJobData' +
      ' JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'INNER' +
      ' JOIN vCabinetStage CS ON CS.ID = JD.ID'#13#10#9'INNER JOIN Contractor ' +
      'C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.NotPossib' +
      'leMatches NPM ON NPM.JobID = JD.ID AND NPM.PermitID = @PERMITID'#13 +
      #10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT * '#13#10#9#9' FROM dbo.ChangeLog AS CL1 '#13#10 +
      #9#9' WHERE (ID = '#13#10#9#9#9'(SELECT MAX(ID) AS MaxID '#13#10#9#9#9' FROM dbo.Chan' +
      'geLog AS CL2 '#13#10#9#9#9' WHERE (CL1.JobID_New = JobID_New) AND (CL2.Fo' +
      'llowUpSource = '#39'Cab'#39')'#13#10#9#9#9' GROUP BY JobID_New))) AS CL ON JD.ID ' +
      '= CL.JobID_New'#13#10'WHERE JD.PermitID = @PERMITID'
    Parameters = <
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = 373641
      end>
    Left = 40
    Top = 193
  end
  object dsLinked: TDataSource
    DataSet = qryLinked
    Left = 72
    Top = 193
  end
  object updPermitClosed: TADOCommand
    CommandText = 
      'UPDATE Permits'#9#13#10#9'SET LinkedJobID = :JobID'#13#10#9#9',ClosedDate = GetD' +
      'ate()'#13#10#9#9',CLosedReasonID = 1'#13#10#9#9',ClosedBy = :UserID'#13#10#9#9',ClosedCo' +
      'mments = :ClosedComments'#13#10'WHERE ID = :PermitID'
    Connection = dmJobLeads.dbJobLeads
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
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'ClosedComments'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 500
        Value = Null
      end
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 440
    Top = 203
  end
  object updClearPermitClosed: TADOCommand
    CommandText = 
      'UPDATE Permits'#9#13#10#9'SET LinkedJobID = NULL'#13#10#9#9',ClosedDate = NULL'#13#10 +
      #9#9',CLosedReasonID = NULL'#13#10#9#9',ClosedBy = NULL'#13#10#9#9',ClosedComments ' +
      '= NULL'#13#10'WHERE ID = :PermitID'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 384
    Top = 435
  end
  object qryPermit: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryPermitAfterOpen
    CommandText = 
      'SELECT '#13#10#9' P.ID AS PermitID'#13#10#9',P.ReportDate'#13#10#9',PA.AccountManager' +
      'ID'#13#10#9',AM.UserID'#13#10#9',P.NewRemodel'#13#10#9',P.ProposedWork'#13#10#9',P.WorkInclu' +
      'des'#13#10#9',P.WorkValuation'#13#10#9',P.Rank_Test AS  Ranking'#13#10#9',P.Contracto' +
      'rName AS ContractorName'#13#10#9',P.OwnerFirstName'#13#10#9',P.OwnerLastName'#13#10 +
      #9',RTRIM(P.OwnerFirstName+'#39' '#39'+P.OwnerLastName) AS Owner'#13#10#9',P.Site' +
      'StreetNumber'#13#10#9',P.SiteStreetName'#13#10#9',P.SiteCity'#13#10#9',P.PermitStatus' +
      #13#10#9',C.Name AS LinkedContractor'#13#10#9',P.SalesRep AS AssignedSalesRep' +
      #13#10#9',P.ClosedDate'#13#10#9',P.ClosedBy'#13#10#9',CR.Description AS ClosedReason' +
      #13#10#9',P.ClosedComments'#13#10#9',P.ContractorID'#13#10#9',(SELECT TOP 1 ID FROM ' +
      'mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS JobID'#13#10#9',(SELECT CO' +
      'UNT(*) FROM mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS JobsLin' +
      'kedCount'#13#10'FROM JobLeads.dbo.Permits P'#13#10#9'LEFT OUTER JOIN JobLeads' +
      '.dbo.PermitAssignedTo PA ON PA.PermitID = P.ID'#13#10#9'LEFT OUTER JOIN' +
      ' mpcs.dbo.AccountManagers AM ON AM.ID = PA.AccountManagerID'#13#10#9'LE' +
      'FT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = P.ContractorID'#13#10#9'L' +
      'EFT OUTER JOIN mpcs.dbo.NotPossibleMatches NPM ON NPM.PermitID =' +
      ' P.ID'#13#10#9'LEFT OUTER JOIN JobLeads.dbo.PermitClosedReason CR ON CR' +
      '.PermitClosedReasonID = P.ClosedReasonID'#13#10'WHERE P.ID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = 373641
      end>
    Left = 680
    Top = 201
  end
  object dsPermit: TDataSource
    DataSet = qryPermit
    Left = 744
    Top = 201
  end
  object updMakePossible: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PERMITID INT = :PermitID'#13#10 +
      #13#10'DELETE FROM NotPossibleMatches '#13#10'WHERE JobID = @JOBID AND Perm' +
      'itID = @PERMITID'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 192
    Top = 437
  end
  object pmContractorProduct: TPopupMenu
    Left = 192
    Top = 209
    object ContractorForm1: TMenuItem
      Caption = 'Contractor Form'
      OnClick = ContractorForm1Click
    end
    object ProductInputForm1: TMenuItem
      Caption = 'Product Input Form'
      OnClick = ProductInputForm1Click
    end
  end
  object qryCabSalesRep: TADODataSet
    Connection = dmJobLeads.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT SalesRep '#13#10'FROM SalesReps '#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 25
        Value = Null
      end>
    Left = 256
    Top = 623
  end
end
