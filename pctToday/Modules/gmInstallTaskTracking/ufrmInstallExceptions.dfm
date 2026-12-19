object frmInstallExceptions: TfrmInstallExceptions
  Left = 0
  Top = 0
  Caption = 'Install Exceptions'
  ClientHeight = 778
  ClientWidth = 843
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
    Width = 843
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 448
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmInstallTaskTracking.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancelChanges: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 86
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object btnResetGrid: TPCTResetGrid
        Left = 125
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 172
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object btnExpandAll: TPCTExpandAll
        Left = 211
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object ToolButton5: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 258
        Top = 0
        Caption = 'Admin'
        ImageIndex = 12
        Style = tbsCheck
      end
    end
    object btnExceptions: TButton
      Left = 1296
      Top = 8
      Width = 99
      Height = 25
      Caption = 'Exceptions (00)'
      TabOrder = 1
    end
  end
  object pnlExceptions: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 843
    Height = 737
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
      Width = 835
      Height = 706
      Align = alClient
      TabOrder = 0
      object tvExceptions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvExceptionsEditing
        DataController.DataSource = dsExceptions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvExceptionsFullName
          end
          item
            Format = ',0.0;(,0.0)'
            Kind = skSum
            Position = spFooter
            Column = tvExceptionsBaseDailyHours
          end
          item
            Format = ',0.0;(,0.0)'
            Kind = skSum
            Position = spFooter
            Column = tvExceptionsTotalHoursWorked
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvExceptionsFullName
          end
          item
            Format = ',0.0;(,0.0)'
            Kind = skSum
            Column = tvExceptionsBaseDailyHours
          end
          item
            Format = ',0.0;(,0.0)'
            Kind = skSum
            Column = tvExceptionsTotalHoursWorked
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
        OnCustomDrawColumnHeader = tvExceptionsCustomDrawColumnHeader
        object tvExceptionsBadgeNumber: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvExceptionsFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvExceptionsCalendarDays: TcxGridDBColumn
          Caption = 'Date Worked'
          DataBinding.FieldName = 'CalendarDays'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsBaseDailyHours: TcxGridDBColumn
          Caption = 'Base Daily Hours'
          DataBinding.FieldName = 'BaseDailyHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsTotalHoursWorked: TcxGridDBColumn
          Caption = 'Total Hours Worked'
          DataBinding.FieldName = 'TotalHoursWorked'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsDifference: TcxGridDBColumn
          DataBinding.FieldName = 'Difference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsExceptionReason: TcxGridDBColumn
          Caption = 'Exception Reason'
          DataBinding.FieldName = 'ExceptionReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvExceptionsApproved: TcxGridDBColumn
          DataBinding.FieldName = 'Approved'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.OnEditValueChanged = tvExceptionsApprovedPropertiesEditValueChanged
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvExceptionsExceptionResolvedBy: TcxGridDBColumn
          Caption = 'Approved By'
          DataBinding.FieldName = 'ExceptionResolvedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvExceptionsExceptionResolvedDate: TcxGridDBColumn
          Caption = 'Approved Date'
          DataBinding.FieldName = 'ExceptionResolvedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvExceptions: TcxGridLevel
        GridView = tvExceptions
      end
    end
  end
  object datExceptions: TFDQuery
    BeforePost = datExceptionsBeforePost
    CachedUpdates = True
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'C.CalendarDays'
      #9',C.BadgeNumber'
      #9',C.FullName'
      #9',H.DateStartTime'
      #9',8 AS BaseDailyHours'
      #9',ISNULL(H.TotalHoursWorked,0) AS TotalHoursWorked'
      #9',ABS(8 - ISNULL(H.TotalHoursWorked,0)) AS [Difference]'
      
        #9',CASE WHEN ISNULL(H.TotalHoursWorked,0) > 8 THEN '#39'Overtime'#39' ELS' +
        'E '#39'Undertime'#39' END AS ExceptionReason'
      
        #9',CAST((CASE WHEN X.ID IS NOT NULL THEN 1 ELSE 0 END) AS BIT) AS' +
        ' Approved'
      #9',X.ExceptionResolvedBy'
      #9',X.ExceptionResolvedDate'
      'FROM'
      #9'(SELECT C.CalendarDays, I.BadgeNumber, E.FullName'
      #9' FROM Calendar C CROSS JOIN _dmJobHoursInstallers I'
      
        #9#9'LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.Ba' +
        'dgeNumber'
      
        #9' WHERE C.OfficeWorkdays = '#39'WorkDay'#39' AND C.CalendarDays >= '#39'04/0' +
        '1/2024'#39' AND CONVERT(VARCHAR(10), C.CalendarDays,120) < CONVERT(V' +
        'ARCHAR(10), GETDATE(),120)) C'
      #9'LEFT OUTER JOIN '
      #9' '#9'(SELECT '
      #9#9#9' H.DateStartTime'
      #9#9#9',H.BadgeNumber'
      #9#9#9',SUM(H.TotalHours) AS TotalHoursWorked'
      #9#9'FROM  _dmJobHoursHeader H '
      #9#9'GROUP BY '
      #9#9#9'H.DateStartTime'
      
        #9#9#9',H.BadgeNumber) H ON H.BadgeNumber = C.BadgeNumber AND  CONVE' +
        'RT(VARCHAR(10), C.CalendarDays,120) = CONVERT(VARCHAR(10),H.Date' +
        'StartTime,120)'
      
        #9'LEFT OUTER JOIN _dmJobHoursExceptions X ON X.BadgeNumber = C.Ba' +
        'dgeNumber AND CONVERT(VARCHAR(10), X.DateOfException,120) = CONV' +
        'ERT(VARCHAR(10),H.DateStartTime,120)'
      'WHERE ISNULL(H.TotalHoursWorked,0) <> 8')
    Left = 232
    Top = 159
    object datExceptionsCalendarDays: TSQLTimeStampField
      FieldName = 'CalendarDays'
      Origin = 'CalendarDays'
      Required = True
    end
    object datExceptionsBadgeNumber: TIntegerField
      FieldName = 'BadgeNumber'
      Origin = 'BadgeNumber'
      Required = True
    end
    object datExceptionsFullName: TStringField
      FieldName = 'FullName'
      Origin = 'FullName'
      Size = 101
    end
    object datExceptionsBaseDailyHours: TIntegerField
      FieldName = 'BaseDailyHours'
      Origin = 'BaseDailyHours'
      ReadOnly = True
      Required = True
    end
    object datExceptionsTotalHoursWorked: TFMTBCDField
      FieldName = 'TotalHoursWorked'
      Origin = 'TotalHoursWorked'
      ReadOnly = True
      Precision = 38
      Size = 2
    end
    object datExceptionsDifference: TFMTBCDField
      FieldName = 'Difference'
      Origin = 'Difference'
      ReadOnly = True
      Precision = 38
      Size = 2
    end
    object datExceptionsExceptionReason: TStringField
      FieldName = 'ExceptionReason'
      Origin = 'ExceptionReason'
      ReadOnly = True
      Required = True
      Size = 9
    end
    object datExceptionsApproved: TBooleanField
      FieldName = 'Approved'
      Origin = 'Approved'
    end
    object datExceptionsExceptionResolvedBy: TWideStringField
      FieldName = 'ExceptionResolvedBy'
      Origin = 'ExceptionResolvedBy'
      Size = 50
    end
    object datExceptionsExceptionResolvedDate: TSQLTimeStampField
      FieldName = 'ExceptionResolvedDate'
      Origin = 'ExceptionResolvedDate'
    end
    object datExceptionsChanged: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Changed'
    end
    object datExceptionsDateStartTime: TSQLTimeStampField
      FieldName = 'DateStartTime'
      Origin = 'DateStartTime'
    end
  end
  object dsExceptions: TDataSource
    DataSet = datExceptions
    Left = 232
    Top = 215
  end
  object ActionList1: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 136
    Top = 175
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
  object qryIsAdmin: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    SQL.Strings = (
      
        'SELECT ISNULL(AllowTimeCardExceptions,0) AS AllowTimeCardExcepti' +
        'ons'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 320
    Top = 175
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object updExceptions: TFDCommand
    Connection = dmInstallTaskTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @BADGENUMBER INT = :BadgeNumber'
      'DECLARE @DATEOFEXCEPTION DATETIME = :DateOfException'
      'DECLARE @EXCEPTIONRESOLVEDDATE DATETIME = :ExceptionResolvedDate'
      'DECLARE @EXCEPTIONRESOLVEDBY VARCHAR(50) = :ExceptionResolvedBy'
      ''
      'IF @EXCEPTIONRESOLVEDDATE IS NULL'
      'BEGIN'
      
        #9'DELETE FROM _dmJobHoursExceptions WHERE BadgeNumber = @BADGENUM' +
        'BER AND CONVERT(VARCHAR(10), DateOfException,120) = CONVERT(VARC' +
        'HAR(10),@DATEOFEXCEPTION,120) '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH periodsales AS ('
      #9#9'SELECT @BADGENUMBER AS BadegNumber'
      #9#9#9',@DATEOFEXCEPTION AS DateOfException'
      #9#9#9',@EXCEPTIONRESOLVEDDATE AS ExceptionResolvedDate'
      #9#9#9',@EXCEPTIONRESOLVEDBY AS ExceptionResolvedBy'
      #9#9')'
      ''
      #9' MERGE _dmJobHoursExceptions su'
      #9' USING periodsales sa'
      
        #9#9'ON su.BadegNumber = sa.BadegNumber AND CONVERT(VARCHAR(10),su.' +
        'DateOfException,120) = CONVERT(VARCHAR(10),sa.DateOfException,12' +
        '0) '
      #9' WHEN MATCHED '
      #9#9'THEN'
      #9#9#9'UPDATE'
      #9#9#9'SET '
      #9#9#9#9' su.ExceptionResolvedDate = sa.ExceptionResolvedDate'
      #9#9#9#9',su.ExceptionResolvedBy = sa.ExceptionResolvedBy'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (BadegNumber, DateOfException, ExceptionResolvedDate, E' +
        'xceptionResolvedBy)'
      
        #9#9'VALUES (sa.BadegNumber, sa.DateOfException, sa.ExceptionResolv' +
        'edDate, sa.ExceptionResolvedBy);'
      'END'
      '')
    ParamData = <
      item
        Name = 'BADGENUMBER'
        ParamType = ptInput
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
    Left = 152
    Top = 264
  end
end
