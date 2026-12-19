inherited frmWOform: TfrmWOform
  Left = 625
  Top = 21
  Caption = 'Workorder Data Entry Form - Read Only Version'
  ClientHeight = 983
  ClientWidth = 1108
  ExplicitWidth = 1126
  ExplicitHeight = 1023
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 964
    Width = 1108
    ExplicitTop = 964
    ExplicitWidth = 1108
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 0
    Width = 1108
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
    Enabled = False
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 18
      Width = 150
    end
    object lblLotNumber: TcxLabel
      Left = 855
      Top = 62
      Caption = 'Apt/Lot/Suite #'
    end
    object edStreetNum: TcxDBTextEdit
      Left = 940
      Top = 17
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 20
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
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 22
      Width = 150
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 940
      Top = 61
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 23
      Width = 150
    end
  end
  object pnlStage1: TJvCaptionPanel [2]
    Left = 0
    Top = 88
    Width = 1108
    Height = 137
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
    object lblOneComplete: TLabel
      Left = 924
      Top = 111
      Width = 85
      Height = 13
      Caption = 'Stage 1 Complete'
    end
    object lblDiscussed: TLabel
      Left = 308
      Top = 65
      Width = 88
      Height = 13
      Caption = 'Solution Discussed'
    end
    object lblCustApproved: TLabel
      Left = 300
      Top = 88
      Width = 96
      Height = 13
      Caption = 'Customer Approved'
    end
    object lblJobDelay: TLabel
      Left = 317
      Top = 19
      Width = 80
      Height = 13
      Caption = 'Cause Job Delay'
    end
    object lblRequestCause: TLabel
      Left = 323
      Top = 42
      Width = 73
      Height = 13
      Caption = 'Request Cause'
    end
    object Label4: TLabel
      Left = 464
      Top = 19
      Width = 32
      Height = 13
      Caption = 'Billable'
    end
    object Label6: TLabel
      Left = 301
      Top = 111
      Width = 95
      Height = 13
      Caption = 'Requested Logistics'
    end
    object edLoggedIn: TcxDBDateEdit
      Left = 593
      Top = 76
      DataBinding.DataField = 'wologgedin'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      TabOrder = 22
      Width = 150
    end
    object lblWorkorderClass: TcxLabel
      Left = 183
      Top = 18
      Caption = 'Class'
    end
    object cbWorkorderClass: TcxDBComboBox
      Left = 218
      Top = 16
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'CE'
        'CS'
        'ADD'
        'DP'
        'RT'
        'PEND'
        'MISC')
      Style.Color = 11777023
      TabOrder = 1
      Width = 50
    end
    object lblReinstateDate: TcxLabel
      Left = 36
      Top = 40
      Caption = 'Reinstate Date'
    end
    object edReinstateDate: TcxDBDateEdit
      Left = 118
      Top = 39
      DataBinding.DataField = 'woreinstateddate'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 5
      Width = 150
    end
    object lblWhoRequested: TcxLabel
      Left = 1
      Top = 63
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 72
      AnchorX = 73
    end
    object edWhoRequested: TcxDBTextEdit
      Left = 118
      Top = 62
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 2
      Width = 150
    end
    object lblProblemArises: TcxLabel
      Left = 0
      Top = 109
      Caption = 'Initial Request Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 99
      AnchorX = 99
    end
    object edProblemArises: TcxDBDateEdit
      Left = 118
      Top = 108
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 3
      Width = 150
    end
    object lblRequestTurnedIn: TcxLabel
      Left = 571
      Top = 109
      Caption = 'Request Turned In'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 94
      AnchorX = 665
    end
    object edRequestTurnedIn: TcxDBDateEdit
      Left = 673
      Top = 108
      DataBinding.DataField = 'Request_Turned_In'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 4
      Width = 75
    end
    object cxLabel4: TcxLabel
      Left = 762
      Top = 109
      Caption = 'Cancel Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 62
      AnchorX = 824
    end
    object edworkorderCancelDate: TcxDBDateEdit
      Left = 830
      Top = 108
      DataBinding.DataField = 'woCancel'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 10
      Width = 75
    end
    object dbStage1Complete: TcxDBDateEdit
      Left = 1015
      Top = 108
      DataBinding.DataField = 'Stage_1_Complete_DT'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 11
      Width = 75
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 401
      Top = 62
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 8
      Width = 150
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 401
      Top = 85
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 9
      Width = 150
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 401
      Top = 16
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      TabOrder = 7
      Width = 50
    end
    object cbRequestCause: TcxDBComboBox
      Left = 401
      Top = 39
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Add-on')
      TabOrder = 6
      Width = 150
    end
    object lblRegion: TcxLabel
      Left = 75
      Top = 18
      Caption = 'Region'
    end
    object cbRegion: TcxDBComboBox
      Left = 118
      Top = 16
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dmPctToday.dsWorkorder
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
      TabOrder = 0
      Width = 50
    end
    object cxGrid2: TcxGrid
      Left = 574
      Top = 18
      Width = 516
      Height = 88
      Enabled = False
      TabOrder = 12
      LookAndFeel.SkinName = 'Black'
      object gvRequests: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmPctToday.dsRequests2
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object gvRequestsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsType: TcxGridDBColumn
          Caption = 'Request Type'
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRequestsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 295
        end
        object gvRequestsRoom_Num: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'Room_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsCab_Num: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Cab_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvRequests
      end
    end
    object cbBillable: TcxDBComboBox
      Left = 501
      Top = 16
      DataBinding.DataField = 'Cust_Request_Billable'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      TabOrder = 13
      Width = 50
    end
    object cbLogistics: TcxDBComboBox
      Left = 401
      Top = 108
      DataBinding.DataField = 'Cust_Request_Logistics'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Delivery Only'
        'Install Only'
        'Delivery/Install'
        'To Salesperson'
        'To Supervisor'
        'Customer Service'
        'Ship via Mail'
        'Will Call')
      TabOrder = 14
      Width = 150
    end
    object cxLabel8: TcxLabel
      Left = 1
      Top = 86
      Caption = 'Contact Phone'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 75
      AnchorX = 76
    end
    object edWhoRequestedPhone: TcxDBTextEdit
      Left = 118
      Top = 85
      DataBinding.DataField = 'Who_Requested_Phone'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 24
      Width = 150
    end
  end
  object pnlStage2: TJvCaptionPanel [3]
    Left = 0
    Top = 225
    Width = 1108
    Height = 291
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
    ExplicitTop = 264
    object Label5: TLabel
      Left = 849
      Top = 264
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage 2 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 12
      Top = 260
      Width = 437
      Height = 13
      Alignment = taRightJustify
      Caption = 
        'Please do not enter more than 12 records at this time to correct' +
        'ly view them on the report.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsItalic]
      ParentFont = False
    end
    object edWorkorderWritten: TcxDBDateEdit
      Left = 529
      Top = 16
      DataBinding.DataField = 'WorkOrder_Written'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.Kind = ckDateTime
      Style.Color = 11777023
      TabOrder = 1
      Width = 150
    end
    object lblWorkorderWritten: TcxLabel
      Left = 462
      Top = 17
      Caption = 'WO Written'
    end
    object cxLabel2: TcxLabel
      Left = 389
      Top = 39
      Caption = 'Target Shop Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 111
      AnchorX = 500
    end
    object edTargetedShopComplete: TcxDBDateEdit
      Left = 529
      Top = 38
      DataBinding.DataField = 'woTargetedShopComplete'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 0
      Width = 150
    end
    object grdParts: TcxGrid
      Left = 685
      Top = 17
      Width = 405
      Height = 86
      Enabled = False
      TabOrder = 5
      LookAndFeel.SkinName = 'Black'
      object gvParts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmPctToday.dsWorkorderParts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a Order Information'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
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
          Width = 80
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
          Width = 100
        end
        object cxGridDBColumn5: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'POnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn6: TcxGridDBColumn
          DataBinding.FieldName = 'ETA'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
      end
      object Level2: TcxGridLevel
        GridView = gvParts
      end
    end
    object dbStage2Complete: TcxDBDateEdit
      Left = 940
      Top = 261
      DataBinding.DataField = 'Stage_2_Complete_DT'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 3
      Width = 150
    end
    object edPartsNeededHeader: TcxDBTextEdit
      Left = 302
      Top = 82
      DataBinding.DataField = 'woPartsNeededHeader'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 377
    end
    object grdInstructions: TcxGrid
      Left = 11
      Top = 105
      Width = 1079
      Height = 154
      Enabled = False
      TabOrder = 7
      LookAndFeel.SkinName = 'Black'
      object gvInstructions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmPctToday.dsInstructions
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Appending = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object gvInstructionsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvInstructionswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvInstructionsQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvInstructionsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 244
        end
        object gvInstructionsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 521
        end
        object gvInstructionsWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvInstructionsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvInstructionsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object Level4: TcxGridLevel
        GridView = gvInstructions
      end
    end
    object memComments: TcxDBMemo
      Left = 68
      Top = 17
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 8
      Height = 86
      Width = 228
    end
    object lblComments: TcxLabel
      Left = 11
      Top = 17
      Caption = 'Comments'
    end
    object cxLabel1: TcxLabel
      Left = 401
      Top = 61
      Caption = 'Target Finish Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 114
      AnchorX = 515
    end
    object edTargetFinishComplete: TcxDBDateEdit
      Left = 529
      Top = 60
      DataBinding.DataField = 'woTargetedFinishComplete'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ImmediatePost = True
      Style.Color = 11777023
      TabOrder = 11
      Width = 150
    end
  end
  object pnlStage3: TJvCaptionPanel [4]
    Left = 0
    Top = 673
    Width = 1108
    Height = 44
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
      Left = 848
      Top = 20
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
    object lblWoReceived: TcxLabel
      Left = 44
      Top = 18
      Caption = 'WO Received'
    end
    object edWoReceived: TcxDBDateEdit
      Left = 118
      Top = 17
      DataBinding.DataField = 'woReceived'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 0
      Width = 100
    end
    object lblPartsReceived: TcxLabel
      Left = 247
      Top = 18
      Caption = 'Parts Received'
    end
    object edPartsReceived: TcxDBDateEdit
      Left = 329
      Top = 17
      DataBinding.DataField = 'wopartsrecv'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 2
      Width = 100
    end
    object lblBinNumber: TcxLabel
      Left = 749
      Top = 18
      Caption = 'Bin #'
    end
    object edBinNumber: TcxDBTextEdit
      Left = 784
      Top = 17
      DataBinding.DataField = 'wobinnum'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      Style.Color = 11777023
      TabOrder = 1
      Width = 50
    end
    object cxLabel12: TcxLabel
      Left = 477
      Top = 18
      Caption = 'Ready for Finishing'
    end
    object edTurnedintoStainDept: TcxDBDateEdit
      Left = 579
      Top = 17
      DataBinding.DataField = 'Turned_into_Stain_Dept'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 3
      Width = 100
    end
    object dbStage3Complete: TcxDBDateEdit
      Left = 940
      Top = 17
      DataBinding.DataField = 'Stage_3_Complete_DT'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 4
      Width = 150
    end
  end
  object pnlStage4: TJvCaptionPanel [5]
    Left = 0
    Top = 607
    Width = 1108
    Height = 66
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
    object Label10: TLabel
      Left = 848
      Top = 39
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
      Left = 48
      Top = 38
      Caption = 'Scheduled By'
    end
    object edScheduledBy: TcxDBLookupComboBox
      Left = 118
      Top = 37
      DataBinding.DataField = 'woshippedby'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.DropDownAutoSize = True
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      TabOrder = 2
      Width = 150
    end
    object lblConfirmedWith: TcxLabel
      Left = 298
      Top = 38
      Caption = 'Confirmed With'
    end
    object edConfirmedWith: TcxDBTextEdit
      Left = 382
      Top = 37
      DataBinding.DataField = 'woConfirmedWith'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 5
      Width = 150
    end
    object lblApptDate: TcxLabel
      Left = 285
      Top = 17
      Caption = 'Appointment Date'
    end
    object edApptDate: TcxDBDateEdit
      Left = 382
      Top = 16
      DataBinding.DataField = 'woapptdate'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 6
      Width = 150
    end
    object lblTechnician: TcxLabel
      Left = 677
      Top = 17
      Caption = 'Tech'
    end
    object edTechnician: TcxDBTextEdit
      Left = 706
      Top = 16
      DataBinding.DataField = 'woby'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 4
      Width = 75
    end
    object edWorkorderScheduled: TcxDBDateEdit
      Left = 118
      Top = 16
      DataBinding.DataField = 'WO_Scheduled'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.Kind = ckDateTime
      TabOrder = 1
      Width = 150
    end
    object cxLabel6: TcxLabel
      Left = 42
      Top = 18
      Caption = 'WO Scheduled'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 74
      AnchorX = 116
    end
    object dbStage4Complete: TcxDBDateEdit
      Left = 940
      Top = 37
      DataBinding.DataField = 'Stage_4_Complete_DT'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 8
      Width = 150
    end
    object lblStopNum: TcxLabel
      Left = 593
      Top = 17
      Caption = 'Stop #'
    end
    object edStopNum: TcxDBTextEdit
      Left = 636
      Top = 16
      DataBinding.DataField = 'Stop_Num'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 3
      Width = 35
    end
    object lblAppointmentTime: TcxLabel
      Left = 563
      Top = 39
      Caption = 'Appt. Length'
    end
    object edAppointmentTime: TcxDBTextEdit
      Left = 636
      Top = 37
      DataBinding.DataField = 'Length_Appt'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Style.Color = 11777023
      TabOrder = 0
      Width = 145
    end
    object lblArrivalTime: TcxLabel
      Left = 874
      Top = 16
      Caption = 'Arrival Time'
    end
    object edArrivalTime: TcxDBTextEdit
      Left = 940
      Top = 15
      DataBinding.DataField = 'Arrival_Time'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 7
      Width = 150
    end
  end
  object pnlStage5: TJvCaptionPanel [6]
    Left = 0
    Top = 516
    Width = 1108
    Height = 46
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
    object Label12: TLabel
      Left = 849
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
    object dbStage5Complete: TcxDBDateEdit
      Left = 940
      Top = 17
      DataBinding.DataField = 'Stage_5_Complete_DT'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 0
      Width = 150
    end
  end
  object pnlStage6: TJvCaptionPanel [7]
    Left = 0
    Top = 562
    Width = 1108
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
      Left = 848
      Top = 20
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
    object edDocsImagesComplete: TcxDBDateEdit
      Left = 685
      Top = 17
      DataBinding.DataField = 'Docs_Complete'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ShowTime = False
      TabOrder = 1
      Width = 150
    end
    object cxLabel3: TcxLabel
      Left = 568
      Top = 18
      Caption = 'Docs/Images Complete'
    end
    object dbStage6Complete: TcxDBDateEdit
      Left = 940
      Top = 17
      DataBinding.DataField = 'Stage_6_Complete_DT'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      TabOrder = 2
      Width = 150
    end
    object dbWOErrorsComplete: TcxDBDateEdit
      Left = 401
      Top = 17
      DataBinding.DataField = 'woErrorsComplete'
      DataBinding.DataSource = dmPctToday.dsWorkorder
      Enabled = False
      Properties.ShowTime = False
      TabOrder = 0
      Width = 150
    end
    object lblWOErrorsComplete: TcxLabel
      Left = 294
      Top = 18
      Caption = 'WO Errors Complete'
    end
  end
  object JvCaptionPanel9: TJvCaptionPanel [8]
    Left = 0
    Top = 717
    Width = 1108
    Height = 247
    Align = alClient
    Buttons = []
    Caption = 'Follow-Up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 8
    object grdFollowUp: TcxGrid
      Left = 10
      Top = 21
      Width = 1080
      Height = 212
      Enabled = False
      TabOrder = 0
      LookAndFeel.SkinName = 'Black'
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmPctToday.dsFollowup
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new follow up comments'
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
          Width = 639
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
end
