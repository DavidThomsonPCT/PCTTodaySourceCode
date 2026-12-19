object frmApplianceBidSoldFinalized: TfrmApplianceBidSoldFinalized
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Appliance Bid / Sold and Finalized'
  ClientHeight = 634
  ClientWidth = 506
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 506
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 193
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnSilver: TToolButton
        Left = 90
        Top = 0
        Caption = 'Silver'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnSilverClick
      end
      object ToolButton4: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnGold: TToolButton
        Left = 139
        Top = 0
        Caption = 'btnGold'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnGoldClick
      end
    end
  end
  object pnlAppBid: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 506
    Height = 193
    Align = alTop
    Buttons = []
    Caption = 'Stage 2 - Bid/Proposal'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label33: TLabel
      Left = 50
      Top = 28
      Width = 40
      Height = 13
      Caption = 'Request'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label26: TLabel
      Left = 219
      Top = 28
      Width = 23
      Height = 13
      Caption = 'Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label29: TLabel
      Left = 219
      Top = 55
      Width = 23
      Height = 13
      Caption = 'Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 45
      Top = 55
      Width = 45
      Height = 13
      Caption = 'Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label35: TLabel
      Left = 49
      Top = 109
      Width = 41
      Height = 13
      Caption = 'Bid Send'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label30: TLabel
      Left = 219
      Top = 109
      Width = 23
      Height = 13
      Caption = 'Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 205
      Top = 136
      Width = 37
      Height = 13
      Caption = 'Amount'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 173
      Top = 163
      Width = 69
      Height = 13
      Caption = 'Price Schedule'
    end
    object Label141: TLabel
      Left = 12
      Top = 136
      Width = 78
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Probability'
      WordWrap = True
    end
    object Label8: TLabel
      Left = 28
      Top = 82
      Width = 62
      Height = 13
      Caption = 'Bid Due Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtAppRequestedBy: TcxDBTextEdit
      Left = 96
      Top = 25
      DataBinding.DataField = 'Requested_By'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 95
    end
    object edtAppRequestedDate: TcxDBDateEdit
      Left = 248
      Top = 25
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
      Properties.OnValidate = edtAppRequestedDatePropertiesValidate
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtAppRequestedDatePropertiesCloseUp
      Width = 100
    end
    object edtAppCompleteDate: TcxDBDateEdit
      Left = 248
      Top = 52
      DataBinding.DataField = 'Complete_Date'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Properties.OnCloseUp = edtAppCompleteDatePropertiesCloseUp
      Properties.OnValidate = edtAppCompleteDatePropertiesValidate
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      OnExit = edtAppCompleteDatePropertiesCloseUp
      Width = 100
    end
    object edtAppCompleteBy: TcxDBTextEdit
      Left = 96
      Top = 52
      DataBinding.DataField = 'Complete_By'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 95
    end
    object edtAppBidSentBy: TcxDBTextEdit
      Left = 96
      Top = 106
      DataBinding.DataField = 'BidSent_By'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 95
    end
    object edtAppBidSentDate: TcxDBDateEdit
      Left = 248
      Top = 106
      DataBinding.DataField = 'BidSent_Date'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Properties.OnCloseUp = edtAppBidSentDatePropertiesCloseUp
      Properties.OnValidate = edtAppBidSentDatePropertiesValidate
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      OnExit = edtAppBidSentDatePropertiesCloseUp
      Width = 100
    end
    object edtAppBidSentAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 133
      DataBinding.DataField = 'BidSent_Amount'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 100
    end
    object edtAppPriceScheduleID: TcxDBLookupComboBox
      Left = 248
      Top = 160
      DataBinding.DataField = 'PriceScheduleID'
      DataBinding.DataSource = dsApplianceJobs
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownWidth = 150
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.ShowHeader = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 100
    end
    object edtAppSalesProbability: TcxDBComboBox
      Left = 96
      Top = 133
      DataBinding.DataField = 'SalesProbability'
      DataBinding.DataSource = dsApplianceJobs
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        '1-High'
        '2-Med'
        '3-Low')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 95
    end
    object cxLabel1: TcxLabel
      Left = 59
      Top = 161
      Caption = 'Rev#'
      TabOrder = 11
      Transparent = True
    end
    object edtAppBidRevision: TcxDBCurrencyEdit
      Left = 96
      Top = 160
      DataBinding.DataField = 'Bid_Revision'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 56
    end
    object edtBidDueDate: TcxDBDateEdit
      Left = 96
      Top = 79
      DataBinding.DataField = 'BidDue_Date'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 95
    end
  end
  object pnlAppSold: TJvCaptionPanel
    Left = 0
    Top = 234
    Width = 506
    Height = 89
    Align = alTop
    Buttons = []
    Caption = 'Stage 3 - Sold'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label85: TcxLabel
      Left = 11
      Top = 26
      Caption = 'Approved Sales'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 4
      Transparent = True
    end
    object edtAppSoldBy: TcxDBTextEdit
      Left = 96
      Top = 25
      DataBinding.DataField = 'Sold_By'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 95
    end
    object Label1: TcxLabel
      Left = 59
      Top = 53
      Caption = 'Rev#'
      TabOrder = 5
      Transparent = True
    end
    object edtAppSoldRevision: TcxDBCurrencyEdit
      Left = 96
      Top = 52
      DataBinding.DataField = 'Sold_Revision'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 56
    end
    object Label86: TcxLabel
      Left = 215
      Top = 26
      Caption = 'Date'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 6
      Transparent = True
    end
    object edtAppSoldDate: TcxDBDateEdit
      Left = 248
      Top = 25
      DataBinding.DataField = 'Sold_Date'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Properties.OnCloseUp = edtAppSoldDatePropertiesCloseUp
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtAppSoldDatePropertiesCloseUp
      Width = 100
    end
    object Label70: TcxLabel
      Left = 201
      Top = 53
      Caption = 'Amount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 7
      Transparent = True
    end
    object edtAppSoldAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 52
      DataBinding.DataField = 'Sold_Amount'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
  end
  object pnlAppFinal: TJvCaptionPanel
    Left = 0
    Top = 323
    Width = 506
    Height = 311
    Align = alClient
    Buttons = []
    Caption = 'Stage 4 - Finalized'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label15: TLabel
      Left = 23
      Top = 28
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Billing Contact'
    end
    object Label2: TLabel
      Left = 165
      Top = 115
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Amount'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 196
      Top = 142
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Tax'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 208
      Top = 169
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Freight'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 213
      Top = 196
      Width = 29
      Height = 13
      Alignment = taRightJustify
      Caption = 'Install'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 173
      Top = 223
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total Contract'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 152
      Top = 250
      Width = 90
      Height = 13
      Alignment = taRightJustify
      Caption = 'Appliance Discount'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 132
      Top = 277
      Width = 110
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contract Less Discount'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtAppFinalizedBy: TcxDBTextEdit
      Left = 96
      Top = 56
      DataBinding.DataField = 'Finalized_By'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 95
    end
    object edtAppFinalizedDate: TcxDBDateEdit
      Left = 248
      Top = 58
      DataBinding.DataField = 'Finalized_Date'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Properties.OnCloseUp = edtAppFinalizedDatePropertiesCloseUp
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edtAppFinalizedAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 85
      DataBinding.DataField = 'Finalized_Amount'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object Label95: TcxLabel
      Left = 17
      Top = 57
      Caption = 'Finalized Sales'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 3
      Transparent = True
    end
    object Label96: TcxLabel
      Left = 215
      Top = 60
      Caption = 'Date'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 4
      Transparent = True
    end
    object Label90: TcxLabel
      Left = 201
      Top = 86
      Caption = 'Amount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 5
      Transparent = True
    end
    object edtBillingContactID: TcxDBLookupComboBox
      Left = 96
      Top = 25
      DataBinding.DataField = 'BillingContactID'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownWidth = 250
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end
        item
          FieldName = 'email'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBillingContact
      Properties.ReadOnly = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 145
    end
    object edtProductAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 112
      DataBinding.DataField = 'ProductAmount'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 100
    end
    object edtSalesTaxAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 139
      DataBinding.DataField = 'SalesTaxAmount'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object edtFreightAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 166
      DataBinding.DataField = 'FreightAmount'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 100
    end
    object edtInstallAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 193
      DataBinding.DataField = 'InstallAmount'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 100
    end
    object edtTotalContract: TcxDBCurrencyEdit
      Left = 248
      Top = 220
      DataBinding.DataField = 'CalcTotalContract'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 100
    end
    object edtDifference: TcxDBCurrencyEdit
      Left = 363
      Top = 220
      DataBinding.DataField = 'ContractDiff'
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object edtDiscountAmount: TcxDBCurrencyEdit
      Left = 248
      Top = 247
      DataBinding.DataField = 'DiscountAmount'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 100
    end
    object edtContractLessDiscount: TcxDBCurrencyEdit
      Left = 248
      Top = 274
      DataBinding.DataField = 'ContractLessDiscount'
      DataBinding.DataSource = dsApplianceJobs
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 100
    end
  end
  object ActionList1: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 224
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 10
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      OnExecute = acCancelExecute
    end
  end
  object dsApplianceJobs: TDataSource
    DataSet = datApplianceJobs
    Left = 400
    Top = 392
  end
  object qryAppPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Appliance_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 401
    Top = 81
  end
  object dsAppPriceSchedule: TDataSource
    DataSet = qryAppPriceSchedule
    Left = 397
    Top = 137
  end
  object qryAppCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 ID'#13#10'FROM Appliance_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 361
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.AccountManagerID'#13#10'FROM PCJobData JD'#13#10'WHER' +
      'E JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 288
  end
  object qryAllowProductLines: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'SELECT'#9#13#10#9'U.UserID'#13#10#9',U.S' +
      'tatus'#13#10#9',U.AllowProductLine'#13#10#9',ISNULL(UPL.AllowCabinets, 0) AS A' +
      'llowCabinets'#13#10#9',ISNULL(UPL.AllowAppliance, 0) AS AllowAppliance'#13 +
      #10#9',ISNULL(UPL.AllowSolidSurface, 0) AS AllowSolidSurface'#13#10#9',ISNU' +
      'LL(UPL.AllowFlooring, 0) AS AllowFlooring'#13#10#9',ISNULL(UPL.AllowDes' +
      'ignServices, 0) AS AllowDesignServices'#13#10#9',ISNULL(UPL.AllowWindow' +
      'Covering, 0) AS AllowWindowCovering'#13#10'FROM gasBinder.dbo.Users U'#13 +
      #10#9'LEFT OUTER JOIN gasBinder.dbo.UserProductLines UPL ON UPL.User' +
      'ID = U.UserID'#13#10'WHERE U.UserID = @USERID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 256
  end
  object datApplianceJobs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datApplianceJobsBeforePost
    OnCalcFields = datApplianceJobsCalcFields
    CommandText = 'SELECT *'#13#10'FROM Appliance_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 402503
      end>
    Left = 400
    Top = 324
    object datApplianceJobsApp_Job_ID: TAutoIncField
      FieldName = 'App_Job_ID'
      ReadOnly = True
    end
    object datApplianceJobsID: TIntegerField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datApplianceJobsJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datApplianceJobsLoggedIn_By: TWideStringField
      FieldName = 'LoggedIn_By'
      Size = 50
    end
    object datApplianceJobsLoggedIn_Date: TDateTimeField
      FieldName = 'LoggedIn_Date'
    end
    object datApplianceJobsOriginalBid_Date: TDateTimeField
      FieldName = 'OriginalBid_Date'
    end
    object datApplianceJobsOrginalBid_Amount: TBCDField
      FieldName = 'OrginalBid_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsRequested_By: TWideStringField
      FieldName = 'Requested_By'
      Size = 50
    end
    object datApplianceJobsRequested_Date: TDateTimeField
      FieldName = 'Requested_Date'
    end
    object datApplianceJobsComplete_By: TWideStringField
      FieldName = 'Complete_By'
      Size = 50
    end
    object datApplianceJobsComplete_Date: TDateTimeField
      FieldName = 'Complete_Date'
    end
    object datApplianceJobsBidDue_Date: TDateTimeField
      FieldName = 'BidDue_Date'
    end
    object datApplianceJobsBidSent_By: TWideStringField
      FieldName = 'BidSent_By'
      Size = 50
    end
    object datApplianceJobsBidSent_Date: TDateTimeField
      FieldName = 'BidSent_Date'
    end
    object datApplianceJobsBidSent_Amount: TBCDField
      FieldName = 'BidSent_Amount'
      Precision = 19
    end
    object datApplianceJobsBid_By: TWideStringField
      FieldName = 'Bid_By'
      Size = 50
    end
    object datApplianceJobsBid_Date: TDateTimeField
      FieldName = 'Bid_Date'
    end
    object datApplianceJobsBid_Amount: TBCDField
      FieldName = 'Bid_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsBid_Revision: TIntegerField
      FieldName = 'Bid_Revision'
    end
    object datApplianceJobsSold_By: TWideStringField
      FieldName = 'Sold_By'
      Size = 50
    end
    object datApplianceJobsSold_Date: TDateTimeField
      FieldName = 'Sold_Date'
    end
    object datApplianceJobsSold_Amount: TBCDField
      FieldName = 'Sold_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsSold_Revision: TIntegerField
      FieldName = 'Sold_Revision'
    end
    object datApplianceJobsFinalized_By: TWideStringField
      FieldName = 'Finalized_By'
      Size = 50
    end
    object datApplianceJobsFinalized_Date: TDateTimeField
      FieldName = 'Finalized_Date'
    end
    object datApplianceJobsFinalized_Amount: TBCDField
      FieldName = 'Finalized_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsDeposit_Invoiced: TDateTimeField
      FieldName = 'Deposit_Invoiced'
    end
    object datApplianceJobsDeposit_Received: TDateTimeField
      FieldName = 'Deposit_Received'
    end
    object datApplianceJobsDeposit_Amount: TBCDField
      FieldName = 'Deposit_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsOrder_Number: TWideStringField
      FieldName = 'Order_Number'
      Size = 50
    end
    object datApplianceJobsOrdered_Date: TDateTimeField
      FieldName = 'Ordered_Date'
    end
    object datApplianceJobsOrderConfirmed_Date: TDateTimeField
      FieldName = 'OrderConfirmed_Date'
    end
    object datApplianceJobsOrderComplete_Date: TDateTimeField
      FieldName = 'OrderComplete_Date'
    end
    object datApplianceJobsOrderComplete_By: TWideStringField
      FieldName = 'OrderComplete_By'
      Size = 50
    end
    object datApplianceJobsOrderPO_Num: TIntegerField
      FieldName = 'OrderPO_Num'
    end
    object datApplianceJobsOrderPO_Amount: TBCDField
      FieldName = 'OrderPO_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsMaterials_Scheduled_Date: TDateTimeField
      FieldName = 'Materials_Scheduled_Date'
    end
    object datApplianceJobsMaterials_Received_Date: TDateTimeField
      FieldName = 'Materials_Received_Date'
    end
    object datApplianceJobsMaterials_Received_By: TWideStringField
      FieldName = 'Materials_Received_By'
      Size = 50
    end
    object datApplianceJobsInstallQuote_Sent: TDateTimeField
      FieldName = 'InstallQuote_Sent'
    end
    object datApplianceJobsInstallQuote_Received: TDateTimeField
      FieldName = 'InstallQuote_Received'
    end
    object datApplianceJobsInstallPO_Num: TIntegerField
      FieldName = 'InstallPO_Num'
    end
    object datApplianceJobsInstallPO_Amount: TBCDField
      FieldName = 'InstallPO_Amount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsSiteInspection_Scheduled: TDateTimeField
      FieldName = 'SiteInspection_Scheduled'
    end
    object datApplianceJobsSiteInspection_Complete: TDateTimeField
      FieldName = 'SiteInspection_Complete'
    end
    object datApplianceJobsSiteIssues_Count: TIntegerField
      FieldName = 'SiteIssues_Count'
    end
    object datApplianceJobsSiteIssues_Sent: TDateTimeField
      FieldName = 'SiteIssues_Sent'
    end
    object datApplianceJobsSiteIssues_Complete: TDateTimeField
      FieldName = 'SiteIssues_Complete'
    end
    object datApplianceJobsDeliveryInstall_Scheduled: TDateTimeField
      FieldName = 'DeliveryInstall_Scheduled'
    end
    object datApplianceJobsDeliveryInstall_Complete: TDateTimeField
      FieldName = 'DeliveryInstall_Complete'
    end
    object datApplianceJobsDeliveryInstall_By: TWideStringField
      FieldName = 'DeliveryInstall_By'
      Size = 50
    end
    object datApplianceJobsDeliveryInstall_Comments: TStringField
      FieldName = 'DeliveryInstall_Comments'
      Size = 500
    end
    object datApplianceJobsInstallStart_Date: TDateTimeField
      FieldName = 'InstallStart_Date'
    end
    object datApplianceJobsInstallStart_By: TWideStringField
      FieldName = 'InstallStart_By'
      Size = 50
    end
    object datApplianceJobsInstallInspected_Scheduled: TDateTimeField
      FieldName = 'InstallInspected_Scheduled'
    end
    object datApplianceJobsInstallInspected_Complete: TDateTimeField
      FieldName = 'InstallInspected_Complete'
    end
    object datApplianceJobsInstallInspected_By: TWideStringField
      FieldName = 'InstallInspected_By'
      Size = 50
    end
    object datApplianceJobsSentToContractor: TDateTimeField
      FieldName = 'SentToContractor'
    end
    object datApplianceJobsReceivedByContractor: TDateTimeField
      FieldName = 'ReceivedByContractor'
    end
    object datApplianceJobsLostBid_Date: TDateTimeField
      FieldName = 'LostBid_Date'
    end
    object datApplianceJobsLostBid_Reason: TWideStringField
      FieldName = 'LostBid_Reason'
      Size = 50
    end
    object datApplianceJobsLostBid_Detail: TWideStringField
      FieldName = 'LostBid_Detail'
      Size = 50
    end
    object datApplianceJobsLostBid_AwardedTo: TWideStringField
      FieldName = 'LostBid_AwardedTo'
      Size = 50
    end
    object datApplianceJobsLostBid_Comments: TWideStringField
      FieldName = 'LostBid_Comments'
      Size = 200
    end
    object datApplianceJobsReviewPM_Date: TDateTimeField
      FieldName = 'ReviewPM_Date'
    end
    object datApplianceJobsPaySent_Date: TDateTimeField
      FieldName = 'PaySent_Date'
    end
    object datApplianceJobsPaySent_Closed: TDateTimeField
      FieldName = 'PaySent_Closed'
    end
    object datApplianceJobsPayReceived_Date: TDateTimeField
      FieldName = 'PayReceived_Date'
    end
    object datApplianceJobsPayReceived_Closed: TDateTimeField
      FieldName = 'PayReceived_Closed'
    end
    object datApplianceJobsTargetGreenFolder_Complete: TDateTimeField
      FieldName = 'TargetGreenFolder_Complete'
    end
    object datApplianceJobsTargetDelivery_Date: TDateTimeField
      FieldName = 'TargetDelivery_Date'
    end
    object datApplianceJobsTarget_Finalized_Amount: TBCDField
      FieldName = 'Target_Finalized_Amount'
      Precision = 19
    end
    object datApplianceJobsTarget_Final_LF: TIntegerField
      FieldName = 'Target_Final_LF'
    end
    object datApplianceJobsGreenFolder_Complete: TDateTimeField
      FieldName = 'GreenFolder_Complete'
    end
    object datApplianceJobsLostSale_Date: TDateTimeField
      FieldName = 'LostSale_Date'
    end
    object datApplianceJobsLostSale_Reason: TWideStringField
      FieldName = 'LostSale_Reason'
      Size = 50
    end
    object datApplianceJobsLostSale_Detail: TWideStringField
      FieldName = 'LostSale_Detail'
      Size = 50
    end
    object datApplianceJobsLostSale_AwardedTo: TWideStringField
      FieldName = 'LostSale_AwardedTo'
      Size = 50
    end
    object datApplianceJobsLostSale_Comments: TWideStringField
      FieldName = 'LostSale_Comments'
      Size = 200
    end
    object datApplianceJobsStage: TStringField
      FieldName = 'Stage'
      ReadOnly = True
    end
    object datApplianceJobsClosed_Date: TDateTimeField
      FieldName = 'Closed_Date'
    end
    object datApplianceJobsClosed_By: TWideStringField
      FieldName = 'Closed_By'
      Size = 50
    end
    object datApplianceJobsPreBill_Sent: TDateTimeField
      FieldName = 'PreBill_Sent'
    end
    object datApplianceJobsFinal_Invoice: TDateTimeField
      FieldName = 'Final_Invoice'
    end
    object datApplianceJobsClosed_By_Payment: TDateTimeField
      FieldName = 'Closed_By_Payment'
    end
    object datApplianceJobsClosedByPaymentUser: TWideStringField
      FieldName = 'ClosedByPaymentUser'
      Size = 50
    end
    object datApplianceJobsClosedByPaymentDate: TDateTimeField
      FieldName = 'ClosedByPaymentDate'
    end
    object datApplianceJobsDiscountAmount: TBCDField
      FieldName = 'DiscountAmount'
      Precision = 18
      Size = 2
    end
    object datApplianceJobsSalesTaxAmount: TBCDField
      FieldName = 'SalesTaxAmount'
      Precision = 19
    end
    object datApplianceJobsMaterials_Delivered: TDateTimeField
      FieldName = 'Materials_Delivered'
    end
    object datApplianceJobsFreightAmount: TBCDField
      FieldName = 'FreightAmount'
      Precision = 19
    end
    object datApplianceJobsInstallAmount: TBCDField
      FieldName = 'InstallAmount'
      Precision = 19
    end
    object datApplianceJobsProductAmount: TBCDField
      FieldName = 'ProductAmount'
      Precision = 19
    end
    object datApplianceJobsOrder_Requested_Date: TDateTimeField
      FieldName = 'Order_Requested_Date'
    end
    object datApplianceJobsOrder_Available_Date: TDateTimeField
      FieldName = 'Order_Available_Date'
    end
    object datApplianceJobsRebate_Sent: TDateTimeField
      FieldName = 'Rebate_Sent'
    end
    object datApplianceJobsRebate_Comment: TWideStringField
      FieldName = 'Rebate_Comment'
      Size = 500
    end
    object datApplianceJobsSpiff_Sent: TDateTimeField
      FieldName = 'Spiff_Sent'
    end
    object datApplianceJobsSpiff_Amount: TBCDField
      FieldName = 'Spiff_Amount'
      Precision = 19
    end
    object datApplianceJobsSpiff_Received: TDateTimeField
      FieldName = 'Spiff_Received'
    end
    object datApplianceJobsSpiff_Comment: TWideStringField
      FieldName = 'Spiff_Comment'
      Size = 500
    end
    object datApplianceJobsClosed_By_Rebate: TDateTimeField
      FieldName = 'Closed_By_Rebate'
    end
    object datApplianceJobsPriceScheduleID: TIntegerField
      FieldName = 'PriceScheduleID'
    end
    object datApplianceJobsDescription: TMemoField
      FieldName = 'Description'
      BlobType = ftMemo
    end
    object datApplianceJobsSalesRep: TWideStringField
      FieldName = 'SalesRep'
      Size = 30
    end
    object datApplianceJobsSalesProbability: TStringField
      FieldName = 'SalesProbability'
      Size = 10
    end
    object datApplianceJobsBillingContactID: TIntegerField
      FieldName = 'BillingContactID'
    end
    object datApplianceJobsWeeksFromCabDelvToAppDelv: TBCDField
      FieldName = 'WeeksFromCabDelvToAppDelv'
      Precision = 5
      Size = 1
    end
    object datApplianceJobsAccountManagerID: TIntegerField
      FieldName = 'AccountManagerID'
    end
    object datApplianceJobsClosedBidDetailID: TIntegerField
      FieldName = 'ClosedBidDetailID'
    end
    object datApplianceJobsClosedSaleDetailID: TIntegerField
      FieldName = 'ClosedSaleDetailID'
    end
    object datApplianceJobsCompetitorID: TIntegerField
      FieldName = 'CompetitorID'
    end
    object datApplianceJobsServicesProvidedID: TIntegerField
      FieldName = 'ServicesProvidedID'
    end
    object datApplianceJobsInHouseLabor: TBooleanField
      FieldName = 'InHouseLabor'
    end
    object datApplianceJobsInHouseBy: TWideStringField
      FieldName = 'InHouseBy'
      Size = 50
    end
    object datApplianceJobsInHouseDate: TDateTimeField
      FieldName = 'InHouseDate'
    end
    object datApplianceJobsJobReviewDate: TDateTimeField
      FieldName = 'JobReviewDate'
    end
    object datApplianceJobsJobReviewBy: TWideStringField
      FieldName = 'JobReviewBy'
      Size = 50
    end
    object datApplianceJobsJobReviewComments: TMemoField
      FieldName = 'JobReviewComments'
      BlobType = ftMemo
    end
    object datApplianceJobsMarginPOComplete: TFloatField
      FieldName = 'MarginPOComplete'
    end
    object datApplianceJobsCOD: TBCDField
      FieldName = 'COD'
      Precision = 19
    end
    object datApplianceJobsContractDiff: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ContractDiff'
      ProviderFlags = []
      Calculated = True
    end
    object datApplianceJobsContractLessDiscount: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'ContractLessDiscount'
      ProviderFlags = []
      Calculated = True
    end
    object datApplianceJobsCalcTotalContract: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'CalcTotalContract'
      ProviderFlags = []
      Calculated = True
    end
  end
  object qryBillingContact: TADODataSet
    Connection = dmProductLines.conMPCS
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
      'ELECT * '#13#10'FROM JobContacts '#13#10'WHERE Name IS NOT NULL'#13#10'ORDER BY So' +
      'rt'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 402598
      end>
    Left = 57
    Top = 434
  end
  object dsBillingContact: TDataSource
    DataSet = qryBillingContact
    Left = 57
    Top = 482
  end
  object qrySetAccess: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID, AllowAppSilver, AllowAppGold'#13#10'FROM gasBinder.dbo.' +
      'Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 48
    Top = 555
  end
end
