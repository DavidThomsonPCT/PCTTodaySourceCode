object frmTimeExceptions: TfrmTimeExceptions
  Left = 0
  Top = 0
  Caption = 'Production  Exception Report'
  ClientHeight = 770
  ClientWidth = 763
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 763
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 319
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTimeTracking.ImageList1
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
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 98
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object btnReset: TPCTResetGrid
        Left = 139
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object ToolButton4: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 188
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object btnExpandAll: TPCTExpandAll
        Left = 229
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object ToolButton3: TToolButton
        Left = 270
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 278
        Top = 0
        Hint = 'Admin'
        Caption = 'Admin'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 763
    Height = 729
    Align = alClient
    Buttons = []
    Caption = 'Exceptions'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdExceptions: TcxGrid
      Left = 1
      Top = 24
      Width = 755
      Height = 698
      Align = alClient
      TabOrder = 0
      object tvExceptions: TcxGridDBTableView
        OnDblClick = tvExceptionsDblClick
        OnEditing = tvExceptionsEditing
        DataController.DataSource = dsTimeExceptions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvExceptionsTotalTimeOnTask
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvExceptionsUserID
          end
          item
            Format = ',0.00'
            Kind = skSum
            Position = spFooter
            Column = tvExceptionsDifference
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvExceptionsUserID
          end
          item
            Format = ',0.00;(,0.00)'
            Kind = skSum
            Column = tvExceptionsTotalTimeOnTask
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = tvExceptionsDifference
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeTracking.styOdd
        Styles.OnGetContentStyle = tvExceptionsStylesGetContentStyle
        object tvExceptionsUserID: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvExceptionsDateOfTask: TcxGridDBColumn
          Caption = 'Date Of Tasks'
          DataBinding.FieldName = 'DateOfTask'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsScheduledHours: TcxGridDBColumn
          Caption = 'Base Daily Hours'
          DataBinding.FieldName = 'ScheduledHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvExceptionsTotalTimeOnTask: TcxGridDBColumn
          Caption = 'Total Task Time'
          DataBinding.FieldName = 'TotalTimeOnTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvExceptionsDifference: TcxGridDBColumn
          Caption = 'Difference'
          DataBinding.FieldName = 'TheDifference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvExceptionsDateOfException: TcxGridDBColumn
          Caption = 'Date Of Exception'
          DataBinding.FieldName = 'DateOfException'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsReason: TcxGridDBColumn
          Caption = 'Exception Reason'
          DataBinding.FieldName = 'Reason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvExceptionsExceptionResolved: TcxGridDBColumn
          Caption = 'Approved Overtime'
          DataBinding.FieldName = 'ExceptionResolved'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          OnGetProperties = tvExceptionsExceptionResolvedGetProperties
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvExceptionsExceptionResolvedBy: TcxGridDBColumn
          Caption = 'Approval By'
          DataBinding.FieldName = 'ExceptionResolvedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvExceptionsExceptionResolvedDate: TcxGridDBColumn
          Caption = 'Approval Date'
          DataBinding.FieldName = 'ExceptionResolvedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsCanApprove: TcxGridDBColumn
          Caption = 'Can Approve'
          DataBinding.FieldName = 'CanApprove'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvExceptionsPCTOfficeSchedule: TcxGridDBColumn
          Caption = 'PCT Office Schedule'
          DataBinding.FieldName = 'PCTOfficeSchedule'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvExceptions: TcxGridLevel
        GridView = tvExceptions
      end
    end
  end
  object datTimeExceptions: TFDQuery
    CachedUpdates = True
    Connection = dmTimeTracking.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATE = '#39'2024-09-01'#39';'
      
        'DECLARE @ENDDATE DATE = DATEADD(DAY, -1, CAST(GETDATE() AS DATE)' +
        ');'
      ''
      '------------------------------------------------------------'
      '-- 1. EMPLOYEE BASE (Employees + vEmployeeList)'
      '------------------------------------------------------------'
      ';WITH EmpBase AS'
      '('
      '    SELECT '
      '        E.ID,'
      '        VE.PCTUserID,'
      '        E.FLSA AS InitialFLSA'
      '    FROM HR.dbo.Employees E'
      '    INNER JOIN HR.dbo.vEmployeeList VE'
      '        ON VE.ID = E.ID'
      '),'
      ''
      '------------------------------------------------------------'
      '-- 2. POINT-IN-TIME FLSA RESOLUTION'
      '--    EXACT MATCH TO YOUR ORIGINAL LOGIC:'
      '--    If UpdateDate > CalendarDay '#8594' OldValue'
      '--    If UpdateDate <= CalendarDay '#8594' NewValue'
      '--    If no audit rows '#8594' InitialFLSA'
      '------------------------------------------------------------'
      'FLSAByDay AS'
      '('
      '    SELECT'
      '        C.CalendarDays,'
      '        EB.PCTUserID,'
      '        FLSAValue ='
      '        COALESCE('
      '            ('
      '                SELECT TOP 1 '
      '                    CASE '
      
        '                        WHEN CAST(A.UpdateDate AS DATE) > C.Cale' +
        'ndarDays THEN A.OldValue'
      '                        ELSE A.NewValue'
      '                    END'
      '                FROM HR.dbo.[Audit] A'
      
        '                WHERE A.PK = '#39'<ID='#39'+CAST(EB.ID AS VARCHAR(10))+'#39 +
        '>'#39
      '                  AND A.FieldName = '#39'FLSA'#39
      '                ORDER BY A.UpdateDate DESC'
      '            ),'
      '            EB.InitialFLSA'
      '        )'
      '    FROM Calendar C'
      '    CROSS JOIN EmpBase EB'
      '),'
      ''
      '------------------------------------------------------------'
      '-- 3. SCHEDULED HOURS BASED ON FLSA AT THAT DATE'
      '------------------------------------------------------------'
      'EmpSched AS'
      '('
      '    SELECT'
      '        FBD.PCTUserID,'
      '        FBD.CalendarDays,'
      '        FBD.FLSAValue,'
      
        '        CASE WHEN FBD.FLSAValue = '#39'N'#39' THEN 7.5 ELSE 8.5 END AS S' +
        'cheduledHours'
      '    FROM FLSAByDay FBD'
      '),'
      ''
      '------------------------------------------------------------'
      '-- 4. DAILY TIME TRACKING TOTALS'
      '------------------------------------------------------------'
      'TTDaily AS'
      '('
      '    SELECT '
      '        UserID,'
      '        CAST(DateOfTask AS DATE) AS TaskDate,'
      '        SUM(TimeOnTask) AS TimeOnTask'
      '    FROM TimeTracking'
      '    GROUP BY UserID, CAST(DateOfTask AS DATE)'
      '),'
      ''
      '------------------------------------------------------------'
      '-- 5. DAILY TIME EXCEPTIONS'
      '------------------------------------------------------------'
      'EXDaily AS'
      '('
      '    SELECT '
      '        UserID,'
      '        CAST(DateOfException AS DATE) AS ExDate,'
      '        ExceptionResolvedBy,'
      '        ExceptionResolvedDate'
      '    FROM TimeExceptions'
      '),'
      ''
      '------------------------------------------------------------'
      '-- 6. ACTIVE EMPLOYEES IN SALES PRODUCTION'
      '------------------------------------------------------------'
      'ActiveEmp AS'
      '('
      '    SELECT '
      '        ID,'
      '        PCTUserID,'
      '        EmployeeStatus'
      '    FROM HR.dbo.vEmployeeList'
      '    WHERE Department LIKE '#39'Sales Production%'#39
      '      AND EmployeeStatus = '#39'Active'#39
      ')'
      ''
      '------------------------------------------------------------'
      '-- 7. MAIN QUERY (FLSAValue INCLUDED)'
      '------------------------------------------------------------'
      'SELECT '
      '    ROW_NUMBER() OVER (ORDER BY C.CalendarDays) AS ID,'
      '    AE.PCTUserID AS UserID,'
      '    C.CalendarDays AS DateOfTask,'
      '    TT.TimeOnTask AS TotalTimeOnTask,'
      '    ES.ScheduledHours,'
      '    ES.FLSAValue AS FLSAValue,'
      '    CAST(EX.ExDate AS DATETIME) AS DateOfException,'
      '    EX.ExceptionResolvedBy,'
      '    EX.ExceptionResolvedDate,'
      
        '    CAST(CASE WHEN EX.ExDate IS NOT NULL THEN 1 ELSE 0 END AS BI' +
        'T) AS ExceptionResolved,'
      
        '    CAST(CASE WHEN TT.TimeOnTask > ES.ScheduledHours THEN 1 ELSE' +
        ' 0 END AS BIT) AS CanApprove,'
      '    CASE '
      '        WHEN TT.TimeOnTask > ES.ScheduledHours THEN '#39'Overtime'#39
      '        ELSE '#39'Undertime'#39
      '    END AS Reason,'
      
        '    ABS(ISNULL(TT.TimeOnTask,0) - ES.ScheduledHours) AS TheDiffe' +
        'rence,'
      '    C.PCTOfficeSchedule,'
      '    AE.EmployeeStatus'
      'FROM Calendar C'
      'JOIN ActiveEmp AE '
      
        '    ON C.CalendarDays >= (SELECT MIN(DateOfTask) FROM TimeTracki' +
        'ng WHERE UserID = AE.PCTUserID)'
      'LEFT JOIN EmpSched ES '
      '    ON ES.PCTUserID = AE.PCTUserID'
      '   AND ES.CalendarDays = C.CalendarDays'
      'LEFT JOIN TTDaily TT '
      '    ON TT.UserID = AE.PCTUserID '
      '   AND TT.TaskDate = C.CalendarDays'
      'LEFT JOIN EXDaily EX '
      '    ON EX.UserID = AE.PCTUserID'
      '   AND EX.ExDate = C.CalendarDays'
      'WHERE C.PCTOfficeSchedule = '#39'WorkDay'#39
      '  AND C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE'
      '  AND EX.ExDate IS NULL'
      '  AND ('
      '        TT.TimeOnTask IS NULL '
      '        OR TT.TimeOnTask <> ES.ScheduledHours'
      '      )'
      'ORDER BY C.CalendarDays;'
      '')
    Left = 144
    Top = 216
    object datTimeExceptionsUserID: TStringField
      FieldName = 'UserID'
      Origin = 'UserID'
      Size = 50
    end
    object datTimeExceptionsDateOfTask: TSQLTimeStampField
      FieldName = 'DateOfTask'
      Origin = 'DateOfTask'
      Required = True
    end
    object datTimeExceptionsTotalTimeOnTask: TFloatField
      FieldName = 'TotalTimeOnTask'
      Origin = 'TotalTimeOnTask'
      ReadOnly = True
    end
    object datTimeExceptionsScheduledHours: TBCDField
      FieldName = 'ScheduledHours'
      Origin = 'ScheduledHours'
      ReadOnly = True
      Required = True
      Precision = 2
      Size = 1
    end
    object datTimeExceptionsDateOfException: TSQLTimeStampField
      FieldName = 'DateOfException'
      Origin = 'DateOfException'
    end
    object datTimeExceptionsExceptionResolvedBy: TWideStringField
      FieldName = 'ExceptionResolvedBy'
      Origin = 'ExceptionResolvedBy'
      Size = 50
    end
    object datTimeExceptionsExceptionResolvedDate: TSQLTimeStampField
      FieldName = 'ExceptionResolvedDate'
      Origin = 'ExceptionResolvedDate'
    end
    object datTimeExceptionsExceptionResolved: TBooleanField
      FieldName = 'ExceptionResolved'
      Origin = 'ExceptionResolved'
    end
    object datTimeExceptionsCanApprove: TBooleanField
      FieldName = 'CanApprove'
      Origin = 'CanApprove'
      ReadOnly = True
    end
    object datTimeExceptionsReason: TStringField
      FieldName = 'Reason'
      Origin = 'Reason'
      ReadOnly = True
      Required = True
      Size = 9
    end
    object datTimeExceptionsTheDifference: TFloatField
      FieldName = 'TheDifference'
      Origin = 'TheDifference'
      ReadOnly = True
    end
    object datTimeExceptionsPCTOfficeSchedule: TWideStringField
      FieldName = 'PCTOfficeSchedule'
      Origin = 'PCTOfficeSchedule'
      Size = 50
    end
    object datTimeExceptionsID: TLargeintField
      FieldName = 'ID'
      Origin = 'ID'
      ReadOnly = True
    end
    object datTimeExceptionsEmployeeStatus: TStringField
      FieldName = 'EmployeeStatus'
      Origin = 'EmployeeStatus'
      ReadOnly = True
      Size = 150
    end
  end
  object dsTimeExceptions: TDataSource
    DataSet = datTimeExceptions
    Left = 144
    Top = 264
  end
  object ActionList1: TActionList
    Images = dmTimeTracking.ImageList1
    OnUpdate = ActionList1Update
    Left = 52
    Top = 171
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object updExceptions: TFDCommand
    Connection = dmTimeTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @DATEOFEXCEPTION DATETIME = :DateOfException'
      'DECLARE @EXCEPTIONRESOLVEDDATE DATETIME = :ExceptionResolvedDate'
      'DECLARE @EXCEPTIONRESOLVEDBY VARCHAR(50) = :ExceptionResolvedBy'
      ''
      ';WITH ExceptionResolved AS ('
      #9'SELECT @USERID AS UserID'
      #9#9',@DATEOFEXCEPTION AS DateOfException'
      #9#9',@EXCEPTIONRESOLVEDDATE AS ExceptionResolvedDate'
      #9#9',@EXCEPTIONRESOLVEDBY AS ExceptionResolvedBy'
      #9')'
      ''
      ' MERGE TimeExceptions TE'
      ' USING ExceptionResolved ER'
      
        #9'ON TE.UserID = ER.UserID AND CONVERT(VARCHAR(10),TE.DateOfExcep' +
        'tion,120) = CONVERT(VARCHAR(10),ER.DateOfException,120)'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET TE.ExceptionResolvedDate = ER.ExceptionResolvedDate'
      #9#9#9',TE.ExceptionResolvedBy = ER.ExceptionResolvedBy'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (UserID,       DateOfException,    ExceptionResolvedDate' +
        ',    ExceptionResolvedBy)'
      
        #9'VALUES (ER.UserID, ER.DateOfException, ER.ExceptionResolvedDate' +
        ', ER.ExceptionResolvedBy);'
      '')
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATEOFEXCEPTION'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EXCEPTIONRESOLVEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EXCEPTIONRESOLVEDBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 416
    Top = 232
  end
  object cxEditRepository1: TcxEditRepository
    Left = 296
    Top = 216
    PixelsPerInch = 96
    object cbCanApprove: TcxEditRepositoryCheckBoxItem
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = cbCanApprovePropertiesEditValueChanged
    end
    object cbCannotApprove: TcxEditRepositoryCheckBoxItem
      Properties.NullStyle = nssInactive
      Properties.ReadOnly = True
    end
  end
  object qryAllowOvertime: TFDQuery
    Connection = dmTimeTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      ' SELECT ISNULL(AllowOvertime,0) AS AllowOvertime '
      ' FROM gasBinder.dbo.Users '
      ' WHERE UserID = :UserID')
    Left = 240
    Top = 337
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
