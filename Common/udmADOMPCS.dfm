object dmADOMPCS: TdmADOMPCS
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 975
  Width = 826
  object dbMPCS: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;User ID=sa;Initial Catalog=mpcs;Data Source=PCT-SQLPROD' +
      ';Use Procedure for Prepare=1;Auto Translate=True;Packet Size=409' +
      '6;Workstation ID=GX745-5BPMGC1;Use Encryption for Data=False;Tag' +
      ' with column collation when possible=False;'
    DefaultDatabase = 'mpcs'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 66
    Top = 18
  end
  object ADOQueryHoliday: TADOQuery
    Connection = dbMPCS
    Parameters = <>
    Left = 276
    Top = 760
  end
  object dsBidLog: TDataSource
    DataSet = qryBidLog
    Left = 38
    Top = 72
  end
  object dsSalesLog: TDataSource
    DataSet = qrySalesLog
    Left = 38
    Top = 118
  end
  object dsScheduleLog: TDataSource
    DataSet = qryScheduleLog
    Left = 38
    Top = 164
  end
  object dsDesignLog: TDataSource
    DataSet = qryDesignLog
    Left = 38
    Top = 210
  end
  object qryDesignLog: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select * from designlog WHERE projectschedulecomp is not null AN' +
        'D designcomp is null AND Sales_Initial <> '#39'PD'#39' AND Sales_Initial' +
        ' <> '#39'CS'#39' AND Sales_Initial <> '#39'PT'#39)
    Left = 164
    Top = 210
  end
  object qryScheduleLog: TADOQuery
    Connection = dbMPCS
    CursorLocation = clUseServer
    Parameters = <>
    SQL.Strings = (
      
        'select * from projectschedule where finalized_sales is null AND ' +
        'projectschedulecomp is null AND Approved_Sales is not null AND S' +
        'ales_Initial <> '#39'PD'#39' AND Sales_Initial <> '#39'CS'#39' AND Sales_Initial' +
        ' <> '#39'PT'#39)
    Left = 164
    Top = 163
  end
  object qrySalesLog: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    BeforePost = qrySalesLogBeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM bidlog WHERE saleslogclosed is null')
    Left = 164
    Top = 118
  end
  object qryBidLog: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM bidlog WHERE bidclosed is null')
    Left = 164
    Top = 72
  end
  object dsEngineeringLog: TDataSource
    DataSet = tblEngineeringLog
    Left = 284
    Top = 70
  end
  object dsApprovalLog: TDataSource
    DataSet = tblApprovalLog
    Left = 284
    Top = 118
  end
  object dsFinalizedLog: TDataSource
    DataSet = tblFinalizedLog
    Left = 284
    Top = 166
  end
  object dsSummary: TDataSource
    DataSet = tblSummary
    Left = 284
    Top = 212
  end
  object tblEngineeringLog: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filter = 
      'designappccomp <> null AND engineeringcomp = null AND Sales_Init' +
      'ial <> '#39'PD'#39' AND Sales_Initial <> '#39'CS'#39' AND Sales_Initial <> '#39'PT'#39
    Filtered = True
    TableName = 'engineeringlog'
    Left = 384
    Top = 70
  end
  object tblApprovalLog: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filter = 
      'designcomp <> null AND designappccomp = null AND Sales_Initial <' +
      '> '#39'PD'#39' AND Sales_Initial <> '#39'CS'#39' AND Sales_Initial <> '#39'PT'#39
    Filtered = True
    TableName = 'designappvlog'
    Left = 384
    Top = 118
  end
  object tblFinalizedLog: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filter = 
      'engineeringcomp <> null AND finalizedcomp = null AND Sales_Initi' +
      'al <> '#39'PD'#39' AND Sales_Initial <> '#39'CS'#39' AND Sales_Initial <> '#39'PT'#39
    Filtered = True
    TableName = 'finalizedlog'
    Left = 384
    Top = 164
  end
  object tblSummary: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from customlog')
    Left = 384
    Top = 212
  end
  object dsSysObjects: TDataSource
    DataSet = qrySysObjects
    Left = 284
    Top = 270
  end
  object qrySysObjects: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from sysobjects where xtype = '#39'U'#39)
    Left = 384
    Top = 270
  end
  object dsUsers: TDataSource
    DataSet = tblUsers
    Left = 166
    Top = 16
  end
  object tblUsers: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    IndexFieldNames = 'UserID'
    TableName = 'Users'
    Left = 266
    Top = 16
  end
  object dsWorkorderView: TDataSource
    DataSet = tblWorkorderView
    Left = 38
    Top = 255
  end
  object tblWorkorderView: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    TableName = 'WorkOrder_View'
    Left = 164
    Top = 255
  end
  object dsWorkorder: TDataSource
    DataSet = tblWorkorderView
    Left = 38
    Top = 303
  end
  object tblWorkorder: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'workorder'
    Left = 164
    Top = 303
  end
  object dsPCJobData: TDataSource
    DataSet = tblPCJobData
    Left = 38
    Top = 351
  end
  object tblPCJobData: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'PCJobData'
    Left = 164
    Top = 351
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 284
    Top = 330
  end
  object qrySearch: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * From SurveyView')
    Left = 384
    Top = 330
  end
  object qrySearch1: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * From SysParm')
    Left = 384
    Top = 378
  end
  object dsSearch1: TDataSource
    DataSet = qrySearch1
    Left = 284
    Top = 378
  end
  object qrySearch2: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * From SysParm')
    Left = 384
    Top = 434
  end
  object dsSearch2: TDataSource
    DataSet = qrySearch2
    Left = 284
    Top = 434
  end
  object qrySearch3: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT errorid, jobnum, part, MainDept, MainItem, MainError, err' +
        'orComments, wonum FROM CompanyErrors'
      'where (jobnum = 28101) and wonum is null'
      'order by errorid')
    Left = 384
    Top = 482
  end
  object dsSearch3: TDataSource
    DataSet = qrySearch3
    Left = 286
    Top = 482
  end
  object dsDataEntryView: TDataSource
    DataSet = tblDataEntryView
    Left = 38
    Top = 407
  end
  object tblDataEntryView: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'DataEntryView'
    Left = 164
    Top = 407
  end
  object dsLeads_Contacts: TDataSource
    DataSet = tblLeads_Contacts
    Left = 38
    Top = 455
  end
  object tblLeads_Contacts: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    TableName = 'Leads_Contacts'
    Left = 164
    Top = 455
  end
  object dsChangeLog: TDataSource
    DataSet = tblChangeLog
    Left = 38
    Top = 549
  end
  object tblChangeLog: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ChangeLog'
    Left = 164
    Top = 549
  end
  object dsLeads_FollowUp: TDataSource
    DataSet = tblLeads_FollowUP
    Left = 38
    Top = 503
  end
  object tblLeads_FollowUP: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'Leads_FollowUP'
    Left = 164
    Top = 503
  end
  object dsContractor: TDataSource
    DataSet = tblContractor
    Left = 284
    Top = 534
  end
  object tblContractor: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    TableDirect = True
    TableName = 'Contractor'
    Left = 384
    Top = 534
  end
  object dsErrorCodes: TDataSource
    DataSet = TBLErrorCodes
    Left = 544
    Top = 17
  end
  object TBLErrorCodes: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrorCodes'
    Left = 656
    Top = 17
  end
  object dsDoorCompanies: TDataSource
    DataSet = tblDoorCompanies
    Left = 544
    Top = 65
  end
  object tblDoorCompanies: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'DoorCompanies'
    Left = 656
    Top = 65
  end
  object dsWoSubCategory: TDataSource
    DataSet = tblWoSubCategory
    Left = 544
    Top = 113
  end
  object tblWoSubCategory: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'WoSubCategory'
    Left = 656
    Top = 113
  end
  object dsCustomTeamLog: TDataSource
    DataSet = tblCustomTeamLog
    Left = 544
    Top = 161
  end
  object tblCustomTeamLog: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'customteamlog'
    Left = 656
    Top = 161
  end
  object dsQryPCJobData: TDataSource
    DataSet = qryPCJobData
    Left = 544
    Top = 208
  end
  object dsQryCustomTeamLog: TDataSource
    DataSet = qryCustomTeamLog
    Left = 544
    Top = 254
  end
  object dsQryWorkorder: TDataSource
    DataSet = qryWorkorder
    Left = 544
    Top = 300
  end
  object qryWorkorder: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP(1) * FROM Workorder')
    Left = 656
    Top = 299
  end
  object qryCustomTeamLog: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    BeforePost = qrySalesLogBeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM bidlog WHERE saleslogclosed is null')
    Left = 656
    Top = 254
  end
  object qryPCJobData: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM dataentryview')
    Left = 656
    Top = 208
  end
  object dsQryChangeLog: TDataSource
    DataSet = qryChangeLog
    Left = 544
    Top = 348
  end
  object qryChangeLog: TADOQuery
    Connection = dbMPCS
    CursorLocation = clUseServer
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP(1) * FROM ChangeLog')
    Left = 656
    Top = 347
  end
  object ADOCommand1: TADOCommand
    Connection = dbMPCS
    Parameters = <>
    Left = 384
    Top = 760
  end
  object dsPendingWO: TDataSource
    DataSet = qryPendingWO
    Left = 544
    Top = 396
  end
  object qryPendingWO: TADOQuery
    Connection = dbMPCS
    CursorLocation = clUseServer
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM PendingWorkOrders WHERE Active = 1')
    Left = 656
    Top = 395
  end
  object dsPendingWODetail: TDataSource
    DataSet = qryPendingWODetail
    Left = 544
    Top = 444
  end
  object qryPendingWODetail: TADOQuery
    Connection = dbMPCS
    CursorLocation = clUseServer
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM PendingWorkOrders WHERE PendingWONum = 1000')
    Left = 656
    Top = 443
  end
  object tblCities: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'Cities'
    Left = 656
    Top = 497
  end
  object dsCities: TDataSource
    DataSet = tblCities
    Left = 544
    Top = 497
  end
  object dsMaterials: TDataSource
    DataSet = tblMaterials
    Left = 544
    Top = 545
  end
  object tblMaterials: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'Materials'
    Left = 656
    Top = 545
  end
  object dsCheckBoxes: TDataSource
    DataSet = tblCheckBoxes
    Left = 544
    Top = 593
  end
  object tblCheckBoxes: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'tblCheckBoxes'
    Left = 656
    Top = 593
  end
  object qryDataEntryView: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select  * from DataEntryView '
      'where  bidresult NOT LIKE '#39'%Sold%'#39
      'AND bidresult NOT LIKE '#39'%Transferred%'#39)
    Left = 384
    Top = 586
  end
  object dsQryDataEntryView: TDataSource
    DataSet = qryDataEntryView
    Left = 284
    Top = 586
  end
  object dsContactTypes: TDataSource
    DataSet = tblContactTypes
    Left = 544
    Top = 641
  end
  object tblContactTypes: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    TableName = 'ContactTypes'
    Left = 656
    Top = 641
  end
  object dsSurveyView: TDataSource
    DataSet = tblSurveyView
    Left = 280
    Top = 689
  end
  object tblSurveyView: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    TableName = 'SurveyView'
    Left = 384
    Top = 689
  end
  object dsCustomerSurveys: TDataSource
    DataSet = tblCustomerSurveys
    Left = 280
    Top = 641
  end
  object tblCustomerSurveys: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    TableName = 'CustomerSurveys'
    Left = 384
    Top = 641
  end
  object dsErrorCategories: TDataSource
    DataSet = tblErrorCategories
    Left = 38
    Top = 597
  end
  object tblErrorCategories: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrorCategories'
    Left = 164
    Top = 597
  end
  object dsErrDeptCategory: TDataSource
    DataSet = tblErrDeptCategory
    Left = 38
    Top = 645
  end
  object tblErrDeptCategory: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrDeptCategory'
    Left = 164
    Top = 645
  end
  object dsErrDeptCode: TDataSource
    DataSet = tblErrDeptCode
    Left = 38
    Top = 693
  end
  object tblErrDeptCode: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrDeptCode'
    Left = 164
    Top = 693
  end
  object dsErrorCodeDescriptions: TDataSource
    DataSet = tblErrorCodeDescriptions
    Left = 38
    Top = 741
  end
  object tblErrorCodeDescriptions: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrorCodeDescriptions'
    Left = 164
    Top = 741
  end
  object dsErrorCodeView: TDataSource
    DataSet = tblErrorCodeView
    Left = 38
    Top = 789
  end
  object tblErrorCodeView: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrorCodeView'
    Left = 164
    Top = 789
  end
  object dsErrorCodeLookups: TDataSource
    DataSet = tblErrorCodeLookups
    Left = 38
    Top = 837
  end
  object tblErrorCodeLookups: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ErrorCodeLookups'
    Left = 164
    Top = 837
  end
  object dbDocManagement: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@tari2600;Persist Security Info=Tru' +
      'e;User ID=sa;Initial Catalog=DocManagement;Data Source=RHEA\PCTS' +
      'QL1;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=' +
      '4096;Workstation ID=GX745-5BPMGC1;Use Encryption for Data=False;' +
      'Tag with column collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 508
    Top = 774
  end
  object tblSvcDefaults: TADOTable
    Connection = dbDocManagement
    CursorType = ctStatic
    TableName = 'SvcDefaults'
    Left = 630
    Top = 774
  end
  object dbCompetitors: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@tari2600;Persist Security Info=Tru' +
      'e;User ID=sa;Initial Catalog=Competitors;Data Source=RHEA\PCTSQL' +
      '1;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=40' +
      '96;Workstation ID=GX745-5BPMGC1;Use Encryption for Data=False;Ta' +
      'g with column collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 510
    Top = 705
  end
  object tblStates: TADOTable
    Connection = dbCompetitors
    CursorType = ctStatic
    TableName = 'States'
    Left = 644
    Top = 704
  end
  object dsStates: TDataSource
    DataSet = tblStates
    Left = 588
    Top = 704
  end
  object tblBidCloseDetail: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'BidCloseDetail'
    Left = 384
    Top = 815
  end
  object dsBidCloseDetail: TDataSource
    DataSet = tblBidCloseDetail
    Left = 278
    Top = 819
  end
  object dsQryWorkOrderView: TDataSource
    DataSet = qryWorkOrderView
    Left = 38
    Top = 886
  end
  object qryWorkOrderView: TADOQuery
    Connection = dbMPCS
    CursorLocation = clUseServer
    Parameters = <>
    SQL.Strings = (
      'select * from workorder_view')
    Left = 164
    Top = 885
  end
  object dmSearchErrors: TDataSource
    DataSet = qrySearchErrors
    Left = 284
    Top = 880
  end
  object qrySearchErrors: TADOQuery
    Connection = dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * FROM CompanyErrors')
    Left = 384
    Top = 880
  end
  object tblStatusDetail: TADOTable
    Connection = dbMPCS
    CursorType = ctStatic
    Filtered = True
    TableName = 'ContractorStatusDetail'
    Left = 582
    Top = 831
  end
  object dsStatusDetail: TDataSource
    DataSet = tblStatusDetail
    Left = 498
    Top = 823
  end
end
