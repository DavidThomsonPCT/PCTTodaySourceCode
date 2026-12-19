object frmJobAddOn: TfrmJobAddOn
  Left = 1507
  Top = 469
  BorderIcons = [biSystemMenu]
  Caption = 'Job Add-On'
  ClientHeight = 401
  ClientWidth = 867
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
    Top = 0
    Width = 867
    Height = 185
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 365
      Top = 69
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 336
      Top = 101
      Width = 57
      Height = 13
      Caption = 'Next Part #'
    end
    object Label3: TLabel
      Left = 330
      Top = 18
      Width = 188
      Height = 26
      Caption = 
        'Please enter the Job # that you would like to create an add-on f' +
        'or:'
      WordWrap = True
    end
    object edPartSearch: TcxTextEdit
      Left = 399
      Top = 98
      TabStop = False
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 50
    end
    object btnAddon: TcxButton
      Left = 438
      Top = 142
      Width = 80
      Height = 25
      Caption = 'Create Add-On'
      LookAndFeel.Kind = lfStandard
      TabOrder = 1
      OnClick = btnAddonClick
    end
    object btnSearch: TcxButton
      Left = 327
      Top = 142
      Width = 80
      Height = 25
      Caption = 'Search'
      LookAndFeel.Kind = lfStandard
      TabOrder = 0
      OnClick = btnSearchClick
    end
    object edJobNumSearch: TcxCurrencyEdit
      Left = 399
      Top = 66
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 3
      Width = 103
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 185
    Width = 867
    Height = 216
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
      Width = 273
      Height = 186
      Caption = 'Job Information'
      TabOrder = 0
      object lbljobnum: TLabel
        Left = 29
        Top = 21
        Width = 28
        Height = 13
        Caption = 'Job #'
      end
      object lblpart: TLabel
        Left = 166
        Top = 21
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object lblJobOwner: TLabel
        Left = 25
        Top = 102
        Width = 32
        Height = 13
        Caption = 'Owner'
      end
      object lblBuyer: TLabel
        Left = 29
        Top = 130
        Width = 28
        Height = 13
        Caption = 'Buyer'
      end
      object lblSalesRep: TLabel
        Left = 12
        Top = 46
        Width = 45
        Height = 13
        Caption = 'Cab. Rep'
      end
      object lbljobname: TLabel
        Left = 10
        Top = 75
        Width = 47
        Height = 13
        Caption = 'Job Name'
      end
      object edtOwner: TcxDBTextEdit
        Tag = 1
        Left = 64
        Top = 99
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object edtBuyer: TcxDBTextEdit
        Tag = 1
        Left = 63
        Top = 127
        DataBinding.DataField = 'Buyer'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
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
        TabOrder = 2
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
        TabOrder = 3
        Width = 70
      end
      object edtJobName: TcxDBTextEdit
        Tag = 1
        Left = 63
        Top = 72
        DataBinding.DataField = 'job_name'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 200
      end
      object cbSales_Initial: TcxDBLookupComboBox
        Left = 63
        Top = 45
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSalesReps
        Properties.OnChange = cbSales_InitialPropertiesChange
        TabOrder = 5
        Width = 82
      end
    end
    object gbJobSiteInfo: TGroupBox
      Left = 288
      Top = 20
      Width = 285
      Height = 186
      Caption = 'Job Site Information'
      TabOrder = 1
      object lblcity: TLabel
        Left = 46
        Top = 102
        Width = 19
        Height = 13
        Caption = 'City'
      end
      object lblstate: TLabel
        Left = 39
        Top = 130
        Width = 26
        Height = 13
        Caption = 'State'
      end
      object lblzip: TLabel
        Left = 119
        Top = 130
        Width = 14
        Height = 13
        Caption = 'Zip'
      end
      object lblsuitepobox: TLabel
        Left = 30
        Top = 69
        Width = 35
        Height = 26
        Alignment = taRightJustify
        Caption = 'Suite / PO Box'
        WordWrap = True
      end
      object lblstreetname: TLabel
        Left = 21
        Top = 48
        Width = 44
        Height = 13
        Caption = 'St. Name'
      end
      object lblstreetnum: TLabel
        Left = 24
        Top = 21
        Width = 41
        Height = 13
        Caption = 'Street #'
      end
      object edtStreetNum: TcxDBTextEdit
        Tag = 1
        Left = 71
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
        Left = 71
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
        Left = 71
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
        Left = 139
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
        Left = 71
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
        Left = 71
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
    object gbProjectInfo: TGroupBox
      Left = 586
      Top = 20
      Width = 266
      Height = 186
      Caption = 'Project Information'
      TabOrder = 2
      object lblMarket: TLabel
        Left = 11
        Top = 130
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Project Type'
      end
      object Label20: TLabel
        Left = 30
        Top = 102
        Width = 42
        Height = 13
        Caption = 'Designer'
      end
      object Label4: TLabel
        Left = 29
        Top = 75
        Width = 43
        Height = 13
        Caption = 'Architect'
      end
      object lblcontractor: TLabel
        Left = 20
        Top = 21
        Width = 52
        Height = 13
        Caption = 'Contractor'
      end
      object Label7: TLabel
        Left = 17
        Top = 41
        Width = 55
        Height = 26
        Alignment = taCenter
        Caption = 'Contractor Job Status'
        WordWrap = True
      end
      object Label5: TLabel
        Left = 28
        Top = 157
        Width = 44
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Type'
      end
      object cbMarkets: TcxDBComboBox
        Left = 78
        Top = 127
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'New Const'
          'Remodel'
          'Rebuild')
        TabOrder = 3
        Width = 175
      end
      object cbArchitect: TcxDBLookupComboBox
        Tag = 2
        Left = 78
        Top = 72
        DataBinding.DataField = 'ArchitectID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsContractors
        TabOrder = 1
        Width = 175
      end
      object cbDesigner: TcxDBLookupComboBox
        Tag = 2
        Left = 78
        Top = 99
        DataBinding.DataField = 'DesignerID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsContractors
        TabOrder = 2
        Width = 175
      end
      object cbContractor: TcxDBLookupComboBox
        Tag = 2
        Left = 78
        Top = 18
        DataBinding.DataField = 'ContractorID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsContractors
        TabOrder = 0
        Width = 175
      end
      object cbContrJobStatus: TcxDBComboBox
        Left = 78
        Top = 45
        BeepOnEnter = False
        DataBinding.DataField = 'CustomerJobStatus'
        DataBinding.DataSource = dsJobInfo
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Bidding'
          'Awarded')
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 4
        Width = 175
      end
      object cbPCProjectTypeID: TcxDBLookupComboBox
        Left = 78
        Top = 154
        DataBinding.DataField = 'PCProjectTypeID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPCProjectType
        Properties.OnChange = cbSales_InitialPropertiesChange
        TabOrder = 5
        Width = 175
      end
    end
  end
  object datNewAddOn: TADODataSet
    Connection = dmLeads.ConnMPCS
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @JOBNUM INT = :JobNum'#13#10'DECL' +
      'ARE @PART VARCHAR(10) = :Part'#13#10'DECLARE @USERID VARCHAR(50) = :Us' +
      'erID'#13#10'DECLARE @NEWJOBID INT '#13#10'DECLARE @JOBNUMPART VARCHAR(30)'#13#10#13 +
      #10'DECLARE @SALESREP VARCHAR(10) = :SalesRep'#13#10'DECLARE @CONTRACTORI' +
      'D INT = :ContractorID'#13#10'DECLARE @ARCHITECTID INT = :ArchitectID'#13#10 +
      'DECLARE @DESIGNERID INT = :DesignerID'#13#10'DECLARE @JOBSTATUS VARCHA' +
      'R(30) = :JobStatus'#13#10'DECLARE @JOBNAME VARCHAR(150) = :JobName'#13#10'DE' +
      'CLARE @PROJECTID INT = :ProjectID'#13#10'DECLARE @CONTRACTOR VARCHAR(5' +
      '0)'#13#10'DECLARE @PCPROJECTTYPEID INT = :PCProjectTypeID'#13#10#13#10'SET @CONT' +
      'RACTOR = (SELECT Name FROM Contractor WHERE ID = @CONTRACTORID)'#13 +
      #10#13#10'SET @ARCHITECTID = (SELECT CASE WHEN @ARCHITECTID = 0 THEN NU' +
      'LL ELSE @ARCHITECTID END)'#13#10'SET @DESIGNERID = (SELECT CASE WHEN @' +
      'DESIGNERID = 0 THEN NULL ELSE @DESIGNERID END)'#13#10'SET @JOBSTATUS =' +
      ' (SELECT CASE WHEN LEN(@JOBSTATUS) = 0 THEN NULL ELSE @JOBSTATUS' +
      ' END)'#13#10#13#10'SET @JOBNUMPART = (CAST(@JOBNUM AS VARCHAR(10))+'#39'-'#39'+@PA' +
      'RT)'#13#10#13#10'--DECLARE @PCPROJECTTYPEID INT'#13#10'--SET @PCPROJECTTYPEID = ' +
      '(CASE WHEN @SALESREP = '#39'PD'#39' THEN 2 ELSE 3 END)'#13#10#13#10'INSERT INTO PC' +
      'JobData '#13#10#9'(JobNum'#13#10#9',Part'#13#10#9',AddOnPart'#13#10#9',Sales_Class'#13#10#9',Contra' +
      'ctor'#13#10#9',ContractorID'#13#10#9',ContContact'#13#10#9',Job_Name'#13#10#9',Job_Location'#13 +
      #10#9',Customer_Expected_Delivery'#13#10#9',PriceScheduleID'#13#10#9',AccountManag' +
      'erID'#13#10#9',Sales_Initial'#13#10#9',CSRegion'#13#10#9',ArchitectID'#13#10#9',DesignerID'#13#10 +
      #9',ProjectID'#13#10#9',PCProjectTypeID'#13#10#9',Lot_Num'#13#10#9',Elevation'#13#10#9',pd_Rel' +
      'ease'#13#10#9',pd_ConstructionReleaseDate'#13#10#9',pd_ConstructionReleaseBy'#13#10 +
      #9',pd_BuildSequence)'#13#10'SELECT '#13#10#9' @JOBNUM'#13#10#9',@PART'#13#10#9',@PART'#13#10#9','#39'Ad' +
      'd'#39#13#10#9',@CONTRACTOR'#13#10#9',@CONTRACTORID'#13#10#9',ContContact'#13#10#9',@JOBNAME'#13#10#9 +
      ',Job_Location'#13#10#9',Customer_Expected_Delivery'#13#10#9',PriceScheduleID'#13#10 +
      #9',AccountManagerID'#13#10#9',@SALESREP'#13#10#9',(SELECT Region FROM CSRegion_' +
      'Reference WHERE SalesRep = Sales_Initial) '#13#10#9',@ARCHITECTID'#13#10#9',@D' +
      'ESIGNERID'#13#10#9',@PROJECTID'#13#10#9',@PCPROJECTTYPEID'#13#10#9',Lot_Num'#13#10#9',Elevat' +
      'ion'#13#10#9',pd_Release'#13#10#9',pd_ConstructionReleaseDate'#13#10#9',pd_Constructi' +
      'onReleaseBy'#13#10#9',pd_BuildSequence'#13#10'FROM PCJobData'#13#10'WHERE ID = @JOB' +
      'ID'#13#10#13#10'SET @NEWJOBID = @@IDENTITY'#13#10#13#10'INSERT INTO CustomTeamLog'#13#10#9 +
      '(jobnum'#13#10#9',loggedin'#13#10#9',LoggedInBy'#13#10#9',bidtype'#13#10#9',Street_Num'#13#10#9',St' +
      'reet_Name'#13#10#9',State'#13#10#9',Zip'#13#10#9',Number_Of_Units'#13#10#9',nextfollowupdate' +
      #13#10#9',SuitePOBox'#13#10#9',Lead_Provider'#13#10#9',Lead_Type'#13#10#9',Lead_Category'#13#10#9 +
      ',Lead_Source'#13#10#9',Closet_Bid'#13#10#9',Closet_Bid_Amount'#13#10#9',CustomerJobSt' +
      'atus)'#13#10'SELECT '#13#10#9'@NEWJOBID'#13#10#9',GETDATE()'#13#10#9',@USERID'#13#10#9',bidtype'#13#10#9 +
      ',Street_Num'#13#10#9',Street_Name'#13#10#9',State'#13#10#9',Zip'#13#10#9',Number_Of_Units'#13#10#9 +
      ',nextfollowupdate'#13#10#9',SuitePOBox'#13#10#9',Lead_Provider'#13#10#9',Lead_Type'#13#10#9 +
      ',Lead_Category'#13#10#9',Lead_Source'#13#10#9',Closet_Bid'#13#10#9',Closet_Bid_Amount' +
      #13#10#9',@JOBSTATUS'#13#10'FROM CustomTeamLog'#13#10'WHERE jobnum = @JOBID'#13#10#13#10'INS' +
      'ERT into ChangeLog'#13#10#9'(fielda'#13#10#9',JobID'#13#10#9',JobID_New'#13#10#9',datelogged' +
      #13#10#9',userlogged'#13#10#9',Contact'#13#10#9',why'#13#10#9',FollowUpSource'#13#10#9',changeto)'#13 +
      #10'VALUES '#13#10#9'('#39'FollowUp'#39#13#10#9',@JOBNUMPART'#13#10'    ,@NEWJOBID'#13#10'    ,GETD' +
      'ATE()'#13#10'    ,@USERID'#13#10#9','#39'SYSTEM'#39#13#10#9','#39'Initial Entry from Job Reque' +
      'st Form'#39#13#10#9','#39'Cab'#39#13#10'    ,GETDATE())'#13#10#13#10'INSERT INTO PCProductionDa' +
      'ta (JobID, BuildingNumber, PlanID, ArchitecturalLayout, GarageLo' +
      'cation)'#13#10'SELECT @NEWJOBID, BuildingNumber, PlanID, Architectural' +
      'Layout, GarageLocation'#13#10'FROM PCProductionData'#13#10'WHERE JobID = @JO' +
      'BID'#13#10#13#10'SELECT @NEWJOBID AS NewJobID'
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'JobNum'
        Size = -1
        Value = Null
      end
      item
        Name = 'Part'
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        Size = -1
        Value = Null
      end
      item
        Name = 'SalesRep'
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorID'
        Size = -1
        Value = Null
      end
      item
        Name = 'ArchitectID'
        Size = -1
        Value = Null
      end
      item
        Name = 'DesignerID'
        Size = -1
        Value = Null
      end
      item
        Name = 'JobStatus'
        Size = -1
        Value = Null
      end
      item
        Name = 'JobName'
        Size = -1
        Value = Null
      end
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PCProjectTypeID'
        Size = -1
        Value = Null
      end>
    Left = 560
    Top = 96
  end
  object qryRecipients: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT eMail'#13#10'FROM gasBinder.dbo.Users '#13#10'WHERE Status = '#39'ENABLED' +
      #39' AND eMail IS NOT NULL '#13#10#9'AND ((UserInitials = :UserID) OR (Not' +
      'ifyNewJob = 1 )) '
    Parameters = <
      item
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 5
        Value = Null
      end>
    Left = 677
    Top = 30
  end
  object qryContactInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 765
    Top = 30
  end
  object qryContractorInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Contractor'#13#10'WHERE ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 725
    Top = 30
  end
  object qryJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.PDSSalesRep'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Cont' +
      'ractor'#13#10#9',JD.ContractorID'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',' +
      'JD.Job_Location'#13#10#9',JD.JobStatus'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Accoun' +
      'tManagerID'#13#10#9',JD.Role_Contractor'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street' +
      '_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10#9 +
      ',CTL.Zip'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON CT' +
      'L.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 637
    Top = 30
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmLeads.ConnMPCS
    ProcedureName = 'spSendSQLEmailJobRequest;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 741
    Top = 93
  end
  object qryFindJob: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 704
    Top = 96
  end
  object datJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',JD' +
      '.Job_Name'#13#10#9',JD.Owner'#13#10#9',JD.Buyer'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Stree' +
      't_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',JD.Job_Location'#13#10#9',CTL.State'#13#10#9',CTL.' +
      'Zip'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.BidType'#13#10#9',JD.ContractorID'#13#10 +
      #9',C.Name AS Contractor'#13#10#9',JD.ArchitectID'#13#10#9',A.Name AS Architect'#13 +
      #10#9',JD.DesignerID'#13#10#9',D.Name AS Designer'#13#10#9',JD.ProjectID'#13#10#9',JD.PCP' +
      'rojectTypeID'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL O' +
      'N CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C On C.ID = JD' +
      '.ContractorID'#13#10#9'LEFT OUTER JOIN Contractor A On A.ID = JD.Archit' +
      'ectID'#13#10#9'LEFT OUTER JOIN Contractor D On D.ID = JD.DesignerID'#13#10'WH' +
      'ERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 48
    Top = 8
  end
  object dsJobInfo: TDataSource
    DataSet = cdsJobInfo
    Left = 48
    Top = 144
  end
  object qryContractors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',C.Name'#13#10#9',CR.Status'#13#10'FROM Contractor C'#13#10#9'INNER JO' +
      'IN ContractorOpenClosedReason CR ON CR.ID = C.OpenClosedID'#13#10'WHER' +
      'E CR.Status = '#39'Open'#39#13#10'ORDER BY C.Name'#13#10
    Parameters = <>
    Left = 112
    Top = 32
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 112
    Top = 88
  end
  object qrySalesReps: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT SalesRep'#13#10'FROM SalesReps'#13#10'WHERE Active  = 1'#13#10'ORDER BY Sal' +
      'esRep'
    Parameters = <>
    Left = 192
    Top = 32
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 192
    Top = 88
  end
  object dspJobInfo: TDataSetProvider
    DataSet = datJobInfo
    Left = 48
    Top = 56
  end
  object cdsJobInfo: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspJobInfo'
    Left = 48
    Top = 104
  end
  object qryJobParts: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM dbo.fnJobParts(:JobID,'#39'AddOn'#39')'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 216
    Top = 160
  end
  object qryPCProjectType: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PCProjectType'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 640
    Top = 152
  end
  object dsPCProjectType: TDataSource
    DataSet = qryPCProjectType
    Left = 672
    Top = 152
  end
end
