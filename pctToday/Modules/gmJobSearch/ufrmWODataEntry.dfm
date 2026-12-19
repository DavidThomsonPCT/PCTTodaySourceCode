inherited frmWODataEntry: TfrmWODataEntry
  Left = 517
  Top = 18
  Caption = 'Work Order Data Entry Form (Read Only)'
  ClientHeight = 993
  ClientWidth = 1117
  ExplicitWidth = 1135
  ExplicitHeight = 1033
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 974
    Width = 1117
    ExplicitTop = 974
    ExplicitWidth = 1113
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 39
    Width = 1117
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 1
    object lblWoNumber: TcxLabel
      Left = 47
      Top = 18
      Caption = 'Workorder #'
    end
    object edWoNumber: TcxDBTextEdit
      Left = 118
      Top = 17
      DataBinding.DataField = 'wonum'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 1
      Width = 150
    end
    object lblJobNumber: TcxLabel
      Left = 81
      Top = 39
      Caption = 'Job #'
    end
    object edJobNumber: TcxDBTextEdit
      Left = 118
      Top = 38
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      TabOrder = 3
      Width = 150
    end
    object lblPart: TcxLabel
      Left = 89
      Top = 60
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 118
      Top = 59
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 5
      Width = 150
    end
    object lblJobClass: TcxLabel
      Left = 630
      Top = 39
      Caption = 'Job Class'
    end
    object edJobClass: TcxDBTextEdit
      Left = 684
      Top = 38
      DataBinding.DataField = 'Sales_Class'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 7
      Width = 150
    end
    object lblContractor: TcxLabel
      Left = 340
      Top = 18
      Caption = 'Contractor'
    end
    object edContractor: TcxDBTextEdit
      Left = 401
      Top = 17
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 9
      Width = 150
    end
    object lblBuyer: TcxLabel
      Left = 364
      Top = 39
      Caption = 'Buyer'
    end
    object edBuyer: TcxDBTextEdit
      Left = 401
      Top = 38
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 11
      Width = 150
    end
    object lblOwner: TcxLabel
      Left = 360
      Top = 60
      Caption = 'Owner'
    end
    object edOwner: TcxDBTextEdit
      Left = 401
      Top = 59
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 13
      Width = 150
    end
    object lblJobName: TcxLabel
      Left = 628
      Top = 18
      Caption = 'Job Name'
    end
    object edJobName: TcxDBTextEdit
      Left = 684
      Top = 17
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 15
      Width = 150
    end
    object lblJobLocation: TcxLabel
      Left = 614
      Top = 60
      Caption = 'Job Location'
    end
    object lblStreetAddress: TcxLabel
      Left = 870
      Top = 39
      Caption = 'Street Name'
    end
    object edStreetName: TcxDBTextEdit
      Left = 940
      Top = 38
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 18
      Width = 150
    end
    object lblLotNumber: TcxLabel
      Left = 904
      Top = 60
      Caption = 'Lot #'
    end
    object edLotNumber: TcxDBTextEdit
      Left = 940
      Top = 59
      DataBinding.DataField = 'wolotnum'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 20
      Width = 150
    end
    object edStreetNum: TcxDBTextEdit
      Left = 940
      Top = 17
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 21
      Width = 150
    end
    object lblStreetNum: TcxLabel
      Left = 890
      Top = 18
      Caption = 'Street #'
    end
    object edJobLocation: TcxDBComboBox
      Left = 684
      Top = 59
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 23
      Width = 150
    end
  end
  object JvCaptionPanel8: TJvCaptionPanel [2]
    Left = 0
    Top = 127
    Width = 1117
    Height = 141
    Align = alTop
    Buttons = []
    Caption = 'Stage 1 - Customer Requests'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    ExplicitWidth = 1113
    object lblOneComplete: TLabel
      Left = 640
      Top = 114
      Width = 85
      Height = 13
      Caption = 'Stage 1 Complete'
    end
    object lblOneBy: TLabel
      Left = 893
      Top = 114
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage Complete By'
      WordWrap = True
    end
    object lblDiscussed: TLabel
      Left = 590
      Top = 42
      Width = 88
      Height = 13
      Caption = 'Solution Discussed'
    end
    object lblAgreed: TLabel
      Left = 602
      Top = 62
      Width = 76
      Height = 13
      Caption = 'Solution Agreed'
    end
    object lblCustApproved: TLabel
      Left = 582
      Top = 83
      Width = 96
      Height = 13
      Caption = 'Customer Approved'
    end
    object lblJobDelay: TLabel
      Left = 598
      Top = 21
      Width = 80
      Height = 13
      Caption = 'Cause Job Delay'
    end
    object lblRequestCause: TLabel
      Left = 322
      Top = 62
      Width = 73
      Height = 13
      Caption = 'Request Cause'
    end
    object lblCreateDate: TcxLabel
      Left = 881
      Top = 40
      Caption = 'Created on'
    end
    object edLoggedIn: TcxDBDateEdit
      Left = 940
      Top = 39
      DataBinding.DataField = 'wologgedin'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = False
      TabOrder = 17
      Width = 150
    end
    object lblCreatedBy: TcxLabel
      Left = 881
      Top = 60
      Caption = 'Created by'
    end
    object edCreatedBy: TcxDBTextEdit
      Left = 940
      Top = 59
      DataBinding.DataField = 'woshippedby'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = False
      TabOrder = 19
      Width = 150
    end
    object lblWorkorderClass: TcxLabel
      Left = 30
      Top = 19
      Caption = 'Workorder Class'
    end
    object cbWorkorderClass: TcxDBComboBox
      Left = 118
      Top = 17
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'CE'
        'CS'
        'ADD'
        'DP'
        'SR'
        'PEND'
        'MISC')
      Style.Color = 11777023
      TabOrder = 0
      Width = 150
    end
    object lblInstalled: TcxLabel
      Left = 68
      Top = 40
      Caption = 'Installed'
    end
    object cbInstalled: TcxDBComboBox
      Left = 118
      Top = 38
      DataBinding.DataField = 'woinstall'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Y'
        'N')
      Style.Color = 11777023
      TabOrder = 1
      Width = 150
    end
    object lblReinstateDate: TcxLabel
      Left = 37
      Top = 60
      Caption = 'Reinstate Date'
    end
    object edReinstateDate: TcxDBDateEdit
      Left = 118
      Top = 59
      DataBinding.DataField = 'woreinstateddate'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 2
      Width = 150
    end
    object lblWhoRequested: TcxLabel
      Left = 325
      Top = 40
      Caption = 'Request From'
    end
    object edWhoRequested: TcxDBTextEdit
      Left = 401
      Top = 39
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 6
      Width = 150
    end
    object lblProblemArises: TcxLabel
      Left = 278
      Top = 81
      Caption = 'Customer Request Date'
    end
    object edProblemArises: TcxDBDateEdit
      Left = 401
      Top = 80
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 8
      Width = 150
    end
    object lblRequestTurnedIn: TcxLabel
      Left = 845
      Top = 13
      Caption = 'Request Turned In to WO'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 84
      AnchorX = 929
    end
    object edRequestTurnedIn: TcxDBDateEdit
      Left = 940
      Top = 18
      DataBinding.DataField = 'Request_Turned_In'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 13
      Width = 150
    end
    object cxLabel4: TcxLabel
      Left = 307
      Top = 13
      Caption = 'Workorder Cancel Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 62
      AnchorX = 369
    end
    object edworkorderCancelDate: TcxDBDateEdit
      Left = 401
      Top = 18
      DataBinding.DataField = 'woCancel'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 5
      Width = 150
    end
    object edStage1CompleteBy: TcxDBTextEdit
      Left = 990
      Top = 111
      DataBinding.DataField = 'Stage_1_CompleteBy'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 15
      Width = 100
    end
    object dbStage1Complete: TcxDBDateEdit
      Left = 731
      Top = 111
      DataBinding.DataField = 'Stage_1_Complete_DT'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 14
      Width = 103
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 684
      Top = 39
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 10
      Width = 150
    end
    object dbSolutionAgreed: TcxDBDateEdit
      Left = 684
      Top = 59
      DataBinding.DataField = 'Solution_Agreed'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 11
      Width = 150
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 684
      Top = 80
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 12
      Width = 150
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 684
      Top = 18
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      TabOrder = 9
      Width = 149
    end
    object cbRequestCause: TcxDBComboBox
      Left = 401
      Top = 59
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Add-on'
        'Disagreement')
      TabOrder = 7
      Width = 149
    end
    object edCustomerRequestComplete: TcxDBDateEdit
      Left = 118
      Top = 80
      DataBinding.DataField = 'Cust_Request_Complete'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 3
      Width = 150
    end
    object cxLabel8: TcxLabel
      Left = 16
      Top = 75
      Caption = 'Customer Request Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 96
      AnchorX = 112
    end
    object cxLabel9: TcxLabel
      Left = 17
      Top = 103
      Caption = 'Request Comments'
    end
    object memCustomerRequestComments: TcxDBMemo
      Left = 118
      Top = 102
      DataBinding.DataField = 'woRequestComments'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ScrollBars = ssVertical
      TabOrder = 4
      Height = 30
      Width = 433
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 0
    Top = 268
    Width = 1117
    Height = 186
    Align = alTop
    Buttons = []
    Caption = 'Stage 2 - Processing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    ExplicitWidth = 1113
    object Label5: TLabel
      Left = 642
      Top = 157
      Width = 85
      Height = 13
      Caption = 'Stage 2 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 889
      Top = 157
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage Complete By'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object memComments: TcxDBMemo
      Left = 292
      Top = 112
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 7
      Height = 63
      Width = 259
    end
    object edWorkorderWritten: TcxDBDateEdit
      Left = 118
      Top = 57
      DataBinding.DataField = 'WorkOrder_Written'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      Style.Color = 11777023
      TabOrder = 2
      Width = 150
    end
    object lblWorkorderWritten: TcxLabel
      Left = 18
      Top = 58
      Caption = 'Workorder Written'
    end
    object lblReturendToSales: TcxLabel
      Left = 305
      Top = 17
      Caption = 'Returned to Sales'
    end
    object edReturnedToSales: TcxDBDateEdit
      Left = 401
      Top = 16
      DataBinding.DataField = 'Returned_to_Sales'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      Style.Color = clWindow
      TabOrder = 3
      Width = 150
    end
    object lblRecvdFromSales: TcxLabel
      Left = 307
      Top = 38
      Caption = 'Rec'#39'vd from Sales'
    end
    object edRecvdFromSales: TcxDBDateEdit
      Left = 401
      Top = 37
      DataBinding.DataField = 'Received_from_Sales'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 4
      Width = 150
    end
    object edRecvdFromCSEng: TcxDBDateEdit
      Left = 401
      Top = 78
      DataBinding.DataField = 'Received_from_CS_Eng'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 6
      Width = 150
    end
    object cxLabel5: TcxLabel
      Left = 292
      Top = 79
      Caption = 'Rec'#39'vd from Mfg Eng'
    end
    object edTurnedIntoCSEng: TcxDBDateEdit
      Left = 401
      Top = 57
      DataBinding.DataField = 'Turned_into_Cust_Sales_Eng'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 5
      Width = 150
    end
    object cxLabel7: TcxLabel
      Left = 294
      Top = 58
      Caption = 'Turned into Mfg Eng'
    end
    object cbRegion: TcxDBComboBox
      Left = 118
      Top = 36
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '11'
        '12'
        '13'
        '14'
        '15')
      Style.Color = 11777023
      TabOrder = 1
      Width = 150
    end
    object lblRegion: TcxLabel
      Left = 76
      Top = 38
      Caption = 'Region'
    end
    object cxLabel2: TcxLabel
      Left = -13
      Top = 17
      Caption = 'Target Shop Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 111
      AnchorX = 98
    end
    object edTargetedShopComplete: TcxDBDateEdit
      Left = 118
      Top = 16
      DataBinding.DataField = 'woTargetedShopComplete'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 0
      Width = 150
    end
    object grdParts: TcxGrid
      Left = 650
      Top = 58
      Width = 440
      Height = 95
      Enabled = False
      TabOrder = 18
      object gvParts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmJobSearch.dsworkorderparts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentEven = dmJobSearch.styOddRow
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 30
        end
        object cxGridDBColumn2: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          Visible = False
          Width = 50
        end
        object cxGridDBColumn3: TcxGridDBColumn
          Caption = 'Order Date'
          DataBinding.FieldName = 'orderdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 88
        end
        object cxGridDBColumn4: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'vendor'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'TAYLOR'
            'CHARLESMAC'
            'WHITE BROTHERS'
            'HARDRESCR'
            'CIMINO'#39'S'
            'WOOD CONN'
            'WHITE BROTHERS/ CAL DOOR '
            'TALYOR'
            'WOOD CONN AND CAL DOORS'
            'CIMINOS'
            'MACMURRY'
            'CIMINO'#39'S - REMAKE'
            'ENKERBOLL'
            'DECO'
            'ENKEBOLL'
            'WB -'
            'MIDDLETON'
            'NULL'
            'BP'
            'BWOODS'
            'CAL'
            'DEC SPECIALTIES'
            'McMurray Pacific'
            'L&S '
            'BRNTCORP'
            'ENKERBOL'
            ''
            'WOOD CONNECTION'
            'TAYLOR&CO'
            'MAC PAC'
            'ENKEBOL'
            'DECO-SPEC'
            'STGEORGE'
            'CA'
            'VANDYKES'
            'CARDELL'
            'VAN DYKES'
            'WHITE BRO'
            'TAYLOR CO'
            'BERENSON'
            'TWC'
            'WHITE BROS')
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object cxGridDBColumn5: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'POnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 111
        end
        object cxGridDBColumn6: TcxGridDBColumn
          DataBinding.FieldName = 'ETA'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
      end
      object Level2: TcxGridLevel
        GridView = gvParts
      end
    end
    object memDescription: TcxDBRichEdit
      Left = 650
      Top = 16
      DataBinding.DataField = 'woDescription'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.HideScrollBars = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 8
      Height = 39
      Width = 440
    end
    object cxLabel1: TcxLabel
      Left = 559
      Top = 17
      Caption = 'Parts Description'
    end
    object dbStage2Complete: TcxDBDateEdit
      Left = 734
      Top = 154
      DataBinding.DataField = 'Stage_2_Complete_DT'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 9
      Width = 100
    end
    object edStage2CompleteBy: TcxDBTextEdit
      Left = 990
      Top = 154
      DataBinding.DataField = 'Stage_2_CompleteBy'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 10
      Width = 100
    end
    object lblComments: TcxLabel
      Left = 292
      Top = 97
      Caption = 'Comments'
    end
    object lblContactName: TcxLabel
      Left = 39
      Top = 113
      Caption = 'Contact Name'
    end
    object edContactName: TcxDBTextEdit
      Left = 117
      Top = 112
      DataBinding.DataField = 'woContactName'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      TabOrder = 22
      Width = 150
    end
    object lblContactPhone: TcxLabel
      Left = 36
      Top = 134
      Caption = 'Contact Phone'
    end
    object edOfficePhone: TcxDBTextEdit
      Left = 117
      Top = 133
      DataBinding.DataField = 'woContactOfficePhone'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      TabOrder = 24
      Width = 150
    end
    object lblContactType: TcxLabel
      Left = 42
      Top = 155
      Caption = 'Contact Type'
    end
    object cbContact1Type: TcxDBLookupComboBox
      Left = 117
      Top = 154
      DataBinding.DataField = 'woContact1Type'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownAutoSize = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ContactType'
        end>
      Properties.ListOptions.AnsiSort = True
      Properties.ListOptions.CaseInsensitive = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Style.Color = 11777023
      TabOrder = 26
      Width = 150
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [4]
    Left = 0
    Top = 454
    Width = 1117
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Stage 3 - Work Order Manufacturing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 4
    object Label7: TLabel
      Left = 642
      Top = 62
      Width = 85
      Height = 13
      Caption = 'Stage 3 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 890
      Top = 62
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage Complete By'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblWoReceived: TcxLabel
      Left = 44
      Top = 17
      Caption = 'WO Received'
    end
    object edWoReceived: TcxDBDateEdit
      Left = 118
      Top = 17
      DataBinding.DataField = 'woReceived'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 1
      Width = 150
    end
    object lblPartsReceived: TcxLabel
      Left = 320
      Top = 60
      Caption = 'Parts Received'
    end
    object edPartsReceived: TcxDBDateEdit
      Left = 401
      Top = 59
      DataBinding.DataField = 'wopartsrecv'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 6
      Width = 150
    end
    object lblBinNumber: TcxLabel
      Left = 906
      Top = 39
      Caption = 'Bin #'
    end
    object edBinNumber: TcxDBTextEdit
      Left = 940
      Top = 38
      DataBinding.DataField = 'wobinnum'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ReadOnly = True
      Style.Color = 11777023
      TabOrder = 10
      Width = 150
    end
    object lblTurnedintoSanding: TcxLabel
      Left = 13
      Top = 39
      Caption = 'Turned into Sanding'
    end
    object edTurnedIntoSanding: TcxDBDateEdit
      Left = 118
      Top = 38
      DataBinding.DataField = 'Turned_into_Sanding'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 2
      Width = 150
    end
    object lblRecvdfromSanding: TcxLabel
      Left = 11
      Top = 60
      Caption = 'Rec'#39'vd from Sanding'
    end
    object edRecvdfromSanding: TcxDBDateEdit
      Left = 118
      Top = 59
      DataBinding.DataField = 'Received_into_Sanding'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 3
      Width = 150
    end
    object lblTurnedIntoPaintDept: TcxLabel
      Left = 284
      Top = 17
      Caption = 'Turned into Paint Dept'
    end
    object edTurnedintoPaintDept: TcxDBDateEdit
      Left = 401
      Top = 16
      DataBinding.DataField = 'Turned_into_Paint_Dept'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 4
      Width = 150
    end
    object lblRecvdfromPaintDept: TcxLabel
      Left = 282
      Top = 39
      Caption = 'Rec'#39'vd from Paint Dept'
    end
    object edRecvdfromPaintDept: TcxDBDateEdit
      Left = 401
      Top = 38
      DataBinding.DataField = 'Received_from_Paint_Dept'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 5
      Width = 150
    end
    object cxLabel12: TcxLabel
      Left = 567
      Top = 18
      Caption = 'Turned into Stain Dept'
    end
    object edTurnedintoStainDept: TcxDBDateEdit
      Left = 684
      Top = 17
      DataBinding.DataField = 'Turned_into_Stain_Dept'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 7
      Width = 150
    end
    object cxLabel13: TcxLabel
      Left = 565
      Top = 39
      Caption = 'Rec'#39'vd from Stain Dept'
    end
    object edRecvdfromStainDept: TcxDBDateEdit
      Left = 684
      Top = 38
      DataBinding.DataField = 'Received_from_Stain_Dept'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 8
      Width = 150
    end
    object lblActualShopComplete: TcxLabel
      Left = 849
      Top = 13
      Caption = 'Actual Shop Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 64
      AnchorX = 913
    end
    object edActualShopComplete: TcxDBDateEdit
      Left = 940
      Top = 16
      DataBinding.DataField = 'woshopcomplete'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 9
      Width = 150
    end
    object dbStage3Complete: TcxDBDateEdit
      Left = 734
      Top = 59
      DataBinding.DataField = 'Stage_3_Complete_DT'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 11
      Width = 100
    end
    object edStage3CompleteBy: TcxDBTextEdit
      Left = 990
      Top = 59
      DataBinding.DataField = 'Stage_3_CompleteBy'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 12
      Width = 100
    end
  end
  object JvCaptionPanel5: TJvCaptionPanel [5]
    Left = 0
    Top = 542
    Width = 1117
    Height = 90
    Align = alTop
    Buttons = []
    Caption = 'Stage 4 - Storage'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 5
    object Label9: TLabel
      Left = 890
      Top = 63
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage Complete By'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label10: TLabel
      Left = 641
      Top = 63
      Width = 85
      Height = 13
      Caption = 'Stage 4 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblScheduledBy: TcxLabel
      Left = 44
      Top = 38
      Caption = 'Scheduled By'
    end
    object edScheduledBy: TcxDBLookupComboBox
      Left = 118
      Top = 37
      DataBinding.DataField = 'woshippedby'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.DropDownAutoSize = True
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      TabOrder = 1
      Width = 150
    end
    object lblConfirmedWith: TcxLabel
      Left = 34
      Top = 59
      Caption = 'Confirmed With'
    end
    object edConfirmedWith: TcxDBTextEdit
      Left = 117
      Top = 58
      DataBinding.DataField = 'woConfirmedWith'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 2
      Width = 151
    end
    object lblApptDate: TcxLabel
      Left = 588
      Top = 17
      Caption = 'Appointment Date'
    end
    object edApptDate: TcxDBDateEdit
      Left = 685
      Top = 16
      DataBinding.DataField = 'woapptdate'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 6
      Width = 150
    end
    object lblTechnician: TcxLabel
      Left = 881
      Top = 17
      Caption = 'Technician'
    end
    object edTechnician: TcxDBTextEdit
      Left = 940
      Top = 16
      DataBinding.DataField = 'woby'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 7
      Width = 150
    end
    object lblShippedDate: TcxLabel
      Left = 867
      Top = 38
      Caption = 'Shipped Date'
    end
    object edShippedDate: TcxDBDateEdit
      Left = 940
      Top = 37
      DataBinding.DataField = 'woShipped'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ShowTime = False
      TabOrder = 8
      Width = 150
    end
    object edWorkorderScheduled: TcxDBDateEdit
      Left = 118
      Top = 16
      DataBinding.DataField = 'WO_Scheduled'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 0
      Width = 150
    end
    object cxLabel6: TcxLabel
      Left = 6
      Top = 17
      Caption = 'Workorder Scheduled'
    end
    object edStage4CompleteBy: TcxDBTextEdit
      Left = 990
      Top = 60
      DataBinding.DataField = 'Stage_4_CompleteBy'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 10
      Width = 100
    end
    object dbStage4Complete: TcxDBDateEdit
      Left = 733
      Top = 60
      DataBinding.DataField = 'Stage_4_Complete_DT'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 9
      Width = 100
    end
    object lblStopNum: TcxLabel
      Left = 358
      Top = 17
      Caption = 'Stop #'
    end
    object edStopNum: TcxDBTextEdit
      Left = 401
      Top = 16
      DataBinding.DataField = 'Stop_Num'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 3
      Width = 150
    end
    object lblAppointmentTime: TcxLabel
      Left = 328
      Top = 38
      Caption = 'Appt. Length'
    end
    object edAppointmentTime: TcxDBTextEdit
      Left = 401
      Top = 37
      DataBinding.DataField = 'Length_Appt'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Style.Color = 11777023
      TabOrder = 4
      Width = 150
    end
    object lblArrivalTime: TcxLabel
      Left = 619
      Top = 38
      Caption = 'Arrival Time'
    end
    object edArrivalTime: TcxDBTextEdit
      Left = 685
      Top = 37
      DataBinding.DataField = 'Arrival_Time'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 5
      Width = 150
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel [6]
    Left = 0
    Top = 632
    Width = 1117
    Height = 44
    Align = alTop
    Buttons = []
    Caption = 'Stage 5 - Delivered/Installed'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 6
    ExplicitWidth = 1113
    object Label11: TLabel
      Left = 889
      Top = 19
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage Complete By'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label12: TLabel
      Left = 642
      Top = 20
      Width = 85
      Height = 13
      Caption = 'Stage 5 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edStage5CompleteBy: TcxDBTextEdit
      Left = 990
      Top = 16
      DataBinding.DataField = 'Stage_5_CompleteBy'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 1
      Width = 100
    end
    object dbStage5Complete: TcxDBDateEdit
      Left = 734
      Top = 16
      DataBinding.DataField = 'Stage_5_Complete_DT'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 0
      Width = 100
    end
  end
  object JvCaptionPanel10: TJvCaptionPanel [7]
    Left = 0
    Top = 676
    Width = 1117
    Height = 45
    Align = alTop
    Buttons = []
    Caption = 'Stage 6 - Final Documentation'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 7
    object Label13: TLabel
      Left = 642
      Top = 19
      Width = 85
      Height = 13
      Caption = 'Stage 6 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 893
      Top = 19
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage Complete By'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object edDocsImagesComplete: TcxDBDateEdit
      Left = 401
      Top = 16
      DataBinding.DataField = 'Docs_Complete'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ShowTime = False
      TabOrder = 2
      Width = 150
    end
    object cxLabel3: TcxLabel
      Left = 284
      Top = 17
      Caption = 'Docs/Images Complete'
    end
    object dbStage6Complete: TcxDBDateEdit
      Left = 734
      Top = 16
      DataBinding.DataField = 'Stage_6_Complete_DT'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 3
      Width = 100
    end
    object edStage6CompleteBy: TcxDBTextEdit
      Left = 990
      Top = 16
      DataBinding.DataField = 'Stage_6_CompleteBy'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      TabOrder = 4
      Width = 100
    end
    object dbWOErrorsComplete: TcxDBDateEdit
      Left = 118
      Top = 16
      DataBinding.DataField = 'woErrorsComplete'
      DataBinding.DataSource = dmJobSearch.dsWOform
      Enabled = False
      Properties.ShowTime = False
      TabOrder = 0
      Width = 150
    end
    object lblWOErrorsComplete: TcxLabel
      Left = 10
      Top = 17
      Caption = 'WO Errors Complete'
    end
  end
  object JvCaptionPanel9: TJvCaptionPanel [8]
    Left = 0
    Top = 836
    Width = 1117
    Height = 141
    Align = alTop
    Buttons = []
    Caption = 'Follow Up'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 8
    ExplicitWidth = 1113
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 20
      Width = 1109
      Height = 113
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 1105
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmJobSearch.dsWOFollowUp
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new follow up comments'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object grdFollowUpDBTableView1datelogged: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 100
        end
        object grdFollowUpDBTableView1userlogged: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object grdFollowUpDBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 125
        end
        object grdFollowUpDBTableView1why: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 670
        end
        object grdFollowUpDBTableView1changeto: TcxGridDBColumn
          Caption = 'Next Follow Up'
          DataBinding.FieldName = 'NewWorkOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ImmediatePost = True
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 100
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = grdFollowUpDBTableView1
      end
    end
  end
  object JvCaptionPanel7: TJvCaptionPanel [9]
    Left = 0
    Top = 721
    Width = 1117
    Height = 115
    Align = alTop
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 9
    ExplicitWidth = 1113
    object grdContacts: TcxGrid
      Left = 1
      Top = 20
      Width = 1105
      Height = 88
      Align = alLeft
      TabOrder = 0
      object grdContactsDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmJobSearch.dsWOContacts
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object grdContactsDBTableView1First_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 125
        end
        object grdContactsDBTableView1Last_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object grdContactsDBTableView1Title: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object grdContactsDBTableView1Phone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object grdContactsDBTableView1Cell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object grdContactsDBTableView1Fax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object grdContactsDBTableView1Email: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.Prefix = 'MailTo:'
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object grdContactsDBTableView1Contact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          Visible = False
          Width = 100
        end
      end
      object grdContactsLevel3: TcxGridLevel
        GridView = grdContactsDBTableView1
      end
    end
  end
  object tbButtons: TToolBar [10]
    Left = 0
    Top = 0
    Width = 1117
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 44
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmJobSearch.imgList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 10
    ExplicitWidth = 1113
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 8
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 52
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 96
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton2: TToolButton
      Left = 140
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 6
      Style = tbsSeparator
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1134
    Top = 18
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1166
    Top = 18
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1102
    Top = 22
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 652
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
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
      ReportDocument.CreationDate = 43686.380812488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
