inherited frmCabinetContractChanges: TfrmCabinetContractChanges
  Left = 2104
  Top = 53
  Caption = 'Cabinet Contract Change'
  ClientHeight = 481
  ClientWidth = 1005
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1023
  ExplicitHeight = 522
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 462
    Width = 1005
    ExplicitTop = 462
    ExplicitWidth = 1005
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1005
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCabinetContractChanges.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object gbJobSearch: TGroupBox
      Left = 149
      Top = -2
      Width = 143
      Height = 38
      Caption = 'Job Search'
      TabOrder = 1
      object edtJobSearch: TcxTextEdit
        Left = 6
        Top = 14
        TabOrder = 0
        TextHint = 'Enter Job #'
        OnKeyDown = edtJobSearchKeyDown
        Width = 134
      end
    end
    object btnSearch: TButton
      Left = 308
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Search'
      TabOrder = 2
      OnClick = btnSearchClick
    end
  end
  object pnlContractChange: TJvCaptionPanel [2]
    Left = 0
    Top = 228
    Width = 1005
    Height = 234
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Contract Change Finalized Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label8: TLabel
      Left = 828
      Top = 197
      Width = 38
      Height = 13
      Alignment = taRightJustify
      Caption = 'Shipped'
    end
    object lblFinalizedAmount: TcxLabel
      Left = 23
      Top = 26
      Caption = 'Finalized Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 108
    end
    object edtFinalizedSalesAmount: TcxDBCurrencyEdit
      Left = 114
      Top = 24
      BeepOnEnter = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtFinalizedSales: TcxDBDateEdit
      Left = 114
      Top = 53
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobInfo
      TabOrder = 2
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 37
      Top = 54
      Caption = 'Finalized Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 108
    end
    object cxLabel2: TcxLabel
      Left = 253
      Top = 48
      Caption = 'Green Folder Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 4
      Width = 69
      AnchorX = 322
    end
    object edtGreenFolderCompleted: TcxDBDateEdit
      Left = 328
      Top = 53
      DataBinding.DataField = 'Green_Folder_Completed'
      DataBinding.DataSource = dsJobInfo
      TabOrder = 5
      Width = 121
    end
    object lblComments2: TcxLabel
      Left = 54
      Top = 77
      Caption = 'Finalized Sales Comments'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 6
      Width = 54
      AnchorX = 108
    end
    object memFinalizedSalesComments: TcxDBMemo
      Left = 114
      Top = 80
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.ScrollBars = ssVertical
      TabOrder = 7
      Height = 78
      Width = 364
    end
    object lblServices: TcxLabel
      Left = 64
      Top = 166
      Caption = 'Services'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 8
      Width = 44
      AnchorX = 108
    end
    object edtServices: TcxDBTextEdit
      Left = 114
      Top = 164
      BeepOnEnter = False
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      OnEnter = edtServicesEnter
      Width = 121
    end
    object lblSiteReadyDate2: TcxLabel
      Left = 52
      Top = 195
      Caption = 'Site Ready'
      TabOrder = 10
    end
    object edtSiteReadyDate: TcxDBDateEdit
      Tag = -3
      Left = 114
      Top = 193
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
    object cxLabel12: TcxLabel
      Left = 326
      Top = 166
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 12
      Width = 49
      AnchorX = 375
    end
    object edtMfgStartDate: TcxDBDateEdit
      Left = 381
      Top = 164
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
    object lblCommittedDelivery: TcxLabel
      Left = 276
      Top = 195
      AutoSize = False
      Caption = 'Committed Delivery'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 14
      Height = 22
      Width = 99
      AnchorX = 375
    end
    object edtCommittedDelivery: TcxDBDateEdit
      Left = 381
      Top = 193
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 15
      OnEnter = edtServicesEnter
      Width = 121
    end
    object lblPlannedInstall: TcxLabel
      Left = 575
      Top = 166
      Caption = 'Planned Install'
      TabOrder = 16
    end
    object edtPlannedInstall: TcxDBDateEdit
      Left = 655
      Top = 164
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 17
      OnEnter = edtServicesEnter
      Width = 121
    end
    object cxLabel15: TcxLabel
      Left = 556
      Top = 195
      AutoSize = False
      Caption = 'Delivery Status'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 18
      Height = 16
      Width = 93
      AnchorX = 649
    end
    object edtQualifier: TcxDBComboBox
      Left = 655
      Top = 193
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
      TabOrder = 19
      OnEnter = edtServicesEnter
      Width = 121
    end
    object edtShipped: TcxDBDateEdit
      Left = 873
      Top = 194
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 90
    end
  end
  object pnlJobInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 1005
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
    TabOrder = 3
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
    object Label11: TLabel
      Left = 782
      Top = 25
      Width = 109
      Height = 13
      Alignment = taRightJustify
      Caption = 'Main Job Shipped Date'
    end
    object Label3: TLabel
      Left = 202
      Top = 160
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object Label9: TLabel
      Left = 391
      Top = 160
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label10: TLabel
      Left = 592
      Top = 160
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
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
      Width = 212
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
    object edtMainJobShipped: TcxDBDateEdit
      Left = 897
      Top = 22
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dsMainJob
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 90
    end
    object edtDepartment: TcxDBTextEdit
      Left = 265
      Top = 157
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 69
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 458
      Top = 157
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 90
    end
    object edtLoggedInBy: TcxDBTextEdit
      Left = 648
      Top = 157
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 73
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 602
    Top = 65532
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 575
    Top = 65532
  end
  inherited tmrCheckUpdate: TTimer
    Left = 630
    Top = 65532
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 547
    Top = 65532
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 520
    Top = 65532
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
      ReportDocument.CreationDate = 45503.431883402780000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object datJobInfo: TFDQuery
    Connection = dmCabinetContractChanges.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.CalcPart '
      #9',JD.AddonPart '
      #9',JD.Sales_Initial'
      #9',JD.ContractorID'
      #9',C.Name AS ContractorName'
      #9',JD.Job_Name'
      #9',CTL.bidtype'
      #9',JD.ProjectID'
      #9',PP.ProjectName'
      ' '#9',JD.Lot_Num'
      #9',JD.Department'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.LoggedInBy'
      #9',CTL.loggedin'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.Finalized_Sales'
      #9',JD.Green_Folder_Completed'
      #9',JD.Comments'
      #9',JD.Services'
      #9',JD.Site_Ready_Date'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Planned_Install_Date'
      #9',JD.Committed_Delivery_Qualifier'
      #9',JD.Shipped'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 112
    Top = 296
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object ActionList1: TActionList
    Images = dmCabinetContractChanges.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 704
    object acSave: TAction
      Caption = 'acSave'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qryMainJob: TFDQuery
    Connection = dmCabinetContractChanges.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.CalcPart '
      #9',JD.Shipped'
      'FROM PCJobData JD'
      'WHERE JD.JobNum = :JobNum AND JD.AddOnPart = :AddOnPart'
      'ORDER BY ID ')
    Left = 248
    Top = 296
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ADDONPART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMainJob: TDataSource
    DataSet = qryMainJob
    Left = 248
    Top = 352
  end
  object qryContract: TFDQuery
    Connection = dmCabinetContractChanges.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'DECLARE @ADDON VARCHAR(10)'
      'DECLARE @SPLIT VARCHAR(10)'
      'DECLARE @NEWCC VARCHAR(10)'
      'DECLARE @JOBNUM VARCHAR(10)'
      'DECLARE @MAXCC VARCHAR(10)'
      'DECLARE @COMMITTED DATETIME'
      ''
      'SELECT @JOBNUM = JobNum, @ADDON = AddOnPart'
      'FROM PCJobData'
      'WHERE ID = @JOBID'
      ''
      
        'SELECT @MAXCC = MAX(CCPART) FROM PCJobData WHERE JobNum = @JOBNU' +
        'M AND ISNULL(AddOnPart,'#39#39') = ISNULL(@ADDON,'#39#39')'
      ''
      
        'SET @NEWCC = (SELECT CASE WHEN dbo.NumericOnly(@MAXCC) IS NULL T' +
        'HEN '#39'CC1'#39' ELSE '#39'CC'#39'+ CAST((dbo.NumericOnly(@MAXCC) + 1) AS VARCH' +
        'AR(10)) END)'
      
        'SET @COMMITTED = (SELECT TOP 1 Committed_Delivery_Date FROM PCJo' +
        'bData WHERE JobNum = @JOBNUM AND ISNULL(AddOnPart,'#39#39') = ISNULL(@' +
        'ADDON,'#39#39'))'
      ''
      'SELECT '
      #9' JD.JobNum'
      #9',ISNULL(JD.AddOnPart,'#39#39') +'
      #9'  ISNULL(@NEWCC,'#39#39') +'
      #9'   ISNULL(JD.RPart,'#39#39') AS Part'
      #9',JD.AddOnPart'
      #9',JD.SplitPart'
      #9',@NEWCC AS CCPart'
      #9',JD.RPart'
      #9','#39'CC'#39' AS Sales_Class'
      #9',C.AccountManagerID'
      #9',JD.Contractor'
      #9',JD.Owner'
      #9',JD.Buyer'
      #9',JD.ContractorID'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.JobFolderLink'
      #9',JD.ProjectID'
      #9',JD.Planned_Install_Date'
      #9',JD.Approved_Sales'
      #9',JD.Finalized_Sales'
      
        #9',CASE WHEN JD.Shipped IS NOT NULL THEN CONVERT(VARCHAR(10),GETD' +
        'ATE(), 101) ELSE NULL END AS Shipped'
      #9',CONVERT(VARCHAR(10),GETDATE(), 101) AS Site_Ready_Date'
      
        #9',CASE WHEN JD.Shipped IS NOT NULL THEN CONVERT(VARCHAR(10),GETD' +
        'ATE(), 101) ELSE CONVERT(VARCHAR(10),(SELECT DATEADD(DAY, (8 - D' +
        'ATEPART(WEEKDAY, GETDATE())), GETDATE())),101) END AS Mfg_Start'
      
        #9',CASE WHEN JD.Shipped IS NOT NULL THEN CONVERT(VARCHAR(10),GETD' +
        'ATE(), 101) ELSE CONVERT(VARCHAR(10),@COMMITTED, 101) END AS Com' +
        'mitted_Delivery_Date'
      #9',NULL AS Planned_Install_Date'
      #9',CTL.jobnum'
      #9',CTL.BidType'
      #9',CTL.street_num'
      #9',CTL.street_name'
      #9',CTL.Zip'
      #9',CTL.Lead_Provider'
      #9',CTL.Lead_Type'
      #9',CTL.Lead_Category'
      #9',CTL.Lead_Source'
      #9',CTL.Number_of_Units'
      #9',CTL.bidsubmitted'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = @JOBID '
      '')
    Left = 727
    Top = 113
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 368513
      end>
  end
  object datPCJobData: TFDQuery
    AfterPost = datPCJobDataAfterPost
    Connection = dmCabinetContractChanges.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',ContractorID'
      #9',JobNum'
      #9',Part'
      #9',AddOnPart'
      #9',SplitPart'
      #9',CCPart'
      #9',RPart'
      #9',Sales_Initial'
      #9',ProjectID'
      #9',Job_Location'
      #9',Job_Name'
      #9',Lot_Num'
      #9',Customer_Expected_Delivery'
      #9',Qualifying_Close_Date'
      #9',JobFolderLink'
      #9',Buyer'
      #9',Owner'
      #9',Wood_Type'
      #9',Sales_Amount'
      #9',LF_Size'
      #9',Department'
      #9',Install'
      #9',Installed'
      #9',DesignAgreementAmount'
      #9',Green_Folder_Completed'
      #9',Sales_Field_Measure'
      #9',SalesEngReview'
      #9',Scheduled_For_Measure'
      #9',Implement_Sales_Issues'
      #9',Final_Field_Measure'
      #9',ClosedBySalesEng'
      #9',Finalized_Sales_Amount'
      #9',Finalized_Sales'
      #9',HoursPerJob'
      #9',LF_Size_Final'
      #9',Services'
      #9',CADTool'
      #9',Construction_Type'
      #9',Site_Ready_Date'
      #9',Mfg_Start'
      #9',Committed_Delivery_Qualifier'
      #9',Finish_Type'
      #9',Wood_Type_Final'
      #9',Comments'
      #9',Committed_Delivery_Date'
      #9',Planned_Install_Date'
      #9',JobPrepComplete'
      #9',Deposit_Amount'
      #9',HasPreOrderMaterials'
      #9',Door_Vendor'
      #9',Orders'
      #9',Doors_Needed'
      #9',Percent_Complete_of_Job'
      #9',Doors_Due'
      #9',Closed_by_Mfg'
      #9',Shipped'
      #9',Design_Deposit_Received'
      #9',Design_Deposit_Amount'
      #9',Deposit_Invoiced'
      #9',Deposit_Received'
      #9',PreLien_Sent'
      #9',PreBill_Sent'
      #9',In_Collections'
      #9',Final_Invoice'
      #9',Closed_by_payment'
      #9',ClosedByPaymentUser'
      #9',ClosedByPaymentDate '
      #9',Contractor'
      #9',pd_Release'
      #9',pd_Plan'
      #9',pd_pctPM'
      #9',pd_BuildSequence'
      #9',AccountManagerID'
      #9',Sales_Class'
      #9',Approved_Sales'
      #9',Role_Contractor'
      #9',Role_Buyer'
      #9',Role_Owner'
      #9',Role_Designer'
      #9',Role_JobSuper'
      #9',pd_PlannedFinalized'
      #9',SplitJob'
      #9',Site_Issues_Sent'
      #9',pd_POApproval'
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 760
    Top = 112
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402768
      end>
  end
  object datCustomTeamLog: TFDQuery
    BeforePost = datCustomTeamLogBeforePost
    Connection = dmCabinetContractChanges.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',jobnum'
      #9',BidType'
      #9',Street_Num'
      #9',Street_Name'
      #9',SuitePOBox'
      #9',Zip'
      #9',State'
      #9',nextfollowupdate'
      #9',Number_Of_Units'
      #9',Lead_Provider'
      #9',Lead_Type'
      #9',Lead_Category'
      #9',Lead_Source'
      #9',loggedIn '
      #9',LoggedInBy'
      #9',bidamount'
      #9',LFbid'
      #9',bidsubmitted'
      #9',bidlogtype'
      #9',CustomerJobStatus'
      #9',bidresultdate '
      'FROM CustomTeamLog'
      'WHERE jobnum = :JobID')
    Left = 792
    Top = 113
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402768
      end>
  end
  object cmdChangeLog: TFDCommand
    Connection = dmCabinetContractChanges.conMPCS
    CommandText.Strings = (
      'SELECT TOP 10 *'
      'FROM ChangeLog_Master'
      'ORDER BY ID DESC'
      ''
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(10) = :UserID'
      'DECLARE @SALESREP VARCHAR(10)'
      'DECLARE @JOBNUM INT'
      'DECLARE @COMMITTED DATETIME'
      'DECLARE @NEXTSUNDAY DATETIME'
      'DECLARE @SHIPPED DATETIME'
      ''
      'SELECT @SALESREP = Sales_Initial '
      #9',@JOBNUM = JobNum'
      #9',@SHIPPED = Shipped'
      'FROM PCJObData '
      'WHERE ID = @JOBID'
      ''
      
        'SET @COMMITTED = (SELECT TOP 1 Committed_Delivery_Date FROM PCJo' +
        'bData WHERE JobNum = @JOBNUM ORDER BY ID)'
      ''
      'IF @SHIPPED IS NOT NULL'
      'BEGIN'
      #9'INSERT INTO ChangeLog_Master '
      
        #9#9'(JobID,DeliveryStatus,Contact,Services,SiteReady,MfgStart,Comm' +
        'ittedDelivery,Comment,LogInDate,LoggedInBy) '
      #9'VALUES '
      
        #9#9'(@JOBID, '#39'Best Guess'#39',@SALESREP,'#39'Will-Call'#39',CONVERT(VARCHAR(10' +
        '),GetDate(),101),CONVERT(VARCHAR(10),GetDate(),101),CONVERT(VARC' +
        'HAR(10),GetDate(),101),'#39'CC record Created'#39',GETDATE(),@USERID)'
      'END'
      'ELSE'
      'BEGIN'
      
        #9'SET @NEXTSUNDAY = CONVERT(VARCHAR(10),(SELECT DATEADD(DAY, (8 -' +
        ' DATEPART(WEEKDAY, GETDATE())), GETDATE())),120)'
      ''
      #9'INSERT INTO ChangeLog_Master '
      
        #9#9'(JobID,DeliveryStatus,Contact,Services,SiteReady,MfgStart,Comm' +
        'ittedDelivery, Comment,LogInDate,LoggedInBy) '
      #9'VALUES '
      
        #9#9'(@JOBID, '#39'Best Guess'#39',@SALESREP,'#39'Will-Call'#39',CONVERT(VARCHAR(10' +
        '),GetDate(),101),@NEXTSUNDAY,@COMMITTED,'#39'CC record Created'#39',GETD' +
        'ATE(),@USERID)'
      'END'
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
    Left = 824
    Top = 113
  end
  object qryIsJobCC: TFDQuery
    Connection = dmCabinetContractChanges.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT CASE WHEN CHARINDEX('#39'CC'#39',Part) > 0 THEN 1 ELSE 0 END AS I' +
        'sJobCC'
      'FROM PCJobData'
      'WHERE ID = :JobID'
      '')
    Left = 632
    Top = 268
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
