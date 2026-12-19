object frmFinalizeCabinetJobsSplits: TfrmFinalizeCabinetJobsSplits
  Left = 0
  Top = 0
  Caption = 'Split Jobs'
  ClientHeight = 384
  ClientWidth = 332
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 332
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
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
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 79
    Width = 332
    Height = 305
    Align = alClient
    Buttons = []
    Caption = 'Split Jobs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    DesignSize = (
      326
      299)
    object grdSplits: TcxGrid
      Left = 37
      Top = 21
      Width = 259
      Height = 270
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 0
      object tvSplits: TcxGridDBTableView
        DataController.DataSource = dsSplits
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'SplitPart'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSplitsJobNum
          end>
        NewItemRow.InfoText = 'Click here to add a new Type'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmFinalizeCabinetJobs.styOddRow
        object tvSplitsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvSplitsCalcPart: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.ValueType = 'String'
          DataBinding.Expression = #1'CONCATENATE([Add-On Part],[Split Part])'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvSplitsAddOnPart: TcxGridDBColumn
          Caption = 'Add-On Part'
          DataBinding.FieldName = 'AddOnPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSplitsSplitPart: TcxGridDBColumn
          Caption = 'Split Part'
          DataBinding.FieldName = 'SplitPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSplitsNewUpdate: TcxGridDBColumn
          Caption = 'New Part'
          DataBinding.FieldName = 'New'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvSplits: TcxGridLevel
        Caption = 'Type'
        GridView = tvSplits
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 332
    Height = 38
    Align = alTop
    TabOrder = 2
    object cxLabel1: TcxLabel
      Left = 40
      Top = 8
      Caption = '# of Splits Needed'
      TabOrder = 0
    end
    object edtSplitCount: TcxCurrencyEdit
      Left = 146
      Top = 6
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      Width = 63
    end
    object btnSplit: TButton
      Left = 224
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Split'
      TabOrder = 2
      OnClick = btnSplitClick
    end
  end
  object alDB: TActionList
    Images = dmFinalizeCabinetJobs.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 112
    Top = 8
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
  end
  object datSplits: TFDQuery
    CachedUpdates = True
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @COUNT INT = :SplitCount'
      'DECLARE @COUNTLOOP INT = 1'
      'DECLARE @ADDONPARTIN VARCHAR(20)'
      'DECLARE @ADDONPARTOUT VARCHAR(20)'
      ''
      'DECLARE @JOBNUM INT'
      'DECLARE @ADDONPART VARCHAR(10)'
      'DECLARE @PART VARCHAR(10)'
      'DECLARE @MAXPART VARCHAR(10)'
      
        'DECLARE @TABLE TABLE (JobID INT, JobNum INT, AddOnPart VARCHAR(1' +
        '0), SplitPart VARCHAR(10), CCPart VARCHAR(10), RPart VARCHAR(10)' +
        ', NewUpdate CHAR(1))'
      ''
      
        'SELECT @JOBNUM = JobNum, @ADDONPART = AddOnPart, @PART = Part FR' +
        'OM PCJobData WHERE ID = @JobID'
      ''
      '--SELECT @JOBNUM, @ADDONPART, @PART'
      ''
      'IF @PART = '#39'R'#39
      'BEGIN'
      #9'INSERT INTO @TABLE'
      #9'SELECT ID, JobNum, @ADDONPART, SplitPart, CCPart, RPart, '#39'U'#39
      #9'FROM PCJobData '
      
        #9'WHERE JobNum = @JOBNUM AND ISNULL(AddOnPart,-1) = ISNULL(@ADDON' +
        'PART,-1) AND '
      #9#9'ISNUMERIC(SplitPart) = 0 AND Part LIKE '#39'%R%'#39
      ''
      #9'--SELECT * FROM @TABLE '
      ''
      #9'SELECT @MAXPART = MAX(SplitPart) FROM @TABLE '
      ''
      #9'IF (@MAXPART IS NULL) OR (LEN(@MAXPART) = 0)'
      #9'BEGIN'
      
        #9#9'UPDATE @TABLE SET SplitPart = '#39'A'#39', NewUpdate = '#39'U'#39' WHERE (Spli' +
        'tPart IS NULL OR LEN(SplitPart) = 0)'
      #9#9'SET @COUNT = @COUNT - 1'
      #9'END'
      ''
      #9'WHILE @COUNTLOOP <= @COUNT'
      #9'BEGIN'
      
        #9#9'SELECT TOP 1 @ADDONPARTIN = SplitPart FROM @TABLE ORDER BY Spl' +
        'itPart DESC'
      
        #9#9'SET @ADDONPARTOUT = ISNULL(CHAR(ASCII(dbo.fnAlphaOnly(@ADDONPA' +
        'RTIN))+1),'#39'A'#39')'
      ''
      
        #9#9'INSERT INTO @TABLE (JobID, JobNum, AddOnPart, SplitPart, RPart' +
        ', NewUpdate)'
      #9#9'SELECT NULL, @JOBNUM, @ADDONPART, @ADDONPARTOUT,'#39'R'#39', '#39'I'#39
      ''
      #9#9'SET @COUNTLOOP = @COUNTLOOP + 1'
      #9'END'
      ''
      #9'SELECT * '
      
        #9#9',ISNULL(AddOnPart,'#39#39')+ISNULL(CCPart,'#39#39')+ISNULL(RPart,'#39#39')+ISNUL' +
        'L(SplitPart,'#39#39') AS CalcPart'
      #9'FROM @TABLE '
      #9'WHERE SplitPart IS NOT NULL '
      #9'ORDER BY SplitPart'
      'END'
      'ELSE'
      'BEGIN'
      #9'INSERT INTO @TABLE'
      #9'SELECT ID, JobNum, @ADDONPART, SplitPart, CCPart, RPart, '#39'U'#39
      #9'FROM PCJobData '
      
        #9'WHERE JobNum = @JOBNUM AND ISNULL(AddOnPart,-1) = ISNULL(@ADDON' +
        'PART,-1) AND '
      #9#9'ISNUMERIC(SplitPart) = 0 AND '
      #9#9'Part NOT LIKE '#39'%CC%'#39' AND '
      #9#9'Part NOT LIKE '#39'%S%'#39' AND '
      #9#9'Part NOT LIKE '#39'%R%'#39
      ''
      #9'--SELECT * FROM @TABLE '
      ''
      #9'SELECT @MAXPART = MAX(SplitPart) FROM @TABLE '
      ''
      #9'IF (@MAXPART IS NULL)'
      #9'BEGIN'
      
        #9#9'UPDATE @TABLE SET SplitPart = '#39'A'#39', NewUpdate = '#39'U'#39' WHERE Split' +
        'Part IS NULL'
      #9#9'SET @COUNT = @COUNT - 1'
      #9'END'
      ''
      #9'WHILE @COUNTLOOP <= @COUNT'
      #9'BEGIN'
      
        #9#9'SELECT TOP 1 @ADDONPARTIN = SplitPart FROM @TABLE ORDER BY Spl' +
        'itPart DESC'
      
        #9#9'SET @ADDONPARTOUT = ISNULL(CHAR(ASCII(dbo.fnAlphaOnly(@ADDONPA' +
        'RTIN))+1),'#39'A'#39')'
      ''
      
        #9#9'INSERT INTO @TABLE (JobID, JobNum, AddOnPart, SplitPart, NewUp' +
        'date)'
      #9#9'SELECT NULL, @JOBNUM, @ADDONPART, @ADDONPARTOUT, '#39'I'#39
      ''
      #9#9'SET @COUNTLOOP = @COUNTLOOP + 1'
      #9'END'
      ''
      #9'SELECT * '
      
        #9#9',ISNULL(AddOnPart,'#39#39')+ISNULL(SplitPart,'#39#39')+ISNULL(CCPart,'#39#39')+I' +
        'SNULL(RPart,'#39#39') AS CalcPart'
      #9'FROM @TABLE '
      #9'WHERE SplitPart IS NOT NULL '
      #9'ORDER BY SplitPart'
      'END'
      '')
    Left = 24
    Top = 161
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407517
      end
      item
        Name = 'SPLITCOUNT'
        DataType = ftInteger
        ParamType = ptInput
        Value = 4
      end>
  end
  object dsSplits: TDataSource
    DataSet = datSplits
    Left = 56
    Top = 161
  end
  object qryParts: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @JOBNUM INT'
      'DECLARE @PART VARCHAR(10)'
      ''
      
        'SELECT @JOBNUM = JobNum, @PART = AddOnPart  FROM PCJoBData WHERE' +
        ' ID = @JOBID'
      ''
      'SELECT JobNum, SplitPart'
      'FROM PCJobData '
      'WHERE JobNum = @JOBNUM AND Part = @PART AND '
      #9'ISNUMERIC(SplitPart) = 0 AND '
      #9'SplitPart NOT LIKE '#39'%CC%'#39' AND '
      #9'SplitPart NOT LIKE '#39'%S%'#39' AND '
      #9'SplitPart NOT LIKE '#39'%R%'#39' AND'
      #9'SplitPart IS NOT NULL'
      '')
    Left = 224
    Top = 15
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPCJobData: TFDQuery
    AfterPost = datPCJobDataAfterPost
    Connection = dmFinalizeCabinetJobs.conMPCS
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
      #9',ArchitectID'
      #9',DesignerID'
      ' '#9',pd_pctDES'
      #9',pd_SelectionsNeeded'
      #9',pd_ConstructionCutOffDate'
      #9',pd_CustomerMeeting'
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 128
    Top = 150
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
    OnNewRecord = datCustomTeamLogNewRecord
    Connection = dmFinalizeCabinetJobs.conMPCS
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
    Left = 128
    Top = 209
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402768
      end>
  end
  object cmdCopyChangeLog: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBIDFROM INT = :JobIDFrom'
      'DECLARE @JOBIDTO   INT = :JobIDTo'
      ''
      'INSERT INTO Changelog_Master'
      #9'(JobID'
      '    ,LogInDate'
      '    ,LoggedInBy'
      '    ,Contact'
      '    ,Comment'
      '    ,SiteReady'
      '    ,MfgStart'
      '    ,CommittedDelivery'
      '    ,PlannedInstall'
      '    ,Services'
      '    ,NextFollowUp'
      '    ,DeliveryStatus)'
      'SELECT @JOBIDTO AS JobID'
      #9',LogInDate'
      #9',LoggedInBy'
      #9',Contact'
      #9',Comment'
      #9',SiteReady'
      #9',MfgStart'
      #9',CommittedDelivery'
      #9',PlannedInstall'
      #9',Services'
      #9',NextFollowUp'
      #9',DeliveryStatus'
      'FROM ChangeLog_Master '
      'WHERE JobID = @JOBIDFROM'
      ''
      
        'UPDATE PCJobData SET Committed_Delivery_Qualifier = NF.DeliveryS' +
        'tatus'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN '
      #9'(SELECT ID, JobID, DeliveryStatus'
      #9' FROM dbo.ChangeLog_Master AS CLG'
      #9' WHERE (ID IN '
      #9#9'(SELECT MAX(ID) AS MaxID '
      #9#9' FROM dbo.ChangeLog_Master AS CL2'
      #9#9' WHERE (CLG.JobID = JobID) '
      #9#9'GROUP BY JobID))) AS NF ON NF.JobID = JD.ID'
      'WHERE JD.ID = @JOBIDTO')
    ParamData = <
      item
        Name = 'JOBIDFROM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBIDTO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 214
    Top = 209
  end
  object qrySplit: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PARTIN VARCHAR(20)'
      'DECLARE @PARTOUT VARCHAR(20)'
      ''
      'DECLARE @JOBNUM INT'
      'DECLARE @EXISTS BIT = 1'
      'DECLARE @REPLACEPART CHAR(1)'
      ''
      
        'SELECT @JOBNUM = JobNum , @PARTIN = Part FROM PCJobData WHERE ID' +
        ' = @JobID'
      'SET @REPLACEPART = dbo.fnAlphaOnly(@PARTIN)'
      ''
      '--SELECT @REPLACEPART'
      '--SELECT ISNULL(CHAR(ASCII(dbo.fnAlphaOnly(@PARTIN))+1),'#39'B'#39')'
      ''
      'WHILE @EXISTS = 1'
      'BEGIN'
      #9'IF LEN(@REPLACEPART) > 0'
      #9'BEGIN'
      
        #9#9'SET @PARTOUT = REPLACE(@PARTIN,@REPLACEPART,ISNULL(CHAR(ASCII(' +
        'dbo.fnAlphaOnly(@PARTIN))+1),'#39'B'#39')) '
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      
        #9#9'SET @PARTOUT = ISNULL(CHAR(ASCII(dbo.fnAlphaOnly(@PARTIN))+1),' +
        #39'B'#39')'
      #9'END'
      ''
      
        #9'SET @EXISTS = (SELECT COUNT(*) FROM PCJobData WHERE JobNum = @J' +
        'obNum AND Part = @PARTOUT)'
      #9'--SELECT @JOBNUM, @PARTOUT, @EXISTS'
      #9'IF @EXISTS = 1'
      #9'BEGIN'
      #9#9'SET @PARTIN = CHAR(ASCII(@PARTIN) + 1)'
      #9'END'
      'END'
      ''
      '--SELECT @PARTIN AS OldPart, @PARTOUT AS NewPart'
      ''
      'SELECT '
      #9' JD.JobNum'
      #9',@PARTOUT AS Part'
      #9',JD.Contractor'
      #9',JD.ContractorID'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.Customer_Expected_Delivery'
      #9',JD.Department'
      #9',JD.Sales_Field_Measure'
      #9',JD.Final_Field_Measure'
      #9',JD.Implement_Sales_Issues'
      #9',JD.Deposit_Received'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Approved_Sales'
      #9',JD.Green_Folder_Completed'
      #9',JD.Installed'
      #9',JD.Planned_Install_Date'
      #9',JD.Design_Deposit_Received'
      #9',JD.Deposit_Invoiced'
      #9',JD.PreLien_Sent'
      #9',JD.PreBill_Sent'
      #9',JD.Site_Ready_Date'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Mfg_Start'
      #9',JD.Planned_Install_Date'
      #9',JD.Services'
      #9',JD.Role_Contractor'
      #9',JD.Role_Buyer'
      #9',JD.Role_Owner'
      #9',JD.Role_Designer'
      #9',JD.Role_JobSuper'
      #9',JD.Lot_Num'
      #9',JD.pd_Release'
      #9',JD.pd_Plan'
      #9',JD.pd_pctPM'
      #9',JD.pd_pctDES'
      #9',JD.pd_BuildSequence'
      #9',JD.pd_PlannedFinalized'
      #9',JD.Committed_Delivery_Qualifier'
      #9',JD.Comments'
      #9',C.AccountManagerID'
      #9',JD.Scheduled_For_Measure'
      #9',JD.JobFolderLink'
      #9',JD.ProjectID'
      #9',JD.Site_Issues_Sent '
      #9',JD.pd_POApproval '
      #9',JD.ArchitectID '
      #9',JD.DesignerID '
      #9',JD.pd_SelectionsNeeded'
      #9',JD.pd_ConstructionCutOffDate'
      #9',JD.pd_CustomerMeeting'
      
        #9',CASE WHEN JD.Sales_Class = '#39'Add'#39' THEN '#39'Cont'#39' ELSE '#39'Add'#39' END AS' +
        ' Sales_Class'
      
        #9',CASE WHEN JD.Sales_Class = '#39'Add'#39' THEN NULL ELSE 1 END AS Split' +
        'Job'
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
      #9',PD.PCOID'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      'WHERE JD.ID = @JOBID'
      '')
    Left = 262
    Top = 137
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 347712
      end>
  end
  object updSetNoBid: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @CONTRACTORID INT = :ContractorID'
      'DECLARE @JOBID INT = :JobID'
      ''
      'DECLARE @USESAPPLIANCES BIT'
      'DECLARE @USESCOUNTERS BIT'
      'DECLARE @USESFLOORING BIT'
      'DECLARE @USESDESIGNSERVIES BIT'
      'DECLARE @USESWINDOWCOVERS BIT '
      ''
      'DECLARE @FOUNDAPPLIANCES INT'
      'DECLARE @FOUNDCOUNTERS INT'
      'DECLARE @FOUNDFLOORING INT'
      'DECLARE @FOUNDDESIGNSERVIES INT'
      'DECLARE @FOUNDWINDOWCOVERS INT'
      ''
      ''
      'SELECT '
      #9' @USESAPPLIANCES = UsesAppliances'
      #9',@USESCOUNTERS = UsesCounters'
      #9',@USESFLOORING = UsesFlooring'
      #9',@USESDESIGNSERVIES = UsesDesignServies'
      #9',@USESWINDOWCOVERS = UsesWindowCovers '
      'FROM ContractorProfile'
      'WHERE ContractorID = @CONTRACTORID'
      ''
      'IF @USESAPPLIANCES = 1'
      'BEGIN'
      
        #9'SET @FOUNDAPPLIANCES = (SELECT COUNT(ID) FROM Appliance_Jobs WH' +
        'ERE JobID = @JOBID)'
      #9'IF @FOUNDAPPLIANCES = 0'
      #9'BEGIN'
      
        #9#9'UPDATE ProductLineBids SET NoApplianceBidReasonID = 5 WHERE Jo' +
        'bID = @JOBID'
      #9'END'
      'END'
      ''
      'IF @USESCOUNTERS = 1'
      'BEGIN'
      
        #9'SET @FOUNDCOUNTERS = (SELECT COUNT(ID) FROM CounterTop_Jobs WHE' +
        'RE JobID = @JOBID)'
      #9'IF @FOUNDCOUNTERS = 0'
      #9'BEGIN'
      
        #9#9'UPDATE ProductLineBids SET NoCounterTopBidReasonID = 7 WHERE J' +
        'obID = @JOBID'
      #9'END'
      'END'
      ''
      'IF @USESFLOORING = 1'
      'BEGIN'
      
        #9'SET @FOUNDFLOORING = (SELECT COUNT(ID) FROM Floor_Jobs WHERE Jo' +
        'bID = @JOBID)'
      #9'IF @FOUNDFLOORING = 0'
      #9'BEGIN'
      
        #9#9'UPDATE ProductLineBids SET NoFloorBidReasonID = 6 WHERE JobID ' +
        '= @JOBID'
      #9'END'
      'END'
      ''
      'IF @USESDESIGNSERVIES = 1'
      'BEGIN'
      
        #9'SET @FOUNDDESIGNSERVIES = (SELECT COUNT(ID) FROM Design_Jobs WH' +
        'ERE JobID = @JOBID)'
      #9'IF @FOUNDDESIGNSERVIES = 0'
      #9'BEGIN'
      
        #9#9'UPDATE ProductLineBids SET NoDesignBidReasonID = 2 WHERE JobID' +
        ' = @JOBID'
      #9'END'
      'END'
      ''
      'IF @USESWINDOWCOVERS  = 1'
      'BEGIN'
      
        #9'SET @FOUNDWINDOWCOVERS = (SELECT COUNT(ID) FROM Window_Jobs WHE' +
        'RE JobID = @JOBID)'
      #9'IF @FOUNDWINDOWCOVERS = 0'
      #9'BEGIN'
      
        #9#9'UPDATE ProductLineBids SET NoWindowBidReasonID = 5 WHERE JobID' +
        ' = @JOBID'
      #9'END'
      'END'
      '')
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 214
    Top = 150
  end
  object updJobPart: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'UPDATE PCJobData SET SplitPart = '#39'A'#39' WHERE ID = :JobID'
      'UPDATE PCJobData SET Part = CalcPart WHERE ID = :JobID')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 40
    Top = 217
  end
  object updProductionData: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @OLDJOBID INT = :OldJobID'
      'DECLARE @NEWJOBID INT = :NewJobID'
      ''
      'INSERT INTO PCProductionData'
      #9'(JobID'
      #9',GarageLocation'
      #9',CabOptionsVersion'
      #9',AppSinkCTVersion'
      #9',IgnoreSelectionHold'
      #9',BuildingNumber'
      #9',PlanName'
      #9',UnitType'
      #9',RevisionDate'
      #9',RevisionBy'
      #9',RevisionComments'
      #9',ContractAmendmentNumber'
      #9',BaseContractAmount'
      #9',StructuralOptions'
      #9',HasStructuralOptions'
      #9',ReleaseRevisionDate'
      #9',ReleaseRevisionBy'
      #9',ReleaseRevisionComments'
      #9',PlanID'
      #9',PlanAmendmentID'
      #9',ForecastShipDate'
      #9',PCOID'
      #9',PCOLoggedBy'
      #9',PCOLoggedDate'
      #9',SelectionsComplete'
      #9',SelectionsReceived'
      #9',SelectionsReceivedBy'
      #9',SelectionsReceivedDate)'
      ''
      'SELECT @NEWJOBID'
      #9',GarageLocation'
      #9',CabOptionsVersion'
      #9',AppSinkCTVersion'
      #9',IgnoreSelectionHold'
      #9',BuildingNumber'
      #9',PlanName'
      #9',UnitType'
      #9',RevisionDate'
      #9',RevisionBy'
      #9',RevisionComments'
      #9',ContractAmendmentNumber'
      #9',BaseContractAmount'
      #9',StructuralOptions'
      #9',HasStructuralOptions'
      #9',ReleaseRevisionDate'
      #9',ReleaseRevisionBy'
      #9',ReleaseRevisionComments'
      #9',PlanID'
      #9',PlanAmendmentID'
      #9',ForecastShipDate'
      #9',PCOID'
      #9',PCOLoggedBy'
      #9',PCOLoggedDate'
      #9',SelectionsComplete'
      #9',SelectionsReceived'
      #9',SelectionsReceivedBy'
      #9',SelectionsReceivedDate'
      'FROM PCProductionData'
      'WHERE JobID = @OLDJOBID')
    ParamData = <
      item
        Name = 'OLDJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NEWJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 56
    Top = 279
  end
end
