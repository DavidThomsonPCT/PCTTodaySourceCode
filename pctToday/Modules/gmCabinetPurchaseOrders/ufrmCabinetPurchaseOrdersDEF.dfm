object frmCabinetPurchaseOrdersDEF: TfrmCabinetPurchaseOrdersDEF
  Left = 2104
  Top = 53
  Caption = 'Cabinets PO Items'
  ClientHeight = 648
  ClientWidth = 1742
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
    Width = 1742
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCabinetPurchaseOrders.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 94
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 133
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 180
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 219
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 258
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
    object cxButton1: TcxButton
      Left = 760
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Received All'
      TabOrder = 1
    end
    object cxButton2: TcxButton
      Left = 856
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Shipped All'
      TabOrder = 2
    end
  end
  object pnlStages: TJvCaptionPanel
    Left = 1184
    Top = 41
    Width = 558
    Height = 607
    Align = alRight
    AutoDrag = False
    Buttons = []
    Caption = 'PO Stages'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object pnlCreated: TJvCaptionPanel
      Left = 1
      Top = 24
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '1 Created'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel11: TcxLabel
        Left = 35
        Top = 24
        Caption = 'PO Created'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtCreatedDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'CreatedDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtCreatedDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel12: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtCreatedBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'CreatedBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
    object pnlOrderRequest: TJvCaptionPanel
      Left = 1
      Top = 81
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '2 Requested'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object cxLabel13: TcxLabel
        Left = 20
        Top = 24
        Caption = 'Order Request'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtReadyDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'ReadyDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtReadyDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel14: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtReadyBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'ReadyBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
    object pnlSentToVendor: TJvCaptionPanel
      Left = 1
      Top = 138
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '3 Order Sent to Vendor'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object cxLabel15: TcxLabel
        Left = 38
        Top = 24
        Caption = 'Order Sent'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtSentDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'SentDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtSentDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel16: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtSentBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'SentBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
    object pnlDeliveryToJob: TJvCaptionPanel
      Left = 1
      Top = 334
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '6 Delivery to Job'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object cxLabel17: TcxLabel
        Left = 5
        Top = 24
        Caption = 'Material Delivered'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtDeliveredDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'DeliveredDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtDeliveredDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel18: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtDeliveredBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'DeliveredBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
    object pnlMaterialReceived: TJvCaptionPanel
      Left = 1
      Top = 252
      Width = 550
      Height = 82
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '5 Material Received'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 4
      object cxLabel19: TcxLabel
        Left = 5
        Top = 24
        Caption = 'Material Expected'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtExpectedReceivedDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'ExpectedReceivedDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtExpectedReceivedDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel20: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtExpectedReceivedBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'ExpectedReceivedBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
      object cxLabel21: TcxLabel
        Left = 6
        Top = 51
        Caption = 'Material Received'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 95
      end
      object edtReceivedDate: TcxDBDateEdit
        Left = 101
        Top = 50
        DataBinding.DataField = 'ReceivedDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtReceivedDatePropertiesChange
        TabOrder = 5
        Width = 121
      end
      object cxLabel22: TcxLabel
        Left = 247
        Top = 51
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 263
      end
      object edtReceivedBy: TcxDBTextEdit
        Left = 269
        Top = 50
        DataBinding.DataField = 'ReceivedBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 103
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 195
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '4 Order Confirmed'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 5
      object cxLabel23: TcxLabel
        Left = 11
        Top = 24
        Caption = 'Order Confirmed'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtConfirmedDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'ConfirmedDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtConfirmedDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel24: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtConfirmedBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'ConfirmedBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
    object pnlOrderPaid: TJvCaptionPanel
      Left = 1
      Top = 391
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '7 Order Paid'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 6
      object cxLabel25: TcxLabel
        Left = 71
        Top = 24
        Caption = 'Paid'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtPaidDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'PaidDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtPaidDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel26: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtPaidBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'PaidBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
    object pnlOrderAccrued: TJvCaptionPanel
      Left = 1
      Top = 448
      Width = 550
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '8 Order Accrued'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 7
      object cxLabel27: TcxLabel
        Left = 52
        Top = 24
        Caption = 'Accrued'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 95
      end
      object edtAccruedDate: TcxDBDateEdit
        Left = 101
        Top = 23
        DataBinding.DataField = 'AccruedDate'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        Properties.OnChange = edtAccruedDatePropertiesChange
        TabOrder = 1
        Width = 121
      end
      object cxLabel28: TcxLabel
        Left = 247
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 263
      end
      object edtAccruedBy: TcxDBTextEdit
        Left = 269
        Top = 23
        DataBinding.DataField = 'AccruedBy'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 103
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1184
    Height = 607
    Align = alClient
    TabOrder = 2
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1182
      Height = 140
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'PO / Job Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel1: TcxLabel
        Left = 23
        Top = 24
        Caption = 'Vendor'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 61
      end
      object edtVendor: TcxDBTextEdit
        Left = 67
        Top = 23
        DataBinding.DataField = 'Vendor'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 200
      end
      object cxLabel2: TcxLabel
        Left = 32
        Top = 51
        Caption = 'PO #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 61
      end
      object edtPONumber: TcxDBTextEdit
        Left = 67
        Top = 50
        DataBinding.DataField = 'PONumber'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 100
      end
      object cxLabel3: TcxLabel
        Left = 29
        Top = 78
        Caption = 'Job #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 61
      end
      object edtJobNumPart: TcxDBTextEdit
        Left = 67
        Top = 77
        DataBinding.DataField = 'JobNumPart'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 100
      end
      object cxLabel4: TcxLabel
        Left = 10
        Top = 105
        Caption = 'Job Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 61
      end
      object edtJobName: TcxDBTextEdit
        Left = 67
        Top = 104
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 200
      end
      object cxLabel5: TcxLabel
        Left = 325
        Top = 24
        Caption = 'Mfg Start'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 374
      end
      object edtMfgStart: TcxDBDateEdit
        Left = 380
        Top = 23
        DataBinding.DataField = 'Mfg_Start'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 90
      end
      object cxLabel6: TcxLabel
        Left = 291
        Top = 51
        Caption = 'Committed Delv.'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 374
      end
      object edtCommittedDeliveryDate: TcxDBDateEdit
        Left = 380
        Top = 50
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsPOHeader
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 90
      end
      object edtFreightCost: TcxDBCurrencyEdit
        Left = 552
        Top = 23
        DataBinding.DataField = 'FreightCost'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        TabOrder = 12
        Width = 121
      end
      object cxLabel7: TcxLabel
        Left = 508
        Top = 24
        Caption = 'Freight'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 13
        AnchorX = 546
      end
      object cxLabel8: TcxLabel
        Left = 524
        Top = 51
        Caption = 'Tax'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 14
        AnchorX = 546
      end
      object edtTaxAmount: TcxDBCurrencyEdit
        Left = 552
        Top = 50
        DataBinding.DataField = 'TaxAmount'
        DataBinding.DataSource = dsPOHeader
        Properties.Alignment.Horz = taCenter
        TabOrder = 15
        Width = 121
      end
      object cxLabel9: TcxLabel
        Left = 504
        Top = 78
        Caption = 'Material'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 16
        AnchorX = 546
      end
      object cxLabel10: TcxLabel
        Left = 513
        Top = 105
        Caption = 'Total'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 18
        AnchorX = 546
      end
      object edtMaterial: TcxCurrencyEdit
        Left = 552
        Top = 77
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 121
      end
      object edtTotal: TcxCurrencyEdit
        Left = 552
        Top = 104
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        StyleDisabled.TextStyle = [fsBold]
        TabOrder = 19
        Width = 121
      end
    end
    object pnlCabinetPurchaseOrders: TJvCaptionPanel
      Left = 1
      Top = 141
      Width = 1182
      Height = 465
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'PO Items'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdItems: TcxGrid
        Left = 1
        Top = 24
        Width = 1174
        Height = 434
        Align = alClient
        TabOrder = 0
        object tvItems: TcxGridDBTableView
          OnEditing = tvItemsEditing
          DataController.DataSource = dsPOItems
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvItemsPartNumber
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Position = spFooter
              Column = tvItemsQty
            end
            item
              Format = '$,0.00;($,0.00)'
              Kind = skSum
              Column = tvItemsExtCost
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvItemsPartNumber
            end
            item
              Format = ',0.00;(,0.00)'
              Kind = skSum
              Column = tvItemsQty
            end
            item
              Format = '$,0.00;($,0.00)'
              Kind = skSum
              Column = tvItemsExtCost
            end>
          Filtering.ColumnFilteredItemsList = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmCabinetPurchaseOrders.styOddRow
          OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
          object tvItemsID: TcxGridDBColumn
            Caption = 'Item ID'
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvItemsPOHeaderID: TcxGridDBColumn
            Caption = 'Header ID'
            DataBinding.FieldName = 'POHeaderID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvItemsPartNumber: TcxGridDBColumn
            Caption = 'Part #'
            DataBinding.FieldName = 'PartNumber'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvItemsQty: TcxGridDBColumn
            DataBinding.FieldName = 'Qty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvItemsQtyEnteredBy: TcxGridDBColumn
            Caption = 'Qty Entered By'
            DataBinding.FieldName = 'QtyEnteredBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 62
          end
          object tvItemsQtyEnteredDate: TcxGridDBColumn
            Caption = 'Qty Entered Date'
            DataBinding.FieldName = 'QtyEnteredDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yyyy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvItemsProductDescription: TcxGridDBColumn
            Caption = 'Item Description'
            DataBinding.FieldName = 'ProductDescription'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 250
          end
          object tvItemsMaterial: TcxGridDBColumn
            DataBinding.FieldName = 'Material'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvItemsCost: TcxGridDBColumn
            Caption = 'Item Price'
            DataBinding.FieldName = 'Cost'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvItemsExtCost: TcxGridDBColumn
            Caption = 'Total Price'
            DataBinding.FieldName = 'TotalPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvItemsReceivedQty: TcxGridDBColumn
            Caption = 'Received Qty'
            DataBinding.FieldName = 'ReceivedQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvItemsReceivedBy: TcxGridDBColumn
            Caption = 'Received By'
            DataBinding.FieldName = 'ReceivedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvItemsReceivedDate: TcxGridDBColumn
            Caption = 'Item Received Date'
            DataBinding.FieldName = 'ReceivedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yyyy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvItemsShippedToCustomerBy: TcxGridDBColumn
            Caption = 'Item Shipped To Customer By'
            DataBinding.FieldName = 'ShippedToCustomerBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvItemsShippedToCustomerDate: TcxGridDBColumn
            Caption = 'Item Shipped To Customer'
            DataBinding.FieldName = 'ShippedToCustomerDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yyyy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvItemsAccruedBy: TcxGridDBColumn
            Caption = 'Accrued By'
            DataBinding.FieldName = 'AccruedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvItemsAccruedDate: TcxGridDBColumn
            Caption = 'Accrued Date'
            DataBinding.FieldName = 'AccruedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yyyy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvItemsPaidBy: TcxGridDBColumn
            Caption = 'Paid By'
            DataBinding.FieldName = 'PaidBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvItemsPaidDate: TcxGridDBColumn
            Caption = 'Item Paid Date'
            DataBinding.FieldName = 'PaidDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yyyy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvItems: TcxGridLevel
          GridView = tvItems
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmCabinetPurchaseOrders.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 432
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
  end
  object dsPOItems: TDataSource
    DataSet = datPOItems
    Left = 264
    Top = 408
  end
  object datPOItems: TFDQuery
    AfterOpen = datPOItemsAfterOpen
    BeforePost = datPOItemsBeforePost
    AfterPost = datPOItemsAfterPost
    OnCalcFields = datPOItemsCalcFields
    CachedUpdates = True
    Aggregates = <
      item
        Name = 'TotalQty'
        Expression = 'SUM(Qty * Cost)'
        Active = True
      end>
    AggregatesActive = True
    Connection = dmCabinetPurchaseOrders.conMPCS
    SQL.Strings = (
      'SELECT POI.ID'
      #9',POI.POHeaderID'
      #9',POI.PartNumber'
      #9',POI.Qty'
      #9',POI.Cost'
      #9',POI.ExtCost'
      #9',POI.CreatedBy'
      #9',POI.CreatedDate'
      #9',POI.QtyEnteredBy'
      #9',POI.QtyEnteredDate'
      #9',POI.ReceivedQty'
      #9',POI.ReceivedBy'
      #9',POI.ReceivedDate'
      #9',POI.ShippedToCustomerBy'
      #9',POI.ShippedToCustomerDate'
      #9',POI.AccruedBy'
      #9',POI.AccruedDate'
      #9',POI.PaidBy'
      #9',POI.PaidDate'
      #9',P.ProductDescription'
      #9',P.ProductName'
      #9',HF.Description AS Material'
      'FROM POItems POI'
      #9'INNER JOIN POHeaders POH ON POH.ID = POI.POHeaderID'
      
        #9'INNER JOIN Hardware.dbo.SKUs SKU ON SKU.PartNumber = POI.PartNu' +
        'mber AND SKU.VendorID = POH.VendorID'
      
        #9'INNER JOIN Hardware.dbo.Products P ON P.ID = SKU.ProductID AND ' +
        'P.VendorID = POH.VendorID'
      
        #9'INNER JOIN Hardware.dbo.ProductFinishes F ON F.ProductID = P.ID' +
        ' AND F.HardwareFinishID = SKU.ProductFinishID'
      
        #9'INNER JOIN Hardware.dbo.HardwareFinishes HF ON HF.ID = F.Hardwa' +
        'reFinishID'
      
        '--'#9'INNER JOIN Hardware.dbo.ProductChoices PC ON PC.ID = SKU.Prod' +
        'uctChoiceID'
      
        '--'#9'INNER JOIN Hardware.dbo.HardwareTypes HT ON HT.ID = PC.Hardwa' +
        'reTypeID'
      'WHERE POI.POHeaderID = :HeaderID')
    Left = 192
    Top = 409
    ParamData = <
      item
        Name = 'HEADERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object datPOItemsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datPOItemsPOHeaderID: TIntegerField
      FieldName = 'POHeaderID'
      Origin = 'POHeaderID'
      Required = True
    end
    object datPOItemsPartNumber: TStringField
      FieldName = 'PartNumber'
      Origin = 'PartNumber'
      Required = True
      Size = 100
    end
    object datPOItemsQty: TBCDField
      FieldName = 'Qty'
      Origin = 'Qty'
      Precision = 18
    end
    object datPOItemsCost: TFMTBCDField
      FieldName = 'Cost'
      Origin = 'Cost'
      Precision = 18
      Size = 2
    end
    object datPOItemsCreatedBy: TStringField
      FieldName = 'CreatedBy'
      Origin = 'CreatedBy'
      Size = 50
    end
    object datPOItemsCreatedDate: TSQLTimeStampField
      FieldName = 'CreatedDate'
      Origin = 'CreatedDate'
    end
    object datPOItemsQtyEnteredBy: TStringField
      FieldName = 'QtyEnteredBy'
      Origin = 'QtyEnteredBy'
      Size = 50
    end
    object datPOItemsQtyEnteredDate: TSQLTimeStampField
      FieldName = 'QtyEnteredDate'
      Origin = 'QtyEnteredDate'
    end
    object datPOItemsReceivedQty: TBCDField
      FieldName = 'ReceivedQty'
      Origin = 'ReceivedQty'
      Precision = 18
    end
    object datPOItemsReceivedBy: TStringField
      FieldName = 'ReceivedBy'
      Origin = 'ReceivedBy'
      Size = 50
    end
    object datPOItemsReceivedDate: TSQLTimeStampField
      FieldName = 'ReceivedDate'
      Origin = 'ReceivedDate'
    end
    object datPOItemsShippedToCustomerBy: TStringField
      FieldName = 'ShippedToCustomerBy'
      Origin = 'ShippedToCustomerBy'
      Size = 50
    end
    object datPOItemsShippedToCustomerDate: TSQLTimeStampField
      FieldName = 'ShippedToCustomerDate'
      Origin = 'ShippedToCustomerDate'
    end
    object datPOItemsAccruedBy: TStringField
      FieldName = 'AccruedBy'
      Origin = 'AccruedBy'
      Size = 50
    end
    object datPOItemsAccruedDate: TSQLTimeStampField
      FieldName = 'AccruedDate'
      Origin = 'AccruedDate'
    end
    object datPOItemsPaidBy: TStringField
      FieldName = 'PaidBy'
      Origin = 'PaidBy'
      Size = 50
    end
    object datPOItemsPaidDate: TSQLTimeStampField
      FieldName = 'PaidDate'
      Origin = 'PaidDate'
    end
    object datPOItemsProductDescription: TStringField
      FieldName = 'ProductDescription'
      Origin = 'ProductDescription'
      Size = 2000
    end
    object datPOItemsProductName: TStringField
      FieldName = 'ProductName'
      Origin = 'ProductName'
      Size = 300
    end
    object datPOItemsMaterial: TStringField
      FieldName = 'Material'
      Origin = 'Material'
      Size = 300
    end
    object datPOItemsTotalPrice: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'TotalPrice'
    end
    object datPOItemsTotalQty: TAggregateField
      FieldName = 'TotalQty'
      DisplayName = ''
    end
  end
  object datPOHeader: TFDQuery
    AfterPost = datPOHeaderAfterPost
    Connection = dmCabinetPurchaseOrders.conMPCS
    SQL.Strings = (
      'SELECT POH.ID'
      #9',POH.VendorID'
      #9',POH.JobID'
      #9',POH.PONumber'
      #9',POH.FreightCost'
      #9',POH.TaxAmount'
      #9',POH.CreatedBy'
      #9',POH.CreatedDate'
      #9',POH.ReadyBy'
      #9',POH.ReadyDate'
      #9',POH.SentBy'
      #9',POH.SentDate'
      #9',POH.ConfirmedBy'
      #9',POH.ConfirmedDate'
      #9',POH.ExpectedReceivedBy'
      #9',POH.ExpectedReceivedDate'
      #9',POH.ReceivedBy'
      #9',POH.ReceivedDate'
      #9',POH.DeliveredBy'
      #9',POH.DeliveredDate'
      #9',POH.PaidBy'
      #9',POH.PaidDate'
      #9',POH.AccruedBy'
      #9',POH.AccruedDate'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Job_Name'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',V.CompanyName AS Vendor'
      'FROM POHeaders POH'
      #9'INNER JOIN PCJobData JD ON JD.ID = POH.JobID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = POH.VendorID '
      'WHERE POH.ID = :HeaderID'
      '')
    Left = 224
    Top = 89
    ParamData = <
      item
        Name = 'HEADERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsPOHeader: TDataSource
    DataSet = datPOHeader
    Left = 256
    Top = 89
  end
  object dxComponentPrinter1: TdxComponentPrinter
    Version = 0
    Left = 464
    Top = 1
    PixelsPerInch = 96
  end
end
