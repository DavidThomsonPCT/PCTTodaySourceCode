inherited frmShowroomMeeting: TfrmShowroomMeeting
  Left = 2104
  Top = 53
  Caption = 'Showroom Meeting'
  ClientHeight = 338
  Menu = MainMenu1
  Position = poMainFormCenter
  PrintScale = poNone
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 715
  end
  object pnlMain: TPanel [1]
    Left = 0
    Top = 41
    Width = 658
    Height = 278
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1026
    ExplicitHeight = 674
    object grdJobs: TcxGrid
      Left = 1
      Top = 1
      Width = 656
      Height = 276
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdJobsActiveTabChanged
      ExplicitWidth = 1024
      ExplicitHeight = 672
      object tvJobs: TcxGridDBTableView
        OnDblClick = tvJobsDblClick
        OnMouseDown = tvJobsMouseDown
        OnEditing = tvJobsEditing
        DataController.DataSource = dsMeetings
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ShowroomMeetingID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvJobsjobnum
          end
          item
            Format = '$,0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsAppMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsCabMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsCttMeetingAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobsbidamount
          end
          item
            Format = '$,0;($,0)'
            Kind = skAverage
            Position = spFooter
            Column = tvJobsBidPerLF
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobslfbid
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobsCabSoldAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvJobsjobnum
          end
          item
            Format = '$,0'
            Kind = skSum
            Column = tvJobsAppMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Column = tvJobsCabMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Column = tvJobsCttMeetingAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobsbidamount
          end
          item
            Format = '$,0;($,0)'
            Kind = skAverage
            Column = tvJobsBidPerLF
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobslfbid
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobsCabSoldAmount
          end>
        DataController.Summary.OnAfterSummary = tvJobsDataControllerSummaryAfterSummary
        DataController.OnCompare = tvJobsDataControllerCompare
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmShowroomMeeting.styOddRow
        OnCustomDrawColumnHeader = tvJobsCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvJobsCustomDrawGroupCell
        object tvJobsShowroomMeetingID: TcxGridDBColumn
          Caption = 'Showroom Meeting ID'
          DataBinding.FieldName = 'ShowroomMeetingID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvJobsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsLoggedIn_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'MeetingLoggedIn_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 127
        end
        object tvJobsLoggedIn_By: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'MeetingLoggedIn_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
        object tvJobsjobnum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvJobsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobsContractor: TcxGridDBColumn
          Caption = 'Contractor'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobsArchitect: TcxGridDBColumn
          DataBinding.FieldName = 'Architect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobsDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobsjob_name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'job_name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobsJob_location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvJobsPCTContractorRep: TcxGridDBColumn
          Caption = 'PCT Contractor Rep'
          DataBinding.FieldName = 'PCTContractorRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsPDSContractorRep: TcxGridDBColumn
          Caption = 'PDS Contractor Rep'
          DataBinding.FieldName = 'PDSContractorRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsPCTJobRep: TcxGridDBColumn
          Caption = 'PCT Job Rep'
          DataBinding.FieldName = 'PCTJobRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsPDSSalesRep: TcxGridDBColumn
          Caption = 'PDS Sales Rep'
          DataBinding.FieldName = 'PDSSalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsScheduledBy: TcxGridDBColumn
          Caption = 'Scheduled By'
          DataBinding.FieldName = 'ScheduledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobsbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobscustomerjobstatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'customerjobstatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobscustomerjobstatusStylesGetContentStyle
          Width = 70
        end
        object tvJobsCabinetJobStage: TcxGridDBColumn
          Caption = 'Current Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 100
        end
        object tvJobsCurrentCabAmount: TcxGridDBColumn
          Caption = 'Current Cab. Amount'
          DataBinding.FieldName = 'CurrentCabAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 78
        end
        object tvJobsCabLostBidReason: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Reason'
          DataBinding.FieldName = 'CabLostBidReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsCabLostBidDetail: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Detail'
          DataBinding.FieldName = 'CabLostBidDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsCabLostBidComments: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Comments'
          DataBinding.FieldName = 'CabLostBidComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 200
        end
        object tvJobsCabAwardedTo: TcxGridDBColumn
          Caption = 'Cab. Awarded To'
          DataBinding.FieldName = 'CabAwardedTo'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 100
        end
        object tvJobsCabMeetingStatus: TcxGridDBColumn
          Caption = 'Cab. Meeting Stage'
          DataBinding.FieldName = 'CabMeetingStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 80
        end
        object tvJobsCabMeetingAmount: TcxGridDBColumn
          Caption = 'Cab. Meeting Amount'
          DataBinding.FieldName = 'CabMeetingAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 93
        end
        object tvJobsCounterTopStage: TcxGridDBColumn
          Caption = 'Current S. S. Stage'
          DataBinding.FieldName = 'CounterTopStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.stySolidSurface
          Width = 100
        end
        object tvJobsCttMeetingStatus: TcxGridDBColumn
          Caption = 'SS. Meeting Stage'
          DataBinding.FieldName = 'CttMeetingStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.stySolidSurface
          Width = 80
        end
        object tvJobsCttMeetingAmount: TcxGridDBColumn
          Caption = 'SS. Meeting Amount'
          DataBinding.FieldName = 'CttMeetingAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.stySolidSurface
          Width = 86
        end
        object tvJobsSMBD: TcxGridDBColumn
          Caption = 'Showroom Meeting before Decision'
          DataBinding.FieldName = 'SMBD'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsApplianceStage: TcxGridDBColumn
          Caption = 'Current Appliance Stage'
          DataBinding.FieldName = 'ApplianceStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 100
        end
        object tvJobsAppMeetingStatus: TcxGridDBColumn
          Caption = 'App. Meeting Stage'
          DataBinding.FieldName = 'AppMeetingStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 80
        end
        object tvJobsAppMeetingAmount: TcxGridDBColumn
          Caption = 'App. Meeting Amount'
          DataBinding.FieldName = 'AppMeetingAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 83
        end
        object tvJobsbidsubmitted: TcxGridDBColumn
          Caption = 'Cab. Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsbidamount: TcxGridDBColumn
          Caption = 'Cab. Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 79
        end
        object tvJobslfbid: TcxGridDBColumn
          Caption = 'Cab. Bid LF'
          DataBinding.FieldName = 'lfbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 59
        end
        object tvJobsBidPerLF: TcxGridDBColumn
          Caption = 'Bid Price / LF'
          DataBinding.FieldName = 'BidPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 77
        end
        object tvJobsCabSoldDate: TcxGridDBColumn
          Caption = 'Cab. Sold Date'
          DataBinding.FieldName = 'CabSoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsCabSoldAmount: TcxGridDBColumn
          Caption = 'Cab. Sold Amount'
          DataBinding.FieldName = 'CabSoldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 72
        end
        object tvJobsCabLostBidDate: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Date'
          DataBinding.FieldName = 'CabLostBidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsCabLostSoldDate: TcxGridDBColumn
          Caption = 'Cab. Lost Sold Date'
          DataBinding.FieldName = 'CabLostSoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsDayOfWeek: TcxGridDBColumn
          Caption = 'Day Of Week'
          DataBinding.FieldName = 'DayOfWeek'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsAppointment_Start: TcxGridDBColumn
          Caption = 'Appt Date'
          DataBinding.FieldName = 'Appointment_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 67
        end
        object tvJobsAppointment_End: TcxGridDBColumn
          Caption = 'Appt. Time'
          DataBinding.FieldName = 'Appointment_Time'
          PropertiesClassName = 'TcxTimeEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvJobsLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsLocationStylesGetContentStyle
          Width = 82
        end
        object tvJobsLunchNeeded: TcxGridDBColumn
          Caption = 'Lunch Needed'
          DataBinding.FieldName = 'LunchNeeded'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsAttendeeCount: TcxGridDBColumn
          Caption = 'Attendee #'
          DataBinding.FieldName = 'AttendeeCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobsMeetingNumber: TcxGridDBColumn
          Caption = 'Meeting #'
          DataBinding.FieldName = 'MeetingNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobsMeeting_Type: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'Meeting_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJobsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobsAppointmentComments: TcxGridDBColumn
          Caption = 'Purpose of Meeting'
          DataBinding.FieldName = 'AppointmentComments'
          HeaderAlignmentHorz = taCenter
          Width = 280
        end
        object tvJobsComments: TcxGridDBColumn
          Caption = 'Last Follow-Up Note'
          DataBinding.FieldName = 'FollowUpComments'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvJobsFollowUpID: TcxGridDBColumn
          Caption = 'FollowUp ID'
          DataBinding.FieldName = 'FollowUpID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 280
        end
        object tvJobsCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobsCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsCancelledReason: TcxGridDBColumn
          Caption = 'Cancelled Reason'
          DataBinding.FieldName = 'CancelledReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJobssales_initial: TcxGridDBColumn
          Caption = 'Sales Initials'
          DataBinding.FieldName = 'PCTJobRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobsMeetingCount: TcxGridDBColumn
          Caption = 'Meeting Count'
          DataBinding.FieldName = 'MeetingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object tvTour: TcxGridDBTableView
        OnDblClick = tvTourDblClick
        OnMouseDown = tvJobsMouseDown
        OnEditing = tvTourEditing
        DataController.DataSource = dsTours
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ShowroomTourID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvTourCompanyName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTourCompanyName
          end>
        DataController.OnCompare = tvJobsDataControllerCompare
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmShowroomMeeting.styOddRow
        OnCustomDrawColumnHeader = tvJobsCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvJobsCustomDrawGroupCell
        object tvTourCompanyName: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'CompanyName'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvTourCustomer_Type: TcxGridDBColumn
          Caption = 'Company Type'
          DataBinding.FieldName = 'Customer_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTourPrimary_Const_Type: TcxGridDBColumn
          Caption = 'Primary Project Type'
          DataBinding.FieldName = 'Primary_Const_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTourContractorStatus: TcxGridDBColumn
          Caption = 'Contractor Status'
          DataBinding.FieldName = 'ContractorStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTourAreas: TcxGridDBColumn
          Caption = 'Areas Worked In'
          DataBinding.FieldName = 'Areas'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvTourScheduledBy: TcxGridDBColumn
          Caption = 'Scheduled By'
          DataBinding.FieldName = 'ScheduledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvTourShowroomTourID: TcxGridDBColumn
          Caption = 'Showroom Tour ID'
          DataBinding.FieldName = 'ShowroomTourID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvTourContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvTourMeetingLoggedIn_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'TourLoggedIn_Date'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvTourMeetingLoggedIn_By: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'TourLoggedIn_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvTourAppointment_Start: TcxGridDBColumn
          Caption = 'Appt Date'
          DataBinding.FieldName = 'Appointment_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 85
        end
        object tvTourAppointment_Time: TcxGridDBColumn
          Caption = 'Appt. Time'
          DataBinding.FieldName = 'Appointment_Time'
          PropertiesClassName = 'TcxTimeEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvTourAppointment_End: TcxGridDBColumn
          Caption = 'Appt. End'
          DataBinding.FieldName = 'Appointment_End'
          PropertiesClassName = 'TcxTimeEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvTourMeeting_Type: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'Meeting_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTourLocation: TcxGridDBColumn
          Caption = 'Meeting Location'
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object tvTourLunchNeeded: TcxGridDBColumn
          Caption = 'Lunch Needed'
          DataBinding.FieldName = 'LunchNeeded'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTourAppointmentComments: TcxGridDBColumn
          Caption = 'Appt Comments'
          DataBinding.FieldName = 'AppointmentComments'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTourCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvTourCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvTourCancelledReason: TcxGridDBColumn
          Caption = 'Cancelled Reason'
          DataBinding.FieldName = 'CancelledReason'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTourFollowUpComments: TcxGridDBColumn
          Caption = 'Last Follow-Up Comments'
          DataBinding.FieldName = 'FollowUpComments'
          HeaderAlignmentHorz = taCenter
          Width = 377
        end
        object tvTourNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTourSales_Person: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Person'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvTourTourCount: TcxGridDBColumn
          Caption = 'Tour Count'
          DataBinding.FieldName = 'TourCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0;(,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object tvJobsandTours: TcxGridDBTableView
        OnDblClick = tvJobsandToursDblClick
        OnMouseDown = tvJobsMouseDown
        OnEditing = tvJobsandToursEditing
        DataController.DataSource = dsJobandContractor
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'KeyField'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvJobsandToursjobnum
          end
          item
            Format = '$,0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandToursAppMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandToursCabMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandToursCttMeetingAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandTourslfbid
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandToursbidamount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandToursBidPerLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvJobsandToursCabSoldAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvJobsandToursjobnum
          end
          item
            Format = '$,0'
            Kind = skSum
            Column = tvJobsandToursAppMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Column = tvJobsandToursCabMeetingAmount
          end
          item
            Format = '$,0'
            Kind = skSum
            Column = tvJobsandToursCttMeetingAmount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobsandTourslfbid
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Column = tvJobsandToursbidamount
          end
          item
            Format = '$,0;($,0)'
            Kind = skAverage
            Column = tvJobsandToursBidPerLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvJobsandToursCabSoldAmount
          end>
        DataController.Summary.OnAfterSummary = tvJobsandToursDataControllerSummaryAfterSummary
        DataController.OnCompare = tvJobsDataControllerCompare
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmShowroomMeeting.styOddRow
        OnCustomDrawColumnHeader = tvJobsCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvJobsCustomDrawGroupCell
        object tvJobsandToursKeyField: TcxGridDBColumn
          Caption = 'Key Field'
          DataBinding.FieldName = 'KeyField'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsandToursID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobsandToursFollowUpID: TcxGridDBColumn
          Caption = 'FollowUp ID'
          DataBinding.FieldName = 'FollowUpID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsandToursShowroomMeetingID: TcxGridDBColumn
          Caption = 'Showroom Meeting ID'
          DataBinding.FieldName = 'ShowroomMeetingID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvJobsandToursJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsandToursContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobsandToursShowroomTourID: TcxGridDBColumn
          Caption = 'Showroom Tour ID'
          DataBinding.FieldName = 'ShowroomTourID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsandToursLoggedIn_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'MeetingLoggedIn_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 127
        end
        object tvJobsandToursLoggedIn_By: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'MeetingLoggedIn_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
        object tvJobsandToursjobnum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvJobsandToursPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobsandToursContractor: TcxGridDBColumn
          Caption = 'Contractor'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobsandToursArchitect: TcxGridDBColumn
          DataBinding.FieldName = 'Architect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobsandToursDesigner: TcxGridDBColumn
          DataBinding.FieldName = 'Designer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobsandToursPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsandToursjob_name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'job_name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobsandToursJob_location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvJobsandToursScheduledBy: TcxGridDBColumn
          Caption = 'Scheduled By'
          DataBinding.FieldName = 'ScheduledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobsandToursPCTJobRep: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'CabSalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsandToursCFSalesRep: TcxGridDBColumn
          Caption = 'CF. Sales Rep'
          DataBinding.FieldName = 'CFSalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsandToursAppSalesRep: TcxGridDBColumn
          Caption = 'App. Sales Rep'
          DataBinding.FieldName = 'AppSalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsandToursAppointment_Start: TcxGridDBColumn
          Caption = 'Appt. Date'
          DataBinding.FieldName = 'Appointment_Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 67
        end
        object tvJobsandToursDayOfWeek: TcxGridDBColumn
          Caption = 'Day Of Week'
          DataBinding.FieldName = 'DayOfWeek'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsandToursAppointment_End: TcxGridDBColumn
          Caption = 'Appt. Time'
          DataBinding.FieldName = 'Appointment_Time'
          PropertiesClassName = 'TcxTimeEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvJobsandToursLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursLocationStylesGetContentStyle
          Width = 82
        end
        object tvJobsandToursLunchNeeded: TcxGridDBColumn
          Caption = 'Lunch Needed'
          DataBinding.FieldName = 'LunchNeeded'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobsandToursMeetingNumber: TcxGridDBColumn
          Caption = 'Meeting #'
          DataBinding.FieldName = 'MeetingNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobsandToursAttendeeCount: TcxGridDBColumn
          Caption = 'Attendee #'
          DataBinding.FieldName = 'AttendeeCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobsandToursCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobsandToursCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsandToursCancelledReason: TcxGridDBColumn
          Caption = 'Cancelled Reason'
          DataBinding.FieldName = 'CancelledReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJobsandToursSMBD: TcxGridDBColumn
          Caption = 'Showroom Meeting before Decision'
          DataBinding.FieldName = 'SMBD'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvJobsandToursbidtype: TcxGridDBColumn
          Caption = 'Markets'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvJobsandToursMeetingorTour: TcxGridDBColumn
          Caption = 'Meeting Type'
          DataBinding.FieldName = 'MeetingorTour'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursMeetingorTourStylesGetContentStyle
          Width = 82
        end
        object tvJobsandToursMeeting_Type: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'Meeting_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJobsandToursAppointmentComments: TcxGridDBColumn
          Caption = 'Purpose of Meeting'
          DataBinding.FieldName = 'AppointmentComments'
          HeaderAlignmentHorz = taCenter
          Width = 280
        end
        object tvJobsandTourscustomerjobstatus: TcxGridDBColumn
          Caption = 'Contractor Job Status'
          DataBinding.FieldName = 'customerjobstatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandTourscustomerjobstatusStylesGetContentStyle
          Width = 70
        end
        object tvJobsandToursOfferCabinets: TcxGridDBColumn
          Caption = 'Cabinets Specialist'
          DataBinding.FieldName = 'OfferCabinets'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursOfferCabinetsStylesGetContentStyle
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 65
        end
        object tvJobsandToursOfferApplinaces: TcxGridDBColumn
          Caption = 'Appliances Specialist'
          DataBinding.FieldName = 'OfferApplinaces'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursOfferCabinetsStylesGetContentStyle
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 65
        end
        object tvJobsandToursOfferFlooring: TcxGridDBColumn
          Caption = 'Counter / Floor Specialist'
          DataBinding.FieldName = 'OfferFlooring'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursOfferCabinetsStylesGetContentStyle
          Styles.Header = dmShowroomMeeting.styTile
          Width = 65
        end
        object tvJobsandToursOfferServices: TcxGridDBColumn
          Caption = 'Design Services Specialist'
          DataBinding.FieldName = 'OfferServices'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursOfferCabinetsStylesGetContentStyle
          Styles.Header = dmShowroomMeeting.styDesignService
          Width = 65
        end
        object tvJobsandToursOfferWindowCoverings: TcxGridDBColumn
          Caption = 'Window Covering Specialist'
          DataBinding.FieldName = 'OfferWindowCoverings'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursOfferCabinetsStylesGetContentStyle
          Styles.Header = dmShowroomMeeting.styWindow
          Width = 65
        end
        object tvJobsandToursCabinetJobStage: TcxGridDBColumn
          Caption = 'Current Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 100
        end
        object tvJobsandToursCabMeetingStatus: TcxGridDBColumn
          Caption = 'Cab. Meeting Stage'
          DataBinding.FieldName = 'CabMeetingStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvJobsandToursCabMeetingAmount: TcxGridDBColumn
          Caption = 'Cab. Meeting Amount'
          DataBinding.FieldName = 'CabMeetingAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvJobsandToursCurrentCabAmount: TcxGridDBColumn
          Caption = 'Current Cab. Amount'
          DataBinding.FieldName = 'CurrentCabAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 78
        end
        object tvJobsandToursCabLostBidReason: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Reason'
          DataBinding.FieldName = 'CabLostBidReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsandToursCabLostBidDetail: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Detail'
          DataBinding.FieldName = 'CabLostBidDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsandToursCabLostBidComments: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Comments'
          DataBinding.FieldName = 'CabLostBidComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 200
        end
        object tvJobsandToursCabAwardedTo: TcxGridDBColumn
          Caption = 'Cab. Awarded To'
          DataBinding.FieldName = 'CabAwardedTo'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 100
        end
        object tvJobsandToursbidsubmitted: TcxGridDBColumn
          Caption = 'Cab. Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsandToursbidamount: TcxGridDBColumn
          Caption = 'Cab. Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 87
        end
        object tvJobsandTourslfbid: TcxGridDBColumn
          Caption = 'Cab. Bid LF'
          DataBinding.FieldName = 'lfbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 62
        end
        object tvJobsandToursBidPerLF: TcxGridDBColumn
          Caption = 'Cab. Bid Price / LF'
          DataBinding.FieldName = 'BidPerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 83
        end
        object tvJobsandToursCabSoldDate: TcxGridDBColumn
          Caption = 'Cab. Sold Date'
          DataBinding.FieldName = 'CabSoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsandToursCabSoldAmount: TcxGridDBColumn
          Caption = 'Cab. Sold Amount'
          DataBinding.FieldName = 'CabSoldAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 72
        end
        object tvJobsandToursCabLostBidDate: TcxGridDBColumn
          Caption = 'Cab. Lost Bid Date'
          DataBinding.FieldName = 'CabLostBidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsandToursCabLostSoldDate: TcxGridDBColumn
          Caption = 'Cab. Lost Sold Date'
          DataBinding.FieldName = 'CabLostSoldDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styCabinets
          Width = 75
        end
        object tvJobsandToursApplianceStage: TcxGridDBColumn
          Caption = 'Current Appliance Stage'
          DataBinding.FieldName = 'ApplianceStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 100
        end
        object tvJobsandToursAppMeetingStatus: TcxGridDBColumn
          Caption = 'App. Meeting Stage'
          DataBinding.FieldName = 'AppMeetingStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 80
        end
        object tvJobsandToursAppMeetingAmount: TcxGridDBColumn
          Caption = 'App. Meeting Amount'
          DataBinding.FieldName = 'AppMeetingAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.styAppliances
          Width = 58
        end
        object tvJobsandToursOfferCounterTops: TcxGridDBColumn
          Caption = 'Solid Surface Specialist'
          DataBinding.FieldName = 'OfferCounterTops'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobsandToursOfferCabinetsStylesGetContentStyle
          Styles.Header = dmShowroomMeeting.stySolidSurface
          VisibleForCustomization = False
          Width = 65
        end
        object tvJobsandToursCounterTopStage: TcxGridDBColumn
          Caption = 'Current S. S. Stage'
          DataBinding.FieldName = 'CounterTopStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.stySolidSurface
          Width = 100
        end
        object tvJobsandToursCttMeetingStatus: TcxGridDBColumn
          Caption = 'S.S. Meeting Stage'
          DataBinding.FieldName = 'CttMeetingStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.stySolidSurface
          Width = 80
        end
        object tvJobsandToursCttMeetingAmount: TcxGridDBColumn
          Caption = 'S.S Meeting Amount'
          DataBinding.FieldName = 'CttMeetingAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmShowroomMeeting.stySolidSurface
          Width = 58
        end
        object tvJobsandToursComments: TcxGridDBColumn
          Caption = 'Last Follow-Up Note'
          DataBinding.FieldName = 'FollowUpComments'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 250
        end
        object tvJobsandToursContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsandToursNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 65
        end
        object tvJobsandToursActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobsandToursJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 280
        end
        object tvJobsandToursMeetingCount: TcxGridDBColumn
          Caption = 'Meeting Count'
          DataBinding.FieldName = 'MeetingCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
      end
      object tvWalkins: TcxGridDBTableView
        OnDblClick = tvWalkinsDblClick
        OnMouseDown = tvWalkinsMouseDown
        OnEditing = tvWalkinsEditing
        DataController.DataSource = dsWalkins
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvWalkinsName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWalkinsName
          end>
        DataController.OnCompare = tvWalkinsDataControllerCompare
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWalkins.styOddRow
        OnCustomDrawColumnHeader = tvWalkinsCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvWalkinsCustomDrawGroupCell
        object tvWalkinsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWalkinsName: TcxGridDBColumn
          Caption = 'Customer Name'
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvWalkinsStreetNumber: TcxGridDBColumn
          Caption = 'Street #'
          DataBinding.FieldName = 'StreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsStreetName: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'StreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvWalkinsSuitePOBox: TcxGridDBColumn
          Caption = 'Suite / P.O. Box'
          DataBinding.FieldName = 'SuitePOBox'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvWalkinsState: TcxGridDBColumn
          DataBinding.FieldName = 'State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvWalkinsZip: TcxGridDBColumn
          DataBinding.FieldName = 'Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvWalkinsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvWalkinsNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          HeaderAlignmentHorz = taCenter
          Width = 190
        end
        object tvWalkinsContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsContractorName: TcxGridDBColumn
          Caption = 'Contractor Name'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvWalkinsWalkInDate: TcxGridDBColumn
          Caption = 'Walk In Date'
          DataBinding.FieldName = 'WalkInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
        end
        object tvWalkinsWalkInTime: TcxGridDBColumn
          Caption = 'Walk In Time'
          DataBinding.FieldName = 'WalkInTime'
          PropertiesClassName = 'TcxTimeEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWalkinsSalesRep: TcxGridDBColumn
          Caption = 'Met With'
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 65
        end
        object tvWalkinsMeetingWithFullName: TcxGridDBColumn
          Caption = 'Meeting With'
          DataBinding.FieldName = 'MeetingWithFullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWalkinsLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsRemodel: TcxGridDBColumn
          DataBinding.FieldName = 'Remodel'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsNewConstruction: TcxGridDBColumn
          Caption = 'New Construction'
          DataBinding.FieldName = 'NewConstruction'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsAddition: TcxGridDBColumn
          DataBinding.FieldName = 'Addition'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsKitchen: TcxGridDBColumn
          DataBinding.FieldName = 'Kitchen'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsBath: TcxGridDBColumn
          DataBinding.FieldName = 'Bath'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsEnertainmentCenter: TcxGridDBColumn
          Caption = 'Enertainment Center'
          DataBinding.FieldName = 'EnertainmentCenter'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsWholeHouse: TcxGridDBColumn
          Caption = 'Whole House'
          DataBinding.FieldName = 'WholeHouse'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsCabinets: TcxGridDBColumn
          DataBinding.FieldName = 'Cabinets'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsAppliances: TcxGridDBColumn
          DataBinding.FieldName = 'Appliances'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsSolidSurfaces: TcxGridDBColumn
          Caption = 'Solid Surfaces'
          DataBinding.FieldName = 'SolidSurfaces'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsFlooring: TcxGridDBColumn
          DataBinding.FieldName = 'Flooring'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end>
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvWalkinsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsClosedBy: TcxGridDBColumn
          Caption = 'Closed By'
          DataBinding.FieldName = 'ClosedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWalkinsClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvJobs: TcxGridLevel
        Caption = 'Job Meetings'
        GridView = tvJobs
      end
      object lvTour: TcxGridLevel
        Caption = 'Showroom Tours'
        GridView = tvTour
      end
      object lvWalkIns: TcxGridLevel
        Caption = 'Walk Ins'
        GridView = tvWalkins
      end
      object lvJobsandTours: TcxGridLevel
        Caption = 'All Meetings'
        GridView = tvJobsandTours
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1026
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 384
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmShowroomMeeting.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPrintMeetings
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPrintMeetings
      end
      object ToolButton3: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 180
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object btnExpandAll: TPCTExpandAll
        Left = 219
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object ToolButton4: TToolButton
        Left = 258
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 266
        Top = 0
        Caption = 'btnNew'
        ImageIndex = 1
        OnClick = btnNewClick
      end
      object ToolButton5: TToolButton
        Left = 305
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnExporttoExcel: TToolButton
        Left = 313
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 22
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExporttoExcelClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 366
    Top = 360
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 366
    Top = 422
  end
  inherited tmrCheckUpdate: TTimer
    Left = 366
    Top = 308
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 136
  end
  object dxPrintMeetings: TdxComponentPrinter
    CurrentLink = dxPrintMeetingsLink1
    Version = 0
    Left = 184
    Top = 344
    PixelsPerInch = 96
    object dxPrintMeetingsLink1: TdxGridReportLink
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 340
      PrinterPage.GrayShading = True
      PrinterPage.Header = 366
      PrinterPage.Margins.Bottom = 340
      PrinterPage.Margins.Left = 340
      PrinterPage.Margins.Right = 340
      PrinterPage.Margins.Top = 874
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Appliance Tracking Grid')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44211.401678969910000000
      ReportTitle.Text = 'Job Meetings'
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsMeetings: TDataSource
    DataSet = qryMeetings
    Left = 85
    Top = 274
  end
  object pmMeetings: TcxGridPopupMenu
    PopupMenus = <>
    Left = 89
    Top = 338
  end
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 194
    Top = 542
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 31982128
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object dsTours: TDataSource
    DataSet = qryTours
    Left = 169
    Top = 274
  end
  object pmTours: TcxGridPopupMenu
    PopupMenus = <>
    Left = 89
    Top = 394
  end
  object dxPrintTours: TdxComponentPrinter
    CurrentLink = dxPrintToursLink1
    Version = 0
    Left = 184
    Top = 400
    PixelsPerInch = 96
    object dxPrintToursLink1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44211.401679328700000000
      ReportTitle.Text = 'Showroom Tours'
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsJobandContractor: TDataSource
    DataSet = qryJobandContractor
    Left = 245
    Top = 266
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 525
    Top = 354
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdJobs
    PopupMenus = <>
    Left = 456
    Top = 529
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel|*.xls'
    Left = 88
    Top = 449
  end
  object qryMeetings: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' SM.ShowroomMeetingID'
      #9',SM.JobID'
      #9',SM.LoggedIn_Date AS MeetingLoggedIn_Date'
      #9',SM.LoggedIn_By As MeetingLoggedIn_By'
      
        #9',CAST(CONVERT(VARCHAR(10),SM.Appointment_Start,101) AS DATETIME' +
        ') AS Appointment_Start'
      #9',DATENAME(WEEKDAY,SM.Appointment_Start) AS [DayOfWeek]'
      #9',SM.Appointment_Start AS Appointment_Time'
      #9',SM.Appointment_End'
      #9',SM.Meeting_Type'
      #9',MC.MeetingNumber'
      #9',SM.Location'
      #9',SM.LunchNeeded'
      #9',SM.Comments AS AppointmentComments'
      #9',SM.CancelledDate'
      #9',SM.CancelledBy'
      #9',SM.CancelledReason'
      #9',SM.OfferCabinets'
      #9',SM.OfferApplinaces'
      #9',SM.OfferCounterTops'
      #9',SM.OfferFlooring'
      #9',SM.OfferWindowCoverings'
      #9',SM.OfferServices'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(JD.Part AS VAR' +
        'CHAR(10)) END AS JobNumPart'
      #9',C.NAME AS ContractorName'
      #9',JD.ArchitectID'
      #9',A.Name AS Architect'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_location'
      #9',CTL.customerjobstatus'
      #9',CTL.bidsubmitted'
      #9',CTL.bidamount'
      #9',JD.Approved_Sales AS CabSoldDate'
      #9',JD.Sales_Amount AS CabSoldAmount'
      #9',CTL.bidresultdate AS CabLostBidDate'
      #9',CTL.Lost_Sales_Date AS CabLostSoldDate'#9
      #9',CTL.lfbid'
      
        #9',COALESCE (CTL.bidamount / NULLIF (CTL.LFbid, 0), 0) AS BidPerL' +
        'F'
      #9',CTL.CabLostBidReason'
      #9',CTL.CabLostBidDetail'
      #9',CTL.CabLostBidComments'
      #9',CTL.CabAwardedTo'
      #9',JD.JobFolderLink'
      #9',CTL.bidtype'
      #9',MF.FollowUpComments'
      #9',MF.NextFollowUp'
      #9',SM.ScheduledBy'
      #9',SB.ScheduledByName'
      #9',C.Sales_Person AS PCTContractorRep'
      #9',C.PDSSalesRep AS PDSContractorRep'
      #9',JD.sales_initial AS PCTJobRep'
      #9',JD.PDSSalesRep'
      #9',CASE '
      
        #9#9'WHEN InstallScorecardDate < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) THEN '#39'08 - Job Complete'#39
      
        #9#9'WHEN Lost_Sales_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'11 - Lost Sale'#39
      
        #9#9'WHEN bidresultdate < CONVERT(VARCHAR(10),SM.Appointment_Start,' +
        '120) THEN '#39'10 - Lost Bid'#39
      
        #9#9'WHEN Qualifying_Close_Date < CONVERT(VARCHAR(10),SM.Appointmen' +
        't_Start,120)  THEN '#39'09 - Lost Qualifying'#39
      
        #9#9'WHEN Shipped < CONVERT(VARCHAR(10),SM.Appointment_Start,120) T' +
        'HEN '#39'07 - Delivered'#39
      
        #9#9'WHEN Closed_by_Mfg < CONVERT(VARCHAR(10),SM.Appointment_Start,' +
        '120) THEN '#39'06 - Storage'#39
      
        #9#9'WHEN Finalized_Sales < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'05 - Manufacturing'#39
      
        #9#9'WHEN Green_Folder_Completed < CONVERT(VARCHAR(10),SM.Appointme' +
        'nt_Start,120) THEN '#39'04 - Sales Engineering'#39
      
        #9#9'WHEN Approved_Sales < CONVERT(VARCHAR(10),SM.Appointment_Start' +
        ',120) THEN '#39'03 - Sold'#39
      
        #9#9'WHEN bidsubmitted < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN '#39'02 - Bid'#39
      
        #9#9'WHEN ISNULL(bidsubmitted, '#39'01/01/2100'#39') > CONVERT(VARCHAR(10),' +
        'SM.Appointment_Start,120) THEN '#39'01 - Qualified'#39
      #9#9'END AS CabMeetingStatus'
      #9',CASE '
      
        #9#9'WHEN CTL.BidResultDate < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN CTL.bidamount'
      
        #9#9'WHEN JD.Finalized_Sales < CONVERT(VARCHAR(10),SM.Appointment_S' +
        'tart,120) THEN JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Green_Folder_Completed < CONVERT(VARCHAR(10),SM.Appoin' +
        'tment_Start,120) THEN COALESCE(JD.Finalized_Sales_Amount_Gross, ' +
        'JD.Finalized_Sales_Amount)'
      
        #9#9'WHEN JD.Approved_Sales < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN JD.Sales_Amount'
      
        #9#9'WHEN CTL.bidsubmitted < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN CTL.bidamount'
      #9#9'END AS CabMeetingAmount'
      #9',CASE'
      #9#9'WHEN AJ.App_Job_ID IS NULL THEN '#39'00 - Not Bid'#39
      
        #9#9'WHEN AJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'09 - Lost Sales'#39
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND AJ.BidSent_Date IS NULL THEN '#39'07 - Lost Qualifin' +
        'g'#39
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'08 - Lost Bid'#39
      
        #9#9'WHEN AJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN '#39'06 - Job Complete'#39
      
        #9#9'WHEN AJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN '#39'05 - Delivered'#39
      
        #9#9'WHEN AJ.Ordered_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'04 - Ordered'#39
      
        #9#9'WHEN AJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN '#39'03 - Sold'#39
      
        #9#9'WHEN AJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.Sold_Date IS NULL THEN '#39'02 - Bid'#39
      
        #9#9'WHEN AJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'01 - Qualified'#39
      #9#9'END AS AppMeetingStatus'
      #9',CASE '
      
        #9#9'WHEN AJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN AJ.OrginalBid_Amount'
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND AJ.BidSent_Date IS NULL THEN AJ.BidSent_Amount'
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN AJ.OrginalBid_Amount'
      
        #9#9'WHEN AJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN AJ.Finalized_Amount'
      
        #9#9'WHEN AJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN AJ.Finalized_Amount'
      
        #9#9'WHEN AJ.Ordered_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN AJ.Finalized_Amount'
      
        #9#9'WHEN AJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN AJ.Sold_Amount'
      
        #9#9'WHEN AJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.Sold_Date IS NULL THEN AJ.BidSent_Amount'
      #9#9'END AS AppMeetingAmount'
      #9',CASE '
      #9#9'WHEN CJ.ID IS NULL THEN '#39'00 - Not Bid'#39
      
        #9#9'WHEN CJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'10 - Lost Sales'#39
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND CJ.BidSent_Date IS NULL THEN '#39'08 - Lost Qualifin' +
        'g'#39
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'09 - Lost Bid'#39
      
        #9#9'WHEN CJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN '#39'07 - Job Complete'#39
      
        #9#9'WHEN CJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN '#39'06 - Delivered'#39
      
        #9#9'WHEN CJ.Materials_Delivered < CONVERT(VARCHAR(10),SM.Appointme' +
        'nt_Start,120) THEN '#39'05 - Fabrication'#39
      
        #9#9'WHEN CJ.Finalized_Date < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN '#39'04 - Ordered'#39
      
        #9#9'WHEN CJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN '#39'03 - Sold'#39
      
        #9#9'WHEN CJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.Sold_Date IS NULL THEN '#39'02 - Bid'#39
      
        #9#9'WHEN CJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'01 - Qualified'#39
      #9#9'END AS CttMeetingStatus'
      #9',CASE '
      
        #9#9'WHEN CJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN CJ.OrginalBid_Amount'
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND CJ.BidSent_Date IS NULL THEN CJ.BidSent_Amount'
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN CJ.OrginalBid_Amount'
      
        #9#9'WHEN CJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.Materials_Delivered < CONVERT(VARCHAR(10),SM.Appointme' +
        'nt_Start,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.Finalized_Date < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN CJ.Sold_Amount'
      
        #9#9'WHEN CJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.Sold_Date IS NULL THEN CJ.BidSent_Amount'
      #9#9'END AS CttMeetingAmount'
      #9',CASE '
      
        #9#9'WHEN JD.InstallScorecardDate IS NOT NULL THEN JD.Finalized_Sal' +
        'es_Amount'
      
        #9#9'WHEN CTL.Lost_Sales_Date < CONVERT(VARCHAR(10),SM.Appointment_' +
        'Start,120) THEN JD.Sales_Amount'
      
        #9#9'WHEN CTL.bidsubmitted IS NOT NULL AND COALESCE(CTL.BidResultDa' +
        'te, '#39'1/1/1800'#39') <> '#39'1/1/1800'#39' THEN CTL.bidamount'
      
        #9#9'WHEN JD.Qualifying_Close_Date IS NOT NULL OR CTL.BidSubmitted ' +
        'IS NULL AND COALESCE(CTL.BidResultDate, '#39'1/1/1800'#39') <> '#39'1/1/1800' +
        #39' THEN 0'
      
        #9#9'WHEN JD.Shipped IS NOT NULL AND JD.InstallScorecardDate IS NUL' +
        'L THEN JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Closed_by_Mfg IS NOT NULL AND JD.Shipped IS NULL THEN ' +
        'JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL AND JD.Closed_by_Mfg IS NU' +
        'LL THEN JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL AND JD.Finalized_Sa' +
        'les IS NULL THEN COALESCE(JD.Finalized_Sales_Amount_Gross, JD.Fi' +
        'nalized_Sales_Amount)'
      
        #9#9'WHEN JD.Approved_Sales IS NOT NULL AND JD.Green_Folder_Complet' +
        'ed IS NULL THEN JD.Sales_Amount'
      
        #9#9'WHEN CTL.bidsubmitted IS NOT NULL AND JD.Approved_Sales IS NUL' +
        'L THEN CTL.bidamount'
      
        #9#9'WHEN CTL.bidsubmitted IS NULL AND JD.Approved_sales IS NULL AN' +
        'D COALESCE(CTL.BidResultDate, '#39'1/1/1900'#39') = '#39'1/1/1900'#39' THEN 0'
      #9#9'END AS CurrentCabAmount'
      
        #9',(SELECT COUNT(*) AS MeetingCount FROM ShowroomMeeting WHERE Jo' +
        'bID = SM.JobID AND CancelledDate IS NULL GROUP BY JobID) AS Meet' +
        'ingCount'
      
        #9',(SELECT COUNT(*) AS AttendeeCount FROM MeetingAttendees WHERE ' +
        'ShowroomMeetingID = SM.ShowroomMeetingID) AS AttendeeCount'
      #9',CBS.CabinetJobStage'
      #9',APS.ApplianceStage'
      #9',CTS.CounterTopStage'
      
        #9',CASE WHEN SM.Appointment_Start > JD.Approved_Sales OR SM.Appoi' +
        'ntment_Start > CTL.bidresultdate THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS SMB' +
        'D'
      'FROM ShowRoomMeeting SM'
      #9'INNER JOIN PCJobData JD ON JD.ID = SM.JobID'
      #9'LEFT OUTER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT'
      #9#9#9'CTL1.ID'
      #9#9#9',CTL1.customerjobstatus'
      #9#9#9',CTL1.bidsubmitted'
      #9#9#9',CTL1.bidamount'
      #9#9#9',CTL1.lfbid'
      #9#9#9',CTL1.jobnum As JobID'
      #9#9#9',CTL1.bidtype'
      #9#9#9',CTL1.BidResultDate'
      #9#9#9',CTL1.bidresult AS CabLostBidReason'
      #9#9#9',BCD.Detail AS CabLostBidDetail'
      #9#9#9',CTL1.awardreason As CabLostBidComments'
      #9#9#9',CTL1.awardedto AS CabAwardedTo'
      #9#9#9',CTL1.Lost_Sales_Date'
      #9#9'FROM customteamlog CTL1'
      
        #9#9#9'LEFT OUTER JOIN BidCloseDetail BCD ON BCD.ID = CTL1.Close_Det' +
        'ail_ID'
      #9#9') CTL ON CTL.JobID = SM.JobID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT'
      #9#9#9'MF.JobID_New'
      #9#9#9',MF.why AS FollowUpComments'
      #9#9#9',MF.changeto AS NextFollowUp'
      #9#9'FROM Changelog MF'
      #9#9#9'INNER JOIN  '
      #9#9#9#9'(SELECT'
      #9#9#9#9#9'MF.JobID_New'
      #9#9#9#9#9',MAX(MF.ID) AS ID'
      #9#9#9#9'FROM Changelog MF'
      #9#9#9#9'WHERE MF.FollowUpSource = '#39'SS'#39
      
        #9#9#9#9'GROUP BY MF.JobID_New) MR ON MR.ID = MF.ID) MF ON MF.JobID_N' +
        'ew = SM.JobID'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9#9'SELECT '
      #9#9#9'DISTINCT UserInitials2, Name AS ScheduledByName'
      #9#9'FROM gasBinder.dbo.Users'
      
        #9#9#9'INNER JOIN SalesReps ON SalesReps.SalesRep = UserInitials2) S' +
        'B ON SB.UserInitials2 = SM.ScheduledBy'
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT ShowroomMeetingID, JobID, ROW_NUMBER() OVER(PARTITION ' +
        'BY JobID ORDER BY ShowroomMeetingID) AS MeetingNumber '
      #9#9' FROM ShowroomMeeting '
      #9#9' WHERE CancelledDate IS NULL'
      #9#9') MC ON MC.ShowroomMeetingID = SM.ShowroomMeetingID'
      #9'INNER JOIN vCabinetStage CBS ON CBS.ID = JD.ID'
      
        #9'LEFT OUTER JOIN vApplianceStage APS ON APS.App_Job_ID = AJ.App_' +
        'Job_ID'
      #9'LEFT OUTER JOIN vCounterTopStage CTS ON CTS.ID = CJ.ID'
      '')
    Left = 88
    Top = 217
  end
  object qryTours: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' C.NAME AS CompanyName'
      #9',C.Customer_Type'
      #9',C.Primary_Const_Type'
      #9',C.Sales_Person'
      #9',C.Areas'
      #9',ST.ShowroomTourID'
      #9',ST.ContractorID'
      #9',ST.LoggedIn_Date AS TourLoggedIn_Date'
      #9',ST.LoggedIn_By As TourLoggedIn_By'
      
        #9',CAST(CONVERT(VARCHAR(10),ST.Appointment_Start,101) AS DATETIME' +
        ') AS Appointment_Start'
      #9',ST.Appointment_Start AS Appointment_Time'
      #9',ST.Appointment_End'
      #9',ST.Meeting_Type'
      #9',ST.Location'
      #9',ST.LunchNeeded'
      #9',ST.Comments AS AppointmentComments'
      #9',ST.CancelledDate'
      #9',ST.CancelledBy'
      #9',ST.CancelledReason'
      #9',TF.FollowUpComments'
      #9',TF.NextFollowUp'
      #9',ST.ScheduledBy'
      #9',SB.ScheduledByName'
      #9',(SELECT TOP (1) New_Status'
      #9#9'FROM ContractorStatusStageHistory'
      
        #9#9'WHERE (ExternalID = ST.ContractorID) AND (Last_Edit_Date <= ST' +
        '.Appointment_Start)'
      #9#9'ORDER BY ID DESC'
      #9#9') AS ContractorStatus'
      
        #9',(SELECT COUNT(*) AS MeetingCount FROM ShowroomTour WHERE Contr' +
        'actorID = ST.ContractorID AND CancelledDate IS NULL) AS TourCoun' +
        't'
      'FROM ShowroomTour ST'
      #9'INNER JOIN Contractor C ON C.ID = ST.ContractorID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT'
      #9#9#9'TF.ContractorID'
      #9#9#9',TF.Comments AS FollowUpComments'
      #9#9#9',TF.NextFollowUp'
      #9#9'FROM Leads_FollowUP TF'
      #9#9#9'INNER JOIN  '
      #9#9#9#9'(SELECT'
      #9#9#9#9#9'TF.ContractorID'
      #9#9#9#9#9',MAX(TF.ID) AS ID'
      #9#9#9#9'FROM Leads_FollowUP TF'
      #9#9#9#9'WHERE TF.FollowUpSource = '#39'SS'#39
      
        #9#9#9#9'GROUP BY TF.ContractorID) MR ON MR.ID = TF.ID) TF ON TF.Cont' +
        'ractorID = ST.ContractorID'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9#9'SELECT '
      #9#9#9'DISTINCT UserInitials2, Name AS ScheduledByName'
      #9#9'FROM gasBinder.dbo.Users'
      
        #9#9#9'INNER JOIN SalesReps ON SalesReps.SalesRep = UserInitials2) S' +
        'B ON SB.UserInitials2 = ST.ScheduledBy'
      #9#9
      '')
    Left = 160
    Top = 217
  end
  object qryJobandContractor: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9#39'J'#39'+ CAST(SM.ShowroomMeetingID AS VARCHAR(10)) AS KeyField'
      #9',SM.ShowroomMeetingID'
      #9',NULL AS ShowroomTourID'
      #9',NULL AS ContractorID'
      #9',SM.JobID'
      #9',SM.LoggedIn_Date AS MeetingLoggedIn_Date'
      #9',SM.LoggedIn_By As MeetingLoggedIn_By'
      
        #9',CAST(CONVERT(VARCHAR(10),SM.Appointment_Start,101) AS DATETIME' +
        ') AS Appointment_Start'
      #9',DATENAME(WEEKDAY,SM.Appointment_Start) AS [DayOfWeek]'
      #9',SM.Appointment_Start AS Appointment_Time'
      #9',SM.Appointment_End'
      #9',SM.Meeting_Type'
      #9',MC.MeetingNumber'
      #9',SM.Location'
      #9',SM.LunchNeeded'
      #9',SM.Comments AS AppointmentComments'
      #9',SM.CancelledDate'
      #9',SM.CancelledBy'
      #9',SM.CancelledReason'
      #9',SM.OfferCabinets'
      #9',SM.OfferApplinaces'
      #9',SM.OfferCounterTops'
      #9',SM.OfferFlooring'
      #9',SM.OfferServices'
      #9',SM.OfferWindowCoverings'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(JD.Part AS VAR' +
        'CHAR(10)) END AS JobNumPart'
      #9',C.NAME AS ContractorName'
      #9',JD.ArchitectID'
      #9',A.Name AS Architect'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.Job_Name'
      #9',JD.Job_location'
      #9',CTL.customerjobstatus'
      #9',CTL.bidsubmitted'
      #9',JD.Approved_Sales AS CabSoldDate'
      #9',JD.Sales_Amount AS CabSoldAmount'
      #9',CTL.bidresultdate AS CabLostBidDate'
      #9',CTL.Lost_Sales_Date AS CabLostSoldDate'
      #9',CTL.bidamount'
      #9',CTL.lfbid'
      
        #9',COALESCE (CTL.bidamount / NULLIF (CTL.LFbid, 0), 0) AS BidPerL' +
        'F'
      #9',CTL.CabLostBidReason'
      #9',CTL.CabLostBidDetail'
      #9',CTL.CabLostBidComments'
      #9',CTL.CabAwardedTo'
      #9',JD.JobFolderLink'
      #9',CTL.bidtype'
      #9',SM.ScheduledBy'
      #9',SB.ScheduledByName'
      #9',JD.sales_initial AS CabSalesRep'
      #9',CASE '
      
        #9#9'WHEN InstallScorecardDate < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) THEN '#39'08 - Job Complete'#39
      
        #9#9'WHEN Lost_Sales_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'11 - Lost Sale'#39
      
        #9#9'WHEN bidresultdate < CONVERT(VARCHAR(10),SM.Appointment_Start,' +
        '120) THEN '#39'10 - Lost Bid'#39
      
        #9#9'WHEN Qualifying_Close_Date < CONVERT(VARCHAR(10),SM.Appointmen' +
        't_Start,120)  THEN '#39'09 - Lost Qualifying'#39
      
        #9#9'WHEN Shipped < CONVERT(VARCHAR(10),SM.Appointment_Start,120) T' +
        'HEN '#39'07 - Delivered'#39
      
        #9#9'WHEN Closed_by_Mfg < CONVERT(VARCHAR(10),SM.Appointment_Start,' +
        '120) THEN '#39'06 - Storage'#39
      
        #9#9'WHEN Finalized_Sales < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'05 - Manufacturing'#39
      
        #9#9'WHEN Green_Folder_Completed < CONVERT(VARCHAR(10),SM.Appointme' +
        'nt_Start,120) THEN '#39'04 - Sales Engineering'#39
      
        #9#9'WHEN Approved_Sales < CONVERT(VARCHAR(10),SM.Appointment_Start' +
        ',120) THEN '#39'03 - Sold'#39
      
        #9#9'WHEN bidsubmitted < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN '#39'02 - Bid'#39
      
        #9#9'WHEN ISNULL(bidsubmitted, '#39'01/01/2100'#39') > CONVERT(VARCHAR(10),' +
        'SM.Appointment_Start,120) THEN '#39'01 - Qualified'#39
      #9#9'END AS CabMeetingStatus'
      #9',CASE '
      
        #9#9'WHEN CTL.BidResultDate < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN CTL.bidamount'
      
        #9#9'WHEN JD.Finalized_Sales < CONVERT(VARCHAR(10),SM.Appointment_S' +
        'tart,120) THEN JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Green_Folder_Completed < CONVERT(VARCHAR(10),SM.Appoin' +
        'tment_Start,120) THEN COALESCE(JD.Finalized_Sales_Amount_Gross, ' +
        'JD.Finalized_Sales_Amount)'
      
        #9#9'WHEN JD.Approved_Sales < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN JD.Sales_Amount'
      
        #9#9'WHEN CTL.bidsubmitted < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN CTL.bidamount'
      #9#9'END AS CabMeetingAmount'
      #9',CASE'
      #9#9'WHEN AJ.App_Job_ID IS NULL THEN '#39'00 - Not Bid'#39
      
        #9#9'WHEN AJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'09 - Lost Sales'#39
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND AJ.BidSent_Date IS NULL THEN '#39'07 - Lost Qualifin' +
        'g'#39
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'08 - Lost Bid'#39
      
        #9#9'WHEN AJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN '#39'06 - Job Complete'#39
      
        #9#9'WHEN AJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN '#39'05 - Delivered'#39
      
        #9#9'WHEN AJ.Ordered_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'04 - Ordered'#39
      
        #9#9'WHEN AJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN '#39'03 - Sold'#39
      
        #9#9'WHEN AJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.Sold_Date IS NULL THEN '#39'02 - Bid'#39
      
        #9#9'WHEN AJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'01 - Qualified'#39
      #9#9'END AS AppMeetingStatus'
      #9',CASE '
      
        #9#9'WHEN AJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN AJ.BidSent_Amount'
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND AJ.BidSent_Date IS NULL THEN AJ.BidSent_Amount'
      
        #9#9'WHEN AJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN AJ.BidSent_Amount'
      
        #9#9'WHEN AJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN AJ.Finalized_Amount'
      
        #9#9'WHEN AJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN AJ.Finalized_Amount'
      
        #9#9'WHEN AJ.Ordered_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN AJ.Finalized_Amount'
      
        #9#9'WHEN AJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN AJ.Sold_Amount'
      
        #9#9'WHEN AJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND AJ.Sold_Date IS NULL THEN AJ.BidSent_Amount'
      #9#9'END AS AppMeetingAmount'
      #9',CASE '
      #9#9'WHEN CJ.ID IS NULL THEN '#39'00 - Not Bid'#39
      
        #9#9'WHEN CJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'10 - Lost Sales'#39
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND CJ.BidSent_Date IS NULL THEN '#39'08 - Lost Qualifin' +
        'g'#39
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN '#39'09 - Lost Bid'#39
      
        #9#9'WHEN CJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN '#39'07 - Job Complete'#39
      
        #9#9'WHEN CJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN '#39'06 - Delivered'#39
      
        #9#9'WHEN CJ.Materials_Delivered < CONVERT(VARCHAR(10),SM.Appointme' +
        'nt_Start,120) THEN '#39'05 - Fabrication'#39
      
        #9#9'WHEN CJ.Finalized_Date < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN '#39'04 - Ordered'#39
      
        #9#9'WHEN CJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN '#39'03 - Sold'#39
      
        #9#9'WHEN CJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.Sold_Date IS NULL THEN '#39'02 - Bid'#39
      
        #9#9'WHEN CJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN '#39'01 - Qualified'#39
      #9#9'END AS CttMeetingStatus'
      #9',CASE '
      
        #9#9'WHEN CJ.LostSale_Date < CONVERT(VARCHAR(10),SM.Appointment_Sta' +
        'rt,120) THEN CJ.BidSent_Amount'
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.LoggedIn_Date < CONVERT(VARCHAR(10),SM.Appointment' +
        '_Start,120) AND CJ.BidSent_Date IS NULL THEN CJ.BidSent_Amount'
      
        #9#9'WHEN CJ.LostBid_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) THEN CJ.BidSent_Amount'
      
        #9#9'WHEN CJ.InstallInspected_Complete < CONVERT(VARCHAR(10),SM.App' +
        'ointment_Start,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.DeliveryInstall_Complete < CONVERT(VARCHAR(10),SM.Appo' +
        'intment_Start,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.Materials_Delivered < CONVERT(VARCHAR(10),SM.Appointme' +
        'nt_Start,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.Finalized_Date < CONVERT(VARCHAR(10),SM.Appointment_St' +
        'art,120) THEN CJ.Finalized_Amount'
      
        #9#9'WHEN CJ.Sold_Date < CONVERT(VARCHAR(10),SM.Appointment_Start,1' +
        '20) THEN CJ.Sold_Amount'
      
        #9#9'WHEN CJ.BidSent_Date < CONVERT(VARCHAR(10),SM.Appointment_Star' +
        't,120) AND CJ.Sold_Date IS NULL THEN CJ.BidSent_Amount'
      #9#9'END AS CttMeetingAmount'
      #9',CASE '
      
        #9#9'WHEN JD.InstallScorecardDate IS NOT NULL THEN JD.Finalized_Sal' +
        'es_Amount'
      
        #9#9'WHEN CTL.Lost_Sales_Date < CONVERT(VARCHAR(10),SM.Appointment_' +
        'Start,120) THEN JD.Sales_Amount'
      
        #9#9'WHEN CTL.bidsubmitted IS NOT NULL AND COALESCE(CTL.BidResultDa' +
        'te, '#39'1/1/1800'#39') <> '#39'1/1/1800'#39' THEN CTL.bidamount'
      
        #9#9'WHEN JD.Qualifying_Close_Date IS NOT NULL OR CTL.BidSubmitted ' +
        'IS NULL AND COALESCE(CTL.BidResultDate, '#39'1/1/1800'#39') <> '#39'1/1/1800' +
        #39' THEN 0'
      
        #9#9'WHEN JD.Shipped IS NOT NULL AND JD.InstallScorecardDate IS NUL' +
        'L THEN JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Closed_by_Mfg IS NOT NULL AND JD.Shipped IS NULL THEN ' +
        'JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL AND JD.Closed_by_Mfg IS NU' +
        'LL THEN JD.Finalized_Sales_Amount'
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL AND JD.Finalized_Sa' +
        'les IS NULL THEN COALESCE(JD.Finalized_Sales_Amount_Gross, JD.Fi' +
        'nalized_Sales_Amount)'
      
        #9#9'WHEN JD.Approved_Sales IS NOT NULL AND JD.Green_Folder_Complet' +
        'ed IS NULL THEN JD.Sales_Amount'
      
        #9#9'WHEN CTL.bidsubmitted IS NOT NULL AND JD.Approved_Sales IS NUL' +
        'L THEN CTL.bidamount'
      
        #9#9'WHEN CTL.bidsubmitted IS NULL AND JD.Approved_sales IS NULL AN' +
        'D COALESCE(CTL.BidResultDate, '#39'1/1/1900'#39') = '#39'1/1/1900'#39' THEN 0'
      #9#9'END AS CurrentCabAmount'
      
        #9',(SELECT COUNT(*) AS MeetingCount FROM ShowroomMeeting WHERE Jo' +
        'bID = SM.JobID AND CancelledDate IS NULL GROUP BY JobID) AS Meet' +
        'ingCount'
      
        #9',(SELECT COUNT(*) AS AttendeeCount FROM MeetingAttendees WHERE ' +
        'ShowroomMeetingID = SM.ShowroomMeetingID) AS AttendeeCount'
      #9',CBS.CabinetJobStage'
      #9',APS.ApplianceStage'
      #9',CTS.CounterTopStage'
      #9','#39'Job Meeting'#39' AS MeetingorTour'
      
        #9',CASE WHEN SM.Appointment_Start > JD.Approved_Sales OR SM.Appoi' +
        'ntment_Start > CTL.bidresultdate THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS SMB' +
        'D'
      #9',NULL AS HasProductLines'
      #9',AJ.SalesRep AS AppSalesRep'
      
        #9',(SELECT FloorRep FROM AssignedProductReps WHERE SalesRep = JD.' +
        'Sales_Initial) AS CFSalesRep'
      #9',PP.[Plan]'
      'FROM ShowRoomMeeting SM'
      #9'INNER JOIN PCJobData JD ON JD.ID = SM.JobID'
      #9'LEFT OUTER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT'
      #9#9#9'CTL1.ID'
      #9#9#9',CTL1.customerjobstatus'
      #9#9#9',CTL1.bidsubmitted'
      #9#9#9',CTL1.bidamount'
      #9#9#9',CTL1.lfbid'
      #9#9#9',CTL1.jobnum As JobID'
      #9#9#9',CTL1.bidtype'
      #9#9#9',CTL1.BidResultDate'
      #9#9#9',CTL1.bidresult AS CabLostBidReason'
      #9#9#9',BCD.Detail AS CabLostBidDetail'
      #9#9#9',CTL1.awardreason As CabLostBidComments'
      #9#9#9',CTL1.awardedto AS CabAwardedTo'
      #9#9#9',CTL1.Lost_Sales_Date'
      #9#9'FROM customteamlog CTL1'
      
        #9#9#9'LEFT OUTER JOIN BidCloseDetail BCD ON BCD.ID = CTL1.Close_Det' +
        'ail_ID'
      #9#9') CTL ON CTL.JobID = SM.JobID'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9#9'SELECT '
      #9#9#9'DISTINCT UserInitials2, Name AS ScheduledByName'
      #9#9'FROM gasBinder.dbo.Users'
      
        #9#9#9'INNER JOIN SalesReps ON SalesReps.SalesRep = UserInitials2) S' +
        'B ON SB.UserInitials2 = SM.ScheduledBy'
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT ShowroomMeetingID, JobID, ROW_NUMBER() OVER(PARTITION ' +
        'BY JobID ORDER BY ShowroomMeetingID) AS MeetingNumber '
      #9#9' FROM ShowroomMeeting '
      #9#9' WHERE CancelledDate IS NULL'
      #9#9') MC ON MC.ShowroomMeetingID = SM.ShowroomMeetingID'
      #9'INNER JOIN vCabinetStage CBS ON CBS.ID = JD.ID'
      
        #9'LEFT OUTER JOIN vApplianceStage APS ON APS.App_Job_ID = AJ.App_' +
        'Job_ID'
      #9'LEFT OUTER JOIN vCounterTopStage CTS ON CTS.ID = CJ.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = SM.JobID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      ''
      'UNION ALL'
      ''
      'SELECT '
      #9#39'C'#39'+ CAST(SM.ShowroomTourID AS VARCHAR(10)) AS KeyField'
      #9',NULL AS ShowroomMeetingID'
      #9',SM.ShowroomTourID'
      #9',SM.ContractorID'
      #9',SM.JobID'
      #9',SM.LoggedIn_Date AS MeetingLoggedIn_Date'
      #9',SM.LoggedIn_By As MeetingLoggedIn_By'
      
        #9',CAST(CONVERT(VARCHAR(10),SM.Appointment_Start,101) AS DATETIME' +
        ') AS Appointment_Start'
      #9',DATENAME(WEEKDAY,SM.Appointment_Start) AS [DayOfWeek]'
      #9',SM.Appointment_Start AS Appointment_Time'
      #9',SM.Appointment_End'
      #9',SM.Meeting_Type'
      #9',MC.TourNumber'
      #9',SM.Location'
      #9',SM.LunchNeeded'
      #9',SM.Comments AS AppointmentComments'
      #9',SM.CancelledDate'
      #9',SM.CancelledBy'
      #9',SM.CancelledReason'
      #9',SM.OfferCabinets'
      #9',SM.OfferApplinaces'
      #9',SM.OfferCounterTops'
      #9',SM.OfferFlooring'
      #9',SM.OfferServices'
      #9',SM.OfferWindowCoverings'
      #9',NULL AS JobNum'
      #9',NULL AS Part'
      #9',NULL AS JobNumPart'
      #9',C.NAME AS ContractorName'
      #9',NULL AS ArchitectID'
      #9',NULL AS Architect'
      #9',NULL AS DesignerID'
      #9',NULL AS Designer'
      #9',NULL AS Job_Name'
      #9',NULL Job_location'
      #9',NULL AS customerjobstatus'
      #9',NULL AS bidsubmitted'
      #9',NULL AS CabSoldDate'
      #9',NULL AS CabSoldAmount'
      #9',NULL AS CabLostBidDate'
      #9',NULL AS CabLostSoldDate'
      #9',NULL AS bidamount'
      #9',NULL AS lfbid'
      #9',NULL AS BidPerLF'
      #9',NULL AS CabLostBidReason'
      #9',NULL AS CabLostBidDetail'
      #9',NULL AS CabLostBidComments'
      #9',NULL AS CabAwardedTo'
      #9',NULL AS JobFolderLink'
      #9',NULL AS bidtype'
      #9',SM.ScheduledBy'
      #9',SB.ScheduledByName'
      #9',NULL AS PDSSalesRep'
      #9',NULL AS CabMeetingStatus'
      #9',NULL AS CabMeetingAmount'
      #9',NULL AS AppMeetingStatus'
      #9',NULL AS AppMeetingAmount'
      #9',NULL AS CttMeetingStatus'
      #9',NULL AS CttMeetingAmount'
      #9',NULL AS CurrentCabAmount'
      
        #9',(SELECT COUNT(*) AS MeetingCount FROM ShowroomTour WHERE Contr' +
        'actorID = SM.ContractorID AND CancelledDate IS NULL GROUP BY Job' +
        'ID) AS MeetingCount'
      
        #9',(SELECT COUNT(*) AS AttendeeCount FROM TourAttendees WHERE Sho' +
        'wroomTourID = SM.ShowroomTourID) AS AttendeeCount'
      #9',NULL AS CabinetJobStage'
      #9',NULL AS ApplianceStage'
      #9',NULL AS CounterTopStage'
      #9','#39'Showroom Tour'#39' AS MeetingorTour'
      #9',NULL AS SMBD'
      #9',NULL AS HasProducts'
      #9',NULL AS AppSalesRep'
      #9',NULL AS CFSalesRep'
      #9',PP.[Plan]'
      'FROM ShowRoomTour SM'
      #9'INNER JOIN Contractor C ON C.ID = SM.ContractorID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT'
      #9#9#9'CTL1.ID'
      #9#9#9',CTL1.customerjobstatus'
      #9#9#9',CTL1.bidsubmitted'
      #9#9#9',CTL1.bidamount'
      #9#9#9',CTL1.lfbid'
      #9#9#9',CTL1.jobnum As JobID'
      #9#9#9',CTL1.bidtype'
      #9#9#9',CTL1.BidResultDate'
      #9#9#9',CTL1.bidresult AS CabLostBidReason'
      #9#9#9',BCD.Detail AS CabLostBidDetail'
      #9#9#9',CTL1.awardreason As CabLostBidComments'
      #9#9#9',CTL1.awardedto AS CabAwardedTo'
      #9#9#9',CTL1.Lost_Sales_Date'
      #9#9'FROM customteamlog CTL1'
      
        #9#9#9'LEFT OUTER JOIN BidCloseDetail BCD ON BCD.ID = CTL1.Close_Det' +
        'ail_ID'
      #9#9') CTL ON CTL.JobID = SM.JobID'
      ''
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9#9'SELECT '
      #9#9#9'DISTINCT UserInitials2, Name AS ScheduledByName'
      #9#9'FROM gasBinder.dbo.Users'
      
        #9#9#9'INNER JOIN SalesReps ON SalesReps.SalesRep = UserInitials2) S' +
        'B ON SB.UserInitials2 = SM.ScheduledBy'
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT ShowroomTourID, ContractorID, ROW_NUMBER() OVER(PARTIT' +
        'ION BY ContractorID ORDER BY ShowroomTourID) AS TourNumber '
      #9#9' FROM ShowroomTour'
      #9#9' WHERE CancelledDate IS NULL'
      #9#9') MC ON MC.ShowroomTourID = SM.ShowroomTourID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = SM.JobID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      '')
    Left = 240
    Top = 217
  end
  object qryWalkins: TFDQuery
    AfterOpen = qryWalkinsAfterOpen
    Connection = dmWalkins.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT W.ID'
      #9',W.Name'
      #9',W.StreetNumber'
      #9',W.StreetName'
      #9',W.SuitePOBox'
      #9',W.City'
      #9',W.State'
      #9',W.Zip'
      #9',W.Phone'
      #9',W.Email'
      #9',W.SalesRep'
      #9',W.ContractorID'
      #9',ISNULL(C.Name,W.ContractorName) AS ContractorName'
      #9',W.Remodel'
      #9',W.NewConstruction'
      #9',W.Addition'
      #9',W.Kitchen'
      #9',W.Bath'
      #9',W.EnertainmentCenter'
      #9',W.WholeHouse'
      #9',W.Cabinets'
      #9',W.Appliances'
      #9',W.SolidSurfaces'
      #9',W.Flooring'
      #9',CAST(W.WalkInDateTime AS Date) AS WalkInDate'
      #9',CAST(W.WalkInDateTime AS TIME) AS WalkInTime'
      #9',W.Location'
      #9',W.Notes'
      #9',W.LoggedBy'
      #9',W.LoggedDate'
      #9',W.ClosedBy'
      #9',W.ClosedDate'
      #9',W.ClosedReason'
      #9',W.MeetingWithBadgeNumber'
      #9',E.FullName AS MeetingWithFullName'
      'FROM mpcs.dbo.Walkins W'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = W.ContractorID'
      
        ' '#9'LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = W.Me' +
        'etingWithBadgeNumber')
    Left = 752
    Top = 240
  end
  object dsWalkins: TDataSource
    DataSet = qryWalkins
    Left = 752
    Top = 296
  end
  object MainMenu1: TMainMenu
    Left = 504
    Top = 217
    object Modules1: TMenuItem
      Caption = 'Modules'
      object MetWithList1: TMenuItem
        Caption = 'Met With List'
        OnClick = MetWithList1Click
      end
    end
  end
end
