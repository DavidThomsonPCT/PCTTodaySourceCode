object dmGASBinder: TdmGASBinder
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 628
  Width = 1042
  object dsGasBinderMap: TDataSource
    DataSet = tblGASBinderMap
    Left = 279
    Top = 164
  end
  object dsUserDepts: TDataSource
    DataSet = tblUserDepts
    Left = 46
    Top = 110
  end
  object dsGasForms: TDataSource
    DataSet = tblGASForms
    Left = 279
    Top = 110
  end
  object dsUsers: TDataSource
    AutoEdit = False
    DataSet = tblUsers
    Left = 46
    Top = 56
  end
  object dsgasApps: TDataSource
    DataSet = tblGASApps
    Left = 279
    Top = 56
  end
  object dsDeptDefaults: TDataSource
    DataSet = tblDeptDefaults
    Left = 279
    Top = 218
  end
  object dsDeptGroups: TDataSource
    DataSet = tblDeptGroups
    Left = 46
    Top = 165
  end
  object dsGasBinderPrefs: TDataSource
    DataSet = gasBinderPrefs
    Left = 46
    Top = 384
  end
  object dsSearch: TDataSource
    AutoEdit = False
    DataSet = tblSearch
    Left = 524
    Top = 272
  end
  object dsSearch2: TDataSource
    AutoEdit = False
    DataSet = tblSearch2
    Left = 524
    Top = 327
  end
  object dsAppExceptions: TDataSource
    AutoEdit = False
    DataSet = tblAppExceptions
    Left = 46
    Top = 219
  end
  object dsQrySearch: TDataSource
    AutoEdit = False
    DataSet = qrySearch
    Left = 524
    Top = 52
  end
  object dsQrySearch1: TDataSource
    AutoEdit = False
    DataSet = qrySearch1
    Left = 524
    Top = 107
  end
  object dsQrySearch2: TDataSource
    AutoEdit = False
    DataSet = qrySearch2
    Left = 524
    Top = 162
  end
  object dsQrySearch3: TDataSource
    AutoEdit = False
    DataSet = qrySearch3
    Left = 524
    Top = 217
  end
  object dsGASComponentLists: TDataSource
    DataSet = tblGASComponentLists
    Left = 279
    Top = 272
  end
  object dsGasGUM: TDataSource
    DataSet = tblGasGUM
    OnDataChange = dsGasGUMDataChange
    Left = 46
    Top = 274
  end
  object dbGASBinder: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@tari2600;Persist Security Info=Tru' +
      'e;User ID=sa;Initial Catalog=gasBinder;Data Source=PCT-SQLPROD;U' +
      'se Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;' +
      'Workstation ID=755-JWB5NH1;Use Encryption for Data=False;Tag wit' +
      'h column collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 70
    Top = 14
  end
  object tblUsers: TADOTable
    Connection = dbGASBinder
    CursorType = ctStatic
    Filter = 'Status = '#39'ENABLED'#39
    Filtered = True
    TableName = 'Users'
    Left = 144
    Top = 56
  end
  object tblUserDepts: TADOTable
    Connection = dbGASBinder
    CursorType = ctStatic
    TableName = 'UserDepts'
    Left = 144
    Top = 110
  end
  object tblDeptGroups: TADOTable
    Connection = dbGASBinder
    CursorType = ctStatic
    TableName = 'DeptGroups'
    Left = 144
    Top = 164
  end
  object tblAppExceptions: TADOTable
    Connection = dbGASBinder
    TableName = 'AppExceptions'
    Left = 144
    Top = 218
  end
  object tblGasGUM: TADOTable
    Connection = dbGASBinder
    TableName = 'gasGUM'
    Left = 144
    Top = 272
  end
  object tblGASApps: TADOTable
    Connection = dbGASBinder
    TableName = 'gasApps'
    Left = 391
    Top = 56
  end
  object tblGASForms: TADOTable
    Connection = dbGASBinder
    TableName = 'gasForms'
    Left = 391
    Top = 110
  end
  object tblGASBinderMap: TADOTable
    Connection = dbGASBinder
    TableName = 'gasBinderMap'
    Left = 391
    Top = 164
  end
  object tblDeptDefaults: TADOTable
    Connection = dbGASBinder
    TableName = 'gasDeptDefaults'
    Left = 391
    Top = 218
  end
  object tblGASComponentLists: TADOTable
    Connection = dbGASBinder
    TableName = 'gasComponentLists'
    Left = 391
    Top = 272
  end
  object tblSearch: TADOTable
    Connection = dbGASBinder
    TableName = 'UserDepts'
    Left = 630
    Top = 272
  end
  object tblSearch2: TADOTable
    Connection = dbGASBinder
    TableName = 'UserDepts'
    Left = 630
    Top = 327
  end
  object qrySearch: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Users')
    Left = 630
    Top = 54
  end
  object qrySearch1: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Users')
    Left = 630
    Top = 108
  end
  object qrySearch2: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Users')
    Left = 630
    Top = 163
  end
  object qrySearch3: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM Users')
    Left = 630
    Top = 217
  end
  object dsQryGasApps: TDataSource
    AutoEdit = False
    DataSet = qryGasApps
    Left = 279
    Top = 327
  end
  object qryGasApps: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM gasApps')
    Left = 391
    Top = 327
  end
  object dsQryGridView: TDataSource
    AutoEdit = False
    DataSet = qryGridView
    Left = 46
    Top = 329
  end
  object qryGridView: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '')
    Left = 144
    Top = 327
  end
  object gasUserSiteID: TADODataSet
    Connection = dbGASBinder
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 SiteID'#13#10'FROM gasBinderPrefs'#13#10'WHERE UserDomain = :Us' +
      'erDomain'
    Parameters = <
      item
        Name = 'UserDomain'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 279
    Top = 385
  end
  object gasBinderPrefs: TADOQuery
    Connection = dbGASBinder
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 1 *'
      'FROM gasBinderPrefs'
      '')
    Left = 144
    Top = 385
  end
  object updGasBinderMap: TADOCommand
    CommandText = 
      #13#10'DECLARE @SITEID VARCHAR(50) = :SiteID'#13#10'DECLARE @USERID VARCHAR' +
      '(50) = :UserID'#13#10'DECLARE @APPID VARCHAR(50) = :AppID'#13#10'DECLARE @FO' +
      'RMID VARCHAR(50) = :FormID'#13#10'DECLARE @FORMVER VARCHAR(15) = :Form' +
      'Ver'#13#10'DECLARE @SUID VARCHAR(MAX)'#13#10#13#10'SET @SUID ='#13#10#9'(SELECT TOP 1 S' +
      'UID'#13#10#9'FROM'#13#10#9'(SELECT '#39'1'#39' AS TheOrder, UserSUID  AS SUID'#13#10#9#9'FROM ' +
      'gasBinder.dbo.gasBinderMap '#13#10#9#9'WHERE SiteID = @SITEID AND AppID ' +
      '= @APPID AND FormID = @FORMID AND UserID = @USERID'#13#10#9#9'UNION ALL'#13 +
      #10#9#9'SELECT '#39'2'#39', Default_SUID '#13#10#9#9'FROM gasBinder.dbo.gasDeptDefaul' +
      'ts '#13#10#9#9'WHERE SiteID = @SITEID AND AppID = @APPID AND FormID = @F' +
      'ORMID AND FormVer = @FORMVER'#13#10#9#9'UNION ALL'#13#10#9#9'SELECT '#39'3'#39', SUID '#13#10 +
      #9#9'FROM gasBinder.dbo.gasForms '#13#10#9#9'WHERE SiteID = @SITEID AND App' +
      'ID = @APPID AND FormID = @FORMID AND FormVer = @FORMVER) AS SUID' +
      #13#10#9'ORDER BY TheOrder'#13#10#9')'#13#10#13#10' MERGE gasBinderMap T'#13#10' USING (VALUE' +
      'S (@SITEID, @USERID, @APPID, @FORMID, @FORMVER)) AS S (SiteID, U' +
      'serID, AppID, FormID, FormVer)'#13#10#9'ON T.SiteID = S.SiteID '#13#10#9#9'AND ' +
      'T.UserID = S.UserID '#13#10#9#9'AND T.AppID = S.AppID '#13#10#9#9'AND T.FormID =' +
      ' S.FormID '#13#10#9#9'AND T.FormVer = S.FormVer'#13#10' WHEN MATCHED '#13#10#9'THEN'#13#10 +
      #9#9'UPDATE'#13#10#9#9'SET  UserSUID     = @SUID'#13#10#9#9#9',LastChangeDt = GETDAT' +
      'E()'#13#10#9#9#9',LastChangeBy = @USERID'#13#10#160#13#10' WHEN NOT MATCHED BY TARGET ' +
      'THEN'#13#10#9'INSERT (SiteID, UserID, AppID, FormID, FormVer, UserSUID,' +
      ' LastChangeDt, LastChangeBy)'#13#10#9#9'VALUES (@SITEID, @USERID, @APPID' +
      ', @FORMID, @FORMVER, @SUID, GETDATE(), @USERID)'#13#10';'
    Connection = dbGASBinder
    Parameters = <
      item
        Name = 'SiteID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'AppID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'FormID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'FormVer'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 392
    Top = 385
  end
  object qryNetworkSite: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 'SELECT SiteID '#13#10'FROM gasNetworkSite '#13#10'WHERE Network = :Network'
    Parameters = <
      item
        Name = 'Network'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 250
        Value = Null
      end>
    Left = 528
    Top = 385
  end
  object qryBinderPrefs: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 *'#13#10'FROM gasBinderPrefs'#13#10'WHERE SiteID = :SiteID'
    Parameters = <
      item
        Name = 'SiteID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 632
    Top = 385
  end
  object qryPrefsforUserDomain: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'SELECT SiteID '#13#10'FROM gasBinderPrefs'#13#10'WHERE UserDomain =:UserDoma' +
      'in'#13#10
    Parameters = <
      item
        Name = 'UserDomain'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 728
    Top = 273
  end
  object qryReportName: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'SELECT ReportID'#13#10#9',Name'#13#10#9',LinkToReport'#13#10'FROM pctToday.dbo.Repor' +
      'ts'#13#10'WHERE ReportID = :ReportID'
    Parameters = <
      item
        Name = 'ReportID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 736
    Top = 57
  end
  object qryIsAccountManager: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'SELECT CAST(CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END AS BIT) AS ' +
      'IsAccountManager'#13#10'FROM mpcs.dbo.AccountManagers'#13#10'WHERE Active = ' +
      '1'#13#10#9'AND UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 728
    Top = 161
  end
  object qryWhichSQLServerToUse: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SERVERNAME VARCHAR(150)'#13#10#13#10'SELECT @SERVERNAME = ServerN' +
      'ame'#13#10'FROM WhichSQLServerToUse'#13#10'WHERE LiveTestPlay = :LiveTestPla' +
      'y'#13#10#13#10'IF LEN(ISNULL(@SERVERNAME,'#39#39')) = 0'#13#10'BEGIN'#13#10#9'SELECT @SERVERN' +
      'AME = ServerName'#13#10#9'FROM WhichSQLServerToUse'#13#10#9'WHERE LiveTestPlay' +
      ' = '#39'Live'#39#13#10'END'#13#10#13#10'SELECT @SERVERNAME AS ServerName'#13#10
    Parameters = <
      item
        Name = 'LiveTestPlay'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 728
    Top = 217
  end
  object qryProductLineColors: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'SELECT HexColor'#13#10'FROM mpcs.dbo.ProductLineColors'#13#10'WHERE ID = :Pr' +
      'oductLineID'
    Parameters = <
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 720
    Top = 368
  end
  object qryIsProductSales: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'SELECT CAST(CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END AS BIT) AS ' +
      'IsProductSales'#13#10'FROM mpcs.dbo.ProductSalesReps'#13#10'WHERE Active = 1' +
      #13#10#9'AND UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 728
    Top = 105
  end
  object updAudit: TADOCommand
    CommandText = 
      'BEGIN TRY'#13#10'        INSERT INTO gasBinder.dbo.gasAppAudit (AppID,' +
      'UserID,OpenDate) VALUES (:AppID,:UserID,GETDATE())'#13#10'END TRY'#13#10'BEG' +
      'IN CATCH'#13#10'        -- Nah Bother'#13#10'END CATCH'
    Connection = dbGASBinder
    Parameters = <
      item
        Name = 'AppID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 672
    Top = 8
  end
  object qryIsProductionSales: TADODataSet
    Connection = dbGASBinder
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CAST(CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END AS BIT) AS ' +
      'IsProductionSales'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INNER JOIN HR.db' +
      'o.vEmployeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHERE EL.ID IN (' +
      'SELECT EmployeeID FROM mpcs.dbo.DesEngDeptEmployees WHERE Depart' +
      'mentID = 11)'#13#10#9'AND EL.PCTUserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 904
    Top = 57
  end
  object qryGASComponentLists: TADODataSet
    Connection = dbGASBinder
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM gasComponentLists'#13#10'WHERE SiteID = :SiteID'#13#10#9'AND A' +
      'ppID = :AppID'#13#10#9'AND FormID = :FormID'#13#10#9'AND FormVer = :FormVer'
    Parameters = <
      item
        Name = 'SiteID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'AppID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'FormID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'FormVer'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 15
        Value = Null
      end>
    Left = 392
    Top = 480
  end
end
