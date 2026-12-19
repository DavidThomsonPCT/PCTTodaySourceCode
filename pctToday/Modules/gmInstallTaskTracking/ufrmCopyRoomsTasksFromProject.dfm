object frmCopyRoomsTasksFromProject: TfrmCopyRoomsTasksFromProject
  Left = 0
  Top = 0
  Caption = 'Copy Rooms and Tasks from Project'
  ClientHeight = 592
  ClientWidth = 1533
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdRooms: TcxGrid
    Left = 0
    Top = 0
    Width = 1533
    Height = 592
    Align = alClient
    TabOrder = 0
    object tvRooms: TcxGridDBTableView
      OnEditing = tvRoomsEditing
      DataController.DataSource = dsRooms
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRoomsJobNum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvRoomsEstNoOfCabs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvRoomsRoomCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvRoomsTaskCount
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvRoomsTotalEstTime
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmInstallTaskTracking.styOddRow
      OnCustomDrawColumnHeader = tvRoomsCustomDrawColumnHeader
      object tvRoomsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRoomsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRoomsRoomTypeID: TcxGridDBColumn
        DataBinding.FieldName = 'RoomTypeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRoomsRoomNumber: TcxGridDBColumn
        DataBinding.FieldName = 'RoomNumber'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvRoomsRoomName: TcxGridDBColumn
        DataBinding.FieldName = 'RoomName'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvRoomsLoggedBy: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvRoomsLoggedDate: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvRoomsPercentComplete: TcxGridDBColumn
        DataBinding.FieldName = 'PercentComplete'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvRoomsCosmeticPart: TcxGridDBColumn
        DataBinding.FieldName = 'CosmeticPart'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvRoomsNewJobID: TcxGridDBColumn
        DataBinding.FieldName = 'NewJobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRoomsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRoomsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvRoomsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRoomsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRoomsJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRoomsJobLocation: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvRoomsConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRoomsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRoomsEstimateCompleteDate: TcxGridDBColumn
        Caption = 'Est. Complete Date'
        DataBinding.FieldName = 'EstimateCompleteDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRoomsLFSizeFinalGross: TcxGridDBColumn
        Caption = 'Gross LF'
        DataBinding.FieldName = 'LF_Size_Final_Gross'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRoomsBaseHouseAmount: TcxGridDBColumn
        Caption = 'Base House Amount'
        DataBinding.FieldName = 'BaseHouseAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRoomsContractAmount: TcxGridDBColumn
        Caption = 'Total Contract Amount'
        DataBinding.FieldName = 'ContractAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRoomsStructuralOptionsCount: TcxGridDBColumn
        Caption = '# of Structural Options'
        DataBinding.FieldName = 'StructuralOptionsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRoomsEstNoOfCabs: TcxGridDBColumn
        Caption = 'Est. # of Cabs'
        DataBinding.FieldName = 'EstNoOfCabs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRoomsRoomCount: TcxGridDBColumn
        Caption = '# of Rooms'
        DataBinding.FieldName = 'RoomCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRoomsTaskCount: TcxGridDBColumn
        Caption = '# of Tasks'
        DataBinding.FieldName = 'TaskCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRoomsTotalEstTime: TcxGridDBColumn
        Caption = 'Total Est. Time'
        DataBinding.FieldName = 'TotalEstTime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRoomsCopy: TcxGridDBColumn
        Caption = 'Copy Rooms & Tasks'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Copy'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        Properties.OnButtonClick = tvRoomsCopyPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvRooms: TcxGridLevel
      GridView = tvRooms
    end
  end
  object qryRooms: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PLANID INT'
      'DECLARE @PROJECTID INT'
      ''
      'SELECT @PLANID = PD.PlanID'
      #9',@PROJECTID = JD.ProjectID'
      'FROM PCProductionData PD'
      #9'INNER JOIN PCJobData JD ON JD.ID = PD.JobID'
      'WHERE PD.JobID = @JOBID'
      ''
      '--SELECT @PROJECTID, @PLANID'
      ''
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Construction_Type'
      #9',JD.Finalized_Sales'
      #9',JD.LF_Size_Final_Gross'
      #9',JI.EstimateCompleteDate'
      #9',ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 36 WH' +
        'ERE R.NewJobID = JD.ID),0)'
      #9'+ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 37 WH' +
        'ERE R.NewJobID = JD.ID),0) '
      #9'+ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 38 WH' +
        'ERE R.NewJobID = JD.ID),0)'
      #9'+ISNULL((SELECT SUM(J.TaskQty) '
      #9#9'FROM InstallJobRooms R'
      #9#9#9'INNER JOIN InstallJobTasks J ON J.JobRoomID = R.ID'
      
        #9#9#9'INNER JOIN InstallTasks T ON T.ID = J.TaskID AND T.ID = 49 WH' +
        'ERE R.NewJobID = JD.ID),0) AS EstNoOfCabs'
      
        #9',(SELECT COUNT(*) FROM InstallJobRooms WHERE NewJobID = JD.ID) ' +
        'AS RoomCount'
      
        #9',(SELECT COUNT(T.TaskID) FROM InstallJobRooms R INNER JOIN Inst' +
        'allJobTasks T ON T.JobRoomID = R.ID WHERE R.NewJobID = JD.ID) AS' +
        ' TaskCount'
      #9',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0)'
      #9'  FROM InstallJobRooms R '
      #9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '
      #9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '
      #9'  WHERE R.NewJobID = JD.ID) AS TotalEstTime'
      '     ,(SELECT COUNT(DISTINCT O.ID)'
      #9#9'FROM CompanyOptions.dbo.LotOptions LO'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO' +
        '.ProjectOptionsID'
      
        #9#9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO' +
        '.BuilderOptionsID'
      #9#9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      #9#9'WHERE O.MainCategoryID = 1'
      #9#9#9'AND LO.JobID = JD.ID) AS StructuralOptionsCount'
      #9',T.BaseHouseAmount'
      #9',T.ContractAmount'#9
      'FROM PCJobData JD '
      
        #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID AND PD.PlanI' +
        'D = @PLANID'
      
        #9'INNER JOIN InstallJobsInfo JI ON JI.JobID = JD.ID AND JI.Estima' +
        'teCompleteDate IS NOT NULL'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.' +
        'JobID = JD.ID AND V.FinalVersionDate IS NOT NULL'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals T ON T.JobID =JD.ID ' +
        'AND T.VersionID = V.ID'
      'WHERE JD.ProjectID = @PROJECTID'
      #9'AND JD.ID <> @JOBID'
      '')
    Left = 144
    Top = 184
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412859
      end>
  end
  object dsRooms: TDataSource
    DataSet = qryRooms
    Left = 176
    Top = 184
  end
  object updCopyRooms: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @FROMJOBID INT = :FromJobID'
      'DECLARE @TOJOBID INT = :ToJobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorRooms'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorRooms'
      'END'
      ''
      'DECLARE @NEWROOMID INT'
      'DECLARE @OLDROOMID INT'
      ''
      'DECLARE'#9'@ROOMID INT'
      'DECLARE'#9'@JOBID INT'
      'DECLARE'#9'@ROOMTYPEID INT'
      'DECLARE'#9'@ROOMNUMBER FLOAT'
      'DECLARE'#9'@ROOMNAME VARCHAR(150)'
      'DECLARE'#9'@COSMETICPART VARCHAR(10)'
      'DECLARE'#9'@NEWJOBID INT'
      ''
      'DECLARE cursorRooms CURSOR FOR'
      
        'SELECT ID,JobID,RoomTypeID,RoomNumber,RoomName,CosmeticPart,NewJ' +
        'obID'
      'FROM InstallJobRooms'
      'WHERE JobID = @FROMJOBID'
      ''
      'OPEN cursorRooms'
      ''
      '-- Perform the first fetch.'
      
        'FETCH NEXT FROM cursorRooms INTO @ROOMID, @JOBID, @ROOMTYPEID, @' +
        'ROOMNUMBER, @ROOMNAME, @COSMETICPART, @NEWJOBID'
      ''
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      
        #9'INSERT INTO InstallJobRooms (JobID,RoomTypeID,RoomNumber,RoomNa' +
        'me,LoggedBy,LoggedDate,CosmeticPart,NewJobID)'
      
        #9'VALUES (@TOJOBID,@ROOMTYPEID, @ROOMNUMBER, @ROOMNAME,@USERID, G' +
        'ETDATE(),@COSMETICPART,@TOJOBID)'
      #9
      #9'SET @NEWROOMID = @@IDENTITY'
      #9'SET @OLDROOMID = @ROOMID'
      #9'IF CURSOR_STATUS('#39'global'#39','#39'cursorTasks'#39')>=-1'
      #9'BEGIN'
      #9#9'DEALLOCATE cursorTasks'
      #9'END'
      ''
      #9'DECLARE'#9'@JOBROOMID INT'
      #9'DECLARE'#9'@TASKID INT'
      #9'DECLARE'#9'@TASKQTY INT'
      ''
      #9'DECLARE cursorTasks CURSOR FOR'
      #9'SELECT JobRoomID,TaskID,TaskQty'
      #9'FROM InstallJobTasks'
      #9'WHERE JobRoomID = @OLDROOMID'
      ''
      #9'OPEN cursorTasks'
      ''
      #9'-- Perform the first fetch.'
      #9'FETCH NEXT FROM cursorTasks INTO @JOBROOMID, @TASKID, @TASKQTY'
      ''
      
        #9'-- Check @@FETCH_STATUS to see if there are any more rows to fe' +
        'tch.'
      #9'WHILE @@FETCH_STATUS = 0'
      #9'BEGIN'
      #9#9'-- This is executed as long as the previous fetch succeeds.'
      #9#9'-- Do stuff'
      
        #9#9'INSERT INTO InstallJobTasks (JobRoomID,TaskID,TaskQty,LoggedBy' +
        ',LoggedDate)'
      #9#9'VALUES (@NEWROOMID,@TASKID, @TASKQTY, @USERID, GETDATE())'
      #9
      #9#9'FETCH NEXT FROM cursorTasks INTO @JOBROOMID, @TASKID, @TASKQTY'
      #9'END'
      ''
      #9'CLOSE cursorTasks;'
      #9'DEALLOCATE cursorTasks;'
      ''
      ''
      
        #9'FETCH NEXT FROM cursorRooms INTO @ROOMID, @JOBID, @ROOMTYPEID, ' +
        '@ROOMNUMBER, @ROOMNAME, @COSMETICPART,@NEWJOBID'
      'END'
      ''
      'CLOSE cursorRooms;'
      'DEALLOCATE cursorRooms;')
    ParamData = <
      item
        Name = 'FROMJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TOJOBID'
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
    Left = 160
    Top = 240
  end
end
