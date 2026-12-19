object dmLateTasks: TdmLateTasks
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 669
  Width = 841
  object qryEngineeringTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Engineering'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 132
    Top = 13
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryEngineeringAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Engineering'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 13
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryMillingTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Milling'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 132
    Top = 66
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryMillingAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Milling'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 66
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryFaceFrameTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Face Frame'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 132
    Top = 119
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryFaceFrameAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Face Frame'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 119
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryNailingTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Nailing'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 132
    Top = 172
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryNailingAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Milling'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 172
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qrySandingTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Sanding'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 132
    Top = 225
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qrySandingAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Sanding'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 225
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryDoorTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Door'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 132
    Top = 278
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryDoorAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Door'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 278
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryCustomTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Custom'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 132
    Top = 331
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryCustomAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Custom'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 331
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryFinishingTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Finishing'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 132
    Top = 384
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryFinishingAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Finishing'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 384
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryFinalAssemblyTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Final Assembly'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 132
    Top = 437
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryFinalAssemblyAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Final Assembly'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 437
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryMoldingTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Molding'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 132
    Top = 490
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryMoldingAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Molding'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 260
    Top = 490
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryStorageTC: TFDQuery
    Tag = 1
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Storage'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 132
    Top = 543
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryStorageAverageTC: TFDQuery
    Tag = 2
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = '#39'Storage'#39
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      
        'SELECT DISTINCT CONVERT(VARCHAR(10),C.CalendarDays,120) AS Today' +
        'Was'
      #9',T.AverageLateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),LT.TodayWas,120) AS TodayWas'
      #9#9#9',MRL.Department'
      #9#9#9',A.AverageLateCount'
      #9#9'FROM Manuf_Late_Tasks LT'
      
        #9#9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = LT.Task' +
        '_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      #9#9#9'INNER JOIN'
      #9#9#9#9'(SELECT FORMAT(TodayWas, '#39'MMMM yyyy'#39') MonthYear'
      #9#9#9#9#9',AVG(LateCount) AverageLateCount'
      #9#9#9#9'FROM '
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TodayWas'
      #9#9#9#9#9#9',COUNT(*) * 1.00 AS LateCount'
      
        #9#9#9#9#9'FROM (SELECT Task_ID, TodayWas, JobID FROM Manuf_Late_Tasks' +
        ') LT'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Referenc' +
        'e_Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = LT.JobID'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      
        #9#9#9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND ' +
        'JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'LT.TodayWas'
      ' '#9#9#9#9#9#9',MRL.Department) TC'
      
        #9#9#9#9'GROUP BY FORMAT(TodayWas, '#39'MMMM yyyy'#39')) A ON YEAR(A.MonthYea' +
        'r) = YEAR(LT.TodayWas) AND MONTH(A.MonthYear) = MONTH(LT.TodayWa' +
        's)'
      ''
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      #9#9#9'LT.TodayWas'
      ' '#9#9#9',MRL.Department'
      
        #9#9#9',A.AverageLateCount) T ON YEAR(T.TodayWas) = YEAR(C.CalendarD' +
        'ays) AND MONTH(T.TodayWas) = MONTH(C.CalendarDays)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      '')
    Left = 260
    Top = 543
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryShopTC: TFDQuery
    Tag = 3
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department NOT IN ('#39'Engineering'#39','#39'Molding'#39') AND JD.Jo' +
        'bNum <> 999 AND JD.Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)')
    Left = 44
    Top = 517
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryShopAverageTC: TFDQuery
    Tag = 3
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT A.TodayWas'
      
        #9',AVG(A.LateCount) OVER (PARTITION BY YEAR(A.TodayWas) ,MONTH(A.' +
        'TodayWas)) AS AverageLateCount'
      'FROM'
      #9'(SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9#9',T.LateCount'
      #9'FROM'
      #9#9'(SELECT CalendarDays '
      #9#9#9' FROM Calendar '
      
        #9#9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ') '
      #9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9#9',COUNT(*) AS LateCount'
      
        #9#9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) ' +
        'LT'
      
        #9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_' +
        'Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD' +
        '.ID = LT.JobID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9#9'AND MRL.Department NOT IN ('#39'Engineering'#39','#39'Molding'#39') AND JD.J' +
        'obNum <> 999 AND JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9'GROUP BY '
      
        #9#9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONV' +
        'ERT(VARCHAR(10),C.CalendarDays,120)) A'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),A.TodayWas,120)'
      '')
    Left = 44
    Top = 573
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45838d
      end>
  end
  object qryDetailsTC: TFDQuery
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateCount'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',COUNT(*) AS LateCount'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) L' +
        'T'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 36
    Top = 9
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAverageTC: TFDQuery
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT A.TodayWas'
      
        #9',AVG(A.LateCount) OVER (PARTITION BY YEAR(A.TodayWas) ,MONTH(A.' +
        'TodayWas)) AS AverageLateCount'
      'FROM'
      #9'(SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9#9',T.LateCount'
      #9'FROM'
      #9#9'(SELECT CalendarDays '
      #9#9#9' FROM Calendar '
      
        #9#9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ') '
      #9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9#9',COUNT(*) AS LateCount'
      
        #9#9#9'FROM (SELECT Task_ID, JobID, TodayWas FROM Manuf_Late_Tasks) ' +
        'LT'
      
        #9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_' +
        'Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD' +
        '.ID = LT.JobID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD' +
        '.Part NOT LIKE '#39'%R%'#39
      #9#9#9'GROUP BY '
      
        #9#9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONV' +
        'ERT(VARCHAR(10),C.CalendarDays,120)) A'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),A.TodayWas,120)'
      '')
    Left = 36
    Top = 65
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryEngineeringTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateHours'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',SUM(LateHours) AS LateHours'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas,(RemainingQty / Baseline' +
        '_UnitsPerHour) AS LateHours FROM Manuf_Late_Tasks) LT'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 508
    Top = 13
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = 'Engineering'
      end>
  end
  object qryEngineeringAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT A.TodayWas'
      
        #9',AVG(A.LateHours) OVER (PARTITION BY YEAR(A.TodayWas) ,MONTH(A.' +
        'TodayWas)) AS AverageLateCount'
      'FROM'
      #9'(SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9#9',T.LateHours'
      #9'FROM'
      #9#9'(SELECT CalendarDays '
      #9#9#9' FROM Calendar '
      
        #9#9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ') '
      #9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9#9',SUM(LateHours) AS LateHours'
      
        #9#9#9'FROM (SELECT Task_ID, JobID, TodayWas, (RemainingQty / Baseli' +
        'ne_UnitsPerHour) AS LateHours FROM Manuf_Late_Tasks) LT'
      
        #9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_' +
        'Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD' +
        '.ID = LT.JobID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD' +
        '.Part NOT LIKE '#39'%R%'#39
      #9#9#9'GROUP BY '
      
        #9#9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONV' +
        'ERT(VARCHAR(10),C.CalendarDays,120)) A'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),A.TodayWas,120)')
    Left = 636
    Top = 13
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = 'Engineering'
      end>
  end
  object qryMillingTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 66
  end
  object qryMillingAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 66
  end
  object qryFaceFrameTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 119
  end
  object qryFaceFrameAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 119
  end
  object qryNailingTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 172
  end
  object qryNailingAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 172
  end
  object qrySandingTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 225
  end
  object qrySandingAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 225
  end
  object qryDoorTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 278
  end
  object qryDoorAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 278
  end
  object qryCustomTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 331
  end
  object qryCustomAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 331
  end
  object qryFinishingTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 384
  end
  object qryFinishingAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 384
  end
  object qryFinalAssemblyTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 437
  end
  object qryFinalAssemblyAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 437
  end
  object qryMoldingTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 490
  end
  object qryMoldingAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 490
  end
  object qryStorageTH: TFDQuery
    Tag = 10
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 508
    Top = 543
  end
  object qryStorageAverageTH: TFDQuery
    Tag = 20
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '')
    Left = 636
    Top = 543
  end
  object qryShopTH: TFDQuery
    Tag = 30
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateHours'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',SUM(LateHours) AS LateHours'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas,(RemainingQty / Baseline' +
        '_UnitsPerHour) AS LateHours FROM Manuf_Late_Tasks) LT'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department NOT IN ('#39'Engineering'#39','#39'Molding'#39') AND JD.Jo' +
        'bNum <> 999 AND JD.Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 412
    Top = 517
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45778d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45828d
      end>
  end
  object qryShopAverageTH: TFDQuery
    Tag = 30
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT A.TodayWas'
      
        #9',AVG(A.LateHours) OVER (PARTITION BY YEAR(A.TodayWas) ,MONTH(A.' +
        'TodayWas)) AS AverageLateHours'
      'FROM'
      
        #9'(SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas,T.L' +
        'ateHours'
      #9'FROM'
      #9#9'(SELECT CalendarDays '
      #9#9#9' FROM Calendar '
      
        #9#9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ') '
      #9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9#9',SUM(LateHours) AS LateHours'
      
        #9#9#9'FROM (SELECT Task_ID, JobID, TodayWas, (RemainingQty / Baseli' +
        'ne_UnitsPerHour) AS LateHours FROM Manuf_Late_Tasks) LT'
      
        #9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_' +
        'Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD' +
        '.ID = LT.JobID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9#9'AND MRL.Department NOT IN ('#39'Engineering'#39','#39'Molding'#39') AND JD.J' +
        'obNum <> 999 AND JD.Part NOT LIKE '#39'%R%'#39
      #9#9#9'GROUP BY '
      
        #9#9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONV' +
        'ERT(VARCHAR(10),C.CalendarDays,120)) A'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),A.TodayWas,120)')
    Left = 412
    Top = 573
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end>
  end
  object qryDetailsTH: TFDQuery
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9',T.LateHours'
      'FROM'
      #9'(SELECT CalendarDays '
      #9#9' FROM Calendar '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)' +
        ' '
      #9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9',SUM(LateHours) AS LateHours'
      
        #9#9'FROM (SELECT Task_ID, JobID, TodayWas,(RemainingQty / Baseline' +
        '_UnitsPerHour) AS LateHours FROM Manuf_Late_Tasks) LT'
      
        #9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_L' +
        'abor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.' +
        'ID = LT.JobID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD.' +
        'Part NOT LIKE '#39'%R%'#39
      #9#9'GROUP BY '
      
        #9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONVE' +
        'RT(VARCHAR(10),C.CalendarDays,120)'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),C.CalendarDays,120)'
      '')
    Left = 412
    Top = 9
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAverageTH: TFDQuery
    Connection = dmMFGAverageLateTasksReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(50) = :Department'
      ''
      
        'SET @ENDDATE = CASE WHEN @ENDDATE < GETDATE() THEN @ENDDATE ELSE' +
        ' DATEADD(dd,-1,GETDATE()) END'
      ''
      'SELECT A.TodayWas'
      
        #9',AVG(A.LateHours) OVER (PARTITION BY YEAR(A.TodayWas) ,MONTH(A.' +
        'TodayWas)) AS AverageLateHours'
      'FROM'
      #9'(SELECT CONVERT(VARCHAR(10),C.CalendarDays,120) AS TodayWas'
      #9#9',T.LateHours'
      #9'FROM'
      #9#9'(SELECT CalendarDays '
      #9#9#9' FROM Calendar '
      
        #9#9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ') '
      #9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39') C'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'CONVERT(VARCHAR(10),TodayWas,120) AS TodayWas'
      #9#9#9#9',SUM(LateHours) AS LateHours'
      
        #9#9#9'FROM (SELECT Task_ID, JobID, TodayWas, (RemainingQty / Baseli' +
        'ne_UnitsPerHour) AS LateHours FROM Manuf_Late_Tasks) LT'
      
        #9#9#9#9'INNER JOIN (SELECT LaborID, Department FROM Manuf_Reference_' +
        'Labor) MRL ON MRL.LaborID = LT.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD' +
        '.ID = LT.JobID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),LT.TodayWas,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      
        #9#9#9#9'AND MRL.Department = @DEPARTMENT AND JD.JobNum <> 999 AND JD' +
        '.Part NOT LIKE '#39'%R%'#39
      #9#9#9'GROUP BY '
      
        #9#9#9#9'LT.TodayWas) T ON CONVERT(VARCHAR(10),T.TodayWas,120) = CONV' +
        'ERT(VARCHAR(10),C.CalendarDays,120)) A'
      'ORDER BY'
      #9'CONVERT(VARCHAR(10),A.TodayWas,120)')
    Left = 412
    Top = 65
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
