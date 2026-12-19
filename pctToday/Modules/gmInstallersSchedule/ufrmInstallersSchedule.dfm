inherited frmInstallersSchedule: TfrmInstallersSchedule
  Left = 2104
  Top = 53
  Caption = 'Installers Schedule'
  ClientHeight = 734
  ClientWidth = 1071
  Menu = MainMenu1
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1089
  ExplicitHeight = 795
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 715
    Width = 1071
    ExplicitTop = 715
    ExplicitWidth = 1071
  end
  object cxPageControl1: TcxPageControl [1]
    Left = 0
    Top = 42
    Width = 1071
    Height = 673
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = tsTemplate
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 673
    ClientRectRight = 1071
    ClientRectTop = 24
    object tsSchedule: TcxTabSheet
      Caption = 'tsSchedule'
      ImageIndex = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object sbSchedule: TScrollBox
        Left = 0
        Top = 0
        Width = 1071
        Height = 649
        Align = alClient
        TabOrder = 0
        OnMouseWheel = sbScheduleMouseWheel
        object pnlMain: TdxPanel
          Left = 2
          Top = 24
          Width = 1060
          Height = 648
          TabOrder = 0
        end
        object pnlCrews: TdxPanel
          Left = 0
          Top = 0
          Width = 1062
          Height = 25
          Align = alTop
          TabOrder = 1
        end
      end
    end
    object tsTemplate: TcxTabSheet
      Caption = 'tsTemplate'
      ImageIndex = 1
      object sbTemplate: TScrollBox
        Left = 0
        Top = 0
        Width = 1071
        Height = 649
        Align = alClient
        TabOrder = 0
        object pnlTemplateMain: TdxPanel
          Left = 3
          Top = 2
          Width = 1030
          Height = 225
          TabOrder = 0
          object pnlTemplateRow: TdxPanel
            Left = 0
            Top = 25
            Width = 1028
            Height = 175
            Align = alTop
            TabOrder = 0
            object pnlTemplateDate: TdxPanel
              Left = 926
              Top = 0
              Width = 100
              Height = 173
              Align = alRight
              TabOrder = 0
              object lblTemplateDate: TcxLabel
                Left = 0
                Top = 0
                Align = alTop
                AutoSize = False
                Caption = '1/19/2026'
                ParentColor = False
                ParentFont = False
                Style.Color = 15853019
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -16
                Style.Font.Name = 'Segoe UI'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                Properties.Alignment.Horz = taCenter
                Properties.Alignment.Vert = taVCenter
                Properties.WordWrap = True
                TabOrder = 0
                Height = 39
                Width = 98
                AnchorX = 49
                AnchorY = 20
              end
              object lblTemplateDay: TcxLabel
                Left = 0
                Top = 39
                Align = alClient
                AutoSize = False
                Caption = 'Monday'
                ParentColor = False
                ParentFont = False
                Style.Color = 15853019
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -16
                Style.Font.Name = 'Segoe UI'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                Properties.Alignment.Horz = taCenter
                Properties.Alignment.Vert = taVCenter
                Properties.WordWrap = True
                TabOrder = 1
                Height = 132
                Width = 98
                AnchorX = 49
                AnchorY = 105
              end
            end
            object pnlTemplateCrewJobEmps: TdxPanel
              Left = 781
              Top = 0
              Width = 145
              Height = 173
              Align = alRight
              TabOrder = 1
              object pnlTemplateEmployees: TdxPanel
                Left = 0
                Top = 39
                Width = 143
                Height = 132
                Align = alClient
                TabOrder = 0
                object pnlTemplateEmployee: TdxPanel
                  Left = 0
                  Top = 0
                  Width = 141
                  Height = 20
                  Align = alTop
                  TabOrder = 0
                  object lblTemplateEmployee: TcxLabel
                    Left = 0
                    Top = 0
                    Align = alClient
                    Caption = 'Eduardo Carranza'
                    Properties.Alignment.Horz = taCenter
                    Properties.Alignment.Vert = taVCenter
                    TabOrder = 0
                    AnchorX = 70
                    AnchorY = 9
                  end
                end
              end
              object pnlTemplateJob: TdxPanel
                Left = 0
                Top = 0
                Width = 143
                Height = 39
                Align = alTop
                TabOrder = 1
                object lblTemplateJobCity: TcxLabel
                  Left = 0
                  Top = 17
                  Align = alClient
                  Caption = 'Brentwood'
                  Properties.Alignment.Horz = taCenter
                  Properties.Alignment.Vert = taVCenter
                  TabOrder = 0
                  AnchorX = 71
                  AnchorY = 27
                end
                object lblTemplateJobNum: TcxLabel
                  Left = 0
                  Top = 0
                  Align = alTop
                  Caption = 'Job #: 60123-A'
                  Properties.Alignment.Horz = taCenter
                  Properties.Alignment.Vert = taVCenter
                  Properties.WordWrap = True
                  TabOrder = 1
                  Width = 141
                  AnchorX = 71
                  AnchorY = 9
                end
              end
            end
          end
          object pnlTemplateCrews: TdxPanel
            Left = 0
            Top = 0
            Width = 1028
            Height = 25
            Align = alTop
            TabOrder = 1
            object pnlTemplateCrew: TdxPanel
              Left = 820
              Top = 0
              Width = 206
              Height = 23
              Align = alRight
              TabOrder = 0
              object lblTemplateCrewName: TcxLabel
                Left = 0
                Top = 0
                Align = alClient
                Caption = 'Julian Chaires'
                ParentColor = False
                ParentFont = False
                Style.Color = clYellow
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -13
                Style.Font.Name = 'Segoe UI'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                Properties.Alignment.Horz = taCenter
                TabOrder = 0
                AnchorX = 102
              end
            end
          end
        end
      end
    end
  end
  object ActionToolBar1: TActionToolBar [2]
    Left = 0
    Top = 0
    Width = 1071
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object lblDateRange: TcxLabel [3]
    Left = 547
    Top = 4
    Caption = 'Start Date: 1/1/2007 '
    Style.LookAndFeel.Kind = lfUltraFlat
    StyleDisabled.LookAndFeel.Kind = lfUltraFlat
    StyleFocused.LookAndFeel.Kind = lfUltraFlat
    StyleHot.LookAndFeel.Kind = lfUltraFlat
    TabOrder = 3
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 610
    Top = 16
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 640
    Top = 16
  end
  inherited tmrCheckUpdate: TTimer
    Left = 581
    Top = 16
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 669
    Top = 16
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 552
    Top = 16
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 698
    Top = 16
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = tsSchedule
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      OptionsTransparent.Controls = False
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object SaveDialog1: TSaveDialog
    FileName = 'InstallSchedule.pdf'
    Filter = 'PDF Files|*.pdf|All Files|*.*'
    Left = 728
    Top = 16
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 568
    Top = 136
    PixelsPerInch = 96
    object styMonday: TcxStyle
      AssignedValues = [svColor]
      Color = 15853019
    end
    object styTuesday: TcxStyle
      AssignedValues = [svColor]
      Color = 14545386
    end
    object styWednesday: TcxStyle
      AssignedValues = [svColor]
      Color = 14281213
    end
    object styThursday: TcxStyle
      AssignedValues = [svColor]
      Color = 15261110
    end
    object styFriday: TcxStyle
      AssignedValues = [svColor]
      Color = 14336204
    end
    object stySaturday: TcxStyle
      AssignedValues = [svColor]
      Color = clMaroon
    end
    object stySunday: TcxStyle
      AssignedValues = [svColor]
      Color = clMaroon
    end
    object styCrewName: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styJobNum: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clSkyBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
    object styCity: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsItalic]
    end
    object styEmployeeName: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
    end
    object styNoJob: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
    object stySick: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
    object styVacation: TcxStyle
      AssignedValues = [svColor]
      Color = clLime
    end
  end
  object qryDayRows: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @COUNT INT = 0'
      ''
      'SELECT @COUNT = COUNT(JD.ID)'
      'FROM PCJobData JD'
      #9'INNER JOIN InstallJobsInfo IJI ON IJI.JobID = JD.ID'
      'WHERE JD.Planned_Install_Date BETWEEN @STARTDATE AND @ENDDATE '
      #9'AND IJI.EstimateCompleteDate IS NOT NULL'
      ''
      'IF @COUNT > 0'
      'BEGIN'
      #9'DECLARE @PLANLIST1 AS NVARCHAR(MAX) ='
      
        #9'STUFF((SELECT '#39',MIN(CASE WHEN JD.InstallCrew = '#39#39#39'+Description+' +
        #39#39#39' THEN JD.ID END) AS ['#39'+CAST(ID AS VARCHAR(10))+'#39'] '#39' FROM Inst' +
        'allCrews WHERE Active = 1 ORDER BY SortOrder DESC FOR XML PATH('#39 +
        #39')),1,1,'#39#39');'
      #9'SET @PLANLIST1 = '
      #9#9#39'SELECT CAST(JD.Planned_Install_Date AS INT) AS RowID'
      
        #9#9#9',CONVERT(VARCHAR(10),JD.Planned_Install_Date,101) AS PlannedI' +
        'nstallDate'
      #9#9#9',C.WeekDays'
      #9#9#9', '#39'+ISNULL(@PLANLIST1,'#39#39')+'
      #9#9#39'FROM PCJobData JD'
      
        #9#9#9'INNER JOIN Calendar C ON C.CalendarDays = JD.Planned_Install_' +
        'Date'
      #9#9#9'INNER JOIN InstallJobsInfo IJI ON IJI.JobID = JD.ID'
      
        #9#9' WHERE CONVERT(VARCHAR(10),JD.Planned_Install_Date,120) BETWEE' +
        'N '#39#39#39'+CONVERT(VARCHAR(10),@STARTDATE,120)+'#39#39#39' AND '#39#39#39'+CONVERT(VA' +
        'RCHAR(10),@ENDDATE,120)+'#39#39#39' '
      #9#9#9'AND IJI.EstimateCompleteDate IS NOT NULL'
      
        #9#9#9'AND (SELECT COUNT(*) FROM InstallersSchedule WHERE RowID = CA' +
        'ST(JD.Planned_Install_Date AS INT)) = 0'
      #9#9' GROUP BY JD.Planned_Install_Date, C.WeekDays'#39
      #9#9' --ORDER BY JD.Planned_Install_Date DESC'#39' '
      #9'--PRINT @PLANLIST1'
      #9'--EXEC (@PLANLIST1)'
      'END'
      ''
      'SELECT @COUNT = COUNT(*)'
      'FROM InstallersSchedule s'
      'WHERE S.InstallDate BETWEEN @STARTDATE AND @ENDDATE '
      ''
      'IF @COUNT > 0'
      'BEGIN'
      #9'DECLARE @PLANLIST2 AS NVARCHAR(MAX) ='
      
        #9'STUFF((SELECT '#39',MIN(CASE WHEN S.CrewID = '#39'+CAST(ID AS VARCHAR(4' +
        '))+'#39' THEN S.JobID END) AS ['#39'+CAST(ID AS VARCHAR(10))+'#39'] '#39' FROM I' +
        'nstallCrews WHERE Active = 1 ORDER BY SortOrder DESC FOR XML PAT' +
        'H('#39#39')),1,1,'#39#39');'
      #9'SET @PLANLIST2 = '
      #9#9#39'SELECT S.RowID'
      #9#9#9',CONVERT(VARCHAR(10),S.InstallDate,101) AS PlannedInstallDate'
      #9#9#9',C.WeekDays'
      #9#9#9', '#39'+ISNULL(@PLANLIST2,'#39#39')+'
      #9#9#39'FROM InstallersSchedule S'
      
        #9#9#9'INNER JOIN Calendar C ON CAST(C.CalendarDays AS DATE) = CAST(' +
        'S.InstallDate AS DATE)'
      
        #9#9'WHERE CONVERT(VARCHAR(10), S.InstallDate, 120) BETWEEN '#39#39#39'+CON' +
        'VERT(VARCHAR(10),@STARTDATE,120)+'#39#39#39' AND '#39#39#39'+CONVERT(VARCHAR(10)' +
        ',@ENDDATE,120)+'#39#39#39' '
      #9#9'GROUP BY S.RowID,S.InstallDate,C.WeekDays'#39
      '--'#9#9'ORDER BY S.InstallDate DESC'#39' '
      #9'--PRINT @PLANLIST2'
      #9'--EXEC (@PLANLIST2)'
      'END'
      ''
      'DECLARE @SQL VARCHAR(MAX)'
      'IF @PLANLIST1 IS NOT NULL AND @PLANLIST2 IS NOT NULL'
      'BEGIN'
      
        #9'SET @SQL = @PLANLIST1+CHAR(10)+'#39' UNION ALL '#39'+CHAR(10)+@PLANLIST' +
        '2+'#39' ORDER BY PlannedInstallDate DESC'#39
      'END'
      'ELSE'
      'IF @PLANLIST1 IS NOT NULL AND @PLANLIST2 IS NULL'
      'BEGIN'
      #9'SET @SQL = @PLANLIST1+'#39' ORDER BY JD.Planned_Install_Date DESC'#39
      'END'
      'ELSE'
      'IF @PLANLIST1 IS NULL AND @PLANLIST2 IS NOT NULL'
      'BEGIN'
      #9'SET @SQL = @PLANLIST2+'#39' ORDER BY S.InstallDate DESC'#39#9
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @SQL = '#39'SELECT NULL AS RowID'#39
      'END'
      ''
      '--PRINT @SQL'
      'EXEC(@SQL)'
      '')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46045d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46055d
      end>
  end
  object qryCrewNames: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      #9',LeadBadgeNumber'
      'FROM InstallCrews')
    Left = 189
    Top = 96
  end
  object qryCrewEmployees: TFDQuery
    Filtered = True
    Filter = 'CrewID = 8'
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'C.ID AS CrewID'
      #9',C.Description'
      #9',LEFT(EL.FullName, CHARINDEX('#39' '#39',EL.FullName))+'
      
        #9#9'CASE WHEN CHARINDEX('#39' '#39', EL.FullName) > 0 THEN SUBSTRING(EL.Fu' +
        'llName, CHARINDEX('#39' '#39', EL.FullName) + 1, 1) ELSE '#39#39' END AS FullN' +
        'ame'
      #9',EL.BadgeNumber AS InstallersBadgeNumber'
      #9',8 AS Hours'
      'FROM InstallCrews C'
      #9'INNER JOIN InstallCrewEmployees E ON E.CrewID = C.ID'
      
        #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.Instal' +
        'lerBadgeNumber'
      'ORDER BY EL.FullName'
      '')
    Left = 298
    Top = 96
  end
  object qryJobInfo: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT JD.ID AS JobID'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNum'
      #9',JD.Job_Location AS JobCity'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END'
      #9#9'+CHAR(10)+'
      #9'JD.Job_Location AS JobNumCity'
      
        ' '#9','#39'('#39'+CAST(CAST(ROUND((SELECT (SUM(T.TaskQty * M.TimePerTask) /' +
        ' 60.0)'
      #9'  FROM InstallJobRooms R '
      #9#9'INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '
      #9#9'LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '
      
        #9'  WHERE R.NewJobID = JD.ID),0) AS INT) AS VARCHAR(20))+'#39')'#39' AS T' +
        'otalEstTime'
      'FROM PCJobData JD'
      
        'WHERE CONVERT(VARCHAR(10),JD.Planned_Install_Date,120) BETWEEN C' +
        'ONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDD' +
        'ATE,120)')
    Left = 407
    Top = 96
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
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 407
    Top = 152
  end
  object dsCrewEmployees: TDataSource
    DataSet = qryCrewEmployees
    Left = 298
    Top = 152
  end
  object dsCrewNames: TDataSource
    DataSet = qryCrewNames
    Left = 189
    Top = 152
  end
  object dsDayRows: TDataSource
    DataSet = qryDayRows
    Left = 80
    Top = 152
  end
  object mSchedule: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 164
    Top = 337
    object mScheduleRowID: TIntegerField
      FieldName = 'RowID'
    end
    object mScheduleCrewID: TIntegerField
      FieldName = 'CrewID'
    end
    object mScheduleJobID: TIntegerField
      FieldName = 'JobID'
    end
    object mScheduleInstallersBadgeNumber: TIntegerField
      FieldName = 'InstallersBadgeNumber'
    end
    object mScheduleHours: TIntegerField
      FieldName = 'Hours'
    end
    object mScheduleComments: TStringField
      FieldName = 'Comments'
    end
  end
  object dsSchedule: TDataSource
    DataSet = mSchedule
    Left = 164
    Top = 393
  end
  object delSchedule: TFDCommand
    Connection = dmInstallersSchedule.conMPCS
    CommandText.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'DELETE InstallersSchedule'
      'FROM InstallersSchedule AS S'
      #9'INNER JOIN '
      #9#9'(SELECT DISTINCT CAST(Planned_Install_Date AS INT) AS RowID'
      #9#9' FROM PCJobData'
      
        #9#9' WHERE CONVERT(VARCHAR(10),Planned_Install_Date,120) BETWEEN C' +
        'ONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDD' +
        'ATE,120)) AS JD'
      '    ON S.RowID = JD.RowID')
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
      end>
    Left = 276
    Top = 337
  end
  object updSchedule: TFDCommand
    Connection = dmInstallersSchedule.conMPCS
    CommandText.Strings = (
      'DECLARE @ROWID INT = :RowID'
      'DECLARE @CREWID INT = :CrewID'
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @HOURS INT = :Hours'
      'DECLARE @INSTALLERBADGENUMBER INT = :InstallersBadgeNumber'
      'DECLARE @COMMENTS VARCHAR(20) = :Comments'
      ''
      
        'INSERT INTO InstallersSchedule (RowID, CrewID, JobID, Installers' +
        'BadgeNumber, Hours)'
      'VALUES (@ROWID, @CREWID, @JOBID, @INSTALLERBADGENUMBER, @HOURS)'
      ''
      'IF LEN(@COMMENTS) > 0'
      'BEGIN'
      #9'IF @COMMENTS = '#39'Sick'#39
      #9'BEGIN'
      #9#9'INSERT INTO InstallersPTO (BadgeNumber,PTODate,Comments)'
      
        #9#9'VALUES (@INSTALLERBADGENUMBER, CAST(@ROWID AS DATETIME),@COMME' +
        'NTS)'
      #9'END'
      #9'ELSE'
      #9'IF @COMMENTS = '#39'Vacation'#39
      #9'BEGIN'
      #9#9'INSERT INTO InstallersPTO (BadgeNumber,PTODate,Comments)'
      
        #9#9'VALUES (@INSTALLERBADGENUMBER, CAST(@ROWID AS DATETIME),@COMME' +
        'NTS)'
      #9'END'
      ' '#9'ELSE'
      #9'IF @COMMENTS = '#39'Work'#39
      #9'BEGIN'
      
        #9#9'DELETE FROM InstallersPTO WHERE BadgeNumber = @INSTALLERBADGEN' +
        'UMBER AND CAST(PTODate AS DATE) = CAST(@ROWID AS DATETIME)'
      #9'END'
      'END'
      '')
    ParamData = <
      item
        Name = 'ROWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CREWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HOURS'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INSTALLERSBADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 276
    Top = 393
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acRefresh
            Caption = '&Refresh'
            ImageIndex = 3
          end
          item
            Caption = '-'
          end
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acDateRange
            Caption = '&Date Range'
            ImageIndex = 10
          end
          item
            Caption = '-'
          end
          item
            Action = acPrintPDF
            Caption = '&Print to PDF'
            ImageIndex = 7
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmInstallersSchedule.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 547
    Top = 340
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acDateRange: TAction
      Caption = 'Date Range'
      Hint = 'Date Range'
      ImageIndex = 10
      OnExecute = acDateRangeExecute
    end
    object acPrintPDF: TAction
      Caption = 'Print to PDF'
      ImageIndex = 7
      OnExecute = acPrintPDFExecute
    end
    object acRefresh: TAction
      Caption = 'Refresh'
      ImageIndex = 3
      OnExecute = acRefreshExecute
    end
  end
  object qryDayRow_Old: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @COUNT INT = 0'
      ''
      'SELECT @COUNT = COUNT(JD.ID)'
      'FROM PCJobData JD'
      #9'INNER JOIN InstallJobsInfo IJI ON IJI.JobID = JD.ID'
      'WHERE JD.Planned_Install_Date BETWEEN @STARTDATE AND @ENDDATE '
      #9'AND IJI.EstimateCompleteDate IS NOT NULL'
      ''
      'IF @COUNT = 0'
      'BEGIN'
      #9'SELECT NULL '
      'END'
      'ELSE'
      'BEGIN'
      #9'DECLARE @PLANLIST AS NVARCHAR(MAX) ='
      
        #9'STUFF((SELECT '#39',MIN(CASE WHEN JD.InstallCrew = '#39#39#39'+Description+' +
        #39#39#39' THEN JD.ID END) AS ['#39'+CAST(ID AS VARCHAR(10))+'#39'] '#39' FROM Inst' +
        'allCrews ORDER BY ID DESC FOR XML PATH('#39#39')),1,1,'#39#39');'
      
        '--'#9'STUFF((SELECT '#39',MIN(CASE WHEN JD.InstallCrew = '#39#39#39'+Descriptio' +
        'n+'#39#39#39' THEN CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VAR' +
        'CHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39#39'-'#39#39'+JD.PART END+' +
        'CHAR(10)+JD.Job_Name+CHAR(10)+CHAR(10)+JD.Job_Location END) AS [' +
        #39'+CAST(ID AS VARCHAR(10))+'#39'] '#39' FROM InstallCrews FOR XML PATH('#39#39 +
        ')),1,1,'#39#39');'
      #9'SET @PLANLIST = '
      #9#9#39'SELECT CAST(JD.Planned_Install_Date AS INT) AS RowID'
      
        #9#9#9',CONVERT(VARCHAR(10),JD.Planned_Install_Date,101) AS PlannedI' +
        'nstallDate'
      #9#9#9',C.WeekDays'
      #9#9#9', '#39'+ISNULL(@PLANLIST,'#39#39')+'
      #9#9#39'FROM PCJobData JD'
      
        #9#9#9'INNER JOIN Calendar C ON C.CalendarDays = JD.Planned_Install_' +
        'Date'
      #9#9#9'INNER JOIN InstallJobsInfo IJI ON IJI.JobID = JD.ID'
      
        #9#9' WHERE CONVERT(VARCHAR(10),JD.Planned_Install_Date,120) BETWEE' +
        'N '#39#39#39'+CONVERT(VARCHAR(10),@STARTDATE,120)+'#39#39#39' AND '#39#39#39'+CONVERT(VA' +
        'RCHAR(10),@ENDDATE,120)+'#39#39#39' '
      #9#9#9'AND IJI.EstimateCompleteDate IS NOT NULL'
      #9#9' GROUP BY JD.Planned_Install_Date, C.WeekDays'
      #9#9' ORDER BY JD.Planned_Install_Date DESC'#39' '
      #9'--PRINT @PLANLIST'
      #9'EXEC (@PLANLIST)'
      'END'
      '')
    Left = 64
    Top = 392
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46045d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46055d
      end>
  end
  object qryJobEmployees: TFDQuery
    Filtered = True
    Filter = 'CrewID = 8'
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'S.RowID'
      #9',S.JobID'
      #9',S.CrewID'
      #9',S.InstallersBadgeNumber'
      #9',S.InstallDate'
      #9',S.Hours'
      #9'--,EL.FullName'#9
      #9',LEFT(EL.FullName, CHARINDEX('#39' '#39',EL.FullName))+'
      
        #9#9'CASE WHEN CHARINDEX('#39' '#39', EL.FullName) > 0 THEN SUBSTRING(EL.Fu' +
        'llName, CHARINDEX('#39' '#39', EL.FullName) + 1, 1) ELSE '#39#39' END AS FullN' +
        'ame'
      'FROM InstallersSchedule S'
      
        #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = S.Instal' +
        'lersBadgeNumber'
      
        'WHERE CONVERT(VARCHAR(10), S.InstallDate, 120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      'UNION ALL'
      'SELECT CAST(JD.Planned_Install_Date AS INT) AS RowID'
      #9',JD.ID AS JobID'
      #9',C.ID AS CrewID '
      #9',EL.BadgeNumber AS InstallersBadgeNumber'
      #9',JD.Planned_Install_Date AS InstallDate'
      #9',8 AS Hours'
      #9',LEFT(EL.FullName, CHARINDEX('#39' '#39',EL.FullName))+'
      
        #9#9'CASE WHEN CHARINDEX('#39' '#39', EL.FullName) > 0 THEN SUBSTRING(EL.Fu' +
        'llName, CHARINDEX('#39' '#39', EL.FullName) + 1, 1) ELSE '#39#39' END AS FullN' +
        'ame'
      '--'#9',S.RowID'
      'FROM PCJobData JD'
      #9'INNER JOIN InstallCrews C ON C.Description = JD.InstallCrew'
      #9'INNER JOIN InstallCrewEmployees E ON E.CrewID = C.ID'
      
        #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.Instal' +
        'lerBadgeNumber'
      
        #9'LEFT OUTER JOIN InstallersSchedule S ON S.RowID = CAST(JD.Plann' +
        'ed_Install_Date AS INT) AND S.InstallersBadgeNumber = EL.BadgeNu' +
        'mber'
      
        'WHERE CONVERT(VARCHAR(10),JD.Planned_Install_Date,120) BETWEEN C' +
        'ONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDD' +
        'ATE,120)'
      #9'AND S.RowID IS NULL'
      'ORDER BY FullName '
      '')
    Left = 386
    Top = 336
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
      end>
  end
  object dsobEmployees: TDataSource
    DataSet = qryJobEmployees
    Left = 386
    Top = 392
  end
  object PopupMenu1: TPopupMenu
    Left = 64
    Top = 338
    object SplitTime1: TMenuItem
      Caption = 'Split Time'
      OnClick = SplitTime1Click
    end
    object Vacation1: TMenuItem
      Caption = 'Vacation'
      OnClick = Vacation1Click
    end
    object Vacation2: TMenuItem
      Caption = 'Sick'
      OnClick = Vacation2Click
    end
  end
  object updInstallerHours: TFDCommand
    Connection = dmInstallersSchedule.conMPCS
    CommandText.Strings = (
      'UPDATE InstallersSchedule SET [Hours] = :Hours'
      'WHERE RowID = :RowID'
      #9'AND JobID  = :JobID'
      #9'AND InstallersBadgeNumber = :BadgeNumber')
    ParamData = <
      item
        Name = 'HOURS'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ROWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 552
    Top = 394
  end
  object datPTO: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT ID'
      #9',BadgeNumber'
      #9',PTODate'
      #9',Comments'
      'FROM InstallersPTO'
      
        'WHERE CAST(PTODate AS DATE) BETWEEN CAST(@STARTDATE AS DATE) AND' +
        ' CAST(@ENDDATE AS DATE)')
    Left = 312
    Top = 514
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
      end>
  end
  object dsPTO: TDataSource
    DataSet = datPTO
    Left = 352
    Top = 514
  end
  object MainMenu1: TMainMenu
    Left = 578
    Top = 234
    object Modules1: TMenuItem
      Caption = 'Modules'
      object InstallersPTO1: TMenuItem
        Caption = 'Installers PTO'
        OnClick = InstallersPTO1Click
      end
      object InstallCrews1: TMenuItem
        Caption = 'Install Crews'
        OnClick = InstallCrews1Click
      end
      object AssignEmployeeToCrew1: TMenuItem
        Caption = 'Assign Employee To Crew'
        OnClick = AssignEmployeeToCrew1Click
      end
      object JobsAudit1: TMenuItem
        Caption = 'Jobs Audit'
        OnClick = JobsAudit1Click
      end
    end
  end
end
