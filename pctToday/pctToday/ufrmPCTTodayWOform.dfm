object frmPCTTodayWOform: TfrmPCTTodayWOform
  Left = 625
  Top = 21
  Caption = 'Workorder Data Entry Form - Read Only Version'
  ClientHeight = 983
  ClientWidth = 1108
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1108
    Height = 96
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
    Resizable = False
    TabOrder = 0
    object lblWoNumber: TcxLabel
      Left = 42
      Top = 21
      Caption = 'Workorder #'
    end
    object edWoNumber: TcxDBTextEdit
      Left = 118
      Top = 20
      DataBinding.DataField = 'wonum'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 150
    end
    object lblJobNumber: TcxLabel
      Left = 80
      Top = 42
      Caption = 'Job #'
    end
    object edJobNumber: TcxDBTextEdit
      Left = 118
      Top = 42
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 150
    end
    object lblPart: TcxLabel
      Left = 87
      Top = 66
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 118
      Top = 65
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 150
    end
    object lblJobClass: TcxLabel
      Left = 626
      Top = 42
      Caption = 'Job Class'
    end
    object edJobClass: TcxDBTextEdit
      Left = 684
      Top = 42
      DataBinding.DataField = 'Sales_Class'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 150
    end
    object lblContractor: TcxLabel
      Left = 334
      Top = 21
      Caption = 'Contractor'
    end
    object edContractor: TcxDBTextEdit
      Left = 401
      Top = 20
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 150
    end
    object lblBuyer: TcxLabel
      Left = 361
      Top = 42
      Caption = 'Buyer'
    end
    object edBuyer: TcxDBTextEdit
      Left = 401
      Top = 42
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 150
    end
    object lblOwner: TcxLabel
      Left = 356
      Top = 66
      Caption = 'Owner'
    end
    object edOwner: TcxDBTextEdit
      Left = 401
      Top = 65
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 150
    end
    object lblJobName: TcxLabel
      Left = 621
      Top = 21
      Caption = 'Job Name'
    end
    object edJobName: TcxDBTextEdit
      Left = 684
      Top = 20
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 150
    end
    object lblJobLocation: TcxLabel
      Left = 607
      Top = 66
      Caption = 'Job Location'
    end
    object lblStreetAddress: TcxLabel
      Left = 870
      Top = 43
      Caption = 'Street Name'
    end
    object edStreetName: TcxDBTextEdit
      Left = 940
      Top = 42
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 150
    end
    object lblLotNumber: TcxLabel
      Left = 848
      Top = 66
      Caption = 'Apt/Lot/Suite #'
    end
    object edStreetNum: TcxDBTextEdit
      Left = 940
      Top = 20
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 150
    end
    object lblStreetNum: TcxLabel
      Left = 890
      Top = 21
      Caption = 'Street #'
    end
    object edJobLocation: TcxDBComboBox
      Left = 684
      Top = 65
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 150
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 940
      Top = 65
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 150
    end
  end
  object pnlStage1: TJvCaptionPanel
    Left = 0
    Top = 96
    Width = 1108
    Height = 144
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
    Resizable = False
    TabOrder = 1
    object lblOneComplete: TLabel
      Left = 916
      Top = 114
      Width = 93
      Height = 15
      Caption = 'Stage 1 Complete'
    end
    object lblDiscussed: TLabel
      Left = 296
      Top = 68
      Width = 99
      Height = 15
      Caption = 'Solution Discussed'
    end
    object lblCustApproved: TLabel
      Left = 288
      Top = 91
      Width = 107
      Height = 15
      Caption = 'Customer Approved'
    end
    object lblJobDelay: TLabel
      Left = 310
      Top = 22
      Width = 85
      Height = 15
      Caption = 'Cause Job Delay'
    end
    object lblRequestCause: TLabel
      Left = 318
      Top = 45
      Width = 77
      Height = 15
      Caption = 'Request Cause'
    end
    object Label4: TLabel
      Left = 459
      Top = 22
      Width = 38
      Height = 15
      Caption = 'Billable'
    end
    object Label6: TLabel
      Left = 291
      Top = 114
      Width = 104
      Height = 15
      Caption = 'Requested Logistics'
    end
    object edLoggedIn: TcxDBDateEdit
      Left = 593
      Top = 76
      DataBinding.DataField = 'wologgedin'
      DataBinding.DataSource = dsWorkorder
      TabOrder = 22
      Width = 150
    end
    object lblWorkorderClass: TcxLabel
      Left = 183
      Top = 20
      Caption = 'Class'
    end
    object cbWorkorderClass: TcxDBComboBox
      Left = 218
      Top = 19
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dsWorkorder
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 50
    end
    object lblReinstateDate: TcxLabel
      Left = 33
      Top = 43
      Caption = 'Reinstate Date'
    end
    object edReinstateDate: TcxDBDateEdit
      Left = 118
      Top = 42
      DataBinding.DataField = 'woreinstateddate'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 150
    end
    object lblWhoRequested: TcxLabel
      Left = 31
      Top = 66
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 81
      AnchorX = 112
    end
    object edWhoRequested: TcxDBTextEdit
      Left = 118
      Top = 65
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 150
    end
    object lblProblemArises: TcxLabel
      Left = 7
      Top = 112
      Caption = 'Initial Request Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 105
      AnchorX = 112
    end
    object edProblemArises: TcxDBDateEdit
      Left = 118
      Top = 111
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 150
    end
    object lblRequestTurnedIn: TcxLabel
      Left = 568
      Top = 112
      Caption = 'Request Turned In'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 99
      AnchorX = 667
    end
    object edRequestTurnedIn: TcxDBDateEdit
      Left = 673
      Top = 111
      DataBinding.DataField = 'Request_Turned_In'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 75
    end
    object cxLabel4: TcxLabel
      Left = 749
      Top = 112
      Caption = 'Cancel Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 67
      AnchorX = 816
    end
    object edworkorderCancelDate: TcxDBDateEdit
      Left = 822
      Top = 111
      DataBinding.DataField = 'woCancel'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 75
    end
    object dbStage1Complete: TcxDBDateEdit
      Left = 1015
      Top = 111
      DataBinding.DataField = 'Stage_1_Complete_DT'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 75
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 401
      Top = 65
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 150
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 401
      Top = 88
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 150
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 401
      Top = 19
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 50
    end
    object cbRequestCause: TcxDBComboBox
      Left = 401
      Top = 42
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Add-on')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 150
    end
    object lblRegion: TcxLabel
      Left = 71
      Top = 20
      Caption = 'Region'
    end
    object cbRegion: TcxDBComboBox
      Left = 118
      Top = 19
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dsWorkorder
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 50
    end
    object cxGrid2: TcxGrid
      Left = 574
      Top = 20
      Width = 516
      Height = 88
      TabOrder = 12
      LookAndFeel.SkinName = 'Black'
      object gvRequests: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvInstructionsEditing
        DataController.DataSource = dsRequests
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsType: TcxGridDBColumn
          Caption = 'Request Type'
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvRequestsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 295
        end
        object gvRequestsRoom_Num: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'Room_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvRequestsCab_Num: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Cab_Num'
          DataBinding.IsNullValueType = True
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
      Top = 19
      DataBinding.DataField = 'Cust_Request_Billable'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Items.Strings = (
        'Yes'
        'No')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 50
    end
    object cbLogistics: TcxDBComboBox
      Left = 401
      Top = 111
      DataBinding.DataField = 'Cust_Request_Logistics'
      DataBinding.DataSource = dsWorkorder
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 150
    end
    object cxLabel8: TcxLabel
      Left = 29
      Top = 89
      Caption = 'Contact Phone'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 83
      AnchorX = 112
    end
    object edWhoRequestedPhone: TcxDBTextEdit
      Left = 118
      Top = 88
      DataBinding.DataField = 'Who_Requested_Phone'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Width = 150
    end
  end
  object pnlStage2: TJvCaptionPanel
    Left = 0
    Top = 240
    Width = 1108
    Height = 299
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
    Resizable = False
    TabOrder = 2
    object Label5: TLabel
      Left = 849
      Top = 273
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
    object edWorkorderWritten: TcxDBDateEdit
      Left = 526
      Top = 21
      DataBinding.DataField = 'WorkOrder_Written'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Kind = ckDateTime
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 150
    end
    object lblWorkorderWritten: TcxLabel
      Left = 454
      Top = 22
      Caption = 'WO Written'
    end
    object cxLabel2: TcxLabel
      Left = 399
      Top = 46
      Caption = 'Target Shop Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 121
      AnchorX = 520
    end
    object edTargetedShopComplete: TcxDBDateEdit
      Left = 526
      Top = 45
      DataBinding.DataField = 'woTargetedShopComplete'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 150
    end
    object grdParts: TcxGrid
      Left = 685
      Top = 22
      Width = 405
      Height = 93
      TabOrder = 5
      LookAndFeel.SkinName = 'Black'
      object gvParts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvInstructionsEditing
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
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 30
        end
        object cxGridDBColumn2: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 50
        end
        object cxGridDBColumn3: TcxGridDBColumn
          Caption = 'Order Date'
          DataBinding.FieldName = 'orderdate'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn6: TcxGridDBColumn
          DataBinding.FieldName = 'ETA'
          DataBinding.IsNullValueType = True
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
      Top = 269
      DataBinding.DataField = 'Stage_2_Complete_DT'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 150
    end
    object edPartsNeededHeader: TcxDBTextEdit
      Left = 302
      Top = 92
      DataBinding.DataField = 'woPartsNeededHeader'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 377
    end
    object grdInstructions: TcxGrid
      Left = 11
      Top = 120
      Width = 1079
      Height = 145
      TabOrder = 7
      LookAndFeel.SkinName = 'Black'
      object gvInstructions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvInstructionsEditing
        DataController.DataSource = dsInstructions
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = gvInstructionsQuantity
          end
          item
            Format = ',0'
            Kind = skCount
            Column = gvInstructionsInstructions
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Appending = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPctToday.styOdd
        object gvInstructionsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvInstructionswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvInstructionsQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvInstructionsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 244
        end
        object gvInstructionsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 515
        end
        object gvInstructionsWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvInstructionsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvInstructionsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          DataBinding.IsNullValueType = True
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
      Left = 69
      Top = 21
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dsWorkorder
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Height = 94
      Width = 228
    end
    object lblComments: TcxLabel
      Left = 2
      Top = 22
      Caption = 'Comments'
    end
    object cxLabel1: TcxLabel
      Left = 395
      Top = 69
      Caption = 'Target Finish Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 125
      AnchorX = 520
    end
    object edTargetFinishComplete: TcxDBDateEdit
      Left = 526
      Top = 68
      DataBinding.DataField = 'woTargetedFinishComplete'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ImmediatePost = True
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 150
    end
  end
  object pnlStage3: TJvCaptionPanel
    Left = 0
    Top = 712
    Width = 1108
    Height = 50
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
    Resizable = False
    TabOrder = 3
    object Label7: TLabel
      Left = 849
      Top = 24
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
      Left = 38
      Top = 21
      Caption = 'WO Received'
    end
    object edWoReceived: TcxDBDateEdit
      Left = 118
      Top = 20
      DataBinding.DataField = 'woReceived'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object lblPartsReceived: TcxLabel
      Left = 247
      Top = 21
      Caption = 'Parts Received'
    end
    object edPartsReceived: TcxDBDateEdit
      Left = 333
      Top = 20
      DataBinding.DataField = 'wopartsrecv'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object lblBinNumber: TcxLabel
      Left = 749
      Top = 21
      Caption = 'Bin #'
    end
    object edBinNumber: TcxDBTextEdit
      Left = 786
      Top = 20
      DataBinding.DataField = 'wobinnum'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ReadOnly = True
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 50
    end
    object cxLabel12: TcxLabel
      Left = 477
      Top = 21
      Caption = 'Ready for Finishing'
    end
    object edTurnedintoStainDept: TcxDBDateEdit
      Left = 588
      Top = 20
      DataBinding.DataField = 'Turned_into_Stain_Dept'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object dbStage3Complete: TcxDBDateEdit
      Left = 940
      Top = 20
      DataBinding.DataField = 'Stage_3_Complete_DT'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 150
    end
  end
  object pnlStage4: TJvCaptionPanel
    Left = 0
    Top = 639
    Width = 1108
    Height = 73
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
    Resizable = False
    TabOrder = 4
    object Label10: TLabel
      Left = 849
      Top = 46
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
      Left = 37
      Top = 43
      Caption = 'Scheduled By'
    end
    object edScheduledBy: TcxDBLookupComboBox
      Left = 118
      Top = 42
      DataBinding.DataField = 'woshippedby'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.DropDownAutoSize = True
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 150
    end
    object lblConfirmedWith: TcxLabel
      Left = 298
      Top = 43
      Caption = 'Confirmed With'
    end
    object edConfirmedWith: TcxDBTextEdit
      Left = 393
      Top = 42
      DataBinding.DataField = 'woConfirmedWith'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 150
    end
    object lblApptDate: TcxLabel
      Left = 285
      Top = 20
      Caption = 'Appointment Date'
    end
    object edApptDate: TcxDBDateEdit
      Left = 393
      Top = 19
      DataBinding.DataField = 'woapptdate'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 150
    end
    object lblTechnician: TcxLabel
      Left = 676
      Top = 20
      Caption = 'Tech'
    end
    object edTechnician: TcxDBTextEdit
      Left = 706
      Top = 19
      DataBinding.DataField = 'woby'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 75
    end
    object edWorkorderScheduled: TcxDBDateEdit
      Left = 118
      Top = 19
      DataBinding.DataField = 'WO_Scheduled'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Kind = ckDateTime
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 150
    end
    object cxLabel6: TcxLabel
      Left = 30
      Top = 20
      Caption = 'WO Scheduled'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 82
      AnchorX = 112
    end
    object dbStage4Complete: TcxDBDateEdit
      Left = 940
      Top = 42
      DataBinding.DataField = 'Stage_4_Complete_DT'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 150
    end
    object lblStopNum: TcxLabel
      Left = 593
      Top = 20
      Caption = 'Stop #'
    end
    object edStopNum: TcxDBTextEdit
      Left = 636
      Top = 19
      DataBinding.DataField = 'Stop_Num'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 35
    end
    object lblAppointmentTime: TcxLabel
      Left = 558
      Top = 43
      Caption = 'Appt. Length'
    end
    object edAppointmentTime: TcxDBTextEdit
      Left = 637
      Top = 42
      DataBinding.DataField = 'Length_Appt'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object lblArrivalTime: TcxLabel
      Left = 867
      Top = 20
      Caption = 'Arrival Time'
    end
    object edArrivalTime: TcxDBTextEdit
      Left = 940
      Top = 19
      DataBinding.DataField = 'Arrival_Time'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 150
    end
  end
  object pnlStage5: TJvCaptionPanel
    Left = 0
    Top = 539
    Width = 1108
    Height = 50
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
    Resizable = False
    TabOrder = 5
    object Label12: TLabel
      Left = 849
      Top = 24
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
      Top = 20
      DataBinding.DataField = 'Stage_5_Complete_DT'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 150
    end
  end
  object pnlStage6: TJvCaptionPanel
    Left = 0
    Top = 589
    Width = 1108
    Height = 50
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
    Resizable = False
    TabOrder = 7
    object Label13: TLabel
      Left = 848
      Top = 24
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
      Top = 20
      DataBinding.DataField = 'Docs_Complete'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 150
    end
    object cxLabel3: TcxLabel
      Left = 551
      Top = 21
      Caption = 'Docs/Images Complete'
    end
    object dbStage6Complete: TcxDBDateEdit
      Left = 940
      Top = 20
      DataBinding.DataField = 'Stage_6_Complete_DT'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 150
    end
    object dbWOErrorsComplete: TcxDBDateEdit
      Left = 370
      Top = 20
      DataBinding.DataField = 'woErrorsComplete'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 150
    end
    object lblWOErrorsComplete: TcxLabel
      Left = 252
      Top = 21
      Caption = 'WO Errors Complete'
    end
  end
  object JvCaptionPanel9: TJvCaptionPanel
    Left = 0
    Top = 762
    Width = 1108
    Height = 221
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
    Resizable = False
    TabOrder = 6
    ExplicitTop = 733
    ExplicitHeight = 250
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 1100
      Height = 190
      Align = alClient
      TabOrder = 0
      LookAndFeel.SkinName = 'Black'
      ExplicitHeight = 219
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvInstructionsEditing
        DataController.DataSource = dsFollowup
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = grdFollowUpDBTableView1datelogged
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new follow up comments'
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmPctToday.styOdd
        object grdFollowUpDBTableView1datelogged: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 100
        end
        object grdFollowUpDBTableView1userlogged: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object grdFollowUpDBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 125
        end
        object grdFollowUpDBTableView1why: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 639
        end
        object grdFollowUpDBTableView1changeto: TcxGridDBColumn
          Caption = 'Next Follow Up'
          DataBinding.FieldName = 'NewWorkOrderDate'
          DataBinding.IsNullValueType = True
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
  object dsWorkorder: TDataSource
    DataSet = qryWorkorder
    Left = 59
    Top = 423
  end
  object qryWorkorder: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Workorder_View '
      'WHERE ID = :WOID ')
    Left = 64
    Top = 368
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRequests: TDataSource
    DataSet = qryRequests
    Left = 179
    Top = 429
  end
  object qryRequests: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Workorder_Requests '
      'WHERE woID = :WOID')
    Left = 176
    Top = 368
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsInstructions: TDataSource
    DataSet = qryInstructions
    Left = 291
    Top = 428
  end
  object qryInstructions: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Workorder_Instructions '
      'WHERE wonum = :WONum')
    Left = 296
    Top = 368
    ParamData = <
      item
        Name = 'WONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWorkorderParts: TDataSource
    DataSet = qryWorkorderParts
    Left = 427
    Top = 434
  end
  object qryWorkorderParts: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM workorder_parts '
      'WHERE wonum = :WONum')
    Left = 424
    Top = 368
    ParamData = <
      item
        Name = 'WONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsFollowup: TDataSource
    DataSet = qryFollowup
    Left = 539
    Top = 432
  end
  object qryFollowup: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Changelog_Workorder '
      'WHERE ((wonum = :WONum) OR (WOID = :WOID)) '
      'ORDER BY LogInDate DESC')
    Left = 544
    Top = 368
    ParamData = <
      item
        Name = 'WONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WOID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
