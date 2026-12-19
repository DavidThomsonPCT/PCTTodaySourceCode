object frmJobRepair: TfrmJobRepair
  Left = 1507
  Top = 469
  BorderIcons = [biSystemMenu]
  Caption = 'Job Repair'
  ClientHeight = 389
  ClientWidth = 911
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 911
    Height = 152
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 41
      Top = 40
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 12
      Top = 67
      Width = 57
      Height = 13
      Caption = 'Next Part #'
    end
    object Label3: TLabel
      Left = 18
      Top = 18
      Width = 294
      Height = 13
      Caption = 'Please enter the Job # that you would like to create a -R for:'
      WordWrap = True
    end
    object btnSearch: TcxButton
      Left = 29
      Top = 118
      Width = 86
      Height = 25
      Action = acSearch
      LookAndFeel.Kind = lfStandard
      TabOrder = 0
    end
    object edtJobNumSearch: TcxCurrencyEdit
      Left = 75
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      OnEnter = edtJobNumSearchEnter
      OnExit = edtJobNumSearchExit
      OnKeyDown = edtJobNumSearchKeyDown
      Width = 78
    end
    object cxLabel1: TcxLabel
      Left = 187
      Top = 38
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 211
    end
    object cbParts: TcxComboBox
      Left = 217
      Top = 37
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.ImmediateDropDownWhenActivated = True
      Properties.PopupAlignment = taCenter
      Properties.OnCloseUp = cbPartsPropertiesCloseUp
      TabOrder = 3
      OnExit = cbPartsPropertiesCloseUp
      Width = 64
    end
    object edtRPart: TcxDBTextEdit
      Tag = 1
      Left = 75
      Top = 64
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 62
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 193
    Width = 911
    Height = 196
    Align = alClient
    Buttons = []
    Caption = 'Job information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object gbJobInfo: TGroupBox
      Left = 3
      Top = 20
      Width = 295
      Height = 160
      Caption = 'Job Information'
      TabOrder = 0
      object lbljobnum: TLabel
        Left = 29
        Top = 21
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job #'
      end
      object lblpart: TLabel
        Left = 166
        Top = 21
        Width = 20
        Height = 13
        Alignment = taRightJustify
        Caption = 'Part'
      end
      object lblJobOwner: TLabel
        Left = 6
        Top = 102
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Contractor'
      end
      object lblSalesRep: TLabel
        Left = 12
        Top = 46
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cab. Rep'
      end
      object lbljobname: TLabel
        Left = 10
        Top = 75
        Width = 47
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Name'
      end
      object Label5: TLabel
        Left = 23
        Top = 129
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Project'
      end
      object edtContractor: TcxDBTextEdit
        Tag = 1
        Left = 64
        Top = 99
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object edtJobNum: TcxDBTextEdit
        Tag = 1
        Left = 64
        Top = 18
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentShowHint = False
        Properties.Alignment.Horz = taCenter
        ShowHint = False
        Style.TextColor = clWindowText
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 60
      end
      object edtPart: TcxDBTextEdit
        Tag = 1
        Left = 193
        Top = 18
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 70
      end
      object edtJobName: TcxDBTextEdit
        Tag = 1
        Left = 64
        Top = 72
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 200
      end
      object edtProjectName: TcxDBTextEdit
        Tag = 1
        Left = 63
        Top = 126
        DataBinding.DataField = 'ProjectName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 200
      end
      object edtSales_Initial: TcxDBTextEdit
        Tag = 1
        Left = 64
        Top = 45
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 70
      end
    end
    object gbJobSiteInfo: TGroupBox
      Left = 304
      Top = 20
      Width = 295
      Height = 160
      Caption = 'Job Site Information'
      TabOrder = 1
      object lblcity: TLabel
        Left = 57
        Top = 102
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = 'City'
      end
      object lblstate: TLabel
        Left = 50
        Top = 130
        Width = 26
        Height = 13
        Alignment = taRightJustify
        Caption = 'State'
      end
      object lblzip: TLabel
        Left = 129
        Top = 130
        Width = 14
        Height = 13
        Alignment = taRightJustify
        Caption = 'Zip'
      end
      object lblsuitepobox: TLabel
        Left = 7
        Top = 75
        Width = 69
        Height = 13
        Alignment = taRightJustify
        Caption = 'Suite / PO Box'
        WordWrap = True
      end
      object lblstreetname: TLabel
        Left = 32
        Top = 48
        Width = 44
        Height = 13
        Alignment = taRightJustify
        Caption = 'St. Name'
      end
      object lblstreetnum: TLabel
        Left = 35
        Top = 21
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Street #'
      end
      object edtStreetNum: TcxDBTextEdit
        Tag = 1
        Left = 82
        Top = 18
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 62
      end
      object edtCity: TcxDBTextEdit
        Tag = 1
        Left = 82
        Top = 99
        DataBinding.DataField = 'job_location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 200
      end
      object edtState: TcxDBTextEdit
        Tag = 1
        Left = 82
        Top = 127
        DataBinding.DataField = 'state'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 35
      end
      object edtZip: TcxDBTextEdit
        Tag = 1
        Left = 149
        Top = 127
        DataBinding.DataField = 'zip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 50
      end
      object edtSuitePOBox: TcxDBTextEdit
        Tag = 1
        Left = 82
        Top = 72
        DataBinding.DataField = 'suitepobox'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 62
      end
      object edtStreetName: TcxDBTextEdit
        Tag = 1
        Left = 82
        Top = 45
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 200
      end
    end
    object gbSalesInfo: TGroupBox
      Left = 605
      Top = 20
      Width = 295
      Height = 160
      Caption = 'Sales Information'
      TabOrder = 2
      object Label20: TLabel
        Left = 15
        Top = 102
        Width = 57
        Height = 13
        Alignment = taRightJustify
        Caption = 'Department'
      end
      object Label4: TLabel
        Left = 21
        Top = 75
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sales Date'
      end
      object lblcontractor: TLabel
        Left = 44
        Top = 21
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Buyer'
      end
      object Label7: TLabel
        Left = 40
        Top = 48
        Width = 32
        Height = 13
        Alignment = taRightJustify
        Caption = 'Owner'
        WordWrap = True
      end
      object Label6: TLabel
        Left = 43
        Top = 130
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Install'
      end
      object edtBuyer: TcxDBTextEdit
        Tag = 1
        Left = 78
        Top = 18
        DataBinding.DataField = 'Buyer'
        DataBinding.DataSource = dsPCJobData
        Properties.Alignment.Horz = taCenter
        Properties.OnChange = edtBuyerPropertiesChange
        Style.Color = 11777023
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object edtOwner: TcxDBTextEdit
        Tag = 1
        Left = 78
        Top = 45
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsPCJobData
        Properties.Alignment.Horz = taCenter
        Properties.OnChange = edtBuyerPropertiesChange
        Style.Color = 11777023
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 200
      end
      object edtApproved_Sales: TcxDBDateEdit
        Left = 78
        Top = 72
        DataBinding.DataField = 'Approved_Sales'
        DataBinding.DataSource = dsPCJobData
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtApproved_SalesPropertiesChange
        Style.Color = 11777023
        TabOrder = 2
        Width = 107
      end
      object cbInstall: TcxDBComboBox
        Left = 78
        Top = 126
        BeepOnEnter = False
        DataBinding.DataField = 'Install'
        DataBinding.DataSource = dsPCJobData
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Y'
          'N'
          'WILL CALL')
        Properties.OnChange = cbInstallPropertiesChange
        Style.Color = 11777023
        TabOrder = 4
        Width = 107
      end
      object cbDepartment: TcxDBLookupComboBox
        Left = 78
        Top = 99
        DataBinding.DataField = 'Department'
        DataBinding.DataSource = dsPCJobData
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'Department'
        Properties.ListColumns = <
          item
            FieldName = 'Department'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDepartment
        Properties.OnChange = cbDepartmentPropertiesChange
        Style.Color = 11777023
        TabOrder = 3
        Width = 200
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 911
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Hint = 'View Designer'
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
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
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton5: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 26
        Style = tbsSeparator
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.PDSSalesRep'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Cont' +
      'ractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.ArchitectID'#13#10#9',JD.Designe' +
      'rID'#13#10#9',JD.Job_Location'#13#10#9',JD.JobStatus'#13#10#9',JD.JobFolderLink'#13#10#9',JD' +
      '.AccountManagerID'#13#10#9',JD.Role_Contractor'#13#10#9',JD.Lot_Num'#13#10#9',JD.Depa' +
      'rtment'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Install'#13#10#9',CTL.Street_Num'#13#10#9',C' +
      'TL.Street_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL' +
      '.State'#13#10#9',CTL.Zip'#13#10#9',PP.ProjectName'#13#10'FROM PCJobData JD'#13#10#9'INNER J' +
      'OIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Co' +
      'ntractor C ON C.ID = JD.ContractorID'#13#10#9'LEft OUTER JOIN ProductPr' +
      'ojects PP ON PP.ID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 349
    Top = 182
  end
  object qryFindJob: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 648
    Top = 192
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 233
    Top = 9
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
    object acSearch: TAction
      Caption = 'Search'
      Hint = 'Search'
      OnExecute = acSearchExecute
    end
  end
  object qryJobsFound: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS Matches '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :J' +
      'obNum'#13#10
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 624
    Top = 112
  end
  object qryGetParts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT Part '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :JobNum'#13#10'ORDER BY ' +
      'Part'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 672
    Top = 112
  end
  object qryGetJobPartID: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :JobNum AND Part = :' +
      'Part'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 728
    Top = 112
  end
  object qryGetJobID: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID '#13#10'FROM PCJobData '#13#10'WHERE JobNum = :JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 776
    Top = 112
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 416
    Top = 183
  end
  object datPCJobData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datPCJobDataBeforePost
    AfterPost = datPCJobDataAfterPost
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ContractorID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',AddOnPart'#13#10#9',S' +
      'plitPart'#13#10#9',CCPart'#13#10#9',RPart'#13#10#9',Sales_Initial'#13#10#9',ProjectID'#13#10#9',Job' +
      '_Location'#13#10#9',Job_Name'#13#10#9',Lot_Num'#13#10#9',Customer_Expected_Delivery'#13#10 +
      #9',Qualifying_Close_Date'#13#10#9',JobFolderLink'#13#10#9',Buyer'#13#10#9',Owner'#13#10#9',Wo' +
      'od_Type'#13#10#9',Sales_Amount'#13#10#9',LF_Size'#13#10#9',Department'#13#10#9',Install'#13#10#9',I' +
      'nstalled'#13#10#9',DesignAgreementAmount'#13#10#9',Green_Folder_Completed'#13#10#9',S' +
      'ales_Field_Measure'#13#10#9',SalesEngReview'#13#10#9',Scheduled_For_Measure'#13#10#9 +
      ',Implement_Sales_Issues'#13#10#9',Final_Field_Measure'#13#10#9',ClosedBySalesE' +
      'ng'#13#10#9',Finalized_Sales_Amount'#13#10#9',Finalized_Sales'#13#10#9',HoursPerJob'#13#10 +
      #9',LF_Size_Final'#13#10#9',Services'#13#10#9',CADTool'#13#10#9',Construction_Type'#13#10#9',S' +
      'ite_Ready_Date'#13#10#9',Mfg_Start'#13#10#9',Committed_Delivery_Qualifier'#13#10#9',F' +
      'inish_Type'#13#10#9',Wood_Type_Final'#13#10#9',Comments'#13#10#9',Committed_Delivery_' +
      'Date'#13#10#9',Planned_Install_Date'#13#10#9',JobPrepComplete'#13#10#9',Deposit_Amoun' +
      't'#13#10#9',HasPreOrderMaterials'#13#10#9',Door_Vendor'#13#10#9',Orders'#13#10#9',Doors_Need' +
      'ed'#13#10#9',Percent_Complete_of_Job'#13#10#9',Doors_Due'#13#10#9',Closed_by_Mfg'#13#10#9',S' +
      'hipped'#13#10#9',Design_Deposit_Received'#13#10#9',Design_Deposit_Amount'#13#10#9',De' +
      'posit_Invoiced'#13#10#9',Deposit_Received'#13#10#9',PreLien_Sent'#13#10#9',PreBill_Se' +
      'nt'#13#10#9',In_Collections'#13#10#9',Final_Invoice'#13#10#9',Closed_by_payment'#13#10#9',Cl' +
      'osedByPaymentUser'#13#10#9',ClosedByPaymentDate '#13#10#9',Contractor'#13#10#9',pd_Re' +
      'lease'#13#10#9',pd_Plan'#13#10#9',pd_pctPM'#13#10#9',pd_BuildSequence'#13#10#9',AccountManag' +
      'erID'#13#10#9',Sales_Class'#13#10#9',Approved_Sales'#13#10#9',Role_Contractor'#13#10#9',Role' +
      '_Buyer'#13#10#9',Role_Owner'#13#10#9',Role_Designer'#13#10#9',Role_JobSuper'#13#10#9',pd_Pla' +
      'nnedFinalized'#13#10#9',SplitJob'#13#10#9',Site_Issues_Sent'#13#10'FROM PCJobData'#13#10'W' +
      'HERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 392
    Top = 57
  end
  object dsPCJobData: TDataSource
    DataSet = datPCJobData
    Left = 456
    Top = 57
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    BeforePost = datCustomTeamLogBeforePost
    OnNewRecord = datCustomTeamLogNewRecord
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',jobnum'#13#10#9',BidType'#13#10#9',Street_Num'#13#10#9',Street_Name'#13#10 +
      #9',SuitePOBox'#13#10#9',Zip'#13#10#9',State'#13#10#9',nextfollowupdate'#13#10#9',Number_Of_Un' +
      'its'#13#10#9',Lead_Provider'#13#10#9',Lead_Type'#13#10#9',Lead_Category'#13#10#9',Lead_Sourc' +
      'e'#13#10#9',loggedIn '#13#10#9',LoggedInBy'#13#10#9',bidamount'#13#10#9',LFbid'#13#10#9',bidsubmitt' +
      'ed'#13#10#9',bidlogtype'#13#10#9',CustomerJobStatus'#13#10#9',bidresultdate '#13#10'FROM Cu' +
      'stomTeamLog'#13#10'WHERE jobnum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 400
    Top = 105
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 456
    Top = 97
  end
  object qryRepair: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @ADDONPART VARCHAR(10)'#13#10'DEC' +
      'LARE @SPLITPART VARCHAR(10)'#13#10'DECLARE @CCPART VARCHAR(10)'#13#10'DECLAR' +
      'E @RPART VARCHAR(10)'#13#10'DECLARE @CALCPART VARCHAR(10)'#13#10#13#10'SELECT '#13#10 +
      #9'@ADDONPART = AddOnPart'#13#10#9',@SPLITPART = SplitPart'#13#10#9',@CCPART = C' +
      'CPart'#13#10#9',@RPART = RPart'#13#10#9',@CALCPART = CalcPart'#13#10'FROM dbo.fnJobP' +
      'arts(@JOBID,'#39'R'#39')'#13#10#13#10'SELECT '#13#10#9' JD.JobNum'#13#10#9',@CALCPART AS Part'#13#10#9 +
      ',@ADDONPART AS AddOnPart'#13#10#9',@SPLITPART AS SplitPart'#13#10#9',@CCPART A' +
      'S CCPart'#13#10#9',@RPART AS RPart'#13#10#9','#39'Repair'#39' AS Sales_Class'#13#10#9',C.Acco' +
      'untManagerID'#13#10#9',JD.Contractor'#13#10#9',JD.ContractorID'#13#10#9',JD.Job_Name'#13 +
      #10#9',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10' '#9',JD.Site_Ready_Date'#13#10#9 +
      ',JD.JobFolderLink'#13#10#9',JD.ProjectID'#13#10#9',CTL.jobnum'#13#10#9',CTL.BidType'#13#10 +
      #9',CTL.street_num'#13#10#9',CTL.street_name'#13#10#9',CTL.Zip'#13#10#9',CTL.Lead_Provi' +
      'der'#13#10#9',CTL.Lead_Type'#13#10#9',CTL.Lead_Category'#13#10#9',CTL.Lead_Source'#13#10#9',' +
      'CTL.Number_of_Units'#13#10#9',CTL.bidsubmitted'#13#10'FROM PCJobData JD'#13#10#9'INN' +
      'ER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOI' +
      'N Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = @JOBID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end>
    Left = 568
    Top = 65
  end
  object qryDepartment: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT Department'#13#10'FROM Department'#13#10
    Parameters = <>
    Left = 232
    Top = 121
  end
  object dsDepartment: TDataSource
    DataSet = qryDepartment
    Left = 232
    Top = 168
  end
  object insPCProductionData: TADOCommand
    CommandText = 
      'DECLARE @OLDJOBID INT = :OldJobID'#13#10'DECLARE @NEWJOBID INT = :NewJ' +
      'obID'#13#10#13#10'INSERT INTO PCProductionData (JobID, PCOID, PlanID, Arch' +
      'itecturalLayout, GarageLocation)'#13#10'SELECT @NEWJOBID AS JobID, PCO' +
      'ID, PlanID, ArchitecturalLayout, GarageLocation'#13#10'FROM PCProducti' +
      'onData'#13#10'WHERE JobID = @OLDJOBID'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'OldJobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'NewJobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 520
    Top = 161
  end
end
