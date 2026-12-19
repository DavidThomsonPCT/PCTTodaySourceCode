object frmAccountingDataEntry: TfrmAccountingDataEntry
  Left = 1247
  Top = 134
  Caption = 'Accounting Data Entry Form'
  ClientHeight = 865
  ClientWidth = 904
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
    Width = 904
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 139
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmAccounting.imgList
      TabOrder = 0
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
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnContacts: TToolButton
        Left = 98
        Top = 0
        Hint = 'Job Contacts'
        Caption = 'Contacts'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnContactsClick
      end
    end
    object btnPayments: TcxButton
      Left = 186
      Top = 9
      Width = 95
      Height = 25
      Caption = 'Payments'
      TabOrder = 1
      OnClick = btnPaymentsClick
    end
    object btnJobInput: TcxButton
      Left = 302
      Top = 9
      Width = 95
      Height = 25
      Caption = 'Job Input Form'
      TabOrder = 2
      OnClick = btnJobInputClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 904
    Height = 192
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblJobnum: TcxLabel
      Left = 50
      Top = 30
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 88
      Top = 29
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 70
    end
    object lblPart: TcxLabel
      Left = 166
      Top = 30
      Caption = 'Part'
      TabOrder = 2
    end
    object lblSalesRep: TcxLabel
      Left = 244
      Top = 30
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 301
      Top = 29
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 37
    end
    object lblContractor: TcxLabel
      Left = 26
      Top = 57
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 88
      Top = 56
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 31
      Top = 84
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 7
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 88
      Top = 83
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 250
    end
    object lblJobLocation: TcxLabel
      Left = 15
      Top = 111
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 9
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 88
      Top = 110
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 250
    end
    object edPart: TcxDBTextEdit
      Left = 196
      Top = 29
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 40
    end
    object grdPLSummary: TcxGrid
      Left = 492
      Top = 18
      Width = 398
      Height = 166
      TabOrder = 12
      object tvPLSummary: TcxGridDBTableView
        DataController.DataModeController.GridMode = True
        DataController.DataSource = dsProductLineSummary
        DataController.KeyFieldNames = 'JobID'
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnHorzSizing = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.HideFocusRectOnExit = False
        OptionsSelection.HideSelection = True
        OptionsView.ScrollBars = ssNone
        OptionsView.ExpandButtonsForEmptyDetails = False
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvPLSummaryJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPLSummaryProductLineID: TcxGridDBColumn
          Caption = 'Product LineID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPLSummaryProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
          Width = 100
        end
        object tvPLSummarySortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          VisibleForCustomization = False
          Width = 55
        end
        object tvPLSummaryProductSalesRep: TcxGridDBColumn
          Caption = 'Reps'
          DataBinding.FieldName = 'ProductSalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPLSummaryStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPLSummaryStageAmount: TcxGridDBColumn
          Caption = 'Stage Amount'
          DataBinding.FieldName = 'StageAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPLSummaryStage: TcxGridDBColumn
          Caption = 'Current Stage'
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
          Caption = 'Cmitd Delv'
          DataBinding.FieldName = 'CommittedDeliveryDate'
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
  object grdFollowUp: TcxGrid
    Left = 0
    Top = 987
    Width = 904
    Height = 33
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvFollowUp: TcxGridDBTableView
      OnEditing = tvFollowUpEditing
      OnEditKeyDown = tvFollowUpEditKeyDown
      DataController.DataSource = dsFollowUp
      DataController.DetailKeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      NewItemRow.InfoText = 'Click here to add a new follow-up note'
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmAccounting.styOddRow
      OnColumnHeaderClick = tvFollowUpColumnHeaderClick
      object tvFollowUpdatelogged: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        SortIndex = 0
        SortOrder = soDescending
        Width = 75
      end
      object tvFollowUpuserlogged: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object tvFollowUpContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFollowUpwhy: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 325
      end
      object tvFollowUpchangeto: TcxGridDBColumn
        Caption = 'Follow-Up Date'
        DataBinding.FieldName = 'FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvFollowUp: TcxGridLevel
      GridView = tvFollowUp
    end
  end
  object pnlProductLine: TJvCaptionPanel
    Left = 0
    Top = 677
    Width = 904
    Height = 310
    Align = alTop
    Buttons = []
    Caption = 'Accounting'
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
    object Label8: TLabel
      Left = 3
      Top = 67
      Width = 83
      Height = 13
      Alignment = taRightJustify
      Caption = 'Deposit Received'
      WordWrap = True
    end
    object Label9: TLabel
      Left = 10
      Top = 103
      Width = 76
      Height = 13
      Caption = 'Deposit Amount'
    end
    object Label12: TLabel
      Left = 6
      Top = 31
      Width = 80
      Height = 13
      Alignment = taRightJustify
      Caption = 'Deposit Invoiced'
    end
    object Label13: TLabel
      Left = 665
      Top = 93
      Width = 125
      Height = 13
      Caption = 'Delivery/Install Comments'
    end
    object Label10: TLabel
      Left = 240
      Top = 31
      Width = 53
      Height = 13
      Alignment = taCenter
      Caption = 'PreBill Sent'
    end
    object Label11: TLabel
      Left = 233
      Top = 67
      Width = 60
      Height = 13
      Caption = 'Final Invoice'
    end
    object Label14: TLabel
      Left = 201
      Top = 103
      Width = 92
      Height = 13
      Caption = 'Closed By Payment'
    end
    object lbPreLien: TLabel
      Left = 26
      Top = 139
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = 'PreLien Sent'
    end
    object Label3: TLabel
      Left = 416
      Top = 31
      Width = 22
      Height = 13
      Alignment = taCenter
      Caption = 'COD'
    end
    object Label16: TLabel
      Left = 422
      Top = 92
      Width = 90
      Height = 13
      Caption = 'General Comments'
    end
    object Label19: TLabel
      Left = 569
      Top = 39
      Width = 108
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total Finalized Amount'
    end
    object Label20: TLabel
      Left = 588
      Top = 66
      Width = 89
      Height = 13
      Alignment = taRightJustify
      Caption = 'Remaining Balance'
    end
    object Label23: TLabel
      Left = 718
      Top = 20
      Width = 17
      Height = 13
      Alignment = taCenter
      Caption = 'Job'
    end
    object Label24: TLabel
      Left = 802
      Top = 20
      Width = 34
      Height = 13
      Alignment = taCenter
      Caption = 'Project'
    end
    object edtPLDepositReceived: TcxDBDateEdit
      Left = 92
      Top = 64
      DataBinding.DataField = 'Deposit_Received'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 1
      Width = 100
    end
    object edtPLDepsoitAmount: TcxDBCurrencyEdit
      Left = 92
      Top = 100
      DataBinding.DataField = 'Deposit_Amount'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      Width = 100
    end
    object edtPLDepositInvoiced: TcxDBDateEdit
      Left = 92
      Top = 28
      DataBinding.DataField = 'Deposit_Invoiced'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 0
      Width = 100
    end
    object edtPLDeliveryInstallComments: TcxDBMemo
      Left = 665
      Top = 111
      DataBinding.DataField = 'DeliveryInstall_Comments'
      DataBinding.DataSource = dsProductLine
      Properties.ScrollBars = ssVertical
      TabOrder = 9
      Height = 49
      Width = 200
    end
    object edtPLPreBillSent: TcxDBDateEdit
      Left = 299
      Top = 28
      DataBinding.DataField = 'PreBill_Sent'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.InputKind = ikStandard
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.ValidateOnEnter = False
      TabOrder = 4
      Width = 100
    end
    object edtPLFinalInvoice: TcxDBDateEdit
      Left = 299
      Top = 64
      DataBinding.DataField = 'Final_Invoice'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 5
      Width = 100
    end
    object edtPLClosedByPayment: TcxDBDateEdit
      Left = 299
      Top = 100
      DataBinding.DataField = 'Closed_By_Payment'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 6
      Width = 100
    end
    object cxLabel1: TcxLabel
      Left = 207
      Top = 137
      Caption = 'Closed By'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 10
      Width = 51
      AnchorX = 258
    end
    object edtPLClosedByPaymentUser: TcxDBTextEdit
      Left = 264
      Top = 136
      DataBinding.DataField = 'ClosedByPaymentUser'
      DataBinding.DataSource = dsProductLine
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 68
    end
    object edtPLPreLien: TcxDBDateEdit
      Left = 92
      Top = 136
      DataBinding.DataField = 'PreLien_Sent'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 3
      OnKeyDown = edPreLienSentKeyDown
      Width = 100
    end
    object edtCOD: TcxDBCurrencyEdit
      Left = 444
      Top = 28
      DataBinding.DataField = 'COD'
      DataBinding.DataSource = dsProductLine
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 100
    end
    object mPLComments: TcxDBMemo
      Left = 422
      Top = 111
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsCabinets
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 49
      Width = 200
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 683
      Top = 36
      DataBinding.DataField = 'FinalizedAmount'
      DataBinding.DataSource = dsFinalizedProductLine
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 88
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 683
      Top = 63
      DataBinding.DataField = 'RemainingBalance'
      DataBinding.DataSource = dsFinalizedProductLine
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 88
    end
    object edtPLClosedByPaymentDate: TcxDBDateEdit
      Left = 338
      Top = 136
      DataBinding.DataField = 'ClosedByPaymentDate'
      DataBinding.DataSource = dsProductLine
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 70
    end
    object cxDBCurrencyEdit5: TcxDBCurrencyEdit
      Left = 777
      Top = 36
      DataBinding.DataField = 'FinalizedAmount'
      DataBinding.DataSource = dsFinalizedProject
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 88
    end
    object cxDBCurrencyEdit6: TcxDBCurrencyEdit
      Left = 777
      Top = 63
      DataBinding.DataField = 'RemainingBalance'
      DataBinding.DataSource = dsFinalizedProject
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 88
    end
  end
  object plCabinets: TJvCaptionPanel
    Left = 0
    Top = 367
    Width = 904
    Height = 310
    Align = alTop
    Buttons = []
    Caption = 'Accounting'
    CaptionColor = clSkyBlue
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object Label2: TLabel
      Left = 10
      Top = 21
      Width = 76
      Height = 39
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Design Deposit Received'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 12
      Top = 50
      Width = 74
      Height = 26
      Alignment = taRightJustify
      Caption = 'Design Deposit Amount'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 3
      Top = 81
      Width = 83
      Height = 26
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Deposit Invoiced'
      WordWrap = True
    end
    object lblDepositReceived: TLabel
      Left = 3
      Top = 108
      Width = 83
      Height = 13
      Alignment = taRightJustify
      Caption = 'Deposit Received'
      WordWrap = True
    end
    object Label7: TLabel
      Left = 10
      Top = 135
      Width = 76
      Height = 13
      Caption = 'Deposit Amount'
    end
    object lblPreLienSent: TLabel
      Left = 230
      Top = 27
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = 'PreLien Sent'
    end
    object lblPreBillSent: TLabel
      Left = 237
      Top = 55
      Width = 53
      Height = 13
      Alignment = taCenter
      Caption = 'PreBill Sent'
    end
    object lblFinalInvoice: TLabel
      Left = 230
      Top = 81
      Width = 60
      Height = 13
      Caption = 'Final Invoice'
    end
    object lblClosedByPayment: TLabel
      Left = 198
      Top = 108
      Width = 92
      Height = 13
      Caption = 'Closed By Payment'
    end
    object Label5: TLabel
      Left = 416
      Top = 27
      Width = 22
      Height = 13
      Alignment = taCenter
      Caption = 'COD'
    end
    object lblComments: TLabel
      Left = 665
      Top = 90
      Width = 92
      Height = 13
      Caption = 'Delivery Comments'
    end
    object Label4: TLabel
      Left = 422
      Top = 90
      Width = 90
      Height = 13
      Caption = 'General Comments'
    end
    object Label17: TLabel
      Left = 572
      Top = 37
      Width = 108
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total Finalized Amount'
    end
    object Label18: TLabel
      Left = 591
      Top = 64
      Width = 89
      Height = 13
      Alignment = taRightJustify
      Caption = 'Remaining Balance'
    end
    object Label21: TLabel
      Left = 721
      Top = 19
      Width = 17
      Height = 13
      Alignment = taCenter
      Caption = 'Job'
    end
    object Label22: TLabel
      Left = 805
      Top = 19
      Width = 34
      Height = 13
      Alignment = taCenter
      Caption = 'Project'
    end
    object edDesignDepositReceived: TcxDBDateEdit
      Left = 92
      Top = 24
      DataBinding.DataField = 'Design_Deposit_Received'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edDesignDepositAmount: TcxDBCurrencyEdit
      Left = 92
      Top = 51
      DataBinding.DataField = 'Design_Deposit_Amount'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edDepositInvoiced: TcxDBDateEdit
      Left = 92
      Top = 78
      DataBinding.DataField = 'Deposit_Invoiced'
      DataBinding.DataSource = dsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 2
      Width = 100
    end
    object edDepositReceived: TcxDBDateEdit
      Left = 92
      Top = 105
      DataBinding.DataField = 'Deposit_Received'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edDepositAmount: TcxDBCurrencyEdit
      Left = 92
      Top = 132
      DataBinding.DataField = 'Deposit_Amount'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
    object edPreLienSent: TcxDBDateEdit
      Left = 296
      Top = 24
      DataBinding.DataField = 'PreLien_Sent'
      DataBinding.DataSource = dsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 5
      OnKeyDown = edPreLienSentKeyDown
      Width = 100
    end
    object edPreBillSent: TcxDBDateEdit
      Left = 296
      Top = 51
      DataBinding.DataField = 'PreBill_Sent'
      DataBinding.DataSource = dsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.InputKind = ikStandard
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.ValidateOnEnter = False
      TabOrder = 6
      Width = 100
    end
    object edFinalInvoice: TcxDBDateEdit
      Left = 296
      Top = 78
      DataBinding.DataField = 'Final_Invoice'
      DataBinding.DataSource = dsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 7
      Width = 100
    end
    object edClosedByPayment: TcxDBDateEdit
      Left = 296
      Top = 105
      DataBinding.DataField = 'Closed_By_Payment'
      DataBinding.DataSource = dsCabinets
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object memComments: TcxDBMemo
      Left = 665
      Top = 105
      DataBinding.DataField = 'Delivery_Comments'
      DataBinding.DataSource = dsCabinets
      Properties.ScrollBars = ssVertical
      TabOrder = 10
      Height = 48
      Width = 200
    end
    object cxLabel23: TcxLabel
      Left = 198
      Top = 133
      Caption = 'Closed By'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 11
      Width = 51
      AnchorX = 249
    end
    object edClosedByPaymentUser: TcxDBTextEdit
      Left = 252
      Top = 132
      DataBinding.DataField = 'ClosedByPaymentUser'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 68
    end
    object grdPayments: TcxGrid
      Left = 1
      Top = 169
      Width = 896
      Height = 134
      Align = alBottom
      TabOrder = 13
      object tvPayments: TcxGridDBTableView
        OnEditing = tvPaymentsEditing
        DataController.DataSource = dsPayments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPaymentsJobNum
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvPaymentsAmount
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvPaymentsJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPaymentsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPaymentsProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPaymentsProductLineStylesGetContentStyle
          Width = 150
        end
        object tvPaymentsReceived: TcxGridDBColumn
          DataBinding.FieldName = 'Received'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPaymentsAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPaymentsApplication: TcxGridDBColumn
          DataBinding.FieldName = 'Application'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvPaymentsMethod: TcxGridDBColumn
          Caption = 'Payment Method'
          DataBinding.FieldName = 'Method'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
      end
      object lvPayments: TcxGridLevel
        GridView = tvPayments
      end
    end
    object edttrCKatDel: TcxDBCurrencyEdit
      Left = 444
      Top = 24
      DataBinding.DataField = 'tr_CKatDel'
      DataBinding.DataSource = dsCabinets
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 100
    end
    object mCabComments: TcxDBMemo
      Left = 422
      Top = 105
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsCabinets
      Properties.ScrollBars = ssVertical
      TabOrder = 14
      Height = 48
      Width = 200
    end
    object edtFinalizedAmount: TcxDBCurrencyEdit
      Left = 686
      Top = 34
      DataBinding.DataField = 'FinalizedAmount'
      DataBinding.DataSource = dsFinalizedProductLine
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 88
    end
    object edtRemainingBalance: TcxDBCurrencyEdit
      Left = 686
      Top = 61
      DataBinding.DataField = 'RemainingBalance'
      DataBinding.DataSource = dsFinalizedProductLine
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 88
    end
    object edClosedByPaymentDate: TcxDBDateEdit
      Left = 326
      Top = 132
      DataBinding.DataField = 'ClosedByPaymentDate'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 70
    end
    object cxDBCurrencyEdit3: TcxDBCurrencyEdit
      Left = 777
      Top = 34
      DataBinding.DataField = 'FinalizedAmount'
      DataBinding.DataSource = dsFinalizedProject
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 88
    end
    object cxDBCurrencyEdit4: TcxDBCurrencyEdit
      Left = 777
      Top = 61
      DataBinding.DataField = 'RemainingBalance'
      DataBinding.DataSource = dsFinalizedProject
      PopupMenu = pmFinalized
      Properties.Alignment.Horz = taCenter
      Properties.EditFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 88
    end
  end
  object pnlProductLines: TJvCaptionPanel
    Left = 0
    Top = 233
    Width = 904
    Height = 134
    Align = alTop
    Buttons = []
    Caption = 'Cabinet/Appliance/Solid Surface Information'
    CaptionColor = clSkyBlue
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object lblSalesDate: TLabel
      Left = 35
      Top = 28
      Width = 51
      Height = 13
      Caption = 'Sales Date'
    end
    object lblSalesAmount: TLabel
      Left = 21
      Top = 55
      Width = 65
      Height = 13
      Caption = 'Sales Amount'
    end
    object lblSalesLF: TLabel
      Left = 47
      Top = 82
      Width = 39
      Height = 13
      Caption = 'Sales LF'
    end
    object lblFinalDate: TLabel
      Left = 318
      Top = 28
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 304
      Top = 55
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 330
      Top = 82
      Width = 55
      Height = 13
      Caption = 'Finalized LF'
    end
    object Label40: TLabel
      Left = 598
      Top = 55
      Width = 96
      Height = 13
      Alignment = taRightJustify
      Caption = 'Planned Install Date'
    end
    object Label41: TLabel
      Left = 665
      Top = 82
      Width = 29
      Height = 13
      Caption = 'Terms'
    end
    object lbApplianceCredit: TLabel
      Left = 310
      Top = 82
      Width = 78
      Height = 13
      Caption = 'Appliance Credit'
      Visible = False
    end
    object lbContractAmount: TLabel
      Left = 205
      Top = 109
      Width = 82
      Height = 13
      Caption = 'Contract Amount'
      Visible = False
    end
    object Label15: TLabel
      Left = 630
      Top = 28
      Width = 64
      Height = 13
      Caption = 'Shipped Date'
    end
    object edSalesDate: TcxDBDateEdit
      Left = 92
      Top = 25
      TabStop = False
      DataBinding.DataField = 'Approved_Sales'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edSalesAmount: TcxDBCurrencyEdit
      Left = 92
      Top = 52
      TabStop = False
      DataBinding.DataField = 'Sales_Amount'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edSalesLF: TcxDBTextEdit
      Left = 92
      Top = 79
      TabStop = False
      DataBinding.DataField = 'LF_SIZE'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 394
      Top = 25
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 394
      Top = 52
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
    object edFinalizedLF: TcxDBTextEdit
      Left = 394
      Top = 79
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 100
    end
    object edInstalled: TcxDBDateEdit
      Left = 700
      Top = 52
      TabStop = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 100
    end
    object cbBillingTerms: TcxDBComboBox
      Left = 700
      Top = 79
      DataBinding.DataField = 'BillingTerms'
      DataBinding.DataSource = dsContractor
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Credit Hold'
        'Net 30'
        'Net 45'
        'No Terms'
        'Special Terms')
      Properties.ReadOnly = True
      Properties.Sorted = True
      TabOrder = 7
      OnEnter = cbBillingTermsEnter
      Width = 100
    end
    object edAppDiscountAmount: TcxDBCurrencyEdit
      Left = 394
      Top = 79
      TabStop = False
      DataBinding.DataField = 'DiscountAmount'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Visible = False
      Width = 100
    end
    object edContractAmount: TcxDBCurrencyEdit
      Left = 296
      Top = 106
      TabStop = False
      DataBinding.DataField = 'ContractAmount'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Visible = False
      Width = 100
    end
    object edtShipped: TcxDBDateEdit
      Left = 700
      Top = 25
      TabStop = False
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dsCabinets
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 100
    end
    object ckRetention: TcxDBCheckBox
      Left = 645
      Top = 106
      BiDiMode = bdRightToLeft
      Caption = 'Retension'
      DataBinding.DataField = 'Retention'
      DataBinding.DataSource = dsContractor
      ParentBiDiMode = False
      Properties.Alignment = taLeftJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 11
    end
  end
  object datAppliance: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datApplianceBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM Appliance_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 162
    Top = 728
  end
  object dsProductLine: TDataSource
    DataSet = datCounterTop
    Left = 274
    Top = 128
  end
  object datCounterTop: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datCounterTopBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM CounterTop_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 109
    Top = 120
  end
  object qryJobInfo: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamo' +
      'unt'#13#10#9',CTL.LFbid'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.L' +
      'F_SIZE'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.' +
      'LF_Size_Final'#13#10#9',JD.Shipped'#13#10#9',JD.Planned_Install_Date'#13#10#9',C.Name' +
      ' AS Contractor'#13#10#9',JD.ContractorID'#13#10#9',JD.ProjectID'#13#10#9',PJS.Install' +
      'CompleteDate'#13#10#9',JD.Committed_CabInstall'#13#10'FROM PCJobData JD '#13#10#9'IN' +
      'NER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JO' +
      'IN Contractor C ON C.ID = JD.ContractorID '#13#10#9'LEFT OUTER JOIN Pro' +
      'ductJobSchedule PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.' +
      'ProjectID AND PJS.ProductLineID = :ProductLineID'#13#10'WHERE JD.ID = ' +
      ':JobID'
    Parameters = <
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 1
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4049400000c
      end>
    Left = 376
    Top = 71
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 416
    Top = 71
  end
  object datCabinets: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datCabinetsAfterOpen
    BeforePost = datCabinetsBeforePost
    AfterPost = datCabinetsAfterOpen
    CommandText = 
      'SELECT'#13#10#9' JD.ID'#13#10#9',JD.Design_Deposit_Received'#13#10#9',JD.Design_Depos' +
      'it_Amount'#13#10#9',JD.Deposit_Invoiced'#13#10#9',JD.Deposit_Received'#13#10#9',JD.De' +
      'posit_Amount'#13#10#9',JD.PreLien_Sent'#13#10#9',JD.PreBill_Sent'#13#10#9',JD.Final_I' +
      'nvoice'#13#10#9',JD.Closed_By_Payment'#13#10#9',JD.ClosedByPaymentUser'#13#10#9',JD.C' +
      'losedByPaymentDate'#13#10#9',JD.In_Collections'#13#10#9',JD.tr_CKatDel'#13#10#9',JD.C' +
      'omments'#13#10#9',JD.Delivery_Comments'#13#10#9',JD.InstallComments'#13#10#9',JD.Fina' +
      'lized_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.Shipped'#13#10#9',JD.Com' +
      'mitted_Delivery_Date'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',' +
      'JD.LF_SIZE'#13#10#9',JD.LF_Size_Final'#13#10#9',AJ.DiscountAmount'#13#10#9',JD.Finali' +
      'zed_Sales_Amount - ISNULL(AJ.DiscountAmount,0) AS ContractAmount' +
      #13#10#9',PJS.InstallCompleteDate'#13#10#9',JD.Committed_CabInstall'#13#10#9',JD.Pla' +
      'nned_Install_Date'#13#10'FROM PCJobData JD '#13#10#9'LEFT OUTER JOIN Applianc' +
      'e_Jobs AJ ON AJ.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ProductJobSchedu' +
      'le PJS ON PJS.JobID = JD.ID AND PJS.ProjectID = JD.ProjectID AND' +
      ' PJS.ProductLineID = :ProductLineID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3982230000c
      end>
    Left = 32
    Top = 176
  end
  object dsCabinets: TDataSource
    DataSet = datCabinets
    Left = 160
    Top = 200
  end
  object datFollowUp: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 'SELECT *'#13#10'FROM ChangeLog_Accounting'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '398223'
      end>
    Left = 120
    Top = 176
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 120
    Top = 200
  end
  object alDB: TActionList
    Images = dmAccounting.imgList
    OnUpdate = alDBUpdate
    Left = 484
    Top = 12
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
  object datContractor: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ContractorID, BillingTerms, ProductLine, Retention'#13#10'FROM ' +
      'ContractorProductLine C'#13#10'WHERE ContractorID = :ContractorID'#13#10#9'AN' +
      'D ProductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 632
    Top = 7
  end
  object dsContractor: TDataSource
    DataSet = datContractor
    Left = 664
    Top = 7
  end
  object datTile: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datTileBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM Tile_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 197
    Top = 728
  end
  object datDesign: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datDesignBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM Design_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 261
    Top = 728
  end
  object datWindow: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datWindowBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM Window_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 317
    Top = 728
  end
  object datWood: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datTileBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM Wood_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 229
    Top = 728
  end
  object datCarpet: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datApplianceAfterOpen
    BeforePost = datTileBeforePost
    AfterPost = datApplianceAfterOpen
    CommandText = 'SELECT *'#13#10'FROM Carpet_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398223
      end>
    Left = 285
    Top = 728
  end
  object qryJobSchedule: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobID, ProjectID, ProductLineID, InstallCompleteDate '#13#10'FR' +
      'OM ProductJobSchedule '#13#10'WHERE JobID = :JobID'#13#10#9'AND ProjectID = :' +
      'ProjectID'#13#10#9'AND ProductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 128
    Top = 440
  end
  object dsJobSchedule: TDataSource
    DataSet = qryJobSchedule
    Left = 176
    Top = 440
  end
  object updTerms: TADOCommand
    CommandText = 'UPDATE Contractor SET Billing_Terms = :Terms '#13#10'WHERE ID = :ID '
    Connection = dmAccounting.dbMPCS
    Parameters = <
      item
        Name = 'Terms'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 25
        Value = Null
      end
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 424
    Top = 155
  end
  object qryPayments: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'P.JobNum'#13#10#9',P.Part'#13#10#9',PL.ProductLine'#13#10#9',H.Received'#13#10#9',' +
      'D.Amount'#13#10#9',A.Application'#13#10#9',P.ProductID'#13#10#9',P.ProductLineID'#13#10#9',H' +
      '.MethodID'#13#10#9',M.Method'#13#10'FROM CustomerPayments D'#13#10#9'INNER JOIN Cust' +
      'omerPayment H ON H.ID = D.PaymentID'#13#10#9'LEFT OUTER JOIN CustomerPa' +
      'ymentMethod M ON M.ID = H.MethodID'#13#10#9'LEFT OUTER JOIN CustomerPay' +
      'mentApplication A ON A.ID = D.ApplicationID'#13#10#9'INNER JOIN Product' +
      'Line PL ON PL.ID = D.ProductLineID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT' +
      ' '#13#10#9#9#9' P.ID AS ProductID'#13#10#9#9#9',P.JobNum'#13#10#9#9#9',P.Part'#13#10#9#9#9',P.Finali' +
      'zed_Sales_Amount AS FinalizedAmount'#13#10#9#9#9',S.CabinetJobStage AS Pr' +
      'oductStage'#13#10#9#9#9',1 AS ProductLineID'#13#10#9#9#9',P.Customer_Expected_Deli' +
      'very AS ScheduleDeliveryDate'#13#10#9#9#9',P.Planned_Install_Date AS Sche' +
      'duleInstallCompleteDate'#13#10#9#9#9',P.Shipped AS DeliveryDate'#13#10#9#9'FROM  ' +
      'PCJobData P '#13#10#9#9#9'INNER JOIN vCabinetStagewithIdx S ON S.ID = P.I' +
      'D'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'P.ID AS ProductID'#13#10#9#9#9',JD.JobNum'#13#10 +
      #9#9#9',JD.Part'#13#10#9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.Discount' +
      'Amount,0)) AS FinalizedAmount'#13#10#9#9#9',S.ApplianceStage AS ProductSt' +
      'age'#13#10#9#9#9',2 AS ProductLineID'#13#10#9#9#9',JS.MaterialDeliveryDate AS Sche' +
      'duleDeliveryDate'#13#10#9#9#9',JS.InstallCompleteDate AS ScheduleInstallC' +
      'ompleteDate'#13#10#9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'#13#10#9#9'F' +
      'ROM Appliance_Jobs P '#13#10#9#9#9'INNER JOIN vApplianceStage S ON S.ID =' +
      ' P.ID'#13#10#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD' +
      ' ON JD.ID = P.JobID '#13#10#9#9#9'LEFT OUTER JOIN ProductJobSchedule JS O' +
      'N JS.JobID = P.JobID AND JS.ProductLineID = 2'#13#10#9#9'UNION ALL'#13#10#9#9'SE' +
      'LECT '#13#10#9#9#9'P.ID AS ProductID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.Part'#13#10#9#9#9',(IS' +
      'NULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0)) AS Finali' +
      'zedAmount'#13#10#9#9#9',S.CounterTopStage AS ProductStage'#13#10#9#9#9',3 AS Produ' +
      'ctLineID'#13#10#9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryDate'#13#10#9 +
      #9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'#13#10#9#9#9',P.' +
      'DeliveryInstall_Complete AS DeliveryDate'#13#10#9#9'FROM CounterTop_Jobs' +
      ' P '#13#10#9#9#9'INNER JOIN vCounterTopStage S ON S.ID = P.ID'#13#10#9#9#9'INNER J' +
      'OIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID = P.Job' +
      'ID '#13#10#9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.Jo' +
      'bID AND JS.ProductLineID = 2'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'P.ID AS' +
      ' ProductID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.Part'#13#10#9#9#9',(ISNULL(P.Finalized_' +
      'Amount,0)-ISNULL(P.DiscountAmount,0)) AS FinalizedAmount'#13#10#9#9#9',S.' +
      'TileStage AS ProductStage'#13#10#9#9#9',5 AS ProductLineID'#13#10#9#9#9',JS.Materi' +
      'alDeliveryDate AS ScheduleDeliveryDate'#13#10#9#9#9',JS.InstallCompleteDa' +
      'te AS ScheduleInstallCompleteDate'#13#10#9#9#9',P.DeliveryInstall_Complet' +
      'e AS DeliveryDate'#13#10#9#9'FROM Tile_Jobs P '#13#10#9#9#9'INNER JOIN vTileStage' +
      ' S ON S.ID = P.ID'#13#10#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM P' +
      'CJobData) JD ON JD.ID = P.JobID '#13#10#9#9#9'LEFT OUTER JOIN ProductJobS' +
      'chedule JS ON JS.JobID = P.JobID AND JS.ProductLineID = 2'#13#10#9#9'UNI' +
      'ON ALL'#13#10#9#9'SELECT '#13#10#9#9#9'P.ID AS ProductID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.P' +
      'art'#13#10#9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0' +
      ')) AS FinalizedAmount'#13#10#9#9#9',S.WoodStage AS ProductStage'#13#10#9#9#9',6 AS' +
      ' ProductLineID'#13#10#9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliveryD' +
      'ate'#13#10#9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate'#13#10 +
      #9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'#13#10#9#9'FROM Wood_Jobs' +
      ' P '#13#10#9#9#9'INNER JOIN vWoodStage S ON S.ID = P.ID'#13#10#9#9#9'INNER JOIN (S' +
      'ELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID = P.JobID '#13#10#9 +
      #9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.JobID AN' +
      'D JS.ProductLineID = 2'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'P.ID AS Produ' +
      'ctID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.Part'#13#10#9#9#9',(ISNULL(P.Finalized_Amount' +
      ',0)-ISNULL(P.DiscountAmount,0)) AS FinalizedAmount'#13#10#9#9#9',S.Carpet' +
      'Stage AS ProductStage'#13#10#9#9#9',7 AS ProductLineID'#13#10#9#9#9',JS.MaterialDe' +
      'liveryDate AS ScheduleDeliveryDate'#13#10#9#9#9',JS.InstallCompleteDate A' +
      'S ScheduleInstallCompleteDate'#13#10#9#9#9',P.DeliveryInstall_Complete AS' +
      ' DeliveryDate'#13#10#9#9'FROM Carpet_Jobs P '#13#10#9#9#9'INNER JOIN vCarpetStage' +
      ' S ON S.ID = P.ID'#13#10#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM P' +
      'CJobData) JD ON JD.ID = P.JobID '#13#10#9#9#9'LEFT OUTER JOIN ProductJobS' +
      'chedule JS ON JS.JobID = P.JobID AND JS.ProductLineID = 2'#13#10#9#9'UNI' +
      'ON ALL'#13#10#9#9'SELECT '#13#10#9#9#9'P.ID AS ProductID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.P' +
      'art'#13#10#9#9#9',(ISNULL(P.Finalized_Amount,0)-ISNULL(P.DiscountAmount,0' +
      ')) AS FinalizedAmount'#13#10#9#9#9',S.WindowStage AS ProductStage'#13#10#9#9#9',8 ' +
      'AS ProductLineID'#13#10#9#9#9',JS.MaterialDeliveryDate AS ScheduleDeliver' +
      'yDate'#13#10#9#9#9',JS.InstallCompleteDate AS ScheduleInstallCompleteDate' +
      #13#10#9#9#9',P.DeliveryInstall_Complete AS DeliveryDate'#13#10#9#9'FROM Window_' +
      'Jobs P '#13#10#9#9#9'INNER JOIN vWindowStage S ON S.ID = P.ID'#13#10#9#9#9'INNER J' +
      'OIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID = P.Job' +
      'ID '#13#10#9#9#9'LEFT OUTER JOIN ProductJobSchedule JS ON JS.JobID = P.Jo' +
      'bID AND JS.ProductLineID = 2'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#13#10#9#9#9'P.ID AS' +
      ' ProductID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.Part'#13#10#9#9#9',(ISNULL(P.Finalized_' +
      'Amount,0)-ISNULL(P.DiscountAmount,0)) AS FinalizedAmount'#13#10#9#9#9',S.' +
      'DesignStage AS ProductStage'#13#10#9#9#9',9 AS ProductLineID'#13#10#9#9#9',JS.Mate' +
      'rialDeliveryDate AS ScheduleDeliveryDate'#13#10#9#9#9',JS.InstallComplete' +
      'Date AS ScheduleInstallCompleteDate'#13#10#9#9#9',P.DeliveryInstall_Compl' +
      'ete AS DeliveryDate'#13#10#9#9'FROM Design_Jobs P '#13#10#9#9#9'INNER JOIN vDesig' +
      'nStage S ON S.ID = P.ID'#13#10#9#9#9'INNER JOIN (SELECT ID, JobNum, Part ' +
      'FROM PCJobData) JD ON JD.ID = P.JobID '#13#10#9#9#9'LEFT OUTER JOIN Produ' +
      'ctJobSchedule JS ON JS.JobID = P.JobID AND JS.ProductLineID = 2'#13 +
      #10#9') P ON P.ProductID = D.ProductID AND P.ProductLineID = D.Produ' +
      'ctLineID'#13#10'WHERE P.ProductLineID = :ProductLineID AND P.ProductID' +
      ' = :ProductID'#13#10
    Parameters = <
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 5
      end
      item
        Name = 'ProductID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4750000c
      end>
    Left = 296
    Top = 427
  end
  object dsPayments: TDataSource
    DataSet = qryPayments
    Left = 336
    Top = 432
  end
  object qryBalance: TADODataSet
    Connection = dmAccounting.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PRODUCTID INT = :ProductID'#13#10'DECLARE @PRODUCTLINEID INT ' +
      '= :ProductLineID'#13#10#13#10#13#10'IF @PRODUCTLINEID = 1'#13#10'BEGIN'#13#10'SELECT JD.ID' +
      ', ISNULL(Finalized_Sales_Amount,0) - ISNULL((SELECT SUM(Amount) ' +
      'FROM CustomerPayments WHERE ProductID = JD.ID AND ProductLineID ' +
      '= @PRODUCTLINEID),0) AS Balance'#13#10#9'FROM PCJobData JD'#13#10#9'WHERE JD.I' +
      'D = @PRODUCTID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 2'#13#10'BEGIN'#13#10#9'SELECT P.I' +
      'D, ISNULL(P.Finalized_Amount,0) - ISNULL((SELECT SUM(Amount) FRO' +
      'M CustomerPayments WHERE ProductID = P.ID AND ProductLineID = @P' +
      'RODUCTLINEID),0) AS Balance'#13#10#9'FROM Appliance_Jobs P'#13#10#9'WHERE P.ID' +
      ' = @PRODUCTID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 3'#13#10'BEGIN'#13#10#9'SELECT P.ID' +
      ', ISNULL(P.Finalized_Amount,0) - ISNULL((SELECT SUM(Amount) FROM' +
      ' CustomerPayments WHERE ProductID = P.ID AND ProductLineID = @PR' +
      'ODUCTLINEID),0) AS Balance'#13#10#9'FROM Appliance_Jobs P'#13#10#9'WHERE P.ID ' +
      '= @PRODUCTID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 5'#13#10'BEGIN'#13#10#9'SELECT P.ID,' +
      ' ISNULL(P.Finalized_Amount,0) - ISNULL((SELECT SUM(Amount) FROM ' +
      'CustomerPayments WHERE ProductID = P.ID AND ProductLineID = @PRO' +
      'DUCTLINEID),0) AS Balance'#13#10#9'FROM Tile_Jobs P'#13#10#9'WHERE P.ID = @PRO' +
      'DUCTID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 6'#13#10'BEGIN'#13#10#9'SELECT P.ID, ISNUL' +
      'L(P.Finalized_Amount,0) - ISNULL((SELECT SUM(Amount) FROM Custom' +
      'erPayments WHERE ProductID = P.ID AND ProductLineID = @PRODUCTLI' +
      'NEID),0) AS Balance'#13#10#9'FROM Wood_Jobs P'#13#10#9'WHERE P.ID = @PRODUCTID' +
      #13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 7'#13#10'BEGIN'#13#10#9'SELECT P.ID, ISNULL(P.Fi' +
      'nalized_Amount,0) - ISNULL((SELECT SUM(Amount) FROM CustomerPaym' +
      'ents WHERE ProductID = P.ID AND ProductLineID = @PRODUCTLINEID),' +
      '0) AS Balance'#13#10#9'FROM Carpet_Jobs P'#13#10#9'WHERE P.ID = @PRODUCTID'#13#10'EN' +
      'D'#13#10#13#10'IF @PRODUCTLINEID = 8'#13#10'BEGIN'#13#10#9'SELECT P.ID, ISNULL(P.Finali' +
      'zed_Amount,0) - ISNULL((SELECT SUM(Amount) FROM CustomerPayments' +
      ' WHERE ProductID = P.ID AND ProductLineID = @PRODUCTLINEID),0) A' +
      'S Balance'#13#10#9'FROM Window_Jobs P'#13#10#9'WHERE P.ID = @PRODUCTID'#13#10'END'#13#10#13 +
      #10'IF @PRODUCTLINEID = 9'#13#10'BEGIN'#13#10#9'SELECT P.ID, ISNULL(P.Finalized_' +
      'Amount,0) - ISNULL((SELECT SUM(Amount) FROM CustomerPayments WHE' +
      'RE ProductID = P.ID AND ProductLineID = @PRODUCTLINEID),0) AS Ba' +
      'lance'#13#10#9'FROM Design_Jobs P'#13#10#9'WHERE P.ID = @PRODUCTID'#13#10'END'#13#10
    Parameters = <
      item
        Name = 'ProductID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 138
    Top = 120
  end
  object qryFinalizedProductLine: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBNUM INT = :JobNum'#13#10'DECLARE @PRODUCTLINEID INT = :Pro' +
      'ductLineID'#13#10#13#10';WITH ProductList (ProductID, ProductLineID, Final' +
      'izedAmount, DepositAmount, DesignDepositAmount)  AS ('#13#10#9'SELECT I' +
      'D, 1, Finalized_Sales_Amount, Deposit_Amount, Design_Deposit_Amo' +
      'unt FROM PCJobData WHERE JobNum = @JOBNUM UNION ALL'#13#10#9'SELECT ID,' +
      ' 2, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ISNUL' +
      'L(Deposit_Amount,0), 0 FROM Appliance_Jobs WHERE JobID IN (SELEC' +
      'T ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELECT I' +
      'D, 3, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ISN' +
      'ULL(Deposit_Amount,0), 0 FROM CounterTop_Jobs WHERE JobID IN (SE' +
      'LECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELEC' +
      'T ID, 4, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ' +
      'ISNULL(Deposit_Amount,0), 0 FROM Floor_Jobs WHERE JobID IN (SELE' +
      'CT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELECT ' +
      'ID, 5, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), IS' +
      'NULL(Deposit_Amount,0), 0 FROM Tile_Jobs WHERE JobID IN (SELECT ' +
      'ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELECT ID,' +
      ' 6, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ISNUL' +
      'L(Deposit_Amount,0), 0 FROM Wood_Jobs WHERE JobID IN (SELECT ID ' +
      'FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELECT ID, 7,' +
      ' ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ISNULL(D' +
      'eposit_Amount,0), 0 FROM Carpet_Jobs WHERE JobID IN (SELECT ID F' +
      'ROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELECT ID, 8, ' +
      'ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ISNULL(De' +
      'posit_Amount,0), 0 FROM Window_Jobs WHERE JobID IN (SELECT ID FR' +
      'OM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13#10#9'SELECT ID, 9, I' +
      'SNULL(Finalized_Amount,0) - ISNULL(DiscountAmount,0), ISNULL(Dep' +
      'osit_Amount,0), 0 FROM Design_Jobs WHERE JobID IN (SELECT ID FRO' +
      'M PCJobData WHERE JobNum = @JOBNUM)'#13#10')'#13#10#13#10'SELECT '#13#10#9' SUM(PL.Fina' +
      'lizedAmount) AS FinalizedAmount'#13#10#9',SUM(PL.DepositAmount) AS Depo' +
      'sitAmount'#13#10#9',SUM(PL.DesignDepositAmount) AS DesignDepositAmount'#13 +
      #10#9',SUM(CPS.TotalPayments) AS TotalPayments'#13#10#9',ISNULL(SUM(PL.Fina' +
      'lizedAmount),0) - ISNULL(SUM(CPS.TotalPayments),0) AS RemainingB' +
      'alance'#13#10'FROM ProductList PL '#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT Produ' +
      'ctID, ProductLineID, SUM(Amount) AS TotalPayments '#13#10#9#9' FROM Cust' +
      'omerPayments'#13#10#9#9' GROUP BY ProductID, ProductLineID) CPS ON CPS.P' +
      'roductID = PL.ProductID AND CPS.ProductLineID = PL.ProductLineID' +
      #13#10'WHERE PL.ProductLineID = @PRODUCTLINEID'#13#10
    Parameters = <
      item
        Name = 'JobNum'
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Size = -1
        Value = Null
      end>
    Left = 520
    Top = 259
  end
  object dsFinalizedProductLine: TDataSource
    DataSet = qryFinalizedProductLine
    Left = 520
    Top = 304
  end
  object pmFinalized: TPopupMenu
    Left = 456
    Top = 123
    object ShowFinalizedDetails1: TMenuItem
      Caption = 'Show Finalized Details'
      OnClick = ShowFinalizedDetails1Click
    end
  end
  object qryFinalizedProject: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBNUM INT = :JobNum'#13#10';WITH ProductList (ProductID, Pro' +
      'ductLineID, FinalizedAmount, DepositAmount, DesignDepositAmount)' +
      '  AS ('#13#10#9'SELECT ID, 1, Finalized_Sales_Amount, Deposit_Amount, D' +
      'esign_Deposit_Amount FROM PCJobData WHERE JobNum = @JOBNUM UNION' +
      ' ALL'#13#10#9'SELECT ID, 2, ISNULL(Finalized_Amount,0) - ISNULL(Discoun' +
      'tAmount,0), ISNULL(Deposit_Amount,0), 0 FROM Appliance_Jobs WHER' +
      'E JobID IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNI' +
      'ON ALL'#13#10#9'SELECT ID, 3, ISNULL(Finalized_Amount,0) - ISNULL(Disco' +
      'untAmount,0), ISNULL(Deposit_Amount,0), 0 FROM CounterTop_Jobs W' +
      'HERE JobID IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) ' +
      'UNION ALL'#13#10#9'SELECT ID, 4, ISNULL(Finalized_Amount,0) - ISNULL(Di' +
      'scountAmount,0), ISNULL(Deposit_Amount,0), 0 FROM Floor_Jobs WHE' +
      'RE JobID IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UN' +
      'ION ALL'#13#10#9'SELECT ID, 5, ISNULL(Finalized_Amount,0) - ISNULL(Disc' +
      'ountAmount,0), ISNULL(Deposit_Amount,0), 0 FROM Tile_Jobs WHERE ' +
      'JobID IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION' +
      ' ALL'#13#10#9'SELECT ID, 6, ISNULL(Finalized_Amount,0) - ISNULL(Discoun' +
      'tAmount,0), ISNULL(Deposit_Amount,0), 0 FROM Wood_Jobs WHERE Job' +
      'ID IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION AL' +
      'L'#13#10#9'SELECT ID, 7, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAm' +
      'ount,0), ISNULL(Deposit_Amount,0), 0 FROM Carpet_Jobs WHERE JobI' +
      'D IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL' +
      #13#10#9'SELECT ID, 8, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmo' +
      'unt,0), ISNULL(Deposit_Amount,0), 0 FROM Window_Jobs WHERE JobID' +
      ' IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM) UNION ALL'#13 +
      #10#9'SELECT ID, 9, ISNULL(Finalized_Amount,0) - ISNULL(DiscountAmou' +
      'nt,0), ISNULL(Deposit_Amount,0), 0 FROM Design_Jobs WHERE JobID ' +
      'IN (SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM)'#13#10')'#13#10#13#10'SELEC' +
      'T '#13#10#9' SUM(PL.FinalizedAmount) AS FinalizedAmount'#13#10#9',SUM(PL.Depos' +
      'itAmount) AS DepositAmount'#13#10#9',SUM(PL.DesignDepositAmount) AS Des' +
      'ignDepositAmount'#13#10#9',SUM(CPS.TotalPayments) AS TotalPayments'#13#10#9',I' +
      'SNULL(SUM(PL.FinalizedAmount),0) - ISNULL(SUM(CPS.TotalPayments)' +
      ',0) AS RemainingBalance'#13#10'FROM ProductList PL '#13#10#9'LEFT OUTER JOIN ' +
      #13#10#9#9'(SELECT ProductID, ProductLineID, SUM(Amount) AS TotalPaymen' +
      'ts '#13#10#9#9' FROM CustomerPayments'#13#10#9#9' GROUP BY ProductID, ProductLin' +
      'eID) CPS ON CPS.ProductID = PL.ProductID AND CPS.ProductLineID =' +
      ' PL.ProductLineID'
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 560
    Top = 259
  end
  object dsFinalizedProject: TDataSource
    DataSet = qryFinalizedProject
    Left = 560
    Top = 304
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLineswithoutAM;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end>
    Prepared = True
    Left = 348
    Top = 129
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 348
    Top = 177
  end
end
