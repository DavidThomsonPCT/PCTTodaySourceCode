inherited frmMasterChangeLog: TfrmMasterChangeLog
  Left = 2485
  Top = 230
  Caption = 'Master Change Log'
  ClientHeight = 538
  ClientWidth = 1127
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1145
  ExplicitHeight = 579
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 519
    Width = 1127
    ExplicitTop = 519
    ExplicitWidth = 1127
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1127
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmJobDataEntry.ButtonImageList
    TabOrder = 1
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
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 0
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 1
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 995
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnSendEmail: TToolButton
      Left = 1081
      Top = 0
      Caption = 'btnSendEmail'
      ImageIndex = 14
      OnClick = btnSendEmailClick
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 1127
    Height = 480
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdChanglog: TcxGrid
      Left = 1
      Top = 65
      Width = 1119
      Height = 408
      Align = alClient
      TabOrder = 0
      object tvChanglog: TcxGridDBTableView
        OnKeyDown = tvChanglogKeyDown
        OnMouseDown = tvChanglogMouseDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvChanglogCanFocusRecord
        OnEditing = tvChanglogEditing
        OnEditKeyDown = tvChanglogEditKeyDown
        DataController.DataSource = dmJobDataEntry.dsMasterHistory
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
        Styles.ContentOdd = dmJobDataEntry.styOdd
        OnColumnHeaderClick = tvChanglogColumnHeaderClick
        object tvChanglogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvChanglogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvChanglogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = tvChanglogLogInDateGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChanglogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = tvChanglogLoggedInByGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChanglogDeliveryStatus: TcxGridDBColumn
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
          Properties.OnValidate = tvChanglogDeliveryStatusPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 134
        end
        object tvChanglogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChanglogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Delivery/Install'
            'Delivery Only'
            'Will Call')
          Properties.OnValidate = tvChanglogServicesPropertiesValidate
          OnGetDataText = tvChanglogServicesGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChanglogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogSiteReadyPropertiesValidate
          OnGetDataText = tvChanglogSiteReadyGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChanglogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogMfgStartPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChanglogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogCommittedDeliveryPropertiesValidate
          OnGetDataText = tvChanglogCommittedDeliveryGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChanglogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnGetDayState = tvChanglogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChanglogPlannedInstallPropertiesValidate
          OnGetDataText = tvChanglogPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Styles.Content = dmJobDataEntry.styEditField
          Width = 70
        end
        object tvChanglogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 302
        end
        object tvChanglogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object tvChanglogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7New'
          DataBinding.IsNullValueType = True
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object tvChanglogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvChanglog: TcxGridLevel
        GridView = tvChanglog
      end
    end
    object pnlCommentType: TPanel
      Left = 1
      Top = 24
      Width = 1119
      Height = 41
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
        Height = 39
        Width = 502
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 718
    Top = 20
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 750
    Top = 20
  end
  inherited tmrCheckUpdate: TTimer
    Left = 686
    Top = 20
  end
  object spUpdateDaysBetweenStart: TADOStoredProc
    Connection = dmJobDataEntry.dbJobDataEntry
    ProcedureName = 'spUpdateDaysBetweenStart;1'
    Parameters = <>
    Left = 504
    Top = 12
  end
  object adodsDates: TADODataSet
    Connection = dmJobDataEntry.dbJobDataEntry
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.CalendarDays'#13#10#9',CASE '#13#10#9#9'WHEN C.OFFICEWORKDAYS = '#39'Holid' +
      'ay'#39#13#10#9#9#9'OR C.OFFICEWORKDAYS = '#39'Closure'#39#13#10#9#9#9'THEN '#39'Red'#39#13#10#9#9'WHEN E' +
      'vent_Name = '#39'Quarterly'#39#13#10#9#9#9'THEN '#39'Yellow'#39#13#10#9#9'WHEN C.OFFICEWORKDA' +
      'YS = '#39'Workday'#39#13#10#9#9#9'AND WeekDays = '#39'Saturday'#39#13#10#9#9#9'THEN '#39'Purple'#39#13#10 +
      #9#9'END AS ColorThis'#13#10#13#10'FROM Calendar AS C'#13#10'LEFT OUTER JOIN Calend' +
      'ar_Events ON C.CalendarDays = Calendar_Events.CalendarDay'#13#10'WHERE' +
      ' CalendarDays BETWEEN'#13#10'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE(' +
      ')) + 120), GETDATE())) and CONVERT(DATE,DATEADD(DD, - (DAY(DATEA' +
      'DD(MM, 1, GETDATE()))), DATEADD(MM, 12, GETDATE()))) AND '#13#10'('#13#10#9#9 +
      'C.OfficeWorkdays IN ('#13#10#9#9#9#39'closure'#39#13#10#9#9#9','#39'holiday'#39#13#10#9#9#9')'#13#10#9#9')'#13#10#9 +
      'OR CalendarDays BETWEEN'#13#10'CONVERT( DATE,DATEADD(DD, - (DAY(GETDAT' +
      'E()) + 120), GETDATE())) and CONVERT(DATE,DATEADD(DD, - (DAY(DAT' +
      'EADD(MM, 1, GETDATE()))), DATEADD(MM, 12, GETDATE()))) AND '#13#10#9'(C' +
      'alendar_Events.Event_Name LIKE '#39'quarterly'#39')'#13#10#9'OR CalendarDays BE' +
      'TWEEN'#13#10'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE()) + 120), GETDA' +
      'TE())) and CONVERT(DATE,DATEADD(DD, - (DAY(DATEADD(MM, 1, GETDAT' +
      'E()))), DATEADD(MM, 12, GETDATE()))) AND '#13#10#9'(C.OfficeWorkdays LI' +
      'KE '#39'Workday'#39')'#13#10#9'AND (C.WeekDays LIKE '#39'Saturday'#39')'#13#10'ORDER BY C.Wee' +
      'kDays'
    Parameters = <>
    Left = 96
    Top = 168
  end
  object dsDates: TDataSource
    DataSet = adodsDates
    Left = 184
    Top = 168
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmJobDataEntry.dbJobDataEntry
    ProcedureName = 'spSendSQLEmail;1'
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
    Left = 357
    Top = 6
  end
end
