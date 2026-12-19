inherited frmFinalizeCabinetJobs: TfrmFinalizeCabinetJobs
  Left = 2104
  Top = 53
  Caption = 'Finalize Cabinet Jobs'
  ClientHeight = 888
  ClientWidth = 1101
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 869
    Width = 1101
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 1101
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 658
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmFinalizeCabinetJobs.ButtonImageList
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
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object GroupBox1: TGroupBox
      Left = 384
      Top = 0
      Width = 126
      Height = 38
      Caption = 'Job Search'
      TabOrder = 1
      object edtJobSearch: TcxTextEdit
        Left = 3
        Top = 12
        TabOrder = 0
        TextHint = 'Enter Job #'
        OnKeyDown = edtJobSearchKeyDown
        Width = 118
      end
    end
    object btnSearch: TButton
      Left = 516
      Top = 9
      Width = 63
      Height = 25
      Caption = 'Search'
      TabOrder = 2
      OnClick = btnSearchClick
    end
    object btnSplit: TButton
      Left = 120
      Top = 8
      Width = 75
      Height = 25
      Hint = 'Split Job'
      Caption = 'Split (00)'
      Enabled = False
      TabOrder = 3
      OnClick = btnSplitClick
    end
    object btnMargin: TButton
      Left = 240
      Top = 8
      Width = 75
      Height = 25
      Action = acMargin
      TabOrder = 4
    end
    object btnJobFolderLink: TButton
      Left = 811
      Top = 8
      Width = 110
      Height = 25
      Caption = 'Job Folder Link'
      Enabled = False
      TabOrder = 5
      WordWrap = True
      OnClick = btnJobFolderLinkClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 1101
    Height = 187
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 658
    object lbljobnum: TLabel
      Left = 50
      Top = 25
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object lblpart: TLabel
      Left = 162
      Top = 25
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object lblcontractor: TLabel
      Left = 26
      Top = 49
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label2: TLabel
      Left = 14
      Top = 133
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label5: TLabel
      Left = 31
      Top = 79
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label1: TLabel
      Left = 422
      Top = 25
      Width = 30
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street'
    end
    object lblcity: TLabel
      Left = 392
      Top = 79
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object lblstate: TLabel
      Left = 383
      Top = 52
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Suite / PO Box'
    end
    object Label4: TLabel
      Left = 241
      Top = 20
      Width = 47
      Height = 26
      Alignment = taRightJustify
      Caption = 'Cab. Sales Rep'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 17
      Top = 106
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Type'
    end
    object Label7: TLabel
      Left = 63
      Top = 160
      Width = 15
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lot'
    end
    object Label8: TLabel
      Left = 352
      Top = 106
      Width = 100
      Height = 13
      Alignment = taRightJustify
      Caption = 'Target Delivery Date'
    end
    object Label9: TLabel
      Left = 361
      Top = 133
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'Final Field Measure'
    end
    object Label10: TLabel
      Left = 354
      Top = 160
      Width = 98
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Eng. Complete'
    end
    object Label11: TLabel
      Left = 752
      Top = 25
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Date'
    end
    object Label12: TLabel
      Left = 738
      Top = 52
      Width = 65
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Amount'
    end
    object Label16: TLabel
      Left = 725
      Top = 79
      Width = 78
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Super Name'
    end
    object Label17: TLabel
      Left = 773
      Top = 106
      Width = 30
      Height = 13
      Alignment = taRightJustify
      Caption = 'Phone'
    end
    object Label18: TLabel
      Left = 779
      Top = 133
      Width = 24
      Height = 13
      Alignment = taRightJustify
      Caption = 'Email'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 69
    end
    object edtCalcPart: TcxDBTextEdit
      Left = 188
      Top = 22
      DataBinding.DataField = 'CalcPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 40
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 49
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 250
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 76
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 458
      Top = 22
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 45
    end
    object edtStreetName: TcxDBTextEdit
      Left = 509
      Top = 22
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 458
      Top = 76
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 458
      Top = 49
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 61
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 294
      Top = 22
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 40
    end
    object edtProjectName: TcxDBTextEdit
      Left = 84
      Top = 130
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 250
    end
    object edtBidType: TcxDBTextEdit
      Left = 84
      Top = 103
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 250
    end
    object edtLotNum: TcxDBTextEdit
      Left = 84
      Top = 157
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 69
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 458
      Top = 103
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 92
    end
    object edtFinalFieldMeasure: TcxDBDateEdit
      Left = 458
      Top = 130
      DataBinding.DataField = 'Final_Field_Measure'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 13
      Width = 90
    end
    object edtClosedBySalesEng: TcxDBDateEdit
      Left = 458
      Top = 157
      DataBinding.DataField = 'ClosedBySalesEng'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 14
      Width = 90
    end
    object edtApprovedSales: TcxDBDateEdit
      Left = 809
      Top = 22
      DataBinding.DataField = 'Approved_Sales'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 90
    end
    object edtSalesAmount: TcxDBCurrencyEdit
      Left = 809
      Top = 49
      DataBinding.DataField = 'Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 90
    end
    object edtJobSuperName: TcxDBTextEdit
      Left = 809
      Top = 76
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsJobSuper
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 200
    end
    object edtCell: TcxDBTextEdit
      Left = 809
      Top = 103
      DataBinding.DataField = 'Cell'
      DataBinding.DataSource = dsJobSuper
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 200
    end
    object edtEmail: TcxDBHyperLinkEdit
      Left = 809
      Top = 130
      DataBinding.DataField = 'Email'
      DataBinding.DataSource = dsJobSuper
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.UsePrefix = upNever
      Style.Color = clBtnFace
      TabOrder = 19
      OnDblClick = edtEmailDblClick
      Width = 200
    end
  end
  object pnlGreen: TJvCaptionPanel [3]
    Left = 0
    Top = 228
    Width = 1101
    Height = 318
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Green Folder Complete'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 658
    object Bevel1: TBevel
      Left = 0
      Top = 221
      Width = 1068
      Height = 5
    end
    object cxLabel24: TcxLabel
      Left = 115
      Top = 24
      Caption = 'Total Deposit'
      TabOrder = 25
    end
    object edtDepositAmountTotal: TcxDBCurrencyEdit
      Left = 188
      Top = 22
      BeepOnEnter = False
      DataBinding.DataField = 'DepositAmountTotal'
      DataBinding.DataSource = dsJobDepositInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
    object cxLabel22: TcxLabel
      Left = 116
      Top = 53
      Caption = 'Deposit Date'
      TabOrder = 28
    end
    object edtDepositReceived: TcxDBDateEdit
      Tag = -3
      Left = 188
      Top = 51
      BeepOnEnter = False
      DataBinding.DataField = 'Deposit_Received'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yyyy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
    object lblFinalizedAmount: TcxLabel
      Left = 97
      Top = 111
      Caption = 'Finalized Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 182
    end
    object edtFinalizedSalesAmount: TcxDBCurrencyEdit
      Left = 188
      Top = 109
      BeepOnEnter = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
    object lblFinalizedFootage: TcxLabel
      Left = 142
      Top = 140
      Caption = 'LF Final'
      TabOrder = 19
    end
    object edtLFSizeFinal: TcxDBMaskEdit
      Left = 188
      Top = 138
      BeepOnEnter = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
    object cxLabel10: TcxLabel
      Left = 129
      Top = 169
      Caption = 'Mfg Hours'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 20
      Width = 53
      AnchorX = 182
    end
    object edtHoursPerJob: TcxDBTextEdit
      Left = 188
      Top = 167
      BeepOnEnter = False
      DataBinding.DataField = 'HoursPerJob'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
    object cbCADTool: TcxDBComboBox
      Left = 188
      Top = 196
      DataBinding.DataField = 'CADTool'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Cabnetware'
        'Cabinet Vision'
        'N/A')
      TabOrder = 5
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
    object cxLabel25: TcxLabel
      Left = 134
      Top = 197
      Caption = 'CAD Tool'
      Properties.Alignment.Horz = taCenter
      TabOrder = 17
      AnchorX = 158
    end
    object cxLabel2: TcxLabel
      Left = 411
      Top = 24
      Caption = 'Construction Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 503
    end
    object edtConstructionType: TcxDBComboBox
      Left = 509
      Top = 22
      BeepOnEnter = False
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownRows = 12
      Properties.Items.Strings = (
        '1/2" Overlay'
        'Beaded Inset'
        'Closet New'
        'Design Project'
        'Framed / Frameless'
        'Frameless - Custom'
        'Frameless - Flush Inset'
        'Frameless - Flush Inset - LF'
        'Frameless - Flush Inset - NS'
        'Frameless - Traditional'
        'Full Overlay'
        'Inset'
        'Samples'
        'WorkOrder')
      Properties.Sorted = True
      Style.LookAndFeel.ScrollbarMode = sbmClassic
      StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
      StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
      StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
      StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
      TabOrder = 6
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 250
    end
    object lblFinishType: TcxLabel
      Left = 445
      Top = 53
      Caption = 'Finish Type'
      TabOrder = 26
    end
    object edtFinishType: TcxDBTextEdit
      Left = 509
      Top = 51
      BeepOnEnter = False
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 250
    end
    object lblWoodTypeFinal: TcxLabel
      Left = 404
      Top = 82
      AutoSize = False
      Caption = 'Wood Type Final'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      Height = 23
      Width = 99
      AnchorX = 503
    end
    object edtWoodTypeFinal: TcxDBTextEdit
      Left = 509
      Top = 80
      BeepOnEnter = False
      DataBinding.DataField = 'Wood_Type_Final'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 250
    end
    object lblComments2: TcxLabel
      Left = 377
      Top = 111
      Caption = 'Finalized Sales Comments'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 27
      Width = 126
      AnchorX = 503
    end
    object memFinalizedSalesComments: TcxDBMemo
      Left = 509
      Top = 110
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.ScrollBars = ssVertical
      TabOrder = 9
      Height = 107
      Width = 364
    end
    object lblServices: TcxLabel
      Left = 92
      Top = 232
      Caption = 'Services'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 24
      Width = 44
      AnchorX = 136
    end
    object edtServices: TcxDBTextEdit
      Left = 142
      Top = 230
      BeepOnEnter = False
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      OnEnter = edtServicesEnter
      Width = 121
    end
    object lblSiteReadyDate2: TcxLabel
      Left = 80
      Top = 260
      Caption = 'Site Ready'
      TabOrder = 23
    end
    object edtSiteReadyDate: TcxDBDateEdit
      Tag = -3
      Left = 142
      Top = 258
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 11
      OnEnter = edtServicesEnter
      Width = 121
    end
    object lblCommittedDelivery: TcxLabel
      Left = 388
      Top = 260
      AutoSize = False
      Caption = 'Committed Delivery'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 29
      Height = 22
      Width = 99
      AnchorX = 487
    end
    object edtCommittedDelivery: TcxDBDateEdit
      Left = 493
      Top = 258
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 14
      OnEnter = edtServicesEnter
      Width = 121
    end
    object cxLabel12: TcxLabel
      Left = 438
      Top = 232
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 30
      Width = 49
      AnchorX = 487
    end
    object edtMfgStartDate: TcxDBDateEdit
      Left = 493
      Top = 230
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      Properties.ShowTime = False
      TabOrder = 13
      OnEnter = edtServicesEnter
      Width = 121
    end
    object lblPlannedInstall: TcxLabel
      Left = 699
      Top = 232
      Caption = 'Planned Install'
      TabOrder = 31
    end
    object edtPlannedInstall: TcxDBDateEdit
      Left = 779
      Top = 230
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 15
      OnEnter = edtServicesEnter
      Width = 121
    end
    object lblCompSalesDate: TcxLabel
      Left = 16
      Top = 287
      Caption = 'Green Folder Completed'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 32
      AnchorX = 136
    end
    object edtCompSalesDate: TcxDBDateEdit
      Left = 142
      Top = 285
      BeepOnEnter = False
      DataBinding.DataField = 'Green_Folder_Completed'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 12
      Width = 121
    end
    object cxLabel15: TcxLabel
      Left = 680
      Top = 260
      AutoSize = False
      Caption = 'Delivery Status'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 33
      Height = 16
      Width = 93
      AnchorX = 773
    end
    object edtQualifier: TcxDBComboBox
      Left = 779
      Top = 258
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Committed_Delivery_Qualifier'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Best Guess'
        'Make Call'
        'Place Holder'
        'Verified')
      Properties.ReadOnly = True
      Properties.Sorted = True
      TabOrder = 16
      OnEnter = edtServicesEnter
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 43
      Top = 83
      Caption = 'Applicance Discount Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 34
      AnchorX = 182
    end
    object edtAppDiscountAmount: TcxDBCurrencyEdit
      Left = 188
      Top = 80
      BeepOnEnter = False
      DataBinding.DataField = 'DiscountAmount'
      DataBinding.DataSource = dsApplianceJobs
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 35
      OnKeyDown = edtDepositAmountTotalKeyDown
      Width = 121
    end
  end
  object pnlFinalized: TJvCaptionPanel [4]
    Left = 0
    Top = 546
    Width = 1101
    Height = 323
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Finalized'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitWidth = 658
    ExplicitHeight = 326
    object Label3: TLabel
      Left = 34
      Top = 26
      Width = 54
      Height = 13
      Caption = 'WO Region'
    end
    object Label13: TLabel
      Left = 218
      Top = 26
      Width = 141
      Height = 13
      Caption = 'Job Has Pre Order Materials: '
    end
    object Label14: TLabel
      Left = 11
      Top = 181
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Finalized Date'
    end
    object Label15: TLabel
      Left = 271
      Top = 181
      Width = 42
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Prep'
    end
    object cbWORegion: TcxDBComboBox
      Left = 94
      Top = 23
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dsServices
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 0
      Width = 59
    end
    object cbHasPreOrderMaterials: TcxDBCheckBox
      Left = 365
      Top = 24
      DataBinding.DataField = 'HasPreOrderMaterials'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 1
      OnClick = cbHasPreOrderMaterialsClick
      Width = 13
    end
    object GroupBox2: TGroupBox
      Left = 23
      Top = 46
      Width = 416
      Height = 125
      Caption = 'Services'
      TabOrder = 2
      object cbFinalTouchUp: TcxDBCheckBox
        Left = 28
        Top = 19
        TabStop = False
        Caption = 'Final Touch-Up and Adjustment'
        DataBinding.DataField = 'FinalTouchUp'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbFinalTouchUpPropertiesEditValueChanged
        Style.TransparentBorder = False
        TabOrder = 0
      end
      object cbKnobsPulls: TcxDBCheckBox
        Left = 20
        Top = 45
        TabStop = False
        Caption = 'Knobs && Pulls (Drill && Install Only)'
        DataBinding.DataField = 'KnobsPulls'
        DataBinding.DataSource = dsServices
        Enabled = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 1
      end
      object cbReturnTrip: TcxDBCheckBox
        Left = 92
        Top = 69
        TabStop = False
        Caption = 'Return Install Trip'
        DataBinding.DataField = 'ReturnTrip'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object cbAppliancePanelMeasure: TcxDBCheckBox
        Left = 4
        Top = 94
        TabStop = False
        Caption = 'Integrated Appliance Panel Measure'
        DataBinding.DataField = 'AppliancePanelMeasure'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 3
      end
      object cbAppliancePanelInstall: TcxDBCheckBox
        Left = 216
        Top = 19
        TabStop = False
        Caption = 'Appliance Panels Installed (On-Site)'
        DataBinding.DataField = 'AppliancePanelInstall'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 4
      end
      object cbInstallFinishedFloor: TcxDBCheckBox
        Left = 260
        Top = 45
        TabStop = False
        Caption = 'Install on Finished Flooring'
        DataBinding.DataField = 'InstallFinishedFloor'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 5
      end
      object cbTrashPickUp: TcxDBCheckBox
        Left = 267
        Top = 69
        TabStop = False
        Caption = 'Trash Pick-Up Requested'
        DataBinding.DataField = 'TrashPickUpRequest'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 6
      end
      object cbFarmhouse: TcxDBCheckBox
        Left = 312
        Top = 94
        TabStop = False
        Caption = 'Farmhouse Sink'
        DataBinding.DataField = 'FarmSink'
        DataBinding.DataSource = dsServices
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 7
      end
    end
    object edtFinalizedSales: TcxDBDateEdit
      Left = 84
      Top = 178
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnExit = edtFinalizedSalesExit
      Width = 90
    end
    object edtJobPrepComplete: TcxDBDateEdit
      Left = 319
      Top = 178
      DataBinding.DataField = 'JobPrepComplete'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 4
      Width = 90
    end
    object btnPostMfg: TButton
      Left = 445
      Top = 26
      Width = 37
      Height = 34
      Action = acSaveParts
      Images = dmFinalizeCabinetJobs.ButtonImageList
      TabOrder = 5
    end
    object pnlParts: TPanel
      Left = 515
      Top = 24
      Width = 579
      Height = 292
      Align = alRight
      TabOrder = 6
      ExplicitLeft = 72
      ExplicitHeight = 295
      object grdPartsQty: TcxGrid
        Left = 1
        Top = 1
        Width = 577
        Height = 290
        Align = alClient
        TabOrder = 0
        RootLevelOptions.DetailTabsPosition = dtpTop
        ExplicitHeight = 293
        object tvPartsQty: TcxGridDBTableView
          DataController.DataSource = dsPartsQty
          DataController.KeyFieldNames = 'PartsQtyID'
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPartsQtyPartID
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvPartsQtyTotalPartQty
            end>
          NewItemRow.InfoText = 'Click here to add a Part'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmFinalizeCabinetJobs.styOddRow
          Styles.Header = dmFinalizeCabinetJobs.styBold
          object tvPartsQtyPartsQtyID: TcxGridDBColumn
            DataBinding.FieldName = 'PartsQtyID'
            Visible = False
            Width = 71
          end
          object tvPartsQtyJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
            Width = 74
          end
          object tvPartsQtyPartID: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'PartID'
            Properties.ListColumns = <
              item
                FieldName = 'Part'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsEngineeringParts
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            Width = 224
          end
          object tvPartsQtyTotalPartQty: TcxGridDBColumn
            Caption = 'Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 102
          end
          object tvPartsQtyComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            Width = 654
          end
        end
        object tvTasks: TcxGridDBTableView
          DataController.DataSource = dsqryTasksQty
          DataController.KeyFieldNames = 'ManufID'
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Kind = skCount
              Position = spFooter
              Column = tvTasksWorkCell
            end
            item
              Format = '0 Hrs'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalBaselineHours
            end
            item
              Format = ',0'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalTaskQty
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTasksWorkCell
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalBaselineHours
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalTaskQty
            end>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmFinalizeCabinetJobs.styOddRow
          Styles.Header = dmFinalizeCabinetJobs.styBold
          object tvTasksJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
          end
          object tvTasksPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            Visible = False
          end
          object tvTasksLaborID: TcxGridDBColumn
            DataBinding.FieldName = 'LaborID'
            Visible = False
          end
          object tvTasksDepartment: TcxGridDBColumn
            DataBinding.FieldName = 'Department'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksWorkCell: TcxGridDBColumn
            Caption = 'Work Cell'
            DataBinding.FieldName = 'WorkCell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvTasksTask_Group: TcxGridDBColumn
            DataBinding.FieldName = 'Task_Group'
            Visible = False
            Width = 100
          end
          object tvTasksTask_Type: TcxGridDBColumn
            Caption = 'Task'
            DataBinding.FieldName = 'Task_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksTotalTaskQty: TcxGridDBColumn
            Caption = 'Task Qty'
            DataBinding.FieldName = 'TotalTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksCompletedTaskQty: TcxGridDBColumn
            Caption = 'Completed Qty'
            DataBinding.FieldName = 'CompletedTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksRemainingTaskQty: TcxGridDBColumn
            Caption = 'Remaining Qty'
            DataBinding.FieldName = 'RemainingTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPercentComplete: TcxGridDBColumn
            Caption = '% Complete'
            DataBinding.FieldName = 'PercentComplete'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksTotalBaselineHours: TcxGridDBColumn
            Caption = 'Total Baseline Hours'
            DataBinding.FieldName = 'TotalBaselineHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            Visible = False
            Width = 110
          end
          object tvTasksPartType: TcxGridDBColumn
            DataBinding.FieldName = 'PartType'
            Visible = False
            Width = 100
          end
          object tvTasksSort_Dept: TcxGridDBColumn
            DataBinding.FieldName = 'Sort_Dept'
            Visible = False
            Width = 95
          end
          object tvTasksWorkStation: TcxGridDBColumn
            DataBinding.FieldName = 'WorkStation'
            Visible = False
            Width = 100
          end
        end
        object lvPartsQty: TcxGridLevel
          Caption = 'Parts'
          GridView = tvPartsQty
        end
        object lvTasks: TcxGridLevel
          Caption = 'Tasks'
          GridView = tvTasks
        end
      end
    end
    object btnEmail: TButton
      Left = 445
      Top = 66
      Width = 37
      Height = 34
      Hint = 'Notify Alan of PreOrder'
      ImageIndex = 12
      Images = dmFinalizeCabinetJobs.ButtonImageList
      TabOrder = 7
      OnClick = btnEmailClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 673
    Top = 1
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 700
    Top = 1
  end
  inherited tmrCheckUpdate: TTimer
    Left = 646
    Top = 1
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 727
    Top = 1
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 619
    Top = 1
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 754
    Top = 1
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45483.309670231480000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object alDB: TActionList
    Images = dmFinalizeCabinetJobs.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 336
    Top = 16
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
    object acSaveParts: TAction
      Category = 'DBAction'
      Hint = 'Save Parts'
      ImageIndex = 0
      OnExecute = acSavePartsExecute
    end
    object acMargin: TAction
      Category = 'DBAction'
      Caption = 'Margin'
      Hint = 'Margin'
      OnExecute = acMarginExecute
    end
  end
  object datJobInfo: TFDQuery
    AfterOpen = datJobInfoAfterOpen
    AfterPost = datJobInfoAfterPost
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.CalcPart '
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.ProjectID'
      #9',PP.ProjectName'
      #9',JD.JobStatus'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Customer_Expected_Delivery'
      ' '#9',JD.Lot_Num'
      #9',JD.Job_Location'
      #9',JD.Approved_Sales'
      #9',JD.Sales_Amount'
      #9',JD.Customer_Expected_Delivery'
      #9',JD.ClosedBySalesEng'
      #9',JD.Final_Field_Measure'
      #9',CTL.bidtype'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.ContractorID'
      #9',C.Name AS ContractorName'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Deposit_Received'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.LF_Size_Final'
      #9',JD.HoursPerJob'
      #9',JD.CADTool'
      #9',JD.HasPreOrderMaterials'
      #9',JD.Construction_Type'
      #9',JD.Finish_Type'
      #9',JD.Wood_Type_Final'
      #9',JD.Comments'
      #9',JD.Services'
      #9',JD.Site_Ready_Date'
      #9',JD.Green_Folder_Completed'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Planned_Install_Date'
      #9',JD.Committed_Delivery_Qualifier'
      #9',JD.Finalized_Sales'
      #9',JD.JobPrepComplete '
      #9',JD.Role_JobSuper '
      ' '#9',JD.JobFolderLink'
      ' '#9',JD.AddOnPart'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 592
    Top = 169
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 385756
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 624
    Top = 169
  end
  object datServices: TFDQuery
    AfterPost = datServicesAfterPost
    OnNewRecord = datServicesNewRecord
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM JobServices'
      'WHERE JobID = :JobID')
    Left = 696
    Top = 169
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 385756
      end>
  end
  object dsServices: TDataSource
    DataSet = datServices
    Left = 728
    Top = 169
  end
  object qryJobDepositInfo: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      
        #9',CASE WHEN (Deposit_Received IS NULL OR Deposit_Received = '#39'190' +
        '0-01-01 00:00:00.000'#39') THEN 0 ELSE Deposit_Amount END AS Deposit' +
        'Amount'
      #9',Deposit_Received'
      
        #9',CASE WHEN (Design_Deposit_Received IS NULL OR Design_Deposit_R' +
        'eceived = '#39'1900-01-01 00:00:00.000'#39') THEN 0 ELSE Design_Deposit_' +
        'Amount END AS DesignDepositAmount'
      #9',Design_Deposit_Received'
      
        #9',CASE WHEN (Deposit_Received IS NULL OR Deposit_Received = '#39'190' +
        '0-01-01 00:00:00.000'#39') THEN 0 ELSE Deposit_Amount END +'
      
        #9#9'CASE WHEN (Design_Deposit_Received IS NULL OR Design_Deposit_R' +
        'eceived = '#39'1900-01-01 00:00:00.000'#39') THEN 0 ELSE Design_Deposit_' +
        'Amount END AS DepositAmountTotal'
      'FROM PCJobData JD'
      'WHERE ID = :JobID')
    Left = 776
    Top = 268
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobDepositInfo: TDataSource
    DataSet = qryJobDepositInfo
    Left = 808
    Top = 268
  end
  object qryPartsTasks: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PartsTasksID'
      #9',PartID'
      #9',LaborID'
      #9',Multiplier'
      #9',ConstructionType'
      #9',Part'
      #9',Sort_Dept'
      #9',Department'
      #9',WorkCell'
      #9',Workstation'
      #9',Task_Type'
      'FROM _vMfgPartsTasks'
      'WHERE PartID = :PartID')
    Left = 545
    Top = 597
    ParamData = <
      item
        Name = 'PARTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryEngineeringParts: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ConstructionTypeID'
      #9',ConstructionType'
      #9',PartID'
      #9',Part'
      #9',PartTypeID'
      #9',PartType'
      'FROM _vMfgEngineeringParts'
      'WHERE ConstructionTypeID <> 6'
      'ORDER BY Part')
    Left = 577
    Top = 597
  end
  object qryTasksQty: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TQ.ManufID'
      #9',TQ.JobID'
      #9',TQ.PartID'
      #9',TQ.Task_ID AS LaborID'
      #9',TQ.TotalQty AS TotalTaskQty'
      #9',TQ.RemainingQty AS RemainingTaskQty'
      #9',TQ.PercentComplete'
      #9',TQ.CompletedQty AS CompletedTaskQty'
      #9',CP.Part'
      #9',CP.PartType'
      #9',MT.Sort_Dept'
      #9',MT.WorkStation'
      #9',MT.Task_Type'
      #9',MT.WorkCell'
      #9',MT.Task_Group'
      #9',MT.Department'
      #9',TQ.TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'
      'FROM Manuf_Task_Quantities  TQ'
      
        #9'LEFT OUTER JOIN _vMfgConstructionParts CP ON CP.PartID = TQ.Par' +
        'tID'
      #9'INNER JOIN _vMfgTasks MT ON MT.LaborID = TQ.Task_ID'
      'WHERE JobID  = :JobID')
    Left = 609
    Top = 597
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datTasksQty: TFDQuery
    OnNewRecord = datTasksQtyNewRecord
    CachedUpdates = True
    IndexFieldNames = 'JobID;PartID'
    MasterSource = dsPartsQty
    MasterFields = 'JobID;PartID'
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT ManufID'
      '      ,JobID'
      '      ,Task_ID'
      '      ,TotalQty'
      '      ,Group_Comments'
      '      ,PartID'
      '      ,PartsQtyID'
      '      ,Department'
      'FROM Manuf_Task_Quantities'
      'WHERE JobID = :JobID')
    Left = 641
    Top = 597
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPartsQty: TFDQuery
    OnNewRecord = datPartsQtyNewRecord
    IndexFieldNames = 'JobID'
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT PQ.PartsQtyID'
      #9',PQ.JobID'
      #9',PQ.PartID'
      #9',PQ.TotalPartQty'
      #9',PQ.Comments'
      #9',CP.PartTypeID'
      'FROM _MfgPartsQty AS PQ'
      'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID = CP.PartID'
      'WHERE (CP.PartTypeID = 7)'
      #9'AND (PQ.JobID = :JobID)'
      '')
    Left = 673
    Top = 597
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdCreateManufJobQuantities: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'INSERT INTO Manuf_Job_Quantities (JobID)'
      'SELECT MTQ.JobID'
      'FROM Manuf_Task_Quantities MTQ'
      #9'INNER JOIN PCJobData JD ON JD.ID = MTQ.JobID'
      
        #9'LEFT OUTER JOIN Manuf_Job_Quantities MJQ ON MJQ.JobID = MTQ.Job' +
        'ID'
      'WHERE MTQ.JobID = :JobID AND  MJQ.JobID IS NULL'
      'GROUP BY JD.JobNum, JD.Part, MTQ.JobID'
      'ORDER BY  COUNT(Task_ID)')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 792
    Top = 603
  end
  object dsPartsQty: TDataSource
    DataSet = datPartsQty
    Left = 672
    Top = 632
  end
  object dsTasksQty: TDataSource
    DataSet = datTasksQty
    Left = 640
    Top = 632
  end
  object dsqryTasksQty: TDataSource
    DataSet = qryTasksQty
    Left = 608
    Top = 632
  end
  object dsEngineeringParts: TDataSource
    DataSet = qryEngineeringParts
    Left = 576
    Top = 632
  end
  object dsPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 544
    Top = 632
  end
  object qryPartCount: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @JOBNUM INT'
      'DECLARE @ADDONPART VARCHAR(10)'
      ''
      
        'SELECT @JOBNUM = JobNum, @ADDONPART = AddOnPart FROM PCJobData W' +
        'HERE ID = @JobID'
      ''
      'SELECT COUNT(ID) AS PartCount'
      'FROM PCJobData '
      
        'WHERE JobNum = @JOBNUM  AND ISNULL(AddOnPart,-1) = ISNULL(@ADDON' +
        'PART,-1) AND '
      #9'ISNUMERIC(SplitPart) = 0 AND '
      #9'Part NOT LIKE '#39'%CC%'#39' AND '
      #9'Part NOT LIKE '#39'%S%'#39' AND '
      #9'Part NOT LIKE '#39'%R%'#39)
    Left = 936
    Top = 65
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object insWorkOrder: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @NEXTWONUMBER INT'
      'DECLARE @STAGE VARCHAR(50) = '#39'1 - Customer Requests'#39
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      ''
      'DECLARE @JOBNUM INT = NULL'
      'DECLARE @PART VARCHAR(10) = NULL'
      'DECLARE @CLASS VARCHAR(5)'
      'DECLARE @COMMENTS VARCHAR(75)'
      'DECLARE @REGION VARCHAR(5)'
      ''
      'DECLARE cursorTable CURSOR FOR'
      'SELECT'
      #9'JD.JobNum'
      #9',JD.Part'
      #9',CASE '
      
        #9#9'WHEN (ISNULL(FinalTouchUp,0) = 1) AND (ISNULL(KnobsPulls,0) = ' +
        '0) THEN '#39'DP'#39
      
        #9#9'WHEN (ISNULL(FinalTouchUp,0) = 1) AND (ISNULL(KnobsPulls,0) = ' +
        '1) THEN '#39'DP'#39
      #9#9'WHEN ISNULL(ReturnTrip,0) = 1 THEN '#39'RT'#39
      #9#9'WHEN ISNULL(AppliancePanelMeasure,0) = 1 THEN '#39'APM'#39
      #9#9'WHEN ISNULL(AppliancePanelInstall,0) = 1 THEN '#39'API'#39
      #9#9'WHEN ISNULL(TrashPickUpRequest,0) = 1 THEN '#39'TPU'#39
      #9' END AS Class'
      #9',CASE '
      
        #9#9'WHEN (ISNULL(FinalTouchUp,0) = 1) AND (ISNULL(KnobsPulls,0) = ' +
        '0) THEN '#39'Touch-up and Detail'#39
      
        #9#9'WHEN (ISNULL(FinalTouchUp,0) = 1) AND (ISNULL(KnobsPulls,0) = ' +
        '1) THEN '#39'Touch-up and Detail, Drill & Install Knobs and/or Pulls' +
        #39
      #9#9'WHEN ISNULL(ReturnTrip,0) = 1 THEN '#39'RT'#39
      #9#9'WHEN ISNULL(AppliancePanelMeasure,0) = 1 THEN '#39'APM'#39
      #9#9'WHEN ISNULL(AppliancePanelInstall,0) = 1 THEN '#39'API'#39
      #9#9'WHEN ISNULL(TrashPickUpRequest,0) = 1 THEN '#39'TPU'#39
      #9' END AS Comments'
      #9',S.woRegion AS Region'
      'FROM ('
      #9'SELECT '
      #9#9'JS.JobID'
      #9#9',JS.FinalTouchUp'
      #9#9',JS.KnobsPulls'
      #9#9',NULL AS ReturnTrip'
      #9#9',NULL AS AppliancePanelMeasure'
      #9#9',NULL AS AppliancePanelInstall'
      #9#9',NULL AS TrashPickUpRequest'
      #9#9',JS.woRegion'
      #9'FROM JobServices JS'
      #9'WHERE JS.JobID = @JOBID'
      
        #9#9'AND (ISNULL(JS.FinalTouchUp,0) = 1 OR ISNULL(JS.KnobsPulls,0) ' +
        '= 1)'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'JS.JobID'
      #9#9',NULL AS FinalTouchUp'
      #9#9',NULL AS KnobsPulls'
      #9#9',JS.ReturnTrip'
      #9#9',NULL AS AppliancePanelMeasure'
      #9#9',NULL AS AppliancePanelInstall'
      #9#9',NULL AS TrashPickUpRequest'
      #9#9',JS.woRegion'
      #9'FROM JobServices JS'
      #9'WHERE JS.JobID = @JOBID'
      #9#9'AND ISNULL(JS.ReturnTrip,0) = 1'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'JS.JobID'
      #9#9',NULL AS FinalTouchUp'
      #9#9',NULL AS KnobsPulls'
      #9#9',NULL AS ReturnTrip'
      #9#9',JS.AppliancePanelMeasure'
      #9#9',NULL AS AppliancePanelInstall'
      #9#9',NULL AS TrashPickUpRequest'
      #9#9',JS.woRegion'
      #9'FROM JobServices JS'
      #9'WHERE JS.JobID = @JOBID'
      #9#9'AND ISNULL(JS.AppliancePanelMeasure,0) = 1'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'JS.JobID'
      #9#9',NULL AS FinalTouchUp'
      #9#9',NULL AS KnobsPulls'
      #9#9',NULL AS ReturnTrip'
      #9#9',NULL AS AppliancePanelMeasure'
      #9#9',JS.AppliancePanelInstall'
      #9#9',NULL AS TrashPickUpRequest'
      #9#9',JS.woRegion'
      #9'FROM JobServices JS'
      #9'WHERE JS.JobID = @JOBID'
      #9#9'AND ISNULL(JS.AppliancePanelInstall,0) = 1) S'
      #9'--UNION ALL'
      #9'--SELECT '
      #9'--'#9'JS.JobID'
      #9'--'#9',NULL AS FinalTouchUp'
      #9'--'#9',NULL AS KnobsPulls'
      #9'--'#9',NULL AS ReturnTrip'
      #9'--'#9',NULL AS AppliancePanelMeasure'
      #9'--'#9',NULL AS AppliancePanelInstall'
      #9'--'#9',JS.TrashPickUpRequest'
      #9'--'#9',JS.woRegion'
      #9'--FROM JobServices JS'
      #9'--WHERE JS.JobID = @JOBID'
      #9'--'#9'AND ISNULL(JS.TrashPickUpRequest,0) = 1) S'
      #9'INNER JOIN PCJobData JD ON JD.ID = S.JobID'
      ''
      'OPEN cursorTable'
      ''
      '-- Perform the first fetch.'
      
        'FETCH NEXT FROM cursorTable INTO @JOBNUM, @PART, @CLASS, @COMMEN' +
        'TS, @REGION'
      ''
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      ''
      '   --SELECT @JOBNUM, @PART, @CLASS, @COMMENTS, @REGION'
      #9'EXEC @NEXTWONUMBER = [dbo].[spGetNextWONumber]'
      #9'INSERT INTO WORKORDER ('
      #9#9'wonum'
      #9#9',jobnum'
      #9#9',part'
      #9#9',woJobID'
      #9#9',woclass'
      #9#9',woRegion'
      #9#9',wologgedin'
      #9#9',woCreatedBy'
      #9#9',Stage'
      #9#9',woComments'
      #9#9')'
      #9'VALUES ('
      #9#9'@NEXTWONUMBER'
      #9#9',@JOBNUM'
      #9#9',@PART'
      #9#9',@JOBID'
      #9#9',@CLASS'
      #9#9',@REGION'
      #9#9',GETDATE()'
      #9#9',@USERID'
      #9#9',@STAGE'
      #9#9',@COMMENTS'
      #9#9')'
      ''
      #9'IF @CLASS = '#39'DP'#39
      #9'BEGIN'
      #9#9'EXEC @NEXTWONUMBER = [dbo].[spGetNextWONumber]'
      #9#9'INSERT INTO WORKORDER ('
      #9#9#9'wonum'
      #9#9#9',jobnum'
      #9#9#9',part'
      #9#9#9',woJobID'
      #9#9#9',woclass'
      #9#9#9',woRegion'
      #9#9#9',wologgedin'
      #9#9#9',woCreatedBy'
      #9#9#9',Stage'
      #9#9#9',woComments'
      #9#9#9')'
      #9#9'VALUES ('
      #9#9#9'@NEXTWONUMBER'
      #9#9#9',@JOBNUM'
      #9#9#9',@PART'
      #9#9#9',@JOBID'
      #9#9#9','#39'PrepDP'#39
      #9#9#9',@REGION'
      #9#9#9',GETDATE()'
      #9#9#9',@USERID'
      #9#9#9',@STAGE'
      #9#9#9',@COMMENTS'
      #9#9#9')'
      #9'END'
      
        #9'FETCH NEXT FROM cursorTable INTO @JOBNUM, @PART, @CLASS, @COMME' +
        'NTS, @REGION'
      'END'
      ''
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;')
    ParamData = <
      item
        Name = 'JOBID'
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
    Left = 208
    Top = 735
  end
  object qryJobSuper: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9#9'LC.ID'
      #9',LC.First_Name'
      #9',LC.Last_Name'
      #9',LC.Phone'
      #9',LC.Cell'
      #9',LC.Email'
      #9',LC.Name'
      #9',LC.Title'
      #9',LC.BillingContact'
      'FROM Leads_Contacts LC'
      'WHERE LC.ID = :JobSuper')
    Left = 952
    Top = 137
    ParamData = <
      item
        Name = 'JOBSUPER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobSuper: TDataSource
    DataSet = qryJobSuper
    Left = 984
    Top = 137
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmFinalizeCabinetJobs.conMPCS
    StoredProcName = 'mpcs.dbo.spSendSQLEmail'
    Left = 48
    Top = 329
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object datApplianceJobs: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT App_Job_ID, DiscountAmount '
      'FROM Appliance_Jobs '
      'WHERE JobID = :JobID')
    Left = 360
    Top = 372
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsApplianceJobs: TDataSource
    DataSet = datApplianceJobs
    Left = 392
    Top = 373
  end
  object cmdCreatePO: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'IF OBJECT_ID('#39'tempdb..#SourceData'#39') IS NOT NULL'
      '    DROP TABLE #SourceData;'
      ''
      'CREATE TABLE #SourceData'
      #9'('
      #9#9'VendorID INT,'
      #9#9'JobID INT,'
      #9#9'UOM VARCHAR(10),'
      #9#9'PartNumber VARCHAR(50),'
      #9#9'Description VARCHAR(100),'
      #9#9'Cost DECIMAL(18,2)'
      #9');'
      ''
      
        'INSERT INTO #SourceData (VendorID, JobID, UOM, PartNumber, Descr' +
        'iption, Cost)'
      'SELECT VendorID, @JOBID, '#39'Qty'#39', MTO.PartNumber, Material, Cost'
      'FROM'
      #9'(SELECT LSV.JobID'
      #9#9',SKU.HardwareID1 AS HardwareID'
      #9#9',PR1.ProductID'
      #9#9',PR1.VendorID'
      #9#9',PR1.PartNumber'
      #9#9',HF1.Description AS Material'
      #9#9',V1.CompanyName As VendorName'
      
        #9#9',(SELECT TOP 1 Cost FROM Hardware.dbo.SKUCosts WHERE SKUID = S' +
        'KU.HardwareID1 AND CAST(EffectiveDate AS DATE) <= CAST(GETDATE()' +
        ' AS DATE) ORDER BY EffectiveDate DESC) AS Cost'
      #9#9',SKU.HardwareID1'
      #9'FROM CompanyOptions.dbo.LotSelectionVersions LSV'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices1 LHC1 ON LHC1' +
        '.JobID = LSV.JobID AND LHC1.VersionID = LSV.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices2 LHC2 ON LHC2' +
        '.JobID = LSV.JobID AND LHC2.VersionID = LSV.ID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON SSC.S' +
        'tyleID = LHC1.StyleID AND SSC.SizeID = LHC1.SizeID AND SSC.Cente' +
        'rID = LHC1.CenterID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareSKUs SKU ON SKU.HardwareChoi' +
        'ceID = SSC.ID AND SKU.HardwareFinishID = LHC2.FinishID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR1 ON PR1.ID = SKU.Hardware' +
        'ID1 '
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF1 ON PF1.Produc' +
        'tID = PR1.ProductID AND PF1.HardwareFinishID = PR1.ProductFinish' +
        'ID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF1 ON HF1.ID = ' +
        'PF1.HardwareFinishID'
      
        #9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V1 ON V1.VendorID = PR1.Vendor' +
        'ID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR2 ON PR2.ID = SKU.Hardware' +
        'ID2'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF2 ON PF2.Produc' +
        'tID = PR2.ProductID AND PF2.HardwareFinishID = PR2.ProductFinish' +
        'ID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF2 ON HF2.ID = ' +
        'PF2.HardwareFinishID'
      
        #9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V2 ON V2.VendorID = PR2.Vendor' +
        'ID'
      #9'WHERE LSV.FinalVersionDate IS NOT NULL AND LSV.JobID = @JOBID'
      #9'UNION ALL'
      #9'SELECT LSV.JobID'
      #9#9',SKU.HardwareID2'
      #9#9',PR2.ProductID'
      #9#9',PR2.VendorID'
      #9#9',PR2.PartNumber'
      #9#9',HF2.Description AS Part2Finish'
      #9#9',V2.CompanyName As Part2VendorName'
      
        #9#9',(SELECT TOP 1 Cost FROM Hardware.dbo.SKUCosts WHERE SKUID = S' +
        'KU.HardwareID2 AND CAST(EffectiveDate AS DATE) <= CAST(GETDATE()' +
        ' AS DATE) ORDER BY EffectiveDate DESC) AS Cost2'
      #9#9',SKU.HardwareID2'
      #9'FROM CompanyOptions.dbo.LotSelectionVersions LSV'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices1 LHC1 ON LHC1' +
        '.JobID = LSV.JobID AND LHC1.VersionID = LSV.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices2 LHC2 ON LHC2' +
        '.JobID = LSV.JobID AND LHC2.VersionID = LSV.ID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON SSC.S' +
        'tyleID = LHC1.StyleID AND SSC.SizeID = LHC1.SizeID AND SSC.Cente' +
        'rID = LHC1.CenterID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareSKUs SKU ON SKU.HardwareChoi' +
        'ceID = SSC.ID AND SKU.HardwareFinishID = LHC2.FinishID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR1 ON PR1.ID = SKU.Hardware' +
        'ID1 '
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF1 ON PF1.Produc' +
        'tID = PR1.ProductID AND PF1.HardwareFinishID = PR1.ProductFinish' +
        'ID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF1 ON HF1.ID = ' +
        'PF1.HardwareFinishID'
      
        #9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V1 ON V1.VendorID = PR1.Vendor' +
        'ID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR2 ON PR2.ID = SKU.Hardware' +
        'ID2'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF2 ON PF2.Produc' +
        'tID = PR2.ProductID AND PF2.HardwareFinishID = PR2.ProductFinish' +
        'ID'
      
        #9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF2 ON HF2.ID = ' +
        'PF2.HardwareFinishID'
      
        #9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V2 ON V2.VendorID = PR2.Vendor' +
        'ID'
      #9'WHERE LSV.FinalVersionDate IS NOT NULL AND LSV.JobID = @JOBID'
      #9') MTO'
      'WHERE MTO.PartNumber IS NOT NULL'
      ''
      ''
      
        'INSERT INTO #SourceData VALUES (1001, 417139, '#39'Qty'#39', '#39'TK111NSB'#39',' +
        ' '#39'New Item'#39', 10)'
      
        'INSERT INTO #SourceData VALUES (1001, 417140, '#39'Qty'#39', '#39'TK112NSB'#39',' +
        ' '#39'New Item'#39', 20)'
      ''
      'DECLARE @ITEMCOUNT INT'
      ''
      'SELECT @ITEMCOUNT = (SELECT COUNT(*) FROM #SourceData)'
      ''
      'IF @ITEMCOUNT > 0'
      'BEGIN'
      ''
      #9'DECLARE @POHeaderMap TABLE'
      #9'('
      #9#9'POHeaderID INT,'
      #9#9'VendorID   INT,'
      #9#9'JobID      INT'
      #9');'
      ''
      #9'-- Existing headers'
      #9'INSERT INTO @POHeaderMap'
      #9'('
      #9#9'POHeaderID,'
      #9#9'VendorID,'
      #9#9'JobID'
      #9')'
      #9'SELECT'
      #9#9'ID,'
      #9#9'VendorID,'
      #9#9'JobID'
      #9'FROM POHeaders'
      #9'WHERE EXISTS'
      #9'('
      #9#9'SELECT 1'
      #9#9'FROM #SourceData s'
      #9#9'WHERE s.VendorID = POHeaders.VendorID'
      #9#9'  AND s.JobID = POHeaders.JobID'
      #9');'
      ''
      #9'-- New headers'
      #9'INSERT INTO POHeaders'
      #9'('
      #9#9'VendorID,'
      #9#9'JobID'
      #9')'
      #9'OUTPUT'
      #9#9'INSERTED.ID,'
      #9#9'INSERTED.VendorID,'
      #9#9'INSERTED.JobID'
      #9'INTO @POHeaderMap'
      #9'SELECT DISTINCT'
      #9#9's.VendorID,'
      #9#9's.JobID'
      #9'FROM #SourceData s'
      #9'WHERE NOT EXISTS'
      #9'('
      #9#9'SELECT 1'
      #9#9'FROM POHeaders h'
      #9#9'WHERE h.VendorID = s.VendorID'
      #9#9'  AND h.JobID = s.JobID'
      #9');'
      ''
      #9'-- New items only'
      #9'INSERT INTO POItems'
      #9'('
      #9#9'POHeaderID,'
      #9#9'PartNumber,'
      #9#9'Cost'
      #9')'
      #9'SELECT'
      #9#9'm.POHeaderID,'
      #9#9's.PartNumber,'
      #9#9's.Cost'
      #9'FROM #SourceData s'
      #9'INNER JOIN @POHeaderMap m'
      #9#9'ON m.VendorID = s.VendorID'
      #9'   AND m.JobID = s.JobID'
      #9'WHERE NOT EXISTS'
      #9'('
      #9#9'SELECT 1'
      #9#9'FROM POItems i'
      #9#9'WHERE i.POHeaderID = m.POHeaderID'
      #9#9'  AND i.PartNumber = s.PartNumber'
      #9');'
      ''
      'END'
      ''
      'DROP TABLE #SourceData'
      '')
    ParamData = <
      item
        Name = 'JOBID'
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
    Left = 288
    Top = 468
  end
  object qryPOFound: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'SELECT COUNT(ID) AS POCount'
      'FROM POHeaders '
      'WHERE JobID = @JOBID'
      #9'AND CAST(CreatedDate AS DATE) = CAST(GETDATE() AS DATE)'
      #9'AND CreatedBy = @USERID')
    Left = 376
    Top = 468
    ParamData = <
      item
        Name = 'JOBID'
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
  end
end
