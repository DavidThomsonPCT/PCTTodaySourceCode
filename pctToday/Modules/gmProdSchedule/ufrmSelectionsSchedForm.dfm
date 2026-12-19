inherited frmSelectionsSchedForm: TfrmSelectionsSchedForm
  Left = 2141
  Top = 17
  Caption = 'Selections Schedule Data Entry Form'
  ClientHeight = 1009
  ClientWidth = 1076
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1094
  ExplicitHeight = 1050
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 990
    Width = 1076
    ExplicitTop = 990
    ExplicitWidth = 1076
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1076
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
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
    object ToolButton2: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnAddNewContact: TToolButton
      Left = 141
      Top = 0
      Caption = 'Add New Contact'
      ImageIndex = 21
      OnClick = btnAddNewContactClick
    end
    object ToolButton5: TToolButton
      Left = 180
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnGoldenKey: TToolButton
      Left = 188
      Top = 0
      Caption = 'btnGoldenKey'
      Enabled = False
      ImageIndex = 23
      OnClick = btnGoldenKeyClick
    end
    object ToolButton6: TToolButton
      Left = 227
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object pnlCustomerMeeting: TJvCaptionPanel [2]
    Left = 0
    Top = 419
    Width = 1076
    Height = 428
    Align = alTop
    Buttons = []
    Caption = 'Customer Meeting Information:'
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
    object cxGroupBox1: TcxGroupBox
      Left = 68
      Top = 20
      Caption = 'Stage : 1 - Unsold Homes'
      ParentBackground = False
      ParentFont = False
      Style.BorderColor = clWindowFrame
      Style.Edges = [bLeft, bTop, bRight]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.SkinName = ''
      Style.Shadow = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.SkinName = ''
      TabOrder = 0
      Height = 121
      Width = 433
      object cxLabel9: TcxLabel
        Left = 77
        Top = 15
        Caption = 'Customer Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 0
        Transparent = True
      end
      object edCustomerName: TcxDBTextEdit
        Left = 163
        Top = 14
        DataBinding.DataField = 'pd_JobContact'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        TabOrder = 1
        Width = 180
      end
      object cbSpecs: TcxDBComboBox
        Left = 243
        Top = 66
        DataBinding.DataField = 'pd_Specs'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Old Specs'
          'New Specs')
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 2
        Width = 100
      end
      object cxLabel5: TcxLabel
        Left = 205
        Top = 67
        Caption = 'Specs'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 3
        Transparent = True
      end
      object cxLabel25: TcxLabel
        Left = 147
        Top = 93
        Caption = 'Buyer Notification'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 4
        Transparent = True
      end
      object dbBuyerNotif: TcxDBDateEdit
        Left = 243
        Top = 92
        DataBinding.DataField = 'pd_BuyerNotification'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 5
        OnEnter = dbBuyerNotifEnter
        Width = 100
      end
      object cxLabel23: TcxLabel
        Left = 100
        Top = 41
        Caption = 'Customer Selections Cut-off'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 6
        Transparent = True
      end
      object dbCabOrderCompleteBy: TcxDBDateEdit
        Left = 243
        Top = 40
        DataBinding.DataField = 'pd_SelectionsNeeded'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 7
        Width = 100
      end
    end
    object cxGroupBox2: TcxGroupBox
      Left = 68
      Top = 133
      Caption = 'Stage : 2 - Customer Meeting'
      ParentBackground = False
      Style.Edges = [bLeft, bTop, bRight]
      TabOrder = 1
      Height = 118
      Width = 433
      object dbCustomerMeeting: TcxDBDateEdit
        Left = 243
        Top = 14
        DataBinding.DataField = 'pd_CustomerMeeting'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 0
        Width = 100
      end
      object cxLabel11: TcxLabel
        Left = 117
        Top = 15
        Caption = 'Scheduled Meeting Date'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 1
        Transparent = True
      end
      object cxLabel14: TcxLabel
        Left = 170
        Top = 41
        Caption = 'Meeting Time'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 2
        Transparent = True
      end
      object dbCustomerMeetingTime: TcxDBTimeEdit
        Left = 243
        Top = 40
        DataBinding.DataField = 'pd_CustomerMeetingTime'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.TimeFormat = tfHourMin
        Properties.Use24HourFormat = False
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 3
        Width = 100
      end
      object cxLabel13: TcxLabel
        Left = 167
        Top = 93
        Caption = 'Proposal Sent'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 4
        Transparent = True
      end
      object dbProposalSent: TcxDBDateEdit
        Left = 243
        Top = 92
        DataBinding.DataField = 'pd_ProposalSent'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 5
        OnEnter = dbProposalSentEnter
        Width = 100
      end
      object cxLabel16: TcxLabel
        Left = 108
        Top = 67
        Caption = 'Cabinet Upgrade Proposal'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taLeftJustify
        Properties.WordWrap = True
        TabOrder = 6
        Transparent = True
        Width = 129
      end
      object edCabQuote: TcxDBCurrencyEdit
        Left = 243
        Top = 66
        DataBinding.DataField = 'pd_CabinetUpgradeQuote'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 7
        Width = 100
      end
    end
    object cxGroupBox5: TcxGroupBox
      Left = 560
      Top = 20
      Caption = 'Stage : 4 - Precision QA Approval'
      ParentBackground = False
      Style.Edges = [bLeft, bTop, bRight]
      TabOrder = 3
      Height = 88
      Width = 433
      object cxLabel6: TcxLabel
        Left = 172
        Top = 15
        Caption = 'Review Date'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        Transparent = True
        AnchorX = 237
      end
      object dbBuyerExhibitB: TcxDBDateEdit
        Left = 243
        Top = 14
        DataBinding.DataField = 'pd_ApprovedSelSent'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 1
        Width = 100
      end
      object cxLabel8: TcxLabel
        Left = 171
        Top = 41
        Caption = 'Reviewed By'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        Transparent = True
        AnchorX = 237
      end
      object dbSIApprovedSales: TcxDBDateEdit
        Left = 243
        Top = 40
        DataBinding.DataField = 'pd_SIApprovedSales'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 3
        Width = 100
      end
      object cxLabel26: TcxLabel
        Left = 143
        Top = 67
        Caption = 'Sales Packet to PM'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        Transparent = True
        AnchorX = 237
      end
      object dbSalesPacketPM: TcxDBDateEdit
        Left = 243
        Top = 66
        DataBinding.DataField = 'pd_BuilderApproval'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 5
        OnEnter = dbSalesPacketPMEnter
        Width = 100
      end
    end
    object cxGroupBox4: TcxGroupBox
      Left = 560
      Top = 108
      Caption = 'Stage : 5 - Builder Construction Approval'
      ParentBackground = False
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      TabOrder = 4
      Height = 229
      Width = 433
      object cxLabel22: TcxLabel
        Left = 135
        Top = 92
        Caption = 'PO Posted Complete'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        Transparent = True
        AnchorX = 237
      end
      object dbPOApproval: TcxDBDateEdit
        Left = 243
        Top = 91
        DataBinding.DataField = 'pd_POApproval'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 1
        OnEnter = dbPOApprovalEnter
        Width = 100
      end
      object cxLabel20: TcxLabel
        Left = 13
        Top = 66
        AutoSize = False
        Caption = 'Signed SI from Construction'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        Transparent = True
        Visible = False
        Height = 17
        Width = 30
        AnchorX = 43
      end
      object dbSIApprovedField: TcxDBDateEdit
        Left = 43
        Top = 65
        DataBinding.DataField = 'pd_SIApprovedField'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Visible = False
        Width = 54
      end
      object cxLabel27: TcxLabel
        Left = 146
        Top = 41
        Caption = 'PO Sent to Builder'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        Transparent = True
        AnchorX = 237
      end
      object dbSentPODocs: TcxDBDateEdit
        Left = 243
        Top = 40
        DataBinding.DataField = 'pd_SentPODocs'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 5
        Width = 100
      end
      object cxLabel28: TcxLabel
        Left = 91
        Top = 15
        Caption = 'Sales Packet Approved by PM'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        Transparent = True
        AnchorX = 237
      end
      object dbSalesPacketAppr: TcxDBDateEdit
        Left = 243
        Top = 14
        DataBinding.DataField = 'pd_SalesPacketApproved'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 7
        Width = 100
      end
      object dbPODueDate: TcxDBDateEdit
        Left = 243
        Top = 65
        DataBinding.DataField = 'pd_PODueDate'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 8
        OnEnter = dbPOApprovalEnter
        Width = 100
      end
      object cxLabel29: TcxLabel
        Left = 171
        Top = 66
        Caption = 'PO Due Date'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        Transparent = True
        AnchorX = 237
      end
      object cxLabel31: TcxLabel
        Left = 179
        Top = 118
        Caption = 'PO Amount'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        Transparent = True
        AnchorX = 237
      end
      object edPOAmount: TcxDBCurrencyEdit
        Left = 243
        Top = 117
        DataBinding.DataField = 'pd_POAmount'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 11
        Width = 100
      end
      object cxLabel32: TcxLabel
        Left = 13
        Top = 114
        AutoSize = False
        Caption = 'Notify CM Payment Due'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 12
        Transparent = True
        Visible = False
        Height = 17
        Width = 28
        AnchorX = 41
      end
      object dbNotifyCM: TcxDBDateEdit
        Left = 43
        Top = 113
        DataBinding.DataField = 'pd_NotifyCM'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        TabOrder = 13
        Visible = False
        OnEnter = dbPOApprovalEnter
        Width = 50
      end
      object memARComments: TcxDBMemo
        Left = 95
        Top = 145
        DataBinding.DataField = 'pd_PO_AR_Comments'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 14
        Height = 72
        Width = 247
      end
      object cxLabel33: TcxLabel
        Left = 3
        Top = 146
        Caption = 'PO AR Comments'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 15
        Transparent = True
        Width = 88
        AnchorX = 91
      end
    end
    object cxGroupBox3: TcxGroupBox
      Left = 67
      Top = 247
      Caption = 'Stage : 3 - Customer Approval'
      ParentBackground = False
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      TabOrder = 2
      Height = 171
      Width = 433
      object cxLabel12: TcxLabel
        Left = 150
        Top = 68
        Caption = 'Selections Signed'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 0
        Transparent = True
      end
      object dbSelectionsAuth: TcxDBDateEdit
        Left = 243
        Top = 64
        DataBinding.DataField = 'pd_SelectionsAuth'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 1
        Width = 100
      end
      object cxLabel17: TcxLabel
        Left = 129
        Top = 15
        Caption = 'Cabinet Upgrade Sold'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taLeftJustify
        TabOrder = 2
        Transparent = True
      end
      object cxLabel18: TcxLabel
        Left = 120
        Top = 41
        Caption = 'Appliance Upgrade Sold'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taLeftJustify
        TabOrder = 3
        Transparent = True
      end
      object cxLabel19: TcxLabel
        Left = 154
        Top = 119
        Caption = 'Drawings Signed'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 4
        Transparent = True
      end
      object dbDrawingsAuth: TcxDBDateEdit
        Left = 243
        Top = 118
        DataBinding.DataField = 'pd_DrawingsAuth'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 5
        Width = 100
      end
      object edCabSold: TcxDBCurrencyEdit
        Left = 243
        Top = 14
        DataBinding.DataField = 'pd_CabinetUpgradeAmount'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 6
        Width = 100
      end
      object edAppSold: TcxDBCurrencyEdit
        Left = 243
        Top = 38
        DataBinding.DataField = 'pd_ApplianceUpgradeAmount'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 7
        Width = 100
      end
      object cxLabel15: TcxLabel
        Left = 137
        Top = 145
        Caption = 'Docs Sent to Builder'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 8
        Transparent = True
      end
      object dbDocsSentBuilder: TcxDBDateEdit
        Left = 243
        Top = 144
        DataBinding.DataField = 'pd_CustomerApproval'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 9
        OnEnter = dbDocsSentBuilderEnter
        Width = 100
      end
      object cxLabel21: TcxLabel
        Left = 157
        Top = 93
        Caption = 'Check Received'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 10
        Transparent = True
      end
      object dbCheckReceived: TcxDBDateEdit
        Left = 243
        Top = 92
        DataBinding.DataField = 'pd_CheckReceived'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 11
        Width = 100
      end
      object cbCheckNA: TcxDBCheckBox
        Left = 364
        Top = 82
        Caption = 'NA'
        DataBinding.DataField = 'pd_CheckReceivedNA'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.OnChange = cbRequiredPropertiesChange
        Style.TransparentBorder = False
        TabOrder = 12
      end
    end
    object cxGroupBox6: TcxGroupBox
      Left = 560
      Top = 335
      Caption = 'Notes'
      TabOrder = 5
      Height = 83
      Width = 433
      object memComments: TcxDBMemo
        Left = 2
        Top = 18
        Align = alClient
        DataBinding.DataField = 'pd_CustomerPricingComments'
        DataBinding.DataSource = dmProdSchedule.dsMeetingForm
        Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
        TabOrder = 0
        Height = 63
        Width = 429
      end
    end
  end
  object pnlBidFollowUp: TJvCaptionPanel [3]
    Left = 0
    Top = 847
    Width = 1076
    Height = 143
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
    TabOrder = 3
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 1060
      Height = 104
      Align = alClient
      TabOrder = 0
      object gvSelectionsFollowup: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvSelectionsFollowupCanFocusRecord
        OnEditing = gvSelectionsFollowupEditing
        OnEditKeyDown = gvSelectionsFollowupEditKeyDown
        DataController.DataSource = dmProdSchedule.dsSelectionsFollowUp
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnColumnHeaderClick = gvSelectionsFollowupColumnHeaderClick
        object gvSelectionsFollowupLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'datelogged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvSelectionsFollowupUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'userlogged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object gvSelectionsFollowupContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvSelectionsFollowupComments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'why'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 693
        end
        object gvSelectionsFollowupFollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'changeto'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = gvSelectionsFollowup
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 39
    Width = 1076
    Height = 238
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object gbProductLines: TGroupBox
      Left = 681
      Top = 24
      Width = 388
      Height = 207
      Align = alRight
      Caption = 'Product Lines Summary'
      TabOrder = 0
      object grdPLSummary: TcxGrid
        Left = 3
        Top = 17
        Width = 382
        Height = 187
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsProductLineSummary
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPLSummaryJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 100
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Committed Delivery'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
    object lblJobnum: TcxLabel
      Left = 28
      Top = 28
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 66
      Top = 27
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 152
      Top = 28
      Caption = 'Part'
      TabOrder = 3
    end
    object edPart: TcxDBTextEdit
      Left = 182
      Top = 27
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 46
    end
    object lblContractor: TcxLabel
      Left = 4
      Top = 57
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 66
      Top = 56
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 162
    end
    object lblJobLocation: TcxLabel
      Left = 24
      Top = 86
      Caption = 'Owner'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 7
      Transparent = True
    end
    object edOwner: TcxDBTextEdit
      Left = 66
      Top = 85
      TabStop = False
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 162
    end
    object lblJobName: TcxLabel
      Left = 9
      Top = 115
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 9
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 66
      Top = 114
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 162
    end
    object cbRequired: TcxDBCheckBox
      Left = 62
      Top = 143
      Caption = 'NO Selections Meeting Needed'
      DataBinding.DataField = 'pd_MeetingRequiredBox'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.TransparentBorder = False
      TabOrder = 11
    end
    object cbOnHold: TcxDBCheckBox
      Left = 153
      Top = 172
      Hint = 'Lot On Hold'
      Caption = 'Lot On Hold'
      DataBinding.DataField = 'pd_OnHold'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      ParentShowHint = False
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      ShowHint = True
      Style.TransparentBorder = False
      TabOrder = 12
    end
    object cxLabel4: TcxLabel
      Left = 291
      Top = 28
      Caption = 'Lot #'
      TabOrder = 13
    end
    object edLotNum: TcxDBTextEdit
      Left = 327
      Top = 25
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 15
      Width = 100
    end
    object cxLabel1: TcxLabel
      Left = 268
      Top = 52
      Caption = 'Lot Status'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 14
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 279
      Top = 77
      Caption = 'Release'
      TabOrder = 17
    end
    object edRelease: TcxDBTextEdit
      Left = 327
      Top = 76
      DataBinding.DataField = 'pd_Release'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 19
      Width = 100
    end
    object cxLabel3: TcxLabel
      Left = 297
      Top = 102
      Caption = 'Plan'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 18
      Transparent = True
    end
    object edPlan: TcxDBTextEdit
      Left = 327
      Top = 101
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 21
      Width = 100
    end
    object cxLabel7: TcxLabel
      Left = 273
      Top = 127
      Caption = 'Elevation'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 20
      Transparent = True
    end
    object edElevation: TcxDBTextEdit
      Left = 327
      Top = 126
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 23
      Width = 100
    end
    object cxLabel24: TcxLabel
      Left = 245
      Top = 177
      Caption = 'Build Sequence'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 22
      Transparent = True
    end
    object edBuildSequence: TcxDBTextEdit
      Left = 327
      Top = 176
      DataBinding.DataField = 'pd_BuildSequence'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 27
      Width = 100
    end
    object cxLabel30: TcxLabel
      Left = 281
      Top = 202
      Caption = 'PCT PM'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 25
      Transparent = True
    end
    object lblSiteIssuesSent: TcxLabel
      Left = 461
      Top = 28
      Caption = 'Site Concerns Sent Date'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 26
      Transparent = True
    end
    object dbSiteIssuesSent: TcxDBDateEdit
      Left = 574
      Top = 27
      DataBinding.DataField = 'Site_Issues_Sent'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      TabOrder = 30
      Width = 100
    end
    object lblContComp: TcxLabel
      Left = 448
      Top = 57
      Caption = 'Contract Complete Date'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 29
      Transparent = True
    end
    object dbContractComp: TcxDBDateEdit
      Left = 574
      Top = 56
      DataBinding.DataField = 'Contract_Complete'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      TabOrder = 32
      Width = 100
    end
    object cxLabel34: TcxLabel
      Left = 458
      Top = 86
      Caption = 'Scheduled for Measure'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 31
      Transparent = True
    end
    object dbSentMeasure: TcxDBDateEdit
      Left = 574
      Top = 85
      DataBinding.DataField = 'Scheduled_For_Measure'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      TabOrder = 34
      Width = 100
    end
    object cxLabel35: TcxLabel
      Left = 474
      Top = 115
      Caption = 'Final Field Measure'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 33
      Transparent = True
    end
    object dbFinalMeasure: TcxDBDateEdit
      Left = 575
      Top = 112
      DataBinding.DataField = 'Final_Field_Measure'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 36
      Width = 100
    end
    object cxLabel36: TcxLabel
      Left = 461
      Top = 144
      Caption = 'Selections Notes'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 35
      Transparent = True
      Width = 83
      AnchorX = 544
    end
    object cxDBMemo1: TcxDBMemo
      Left = 461
      Top = 168
      DataBinding.DataField = 'pd_CustomerPricingComments'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      TabOrder = 38
      Height = 54
      Width = 214
    end
    object cxLabel10: TcxLabel
      Left = 280
      Top = 152
      Caption = 'Layout'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 37
      Transparent = True
    end
    object edtArchitecturalLayout: TcxDBTextEdit
      Left = 327
      Top = 151
      DataBinding.DataField = 'ArchitecturalLayout'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 24
      Width = 100
    end
    object cbPCTPM: TcxDBLookupComboBox
      Left = 327
      Top = 201
      DataBinding.DataField = 'pd_pctPM'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'FirstName'
      Properties.ListColumns = <
        item
          FieldName = 'FirstName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmProdSchedule.dsPM
      Properties.OnCloseUp = cbpdpctPMPropertiesCloseUp
      Properties.OnEditValueChanged = cbpdpctPMPropertiesEditValueChanged
      Properties.OnInitPopup = cbpdpctPMPropertiesInitPopup
      TabOrder = 28
      Width = 101
    end
    object lcSpecHomeID: TcxDBLookupComboBox
      Left = 327
      Top = 51
      DataBinding.DataField = 'SpecHomeID'
      DataBinding.DataSource = dmProdSchedule.dsMeetingForm
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSpecHome
      TabOrder = 16
      OnEnter = lcSpecHomeIDEnter
      Width = 100
    end
  end
  object pnlContacts: TPanel [5]
    Left = 0
    Top = 277
    Width = 1076
    Height = 142
    Align = alTop
    TabOrder = 5
    object pnlJobContacts: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 515
      Height = 140
      Align = alLeft
      Buttons = []
      BorderStyle = bsNone
      Caption = 'Job Contacts'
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
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 513
        Height = 115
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
          Styles.ContentOdd = dmProdSchedule.styOddRow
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
            Width = 120
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 225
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
    object pnlContactInfo: TJvCaptionPanel
      Left = 516
      Top = 1
      Width = 559
      Height = 140
      Align = alClient
      Buttons = []
      Caption = 'Contact Information:'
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
      object cxGrid1: TcxGrid
        Left = 1
        Top = 24
        Width = 551
        Height = 109
        Align = alClient
        TabOrder = 0
        LookAndFeel.Kind = lfFlat
        LookAndFeel.SkinName = ''
        object gvContactInfo: TcxGridDBTableView
          OnDblClick = gvContactInfoDblClick
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.First.Visible = True
          Navigator.Buttons.PriorPage.Visible = True
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.Next.Visible = True
          Navigator.Buttons.NextPage.Visible = True
          Navigator.Buttons.Last.Visible = True
          Navigator.Buttons.Insert.Visible = True
          Navigator.Buttons.Append.Visible = False
          Navigator.Buttons.Delete.Visible = True
          Navigator.Buttons.Edit.Visible = True
          Navigator.Buttons.Post.Visible = True
          Navigator.Buttons.Cancel.Visible = True
          Navigator.Buttons.Refresh.Visible = True
          Navigator.Buttons.SaveBookmark.Visible = True
          Navigator.Buttons.GotoBookmark.Visible = True
          Navigator.Buttons.Filter.Visible = True
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = gvContactInfoEditing
          DataController.DataSource = dmProdSchedule.dsAllContacts
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.ColumnFilteredItemsList = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProdSchedule.styOddRow
          object gvContactInfoID: TcxGridDBColumn
            Caption = 'Contact ID'
            DataBinding.FieldName = 'ContactID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object gvContactInfoName: TcxGridDBColumn
            Caption = 'Name'
            DataBinding.FieldName = 'Contact'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmProdSchedule.cxStyle4
            Width = 134
          end
          object gvContactInfoTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            OnGetDisplayText = gvContactInfoTitleGetDisplayText
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Styles.Header = dmProdSchedule.cxStyle4
            Width = 226
          end
          object gvContactInfoPhone: TcxGridDBColumn
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmProdSchedule.cxStyle4
            Width = 90
          end
          object gvContactInfoCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmProdSchedule.cxStyle4
            Width = 90
          end
          object gvContactInfoFax: TcxGridDBColumn
            DataBinding.FieldName = 'Fax'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmProdSchedule.cxStyle4
            Width = 90
          end
          object gvContactInfoEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.SingleClick = True
            Properties.Prefix = 'MailTo:'
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmProdSchedule.cxStyle4
            Width = 300
          end
          object gvContactInfoType: TcxGridDBColumn
            Caption = 'Contact Type'
            DataBinding.FieldName = 'Contact_Type'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 75
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = gvContactInfo
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 400
    Top = 65526
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 690
  end
  inherited tmrCheckUpdate: TTimer
    Left = 590
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 204
    Top = 120
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 490
    Top = 6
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Selections Schedule Form')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45602.627253263890000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object spUpdateProductionStages: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spUpdateProductionStages;1'
    Parameters = <>
    Left = 236
    Top = 120
  end
  object qryProductLineSummary: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTS TABLE (JobID INT,' +
      ' ProductLine VARCHAR(50), SortOrder INT)'#13#10#13#10'INSERT INTO @PRODUCT' +
      'S VALUES (@JOBID, '#39'Design Service'#39',1)'#13#10'INSERT INTO @PRODUCTS VAL' +
      'UES (@JOBID, '#39'Cabinets'#39',2)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID' +
      ', '#39'Solid Surface'#39',3)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID, '#39'Til' +
      'e'#39',4)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID, '#39'Wood'#39',5)'#13#10'INSERT I' +
      'NTO @PRODUCTS VALUES (@JOBID, '#39'Carpet'#39',6)'#13#10'INSERT INTO @PRODUCTS' +
      ' VALUES (@JOBID, '#39'Appliance'#39',7)'#13#10'INSERT INTO @PRODUCTS VALUES (@' +
      'JOBID, '#39'Window Covering'#39',8)'#13#10#13#10'SELECT PL.JobID'#13#10#9',PL.ProductLine' +
      #13#10#9',PL.SortOrder'#13#10#9',ISNULL(RECS.Stage, '#39'No Bid'#39') As Stage'#13#10#9',REC' +
      'S.StageDate'#13#10#9',RECS.CommittedDeliveryDate'#13#10'FROM @PRODUCTS PL'#13#10#9' ' +
      'LEFT OUTER JOIN'#13#10#9#9'('#13#10#9#9'SELECT '#13#10#9#9#9' JD.ID AS JobID'#13#10#9#9#9',CS.Cabi' +
      'netJobStage AS Stage'#13#10#9#9#9',CS.CabinetJobStageDate AS StageDate'#13#10#9 +
      #9#9','#39'Cabinets'#39' AS ProductLine'#13#10#9#9#9',JD.Committed_Delivery_Date AS ' +
      'CommittedDeliveryDate'#13#10#9#9'FROM PCJobData JD'#13#10#9#9#9'INNER JOIN vCabin' +
      'etStage CS ON CS.ID = JD.ID'#13#10#9#9'WHERE JD.ID = @JOBID'#13#10#9#9'UNION ALL' +
      #13#10#9#9'SELECT '#13#10#9#9#9' AJ.JobID'#13#10#9#9#9',S.ApplianceStage'#13#10#9#9#9',S.Appliance' +
      'StageDate'#13#10#9#9#9','#39'Appliance'#39#13#10#9#9#9',AJ.DeliveryInstall_Scheduled'#13#10#9#9 +
      'FROM Appliance_Jobs AJ'#13#10#9#9#9'INNER JOIN vApplianceStage S ON S.App' +
      '_Job_ID = AJ.App_Job_ID'#13#10#9#9'WHERE AJ.JobID = @JOBID'#13#10#9#9'UNION ALL'#13 +
      #10#9#9'SELECT '#13#10#9#9#9' CT.JobID'#13#10#9#9#9',S.CounterTopStage'#13#10#9#9#9',S.CounterTo' +
      'pStageDate'#13#10#9#9#9','#39'Solid Surface'#39#13#10#9#9#9',CT.DeliveryInstall_Schedule' +
      'd'#13#10#9#9'FROM CounterTop_Jobs CT'#13#10#9#9#9'INNER JOIN vCounterTopStage S O' +
      'N S.ID = CT.ID'#13#10#9#9'WHERE CT.JobID = @JOBID'#13#10#9#9') RECS ON RECS.JobI' +
      'D = PL.JobID AND RECS.ProductLine = PL.ProductLine'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 395147
      end>
    Left = 803
    Top = 129
  end
  object dsProductLineSummary: TDataSource
    DataSet = qryProductLineSummary
    Left = 803
    Top = 201
  end
  object srProductLines: TcxStyleRepository
    Left = 747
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
  object cxStyleRepository1: TcxStyleRepository
    Left = 224
    Top = 341
    PixelsPerInch = 96
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 480
    Top = 272
  end
  object qryJobContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC.Billi' +
      'ngContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts ' +
      'LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELE' +
      'CT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',L' +
      'C.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'C' +
      'ustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID ' +
      '= JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13 +
      #10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Ph' +
      'one'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSu' +
      'per'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJo' +
      'bData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role' +
      '_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID' +
      #13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',L' +
      'C.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS Role' +
      'Type'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9 +
      'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHE' +
      'RE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',' +
      'LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.E' +
      'mail'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS S' +
      'ort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN' +
      ' Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS Sort'#13#10#9#9',LC.Bi' +
      'llingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contac' +
      'ts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'S' +
      'ELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 976
    Top = 468
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 976
    Top = 516
  end
  object pmClearContacts: TPopupMenu
    Left = 976
    Top = 569
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmProdSchedule.dbMPCS
    Parameters = <>
    Left = 976
    Top = 623
  end
  object qrySpecHome: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM SpecHome'
    Parameters = <>
    Left = 32
    Top = 191
  end
  object dsSpecHome: TDataSource
    DataSet = qrySpecHome
    Left = 64
    Top = 191
  end
end
