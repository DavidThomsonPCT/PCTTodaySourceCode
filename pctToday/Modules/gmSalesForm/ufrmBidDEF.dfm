inherited frmBidDEF: TfrmBidDEF
  Left = 1934
  Top = 50
  Caption = 'Bid Data Entry Form'
  ClientHeight = 841
  ClientWidth = 986
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1004
  ExplicitHeight = 882
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 822
    Width = 986
    ExplicitTop = 822
    ExplicitWidth = 986
  end
  object JvScrollBox1: TJvScrollBox [1]
    Left = 0
    Top = 0
    Width = 986
    Height = 822
    Align = alClient
    Color = clBtnFace
    ParentColor = False
    TabOrder = 1
    object pblJobInfo: TJvCaptionPanel
      Left = 0
      Top = 39
      Width = 982
      Height = 188
      Align = alTop
      Buttons = []
      Caption = 'Job Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object gbJobInfo: TGroupBox
        Left = 8
        Top = 19
        Width = 514
        Height = 78
        Caption = 'Job Information'
        TabOrder = 0
        object lbljobnum: TLabel
          Left = 29
          Top = 22
          Width = 28
          Height = 13
          Caption = 'Job #'
        end
        object lblpart: TLabel
          Left = 120
          Top = 22
          Width = 20
          Height = 13
          Caption = 'Part'
        end
        object lblJobOwner: TLabel
          Left = 291
          Top = 48
          Width = 32
          Height = 13
          Caption = 'Owner'
        end
        object lblBuyer: TLabel
          Left = 295
          Top = 22
          Width = 28
          Height = 13
          Caption = 'Buyer'
        end
        object lblSalesRep: TLabel
          Left = 192
          Top = 22
          Width = 47
          Height = 13
          Caption = 'Sales Rep'
        end
        object lbljobname: TLabel
          Left = 11
          Top = 49
          Width = 47
          Height = 13
          Caption = 'Job Name'
        end
        object edOwner: TcxDBTextEdit
          Left = 329
          Top = 46
          DataBinding.DataField = 'owner'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Width = 172
        end
        object edBuyer: TcxDBTextEdit
          Left = 329
          Top = 19
          DataBinding.DataField = 'buyer'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 172
        end
        object edSalesRep: TcxDBTextEdit
          Left = 242
          Top = 19
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 40
        end
        object edJobNum: TcxDBTextEdit
          Left = 64
          Top = 19
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 50
        end
        object cbPart: TcxDBTextEdit
          Left = 142
          Top = 19
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 40
        end
        object edjobname: TcxDBTextEdit
          Left = 64
          Top = 46
          DataBinding.DataField = 'job_name'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 219
        end
      end
      object gbjobsiteinfo: TGroupBox
        Left = 528
        Top = 19
        Width = 441
        Height = 78
        Caption = 'Job Site Information'
        TabOrder = 1
        object lblcity: TLabel
          Left = 156
          Top = 49
          Width = 19
          Height = 13
          Caption = 'City'
        end
        object lblstate: TLabel
          Left = 279
          Top = 49
          Width = 26
          Height = 13
          Caption = 'State'
        end
        object lblzip: TLabel
          Left = 357
          Top = 49
          Width = 14
          Height = 13
          Caption = 'Zip'
        end
        object lblsuitepobox: TLabel
          Left = 12
          Top = 49
          Width = 69
          Height = 13
          Caption = 'Suite / PO Box'
        end
        object lblstreetname: TLabel
          Left = 162
          Top = 22
          Width = 60
          Height = 13
          Caption = 'Street Name'
        end
        object lblstreetnum: TLabel
          Left = 40
          Top = 22
          Width = 41
          Height = 13
          Caption = 'Street #'
        end
        object edStreetNum: TcxDBTextEdit
          Left = 87
          Top = 19
          DataBinding.DataField = 'Street_Num'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Width = 62
        end
        object edCity: TcxDBTextEdit
          Left = 181
          Top = 46
          DataBinding.DataField = 'job_location'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 88
        end
        object edState: TcxDBTextEdit
          Left = 311
          Top = 46
          DataBinding.DataField = 'state'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 35
        end
        object edZip: TcxDBTextEdit
          Left = 377
          Top = 46
          DataBinding.DataField = 'zip'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 50
        end
        object edSuitePOBox: TcxDBTextEdit
          Left = 87
          Top = 46
          DataBinding.DataField = 'suitepobox'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 62
        end
        object edStreetName: TcxDBTextEdit
          Left = 228
          Top = 19
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 199
        end
      end
      object GroupBox1: TGroupBox
        Left = 8
        Top = 97
        Width = 961
        Height = 82
        Caption = 'Project Information'
        TabOrder = 2
        object Label12: TLabel
          Left = 715
          Top = 45
          Width = 76
          Height = 26
          Alignment = taRightJustify
          Caption = 'Showroom Last Visited'
          WordWrap = True
        end
        object Label11: TLabel
          Left = 717
          Top = 25
          Width = 74
          Height = 13
          Alignment = taRightJustify
          Caption = 'Cabinet Budget'
        end
        object Label7: TLabel
          Left = 484
          Top = 52
          Width = 51
          Height = 13
          Alignment = taRightJustify
          Caption = 'Job Status'
        end
        object lblMarket: TLabel
          Left = 474
          Top = 25
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'Project Type'
        end
        object Label20: TLabel
          Left = 259
          Top = 52
          Width = 42
          Height = 13
          Caption = 'Designer'
        end
        object Label4: TLabel
          Left = 258
          Top = 25
          Width = 43
          Height = 13
          Caption = 'Architect'
        end
        object Label3: TLabel
          Left = 27
          Top = 46
          Width = 52
          Height = 26
          Caption = 'Contractor Job Status'
          WordWrap = True
        end
        object lblcontractor: TLabel
          Left = 26
          Top = 25
          Width = 52
          Height = 13
          Caption = 'Contractor'
        end
        object cbMarkets: TcxDBComboBox
          Left = 541
          Top = 22
          DataBinding.DataField = 'bidtype'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.Items.Strings = (
            'New Const'
            'Remodel'
            'Rebuild')
          TabOrder = 3
          Width = 150
        end
        object cbJobStatus: TcxDBComboBox
          Left = 541
          Top = 49
          DataBinding.DataField = 'JobStatus'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.Items.Strings = (
            'Planning'
            'Permits'
            'Grading'
            'Foundation'
            'Framing'
            'Electrical/Plumbing'
            'Sheetrock'
            'Trim & Paint')
          TabOrder = 4
          Width = 150
        end
        object cbContJobStatus: TcxDBComboBox
          Left = 85
          Top = 49
          DataBinding.DataField = 'CustomerJobStatus'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.Items.Strings = (
            'Awarded'
            'Bidding')
          TabOrder = 0
          Width = 150
        end
        object lcArchitect: TcxDBLookupComboBox
          Left = 307
          Top = 22
          DataBinding.DataField = 'ArchitectID'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListSource = dsArchitect
          TabOrder = 1
          Width = 150
        end
        object lcDesigner: TcxDBLookupComboBox
          Left = 307
          Top = 49
          DataBinding.DataField = 'DesignerID'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListSource = dsDesigner
          TabOrder = 2
          Width = 150
        end
        object dbShowroomLastVisit: TcxDBDateEdit
          Left = 797
          Top = 49
          DataBinding.DataField = 'ShowroomLastVisit'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 6
          Width = 150
        end
        object edContractor: TcxDBTextEdit
          Left = 84
          Top = 22
          DataBinding.DataField = 'Contractor'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          TabOrder = 7
          Width = 150
        end
        object edCabinetBudget: TcxDBCurrencyEdit
          Left = 797
          Top = 22
          DataBinding.DataField = 'CabinetBudget'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Properties.DisplayFormat = '$,0;($,0)'
          TabOrder = 5
          Width = 150
        end
      end
    end
    object pnlBidFollowUp: TJvCaptionPanel
      Left = 0
      Top = 539
      Width = 982
      Height = 279
      Align = alClient
      Buttons = []
      Caption = 'Follow-Up Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdFollowUp: TcxGrid
        Left = 1
        Top = 24
        Width = 974
        Height = 248
        Align = alClient
        TabOrder = 0
        object gvFollowup: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = gvFollowupCanFocusRecord
          OnEditing = gvFollowupEditing
          OnEditKeyDown = gvFollowupEditKeyDown
          DataController.DataSource = dmSalesDEF.dsFollowup
          DataController.DetailKeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          OnColumnHeaderClick = gvFollowupColumnHeaderClick
          object gvFollowupLogin_Date: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'datelogged'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            SortIndex = 0
            SortOrder = soDescending
            Width = 70
          end
          object gvFollowupUser_Name: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'userlogged'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 65
          end
          object gvFollowupFollowUpSource: TcxGridDBColumn
            Caption = 'Team'
            DataBinding.FieldName = 'FollowUpSource'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object gvFollowupContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ValidateOnEnter = True
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object gvFollowupComments: TcxGridDBColumn
            Caption = 'Comments'
            DataBinding.FieldName = 'why'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taLeftJustify
            Properties.ValidateOnEnter = True
            HeaderAlignmentHorz = taCenter
            Width = 459
          end
          object gvFollowupActionTaken: TcxGridDBColumn
            Caption = 'Action Taken'
            DataBinding.FieldName = 'ActionTaken'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                SortOrder = soAscending
                FieldName = 'ActionTaken'
              end>
            Properties.ListSource = dsActionTaken
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object gvFollowupFollowUp_Date: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'changeto'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ImmediatePost = True
            Properties.ShowTime = False
            Properties.OnValidate = gvFollowupFollowUp_DatePropertiesValidate
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object grdFollowUpLevel1: TcxGridLevel
          GridView = gvFollowup
        end
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 0
      Top = 335
      Width = 982
      Height = 204
      Align = alTop
      Buttons = []
      Caption = 'Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 974
        Height = 173
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmcontacts.styOddRow
          object tvJobContactsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 62
          end
          object tvJobContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvJobContactsRoleType: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'RoleType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.SingleClick = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 210
          end
          object tvJobContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 119
          end
          object tvJobContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 145
          end
          object tvJobContactsSort: TcxGridDBColumn
            DataBinding.FieldName = 'Sort'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 33
          end
        end
        object lvJobContacts: TcxGridLevel
          GridView = tvJobContacts
        end
      end
    end
    object pnlProposal: TJvCaptionPanel
      Left = 0
      Top = 227
      Width = 982
      Height = 108
      Align = alTop
      Buttons = []
      Caption = 'Bid Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object Label5: TLabel
        Left = 292
        Top = 26
        Width = 40
        Height = 13
        Caption = 'Bid Date'
      end
      object Label6: TLabel
        Left = 278
        Top = 53
        Width = 54
        Height = 13
        Caption = 'Bid Amount'
      end
      object Label8: TLabel
        Left = 304
        Top = 80
        Width = 28
        Height = 13
        Caption = 'Bid LF'
      end
      object lblBidType: TLabel
        Left = 36
        Top = 26
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bid Type'
      end
      object lblClosetAmt: TLabel
        Left = 526
        Top = 48
        Width = 47
        Height = 26
        Alignment = taCenter
        Caption = 'Closet Bid Amount'
        WordWrap = True
      end
      object lblClosetYN: TLabel
        Left = 526
        Top = 26
        Width = 47
        Height = 13
        Caption = 'Closet Bid'
      end
      object lblBidComments: TLabel
        Left = 24
        Top = 53
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label9: TLabel
        Left = 473
        Top = 80
        Width = 100
        Height = 13
        Alignment = taRightJustify
        Caption = 'Target Delivery Date'
        WordWrap = True
      end
      object Label1: TLabel
        Left = 736
        Top = 22
        Width = 63
        Height = 26
        Alignment = taRightJustify
        Caption = 'Request Appliance Bid'
        WordWrap = True
      end
      object Label2: TLabel
        Left = 763
        Top = 54
        Width = 36
        Height = 13
        Caption = 'Reason'
      end
      object edBidAmount: TcxDBCurrencyEdit
        Left = 338
        Top = 50
        DataBinding.DataField = 'bidamount'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        TabOrder = 3
        Width = 90
      end
      object cbBidDate: TcxDBDateEdit
        Left = 338
        Top = 23
        DataBinding.DataField = 'bidsubmitted'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 2
        Width = 90
      end
      object edBidLF: TcxDBTextEdit
        Left = 338
        Top = 77
        DataBinding.DataField = 'LFbid'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        TabOrder = 4
        Width = 90
      end
      object cbbidlogtype: TcxDBComboBox
        Left = 83
        Top = 22
        DataBinding.DataField = 'bidlogtype'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Draw'
          'LF'
          'LF-Draw')
        TabOrder = 0
        Width = 103
      end
      object edCBAmount: TcxDBCurrencyEdit
        Left = 579
        Top = 50
        DataBinding.DataField = 'Closet_Bid_Amount'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        TabOrder = 6
        Width = 90
      end
      object cbClosetBid: TcxDBComboBox
        Left = 579
        Top = 23
        DataBinding.DataField = 'Closet_Bid'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Yes'
          'No')
        TabOrder = 5
        Width = 90
      end
      object memoComments: TcxDBMemo
        Left = 83
        Top = 50
        DataBinding.DataField = 'comments'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.ScrollBars = ssVertical
        TabOrder = 1
        Height = 48
        Width = 150
      end
      object dbCustomerExpected: TcxDBDateEdit
        Left = 579
        Top = 77
        DataBinding.DataField = 'Customer_Expected_Delivery'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ImmediatePost = True
        Properties.OnValidate = dbCustomerExpectedPropertiesValidate
        TabOrder = 7
        Width = 116
      end
      object cbApplianceRequestBid: TcxDBImageComboBox
        Left = 805
        Top = 23
        DataBinding.DataField = 'RequestApplianceBid'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            ImageIndex = 0
          end
          item
            Description = 'Yes'
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end>
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 60
      end
      object mReasonApplianceNotRequested: TcxDBMemo
        Left = 805
        Top = 50
        DataBinding.DataField = 'ReasonForNoApplianceBid'
        DataBinding.DataSource = dmSalesDEF.dsGrid
        Properties.ScrollBars = ssVertical
        TabOrder = 9
        Height = 48
        Width = 150
      end
    end
    object pnlToolBar: TPanel
      Left = 0
      Top = 0
      Width = 982
      Height = 39
      Align = alTop
      Caption = 'Cabinet'
      Color = clSkyBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 227
        Height = 37
        Align = alLeft
        AutoSize = True
        ButtonHeight = 41
        ButtonWidth = 39
        Caption = 'ToolBar1'
        Color = clBtnFace
        DrawingStyle = dsGradient
        Images = dmSalesDEF.imgList
        ParentColor = False
        TabOrder = 0
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 4
          Style = tbsSeparator
        end
        object btnPost: TToolButton
          Left = 8
          Top = 0
          Action = acSave
        end
        object btnCancel: TToolButton
          Left = 47
          Top = 0
          Action = acCancel
        end
        object ToolButton4: TToolButton
          Left = 86
          Top = 0
          Width = 8
          Caption = 'ToolButton4'
          ImageIndex = 6
          Style = tbsSeparator
        end
        object btnContractor: TToolButton
          Left = 94
          Top = 0
          Hint = 'View Contractor Info...'
          Caption = 'View Contractor Info...'
          ImageIndex = 16
          ParentShowHint = False
          ShowHint = True
          OnClick = btnContractorClick
        end
        object ToolButton5: TToolButton
          Left = 133
          Top = 0
          Width = 8
          Caption = 'ToolButton5'
          ImageIndex = 8
          Style = tbsSeparator
        end
        object btnReassignSalesRep: TToolButton
          Left = 141
          Top = 0
          Hint = 'Re-assign Sales Rep'
          Caption = 'btnReassignSalesRep'
          ImageIndex = 17
          ParentShowHint = False
          ShowHint = True
          Visible = False
          OnClick = btnReassignSalesRepClick
        end
        object splAppliance: TToolButton
          Left = 180
          Top = 0
          Width = 8
          ImageIndex = 18
          Style = tbsSeparator
        end
        object btnAppliance: TToolButton
          Left = 188
          Top = 0
          Hint = 'Show Appliance data'
          Caption = 'btnAppliance'
          ImageIndex = 20
          ParentShowHint = False
          ShowHint = True
        end
      end
      object btnCloseBid: TcxButton
        Left = 842
        Top = 7
        Width = 130
        Height = 25
        Caption = 'Close Out'
        LookAndFeel.Kind = lfStandard
        LookAndFeel.SkinName = ''
        TabOrder = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnCloseBidClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 392
    Top = 134
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 520
    Top = 118
  end
  inherited tmrCheckUpdate: TTimer
    Left = 324
    Top = 126
  end
  object spProductionDaysBetween: TADOStoredProc
    Connection = dmSalesDEF.dbMPCS
    ProcedureName = 'spProductionDaysBetween;1'
    Parameters = <>
    Left = 652
    Top = 136
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmSalesDEF.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 736
    Top = 136
  end
  object qryArchitect: TADOQuery
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select ID, Name'
      'From Contractor'
      'WHERE Customer_Type LIKE '#39'Architect'#39
      'ORDER BY NAME')
    Left = 256
    Top = 42
  end
  object dsArchitect: TDataSource
    DataSet = qryArchitect
    Left = 185
    Top = 42
  end
  object qryDesigner: TADOQuery
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select ID, Name'
      'From Contractor'
      'WHERE Customer_Type LIKE '#39'Designer'#39
      'ORDER BY NAME')
    Left = 256
    Top = 106
  end
  object dsDesigner: TDataSource
    DataSet = qryDesigner
    Left = 185
    Top = 106
  end
  object alDB: TActionList
    Images = dmSalesDEF.imgList
    OnUpdate = alDBUpdate
    Left = 828
    Top = 124
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryActionTaken: TADOQuery
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select *'
      'From FollowupActions')
    Left = 616
    Top = 618
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 545
    Top = 618
  end
  object qryJobContacts: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort) AS'#13#10#9 +
      '(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE J' +
      'D.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.F' +
      'irst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email' +
      #13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS ' +
      'Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON' +
      ' LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9'FROM PCJobData ' +
      'JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Custo' +
      'merService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Designer'#39' AS ' +
      'RoleType'#13#10#9#9',5 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Le' +
      'ads_Contacts LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9'FROM P' +
      'CJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.R' +
      'ole_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD' +
      '.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9 +
      #9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS R' +
      'oleType'#13#10#9#9',8 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Lea' +
      'ds_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS Sort'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Own' +
      'er'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC' +
      '.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13 +
      #10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13 +
      #10#9#9',4 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 378897
      end>
    Left = 48
    Top = 388
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 48
    Top = 436
  end
  object pmClearContacts: TPopupMenu
    Left = 152
    Top = 433
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 280
    Top = 431
  end
end
