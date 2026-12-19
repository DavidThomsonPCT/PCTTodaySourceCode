object frmMasterChangeLog: TfrmMasterChangeLog
  Left = 2485
  Top = 230
  Caption = 'Master Change Log'
  ClientHeight = 704
  ClientWidth = 1210
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1210
    Height = 663
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdChangelog: TcxGrid
      Left = 1
      Top = 72
      Width = 1202
      Height = 584
      Align = alClient
      TabOrder = 0
      object tvChangelog: TcxGridDBTableView
        OnKeyDown = tvChangelogKeyDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvChangelogCanFocusRecord
        OnEditing = tvChangelogEditing
        OnEditKeyDown = tvChangelogEditKeyDown
        DataController.DataSource = dsMasterHistory
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmFinalizeCabinetJobs.styOddRow
        OnColumnHeaderClick = tvChangelogColumnHeaderClick
        object tvChangelogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvChangelogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvChangelogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object tvChangelogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChangelogDeliveryStatus: TcxGridDBColumn
          Caption = 'Delivery Status'
          DataBinding.FieldName = 'DeliveryStatus'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Best Guess'
            'Confirmed'
            'Re-scheduled'
            'Re-scheduled Confirmed')
          HeaderAlignmentHorz = taCenter
          Width = 134
        end
        object tvChangelogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangelogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Delivery/Install'
            'Delivery Only'
            'Will Call')
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangelogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogSiteReadyPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvChangelogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogMfgStartPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvChangelogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogCommittedDeliveryPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvChangelogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogPlannedInstallPropertiesValidate
          OnGetDataText = tvChangelogPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvChangelogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 302
        end
        object tvChangelogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object tvChangelogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object tvChangelogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvChangelog: TcxGridLevel
        GridView = tvChangelog
      end
    end
    object pnlCommentType: TPanel
      Left = 1
      Top = 24
      Width = 1202
      Height = 48
      Align = alTop
      TabOrder = 1
      object gbCommentType: TcxRadioGroup
        Left = 1
        Top = 1
        Align = alLeft
        Caption = 'Comment Type'
        ParentBackground = False
        ParentColor = False
        Properties.Columns = 5
        Properties.Items = <
          item
            Caption = 'Placeholder'
          end
          item
            Caption = 'Finalized'
          end
          item
            Caption = 'Moved Up'
          end
          item
            Caption = 'Moved Out'
          end
          item
            Caption = 'Custom'
          end>
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 46
        Width = 502
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1210
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 125
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmFinalizeCabinetJobs.ButtonImageList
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
    end
    object btnSendEmail: TButton
      Left = 1144
      Top = 4
      Width = 37
      Height = 31
      ImageIndex = 12
      Images = dmFinalizeCabinetJobs.ButtonImageList
      TabOrder = 1
      OnClick = btnSendEmailClick
    end
  end
  object dsDates: TDataSource
    DataSet = qryDates
    Left = 184
    Top = 272
  end
  object ActionList1: TActionList
    Images = dmFinalizeCabinetJobs.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 616
    Top = 215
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
  end
  object datMasterHistory: TFDQuery
    BeforePost = datMasterHistoryBeforePost
    AfterPost = datMasterHistoryAfterPost
    OnNewRecord = datMasterHistoryNewRecord
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_Master '
      'WHERE JobID = :JobID')
    Left = 416
    Top = 239
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMasterHistory: TDataSource
    DataSet = datMasterHistory
    Left = 416
    Top = 295
  end
  object qryDates: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT C.CalendarDays'
      #9',CASE '
      #9#9'WHEN C.OFFICEWORKDAYS = '#39'Holiday'#39
      #9#9#9'OR C.OFFICEWORKDAYS = '#39'Closure'#39
      #9#9#9'THEN '#39'Red'#39
      #9#9'WHEN Event_Name = '#39'Quarterly'#39
      #9#9#9'THEN '#39'Yellow'#39
      #9#9'WHEN C.OFFICEWORKDAYS = '#39'Workday'#39
      #9#9#9'AND WeekDays = '#39'Saturday'#39
      #9#9#9'THEN '#39'Purple'#39
      #9#9'END AS ColorThis'
      ''
      'FROM Calendar AS C'
      
        'LEFT OUTER JOIN Calendar_Events ON C.CalendarDays = Calendar_Eve' +
        'nts.CalendarDay'
      'WHERE CalendarDays BETWEEN'
      
        'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE()) + 120), GETDATE())) ' +
        'and CONVERT(DATE,DATEADD(DD, - (DAY(DATEADD(MM, 1, GETDATE()))),' +
        ' DATEADD(MM, 12, GETDATE()))) AND '
      '('
      #9#9'C.OfficeWorkdays IN ('
      #9#9#9#39'closure'#39
      #9#9#9','#39'holiday'#39
      #9#9#9')'
      #9#9')'
      #9'OR CalendarDays BETWEEN'
      
        'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE()) + 120), GETDATE())) ' +
        'and CONVERT(DATE,DATEADD(DD, - (DAY(DATEADD(MM, 1, GETDATE()))),' +
        ' DATEADD(MM, 12, GETDATE()))) AND '
      #9'(Calendar_Events.Event_Name LIKE '#39'quarterly'#39')'
      #9'OR CalendarDays BETWEEN'
      
        'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE()) + 120), GETDATE())) ' +
        'and CONVERT(DATE,DATEADD(DD, - (DAY(DATEADD(MM, 1, GETDATE()))),' +
        ' DATEADD(MM, 12, GETDATE()))) AND '
      #9'(C.OfficeWorkdays LIKE '#39'Workday'#39')'
      #9'AND (C.WeekDays LIKE '#39'Saturday'#39')'
      'ORDER BY C.WeekDays')
    Left = 184
    Top = 215
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmFinalizeCabinetJobs.conMPCS
    StoredProcName = 'spSendSQLEmail'
    Left = 240
    Top = 343
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object spUpdateDaysBetweenStart: TFDStoredProc
    Connection = dmFinalizeCabinetJobs.conMPCS
    StoredProcName = 'spUpdateDaysBetweenStart'
    Left = 240
    Top = 399
  end
  object qryEmailJobData: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',JobNum'
      #9',Part'
      
        ' '#9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE' +
        ' CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'
      
        #9',CONVERT(VARCHAR(10),Planned_Install_Date,101) AS Planned_Insta' +
        'll_Date'
      
        #9',CONVERT(VARCHAR(10),Committed_Delivery_Date,101) AS Committed_' +
        'Delivery_Date '
      #9',CONVERT(VARCHAR(10),Site_Ready_Date,101) AS Site_Ready_Date'
      
        #9',CONVERT(VARCHAR(10),Customer_Expected_Delivery,101) AS Custome' +
        'r_Expected_Delivery'
      
        #9',CONVERT(VARCHAR(10),Green_Folder_Completed,101) AS Green_Folde' +
        'r_Completed'
      #9',Sales_Initial'
      #9',Job_Name'
      #9',Job_Location'
      #9',tr_CKatDel'
      #9',Install'
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 744
    Top = 369
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPaymentDueDate: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT TOP 1 CONVERT(VARCHAR(10),C.CalendarDays, 101) AS Calenda' +
        'rDays'
      'FROM '
      #9'(SELECT TOP (5) CalendarDays '
      #9'FROM Calendar '
      #9'WHERE CalendarDays < :CommittedDelivery'
      #9#9'AND OfficeWorkdays LIKE '#39'Workday'#39' '
      #9'ORDER BY CalendarDays DESC) C'
      'ORDER BY C.CalendarDays')
    Left = 776
    Top = 369
    ParamData = <
      item
        Name = 'COMMITTEDDELIVERY'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45027d
      end>
  end
  object qryCustomerRepInfo: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CS.UserName, CS.eMail'
      'FROM SalesReps SR'
      #9'LEFT OUTER JOIN '
      
        #9'(SELECT UserID, UserName, eMail FROM GasBinder.dbo.Users) CS ON' +
        '  CS.UserID = SR.CustomerRep'
      'WHERE SalesRep = :SalesRep')
    Left = 816
    Top = 297
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = 'SG'
      end>
  end
  object qryMasterHistoryDefault: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 JobID'
      #9',Services'
      #9',SiteReady'
      #9',MfgStart'
      #9',CommittedDelivery'
      #9',PlannedInstall '
      'FROM ChangeLog_Master '
      'WHERE JobID = :JobID'
      'ORDER BY ID DESC')
    Left = 360
    Top = 513
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datJobInfo: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',Install'
      #9',Committed_Delivery_Qualifier'
      #9',Services'
      #9',Committed_Delivery_Qualifier'
      #9',Committed_Delivery_Date'
      #9',Site_Ready_Date'
      #9',Mfg_Start'
      #9',Eng_Start'
      #9',Planned_Install_Date'
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 568
    Top = 321
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
