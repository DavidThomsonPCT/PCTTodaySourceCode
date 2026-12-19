object frmAllowMe: TfrmAllowMe
  Left = 0
  Top = 0
  Caption = 'Allow Me'
  ClientHeight = 813
  ClientWidth = 1330
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlUserControl: TPanel
    Left = 0
    Top = 0
    Width = 1330
    Height = 39
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbUsers: TToolBar
      Left = 1
      Top = 1
      Width = 280
      Height = 37
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'tbUsers'
      Images = cxImageList1
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object tbtnSaveUser: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object tbtnCancelUser: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 7
        Style = tbsSeparator
      end
    end
  end
  object grdAllowMe: TcxGrid
    Left = 0
    Top = 39
    Width = 1330
    Height = 774
    Align = alClient
    TabOrder = 1
    object tvAllowMe: TcxGridDBTableView
      DataController.DataSource = dsUsers
      DataController.KeyFieldNames = 'UserID'
      DataController.Options = [dcoAnsiSort, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = styOdd
      Styles.Header = styBold
      object tvAllowMeUserID: TcxGridDBColumn
        DataBinding.FieldName = 'UserID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FixedKind = fkLeft
        HeaderAlignmentHorz = taCenter
        Width = 84
      end
      object tvAllowMeStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllowMeeMail: TcxGridDBColumn
        Caption = 'Email'
        DataBinding.FieldName = 'eMail'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Prefix = 'mailto://'
        HeaderAlignmentHorz = taCenter
        Width = 224
      end
      object tvAllowMeSecurityLevel: TcxGridDBColumn
        Caption = 'Security Level'
        DataBinding.FieldName = 'SecurityLevel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowedCols: TcxGridDBColumn
        DataBinding.FieldName = 'AllowedCols'
        Visible = False
        Width = 150
      end
      object tvAllowMeLastLogonDate: TcxGridDBColumn
        Caption = 'Last Logon Date'
        DataBinding.FieldName = 'LastLogonDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 139
      end
      object tvAllowMeWorkstationID: TcxGridDBColumn
        Caption = 'Workstation ID'
        DataBinding.FieldName = 'WorkstationID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvAllowMeLastChangeDt: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDt'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 141
      end
      object tvAllowMeLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvAllowMeActiveWorkstationID: TcxGridDBColumn
        Caption = 'Active Workstation ID'
        DataBinding.FieldName = 'ActiveWorkstationID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 111
      end
      object tvAllowMeFullName: TcxGridDBColumn
        Caption = 'Full Name'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 131
      end
      object tvAllowMewoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 94
      end
      object tvAllowMeEmp_Title: TcxGridDBColumn
        Caption = 'Employee Title'
        DataBinding.FieldName = 'Emp_Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAllowMeNotifyLead: TcxGridDBColumn
        Caption = 'Notify Lead'
        DataBinding.FieldName = 'NotifyLead'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyNewLead: TcxGridDBColumn
        Caption = 'Notify New Lead'
        DataBinding.FieldName = 'NotifyNewLead'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyNewContractor: TcxGridDBColumn
        Caption = 'Notify New Contractor'
        DataBinding.FieldName = 'NotifyNewContractor'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyNewJob: TcxGridDBColumn
        Caption = 'Notify New Job'
        DataBinding.FieldName = 'NotifyNewJob'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyNewDoorSample: TcxGridDBColumn
        Caption = 'Notify New Door Sample'
        DataBinding.FieldName = 'NotifyNewDoorSample'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyNewRFA: TcxGridDBColumn
        Caption = 'Notify New RFA'
        DataBinding.FieldName = 'NotifyNewRFA'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifySiteFail: TcxGridDBColumn
        Caption = 'Notify Site Fail'
        DataBinding.FieldName = 'NotifySiteFail'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyCommittedChange: TcxGridDBColumn
        Caption = 'Notify Committed Change'
        DataBinding.FieldName = 'NotifyCommittedChange'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyMTOApproval: TcxGridDBColumn
        Caption = 'Notify MTO Approval'
        DataBinding.FieldName = 'NotifyMTOApproval'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowETigerEdit: TcxGridDBColumn
        Caption = 'Allow ETiger Edit'
        DataBinding.FieldName = 'AllowETigerEdit'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowInstallCosting: TcxGridDBColumn
        Caption = 'Allow Install Costing'
        DataBinding.FieldName = 'AllowInstallCosting'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeProductionPM: TcxGridDBColumn
        Caption = 'Production PM'
        DataBinding.FieldName = 'ProductionPM'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeProductionDES: TcxGridDBColumn
        Caption = 'Production DES'
        DataBinding.FieldName = 'ProductionDES'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeReassignErrors: TcxGridDBColumn
        Caption = 'Reassign Errors'
        DataBinding.FieldName = 'ReassignErrors'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowEmployee: TcxGridDBColumn
        Caption = 'Allow Employee'
        DataBinding.FieldName = 'AllowEmployee'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowWages: TcxGridDBColumn
        Caption = 'Allow Wages'
        DataBinding.FieldName = 'AllowWages'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowSuggest: TcxGridDBColumn
        Caption = 'Allow Suggest'
        DataBinding.FieldName = 'AllowSuggest'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowEditWO: TcxGridDBColumn
        Caption = 'Allow Edit WO'
        DataBinding.FieldName = 'AllowEditWO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowDepositField: TcxGridDBColumn
        Caption = 'Allow Deposit Field'
        DataBinding.FieldName = 'AllowDepositField'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPDMeeting: TcxGridDBColumn
        Caption = 'Allow PD Meeting'
        DataBinding.FieldName = 'AllowPDMeeting'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowErrorCost: TcxGridDBColumn
        Caption = 'Allow Error Cost'
        DataBinding.FieldName = 'AllowErrorCost'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMTO: TcxGridDBColumn
        Caption = 'Allow MTO'
        DataBinding.FieldName = 'AllowMTO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeApproveMTO: TcxGridDBColumn
        Caption = 'Approve MTO'
        DataBinding.FieldName = 'ApproveMTO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProdSurvey: TcxGridDBColumn
        Caption = 'Allow Prod Survey'
        DataBinding.FieldName = 'AllowProdSurvey'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPrePaid: TcxGridDBColumn
        Caption = 'Allow PrePaid'
        DataBinding.FieldName = 'AllowPrePaid'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMfgForm: TcxGridDBColumn
        Caption = 'Allow Mfg Form'
        DataBinding.FieldName = 'AllowMfgForm'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowTimeEst: TcxGridDBColumn
        Caption = 'Allow Time Est'
        DataBinding.FieldName = 'AllowTimeEst'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowEditCA: TcxGridDBColumn
        Caption = 'Allow Edit CA'
        DataBinding.FieldName = 'AllowEditCA'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowHelpDesk: TcxGridDBColumn
        Caption = 'Allow HelpDesk'
        DataBinding.FieldName = 'AllowHelpDesk'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowScoreForm: TcxGridDBColumn
        Caption = 'Allow Score Form'
        DataBinding.FieldName = 'AllowScoreForm'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowLeads: TcxGridDBColumn
        Caption = 'Allow Leads'
        DataBinding.FieldName = 'AllowLeads'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowCrew: TcxGridDBColumn
        Caption = 'Allow Crew'
        DataBinding.FieldName = 'AllowCrew'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowErrorKey: TcxGridDBColumn
        Caption = 'Allow Error Key'
        DataBinding.FieldName = 'AllowErrorKey'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowScore: TcxGridDBColumn
        Caption = 'Allow Score'
        DataBinding.FieldName = 'AllowScore'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowWoSc: TcxGridDBColumn
        Caption = 'Allow WoSc'
        DataBinding.FieldName = 'AllowWoSc'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Width = 70
      end
      object tvAllowMeAllowToogle: TcxGridDBColumn
        Caption = 'Allow Toogle'
        DataBinding.FieldName = 'AllowToogle'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProcess: TcxGridDBColumn
        Caption = 'Allow Process'
        DataBinding.FieldName = 'AllowProcess'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeJDE_Edit: TcxGridDBColumn
        Caption = 'JDE Edit'
        DataBinding.FieldName = 'JDE_Edit'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeJDE_Admin: TcxGridDBColumn
        Caption = 'JDE Admin'
        DataBinding.FieldName = 'JDE_Admin'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeJDE_God: TcxGridDBColumn
        Caption = 'JDE God'
        DataBinding.FieldName = 'JDE_God'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMepd_PreEng: TcxGridDBColumn
        Caption = 'pd PreEng'
        DataBinding.FieldName = 'pd_PreEng'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeCustomApps_Email: TcxGridDBColumn
        Caption = 'Custom Apps Email'
        DataBinding.FieldName = 'CustomApps_Email'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeWindowsAuth: TcxGridDBColumn
        DataBinding.FieldName = 'WindowsAuth'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        Width = 168
      end
      object tvAllowMeCanRunSP: TcxGridDBColumn
        Caption = 'Can Run SP'
        DataBinding.FieldName = 'CanRunSP'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPTO: TcxGridDBColumn
        Caption = 'Allow PTO'
        DataBinding.FieldName = 'AllowPTO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowSchedule: TcxGridDBColumn
        Caption = 'Allow Schedule'
        DataBinding.FieldName = 'AllowSchedule'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowCloseBid: TcxGridDBColumn
        Caption = 'Allow Close Bid'
        DataBinding.FieldName = 'AllowCloseBid'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowOffice: TcxGridDBColumn
        Caption = 'Allow Office'
        DataBinding.FieldName = 'AllowOffice'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyNewFinish: TcxGridDBColumn
        Caption = 'Notify New Finish'
        DataBinding.FieldName = 'NotifyNewFinish'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPDS: TcxGridDBColumn
        Caption = 'Allow PDS'
        DataBinding.FieldName = 'AllowPDS'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowAdmin: TcxGridDBColumn
        Caption = 'Allow Admin'
        DataBinding.FieldName = 'AllowAdmin'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMeetingCancel: TcxGridDBColumn
        Caption = 'Allow Meeting Cancel'
        DataBinding.FieldName = 'AllowMeetingCancel'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowVendor: TcxGridDBColumn
        Caption = 'Allow Vendor'
        DataBinding.FieldName = 'AllowVendor'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyScorecard: TcxGridDBColumn
        Caption = 'Notify Scorecard'
        DataBinding.FieldName = 'NotifyScorecard'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProductionSched: TcxGridDBColumn
        Caption = 'Allow Production Sched'
        DataBinding.FieldName = 'AllowProductionSched'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPO: TcxGridDBColumn
        Caption = 'Allow PO'
        DataBinding.FieldName = 'AllowPO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeShowSites: TcxGridDBColumn
        Caption = 'Show Sites'
        DataBinding.FieldName = 'ShowSites'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMTOAdmin: TcxGridDBColumn
        Caption = 'Allow MTO Admin'
        DataBinding.FieldName = 'AllowMTOAdmin'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProductLine: TcxGridDBColumn
        Caption = 'Allow Product Line'
        DataBinding.FieldName = 'AllowProductLine'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeIsEngineering: TcxGridDBColumn
        Caption = 'Is Engineering'
        DataBinding.FieldName = 'IsEngineering'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMTODelete: TcxGridDBColumn
        Caption = 'Allow MTO Delete'
        DataBinding.FieldName = 'AllowMTODelete'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProposedRep: TcxGridDBColumn
        Caption = 'Allow Proposed Rep'
        DataBinding.FieldName = 'AllowProposedRep'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowHR: TcxGridDBColumn
        Caption = 'Allow HR'
        DataBinding.FieldName = 'AllowHR'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Width = 70
      end
      object tvAllowMeAllowSurveys: TcxGridDBColumn
        Caption = 'Allow Surveys'
        DataBinding.FieldName = 'AllowSurveys'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProfile: TcxGridDBColumn
        Caption = 'Allow Profile'
        DataBinding.FieldName = 'AllowProfile'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPCTPM: TcxGridDBColumn
        Caption = 'Allow PCTPM'
        DataBinding.FieldName = 'AllowPCTPM'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowJobSchedule: TcxGridDBColumn
        Caption = 'Allow Job Schedule'
        DataBinding.FieldName = 'AllowJobSchedule'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowOperations: TcxGridDBColumn
        Caption = 'Allow Operations'
        DataBinding.FieldName = 'AllowOperations'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowExecutive: TcxGridDBColumn
        Caption = 'Allow Executive'
        DataBinding.FieldName = 'AllowExecutive'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPOGold: TcxGridDBColumn
        Caption = 'Allow PO Gold'
        DataBinding.FieldName = 'AllowPOGold'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPOPlatinum: TcxGridDBColumn
        Caption = 'Allow PO Platinum'
        DataBinding.FieldName = 'AllowPOPlatinum'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPLSilver: TcxGridDBColumn
        Caption = 'Allow PL Silver'
        DataBinding.FieldName = 'AllowPLSilver'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPLGold: TcxGridDBColumn
        Caption = 'Allow PL Gold'
        DataBinding.FieldName = 'AllowPLGold'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyGFCChange: TcxGridDBColumn
        Caption = 'Notify GFC Change'
        DataBinding.FieldName = 'NotifyGFCChange'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyGFCChangePD: TcxGridDBColumn
        Caption = 'Notify GFC Change PD'
        DataBinding.FieldName = 'NotifyGFCChangePD'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeNotifyCustomMaterial: TcxGridDBColumn
        Caption = 'Notify Custom Material'
        DataBinding.FieldName = 'NotifyCustomMaterial'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowAppSilver: TcxGridDBColumn
        Caption = 'Allow App Silver'
        DataBinding.FieldName = 'AllowAppSilver'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowAppGold: TcxGridDBColumn
        Caption = 'Allow App Gold'
        DataBinding.FieldName = 'AllowAppGold'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowSales: TcxGridDBColumn
        Caption = 'Allow Sales'
        DataBinding.FieldName = 'AllowSales'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowKPI: TcxGridDBColumn
        Caption = 'Allow KPI'
        DataBinding.FieldName = 'AllowKPI'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMeasureIssues: TcxGridDBColumn
        Caption = 'Allow Measure Issues'
        DataBinding.FieldName = 'AllowMeasureIssues'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowReassignCustomApps: TcxGridDBColumn
        Caption = 'Allow Reassign Custom Apps'
        DataBinding.FieldName = 'AllowReassignCustomApps'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowTimeTracking: TcxGridDBColumn
        Caption = 'Allow Time Tracking'
        DataBinding.FieldName = 'AllowTimeTracking'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowPriceSchedule: TcxGridDBColumn
        Caption = 'Allow Price Schedule'
        DataBinding.FieldName = 'AllowPriceSchedule'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowOvertime: TcxGridDBColumn
        Caption = 'Allow Overtime'
        DataBinding.FieldName = 'AllowOvertime'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeProductionBidandMerch: TcxGridDBColumn
        Caption = 'Production Bid & Merch'
        DataBinding.FieldName = 'ProductionBidandMerch'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeProductionOP: TcxGridDBColumn
        Caption = 'Production OP'
        DataBinding.FieldName = 'ProductionOP'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowTimeCardExceptions: TcxGridDBColumn
        Caption = 'Allow Time Card Exceptions'
        DataBinding.FieldName = 'AllowTimeCardExceptions'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowRoomChange: TcxGridDBColumn
        Caption = 'Allow Room Change'
        DataBinding.FieldName = 'AllowRoomChange'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowLotSales: TcxGridDBColumn
        Caption = 'Allow Lot Sales'
        DataBinding.FieldName = 'AllowLotSales'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowFinalizeJobs: TcxGridDBColumn
        Caption = 'Allow Finalize Jobs'
        DataBinding.FieldName = 'AllowFinalizeJobs'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowMeasure: TcxGridDBColumn
        Caption = 'Allow Measure'
        DataBinding.FieldName = 'AllowMeasure'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowOptionsCategories: TcxGridDBColumn
        Caption = 'Allow Options Categories'
        DataBinding.FieldName = 'AllowOptionsCategories'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowProjectSetup: TcxGridDBColumn
        Caption = 'Allow Project Setup'
        DataBinding.FieldName = 'AllowProjectSetup'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAllowMeAllowArchive: TcxGridDBColumn
        Caption = 'Allow Archive'
        DataBinding.FieldName = 'AllowArchive'
        Width = 70
      end
      object tvAllowMeAllowCustomSalesManagement: TcxGridDBColumn
        Caption = 'Allow Custom Sales Management'
        DataBinding.FieldName = 'AllowCustomSalesManagement'
        Width = 70
      end
      object tvAllowMeAllowELT: TcxGridDBColumn
        Caption = 'Allow ELT'
        DataBinding.FieldName = 'AllowELT'
        Width = 70
      end
      object tvAllowMeAllowPSM: TcxGridDBColumn
        Caption = 'Allow PSM'
        DataBinding.FieldName = 'AllowPSM'
        Width = 70
      end
      object tvAllowMeAllowAllProductionAudits: TcxGridDBColumn
        Caption = 'Allow All Production Audits'
        DataBinding.FieldName = 'AllowAllProductionAudits'
        Width = 70
      end
      object tvAllowMeAllowTimeTasks: TcxGridDBColumn
        Caption = 'Allow Time Tasks'
        DataBinding.FieldName = 'AllowTimeTasks'
        Width = 70
      end
      object tvAllowMeNotifyNewBid: TcxGridDBColumn
        Caption = 'Notify New Bid'
        DataBinding.FieldName = 'NotifyNewBid'
        Width = 70
      end
      object tvAllowMeAllowAccounting: TcxGridDBColumn
        Caption = 'Allow Accounting'
        DataBinding.FieldName = 'AllowAccounting'
        Width = 70
      end
    end
    object lvAllowMe: TcxGridLevel
      GridView = tvAllowMe
    end
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    Height = 32
    Width = 32
    FormatVersion = 1
    DesignInfo = 4391680
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F400000021744558745469746C65004170706C793B4F4B3B436865636B3B4261
          72733B526962626F6E3B6463C8680000098749444154785E8D570B7054D519FE
          CEDDBB9BCD6349480C7910214882488804C25B5E2518F041A5D5215550192D30
          BCA28E531D713A6851C6B1EA0C68950A5A2B2275C096F2465AE340B0BC820931
          40020979BFC826FBCA66F73ECEE9B967EF4D769C71DAFFCE37FF393B9BFBFDFF
          F7FFE73F1BB2E5E3FB21D98880CD80046BCF01489201BE2600B111AC7FF008C1
          CF1BDE3FB284E99482E90C3A87C641752ABCAE510ED3F3FDDB1BBF87CCC0F0EC
          F29520C643220020F6109F0169714F58A4E4278836C6814D0F9F30BC40AB7F2F
          63E00F63A0CCF0D45C53ECFC72B7E09169E42B0695F0E235661019F183C41207
          D9B6A7E8DE78977D991C438A2409B184907BB987A6EAD58C61203CA07FEBED0B
          1F7CFDB767AE00A059AE1514006BF6EE315F6D1A231C919D0C33326A0621C819
          9099F0B495A5EDADBD45BF8A75C96FB8E25DB9A3D2C6202D39030ED981C4F814
          18E6EDEF2D50B4103ADCEDB39A3B6FBDFAEE3F8A6E04BCCAEB5B569D3900401F
          95F8246DF47C4605970188A5A90035369A491CE1CC723D6B2CA49777CCCEBE23
          3D6E6F7AEA88199372272325291903AA07612D00151A3AFC4D4235598A059125
          64676660FCE809E8F5F5E656D5557CF1E6BE79CFDDBAEA796AF7D62B0DD949AB
          3400ECA67B1783A9BA59021D0688F98C1EB65664BD79E79C5F240D777E559857
          387C4C56167CA14EB4795BCDEA987D42221969340C4A19FCAC87EFEBE1B02560
          56C16C34B6B64C03BBF07DE91F0B57EEF85DC5BF01A83929AB51DBB393314A87
          14A0D0203182ECA48D82FCA5EDB3162627C71D9E3F6D8EC319CF33F55E15C406
          3B61C259120A0C351A85A1685077C31FEA414A4A06164E2F1A5E76BEECE0FA6D
          05CB3EDC5C2982E0ECFC311550354D9460CCF01784EC6B5F9F9CE31A1EF3E5FC
          69331DD4EE86271830B32591004874374522B10415C930030C7575DDB878E93C
          1E7D6406164C9F6F3F1E3AB5A7E4B9F10BBEDA7EBD767CEA7AADF4DD422A0208
          0407409906ABE192D3623E2D9C383145957B785BFB20116236272049569FB021
          723320EB34793D611C3D5A8B8CC44528C85E8CBF1FFA14CB1F9330F5DE29C9FD
          81EF770158C44177BC58218E2A79F2F779D8B3B5469097BE3DA564D4E8115FCC
          9B33017DC15608498814A580F05607588D14E96C063434F4A2EC9B3E3CB6E80D
          E48D9B02095EBCB4A318C50FDC85FCDC3C949FBD8ADADAB6673EDB5AB30F80C2
          4165C6E860F676A76DCBA4BC1CB8032D42154244001C881C52CA4186C80931BC
          8800577FBC8DCA0B4E6C28D983D1776622CEA9E0B50F4BB172F922C4247AD0ED
          6FC0A4BCF168EBE87E15C0D71C9A50C0225FFEC2B84513F2338F2F583016DE60
          A718BBD663B0F22D303425ADDCC52B2A2A3A50579D8875251F223B2B034E8782
          57B69760EEBC4C0CBBA31FFD8A579C92E4F82C9C2D6F407545EB23073FBA7912
          802A5B93CEE69016DF91928EF6BE7638EC549C0A227120527BCAF792352BC810
          7979791BBA1A33B0E1F10F90959106BB1CC6CBEF95A0707A3212520308843DA0
          0CE23EE8F6B6237D443A6E24741603304E84260356A9C9F4D804825E7F801332
          24C5C7F04024681AC3951FDC98322D15B24D1A9A011C953FDC46676326D6977C
          809199A9888BB1E1FDBD9B917127436636833FDC2732D7548A605813AAC7B952
          20C9642A001B07061560C0DD924383AE68D028438F974296249CFDB60B0E9A8B
          43CD4DB8FFE1118875CAA2048DB7FCB85AE944E98AF79099910A1B9170F1C723
          B8D57916CB7F5300777F1B544D87A2E8DC3350508083385443D15C3300622940
          18C3308D0C40339A8F49A0D071E17437D212E6E08987DEC08DC6CB38786033E6
          172741A70CE5653EACFEF527B833331386296A37761D780DCB4BA6A0C5DD24AE
          5C0AF3F603336704A02304C6E0B2782D0508A380AA0D80722F1106354CE0F3A8
          D8B86C1D46A6A72039693E626376E08B63CF43D1827862C976DC33F61ED1974E
          07C1B68F5FC4CCD963D0A7B440D535733282830ECD09468DBF1565B16A29C134
          5D67BE50488D1C30CA9010EFC4234B67E283FD1B40582F9C4E3BF22714E29965
          BBF1C07DAF60EAC4D9B0C936714CCF5CDA075FB81EA923091435049D52014A75
          3026BC088401E01C06971F51F73C33A02BAC2E1460002542AE012500D5D18BFB
          E66463CBCE1590A5001C7619E3C78EC7FC69CB6077D845869AEEC65F0FBF85D9
          7373D117EC86C684DC11586B911405A180C1A186683D00CAC12C05286F964BBE
          3E5D9C320A26E00FF6C296E0C3DD79097873D72A0C8B6590650971713142E218
          AEC09747B76162FE48045997208B266783DE04213038C203FA65003A0793AD00
          825EF55F5D6DC14D29A362C0A80A888621F004DC189E9A8AB410C53B9FAFC18B
          4FED465F4087615D3D55A8AA3F85E287F278F6ED436319885A47C8B913B3A5AB
          AD1F7E8F5A2602889E841CF14BD7E55E2E98EBBA2B2E915A3FD306EF80545726
          6EDDF023D1968F358FBE87B0A2E10F1F2F436E5E0CB418237B8B58500A811933
          F72C32B6FBBD12AACAFD8D87FE543703809743911E5C9BCBCC7AA8813EE5AD5B
          D7544844162FA48C1A10EBDBBE768C1D9784AEFE0A7C75722B2ED57C0D6AEB86
          1CDF0F4DD323B2EB3A984E394CF961958342820D4DD71478BA43EF0008997701
          64668509A8657F6BDAFFE09A9C351D4D646A6A9604C62C251828083A3C4DC89F
          340615178FE1C4B9CF515434113E437A625E4E11A5C51AE2D8411881848E6605
          3D9D0355A7F737EF07101E6C42C6DDF19A0DCCAC49B8BD3EB0A9A126DCD7EFA5
          919751F33C9B8DD4D2DB80A9D34763E5E30B11827B5025F613C5740630018280
          97A1A17AC0D37CCD5B0A2028B2378D2C7E36079B9EBF5FE4B834FFCF3200E7CC
          5F662D4ECF8EDB973359B6BB9225B31798353B84271187E84F59D4860976C0D7
          ABA3BE52535B6F069EBE78B4FD38807E0E6DC9EA1C7662D74D4888324B857387
          5A4FB537F4AFB87E5EF576B7E8603055B0BA1A667DAD7F340C44D79C463EEF6E
          D570FDBCE66BAD0DACE2E427ADEC0F57AF638C12444D420ACB4C79062E1C693B
          515FE929BE79395C59F31F05FE3E5112F35C4380320C0560B63277E2BB57CFA9
          A8BBA45CA9AB703F70F144FB3100010E75888F5901584BE048F55A161DC4B573
          B76B4E7EDA50DC7C2DB8B1FA74B8B9EABB305AAE6BF0BA75881E31874C90AF7D
          BD142DB52AAABE53507D5A6969AA09967EF397FAC57517DDD5427693FC30E720
          1832D99AC804148C7B439EA5F91F1100BA755CCEFDB3750F8003050BD3A7BBDB
          9D4B1C4EDB1C02E6B4D9A571A26E2AAB63602125A49FF576874F5695755E3012
          883A6EBA450ECBA29BF0E7ECE42737AD60257358D92D98FBC1516E428D826E02
          9C83FDCCFB41F0FF1989F292E94D086316A20B2CFCFFB0FF02A614B488B3A126
          BC0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F400000023744558745469746C650043616E63656C3B53746F703B457869743B
          426172733B526962626F6E3B4C9696B2000009AA49444154785E8D96097054D7
          9946CF7DBD6869ADAD1648AC025B8AC35694C106EC84C910E2B552C626768D17
          927126953126D86106B298941D3B4E4219882B95C2E5D8659C541687C5186C27
          98D8C090106C30036637C8C6420809099044AB97F7FADD25AF6EF54B75854A25
          57F5EBEB5BAA7AE7FB37BD165D2B9E020460E5CA63C00840DB0BA3BFFBB8E01F
          1F3A9E586E0C06A30D020255F633068CD14198E25DD3B6FAA744D186E6871610
          3A305C79A2C996102A4AE34AABD0F2E40F0D60C3EF395E2483556D306830868F
          57BD0440545B57DAC229C50B1180C785100710FB962D995253563E2FE2389F17
          980A4730C56883D2EA089ABC2BFD1D17B3D9CD739E7BE130A063CD13B435D27D
          D4A035C69AB181560A6BC028EBE8CAAC1BC68759460E7D67E99D8978FCE9584D
          756BA2ED2ACAC78EC089C5890F6B000C5EEFC5A9DAF3C87774CDAA3AD1BEFCF8
          D225ED97F3F92767AD797E23A0622326E942D7618D36802D3F4A692C474985D1
          BAA4C286D8B03601383B163DD432B2AEEE378991CD33EA6E9846D9F006E4E020
          EAF265D4904FA6F323301AA722018E43D55523A9BB6E326EEFA5D6F23FEDFDF5
          A1C58B1E3D70AEFBCB0F6E7AED747CD4140918AF63BFB11590B2D802A5213400
          C49AAEB159BFF7E8E27F4F5627D6A566CFAC4FB4B550E83E47F683330060DB66
          15B4467A0356FDBEF3D650A4A696E6DBFE8DC4C933D74D7BE7CF7BB6DCFB1F0F
          DCF1CAEFB6037E59CB74BCF6778D94AA68404A821B08417CE4440BDFFDF0C239
          C9DA9A379ABE38371E118ADCD143608A6C0CA258CA709AB193AD8350A034FE85
          3E0AE7CF53317A0CA3EFB9BD5EADFFFDE64D5F9A3FEFAE8DAF5A135A29A38B06
          C489258F32FE9B0F523676AA2DFBE6FF5CD0DA3A7CF8EED1F36F6D3099016450
          EED2F10C81188A6A570BAC81623B95C2DE038DD62711A966DA7FB5A57F5F67E7
          E716BFFDF64940EEB9F73E7DC32BBF255AB89C06290907AEA5BA766DEAC6E90D
          7AE042001FF8BBD5B4E0A2DA08E1816A9BBD3514A8D1D2DEBDA01231AFC08839
          B392535ECFBD08CC057400B72938856C9EB2ABA6DBEC777DEDAB775734266755
          D49653B8D887F16510BE0D7730CDBEF56FF187956B39F8C6FF21F36EF837A4EB
          72F0CD3FF1FAAA5FB267C31F71D343185FA17D89917ED08E6E2A130E95C31B66
          BC72CB6D7703514060B74029C2EC134EF489E4B409E43B3B402A8C1000F83997
          FD01544D9A49E382A50CFE7E3DFB376FE7DADB3E0BC6F0FE9BBB709BAE66C4D3
          4BC8ECDCCABB9B7670FDED3752561643DB762872A73E64C48CC9F4779C5B0EBC
          0A48C08810BEE1E65BE7B64D6CDB3A6AF654BCDE1E848563F5E05B7BF0DAA691
          BAEB7E9A5235F852717CF50AE2E74E5903B9003EFCBFBEC1F0C65A9C489413CF
          FD0C3ED8CDB573A75938520722291F398A8F769FE0E0F153772C7EFFDD6D801F
          05009C84706E8E2562648E7C40A4B61E1171084B933E7F91D9CFFE377911A3BE
          B60A84C159F65D8EAEFC315269863DB888A6A624A9861A6B68F6D247D93C770B
          F805B432D8E194926C7B3B895435754EE426603B209D22C38918737D141FB7E3
          1332C70E2107FA318502DAF71976750BA75F584373633560D01A1A1AEB98B8EC
          31C62E5C4273006FA8AFB66B99288B7078D533345D3D06E54BB45F406632B83D
          3D76AEE2514D0C311D8800FCAD0228FD29BC1CD22F8067C89CFC9068A28A6843
          8AB6191338B6F3001FACF81153BFF318195701D010649C0C02C000D5017CFF53
          DF277DF400533E772D7E4F376A68085570ED7A8220EA7B08655A8B0644388D42
          6A5D433E87F61438B6F7F84369FCCC106E572757B58EE1E4FB7BD8F7E4F7B9E6
          5BCB01A7F41D82569AF77EFC14E9FD7B98785D1BD96347304A85AB6A0D0442D4
          CBA095AA0EB9610584F25500CBDA61C1080402843562F73ADB711AE3BAF4F70F
          71E14286C692CC35964376286FFB9E3DD381830583213460CDF8D92C526ACB2C
          6D014AC9B497F71A1C5DFCC7220442601504672FE429B44DA7E6FE8731029431
          166EF106C061F423DFE6D4CA1FF0F1F1BD8C1B596D096883C15805819BF19052
          0E855C073080710BEA9497F7D15A61DF904AA203D552D2D3EFE15F731DD50F2C
          64585392645D0263347595116A2B6318FB7C4D32594DEBFF2EC74C9C41674F06
          2D354A29B4AFB0AA35D94C81BC941F87850B2BA0B385C2FE4C363A2B562940FA
          48276C8320EFC3E4FF5946D644B17008E0B1600D7F64E193826DE8CFF800D427
          6B98F9F813ECBAF3566BDE846F4E6D6CC3D3699F21AF700050941AE875F3EFD4
          A5A38B6BE2805416AE1D70105426AA70B7BF4ECB82AF9175253515514EAC5E41
          FF5F76D9FE1E133061E963A4733E5515713E59BB96EA9A4A942C20B4C1983060
          60C0A5CF7377961A30805A7EEAC8AEB59F9E763A1D33E3AB2B44F125031A8761
          C3CAE97C6D0300E3EF9CCFB155CF7369CF2E4635558380AEDD3B396E0C931E5A
          48FBCB1BE8D8B88E31236BF12EF4DACC2DD97118E8CF3230A43A56F77EB21390
          80717E71CDB47090FDEE7C7E45DFA0414A85B2FD0F5449DCBEF334A712F4BCB1
          8977EEBD9BF4FBBB696AA820DBDD4DEE5C37231A135CDEBB9BADF3EFA27BCB46
          468F08E07D7D685F15E748E37B92AE8B8AB36E6E15E002B2F832D2E136F9DFEB
          38BE61CDF8C95FAFECD7D31BAA852D3F8E00A9C805B0D4B01491541299CB920F
          C0DA1800B2E77A48A5523407215D975C4F8F5D6761849D01AD0D3DFD3E035973
          68F5C5331B008F70089552EC9833DDCCD9B15F01DEFFA707160B5DFB878828D4
          D7C4238888C0FE488FA1B3DD200CE28A6FE5866C770F082C102300835D55A519
          C848BA07C5E0DE5CFA112017660F209E1B3B91D66601C017DE3B1A05CA97348E
          BDB9B5BCF295E15585586D854324E2E0005A08AB06AC6A4A8F097F833156A52F
          83AC15E70622FE312FF7959786CE6F05B2805C59DF62960D7410B5BBEAC9F061
          B60ACF5E38F3F6A2E4E8FB0B7EC58BAE57A8ADAB8078DCC1118E3541291C1366
          5C1461E7C79392FE0C9CCF88F4875E66E1CBD9BE6D61F69B278D33273BC3AFE5
          5A53F02518C22381FC9AFEB36FCDAB4ADD34D3AFF9F9E5BC999A2CF7A98C1B9C
          88433C0810441C0703282DC1807D9654643DB8948D30503087F714D20BB7B983
          C78B701F40157C947100103F69BC9AF1F52E1A8363605EFBB9B0B911A00CA85C
          5C33E29EE648FC5B15113326115354C634424059545BB02705DA0872BE20E339
          E42567BB7461E5F3D9DE0D40B674EAD78F6B366068EF8BB13C7B16B1AA613C2D
          355944883530FF93DEF0E600D1A2918AFB2A1BAF1F1589DD5249E4330EA23C26
          68C340C1E853DAE0668CFA4B00DEB6CEBDB40FC8978015C0BA318D619DF9E852
          5960A00BF14CFDB87068AC2208BF72F3ED7467A99108102B8948D120802E865F
          12AA18FC3031CA70E5C11AE05F3BA2449DA28601604A421715ABFFE4FC153983
          B3D2BAD003AD0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000002C744558745469746C65004164643B4974656D3B4164644974656D3B
          426172733B526962626F6E3B4974656D3B506C75734E32EF81000006C5494441
          54785EC5977D8C156715C67F67E6EE2E1F5BF9E8F24DA17C7581A51B0256B450
          124861050D04A3698AE2071A9BB4C6D694A405AABBA5D5261A4D89696A6825AD
          B686B67FF847AD464B23AD0183144DC1AA8545285FBD65E9B2DFF763E63DC7DB
          B9F7CD6CBA1756FFF29D9C9CF7CE4CEEF3E439CF9C33236686885059522D578D
          EAD70CD0245F6399A597331F0190DDCF1CDC4F20ABC4C000D410044B0E1028EF
          0CCCC084F206E8E9EA7DA4EDFEF5BB3C895DBBF71BA618D07ADFDA61D90810EE
          7EF6900DB70A85C8FA060AD6D53D60EF5FEEB133E73AEDC8B1F3F6DAC193F6E0
          63BF7E04A8010240FE71229B62A4983E862A601800B11AA84100A60280BFE614
          CC4011D424B9F7C0E153DCFFF595F4E7A287EE6B7B491E6FFBC22E205E78D364
          CC33181A43088033004C7D06F05A83014118008A95B20B0204A5508C005875EB
          3C9CEACEFCF6E7E4678F7D2921212257F545304401AB009B80011E1F4BF7A604
          41500A9050508442AE08401806DCBEA2B11437EFD8FA9DBDAD83CBF15F11508F
          598134A59CAD1228000A090911408D5CA14C2013089930A06555136B572DDEFE
          C5BB9FFCDE5012D54B2080982A00DEBD46596E4889F8A5188108865032262290
          09852010C2D0D8D8D28CBA787B54DCCD8B4FDFDBE6FFE29A1EF000A9FA0A1680
          F9320A8A672249D4D4858CB96E04773DF82B54D347148C75AB17D138FFA6EDC0
          A3801BCE84A22983942A8A7A23E2814155094261D4885ABE7AC772FA06F2148B
          112E36A258899D23230264014280E10978F7FB3A9B915AD893330C1001106A33
          6505AE1B5D87734A1C39A20F73EC929238A778B9185E01F5E060E6354B5519AC
          00026A88406D4D889A6116E26A436A9DE2624D08289E000C6F42E76B688094B3
          571E3015F0347C5510CC925C366210608021D464048D199E800F5F02D2470E73
          FED460265EA54A045E630331EA02C109D48442C3F8919E003B9F3FC6779F3F8E
          89F0E8E645D53CA00024299014C5D2668C8FCA240D02E3726F9E6367BA3993ED
          A773202610183B32E4C649A39833ABC1AB2D5FDED808407D4DE66A9DD05BCE30
          3548EA0A8A619612C1774C537E7FF4224FEF3F4B8F13E6CF9FC0C6DB67B3A114
          0B164CA2D732FCAD03BED2FAC216A0B6B1BE4E42110A4EAB1350054871141260
          ADEC15C3A92F84F2CB3F9EE67C4FC49DEBE7D1BC7022E31AEAC959404E83D27E
          34372F98C0A6357359B4B8F9C777EF7EFD85E98D4B47CF1D5D2B573561ECD483
          E3D2B637A4378818AF1CBE40D184961533B9D81DA106FB5E3AC499772F0370E3
          CC096CBEE3563202EB57CFE1D53782CFB46CFD41DBCF1F68D99109A458B50F78
          995D0A3678831949ABEDB832C0919357D8B2A9897FBD97234C869324E03FFCC6
          A792FDB63D87284446CE94AED23DB72D9BC1D9F3DDDF5EF7CD9FFC62C688CCDF
          CD4CAB94C05BDE7CC2FC91EC054C39F05696E6B9D773AAA340AE60E48A8E42AC
          00CC98369EC54D3300C817B514560AC7894BF9D2F989351F9B34EB6B40A6BA02
          AA406A7E86CC060333DA2FF4F2895B1AB8D41773E0B5A3BCFF5E277E29920002
          3CF1C46F00983C653CABD72EA561CC68241CB906D809148778C0392BE37A05D2
          C193BE13A27474152861D39B8B12F01FDDB59C4024298521C44ED9B36D0D5114
          539309B9E7A7AFD33BE0C810E234980A84D79C051E17F0E0A096641523978FB8
          3250247202C0F429D727B3A0BF101348793E4C9B3CD68F704484C8299D7DC9AC
          18D209252DC1A0DA6BFA16ACA90F112469327D7D053453C7D46913D8F2FDDF56
          5E50846776AC43CDF87CEBCB84618804C20D332711C71F122F921BC89D05AC5A
          1FC099626698FADF86A260E5304031E64C19C5E56C3786B17859131B3EB7920D
          9B6EA3902F902FC40901173BD67FF6937C7ADD321636CF21564757470FFDDD1F
          BC0AC455FB807F08D4069722C03332140858B5640AADCF1E67C9A4F174478E9E
          A4250340FDC80C4E0D11E1524F11D50AF15839F5CEC5387BEA2FCF01D1470918
          A06A0E03C6D6D7F8FAA5FE4F3B31B3A78F63C582B1BCF9D7D32C583A9BA23344
          8D0925429B77BD9280374C1C47143B14408DF66367C99E3BFDE4C93F3D7512D0
          6A04A2623EF7C6B776EC5B6996763E43C104C39F301AC6D73367E618C2FE2EDE
          3ADCCEC225B3B04068BEA52919C12610474A4FDEA1B1A3FDF8592E9CF8F7EF8E
          EEBBA715C86723334FC0832B90DFFBF8D60D401D100EF38D284098A9ADAF6F6C
          697BE083EC953B6F9837353371EA3846D4D76140AEBF40C7852B9C6BBF90EB7C
          F7ED87DFF9C3C37B809E12B8025455007040CE830E1771B12F78FBE56DF74EFF
          F8D6A73AB34D9B6B478E594E104E01D45C9C2DE6BA0E769F3BB2377BECC57F02
          390F5E9D401A8EFF6D15CEBFB9F7CFC0D1F41B000005A24AC45EF621C3E7FFB9
          FE034F250E6FBC460FB00000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F400000020744558745469746C6500456469743B426172733B526962626F6E3B
          5374616E646172643B3013C3DB0000079A49444154785E9D970B8C15571D87BF
          7366E6DE659FE8429147178AB08020B4F2541AC01A6A1FA2A9C286D4C4DA6A6C
          7DD44668EDC36509BBC44628182435B1910AC4B2B4E5514D6BD19A822C658B20
          B085EE4257D9D2C0020BBB7497BB77EF9D3B738EDC9399CC756F80C673EFC93D
          672699EFF77F9E3B426B8D10821B0C11CD609F3FAEF7100DA860926586C3EE4F
          5AFBE20104026D3EB0F4A1990290AB7ED750535C5C54A305A075F4D8681BAC15
          10920C0E5FA93D4B1E9C351FD0C1BCB600CFF3B967CE2D8066D2F86106BE72FD
          EEE5B36E1BB94CE0513EB090C2C21803E236B1984DFCEA2C883B81DC68E46E7F
          B3F99FF3000B5037149076BDAC62A67C6EB800AC9AB56FD54C9B52B1ECF66937
          B366C35EEE9A5B692CF611F85AE3FA0A3F9D893CA1341A01985F0AE3165AE9BC
          105D53809BF6B27009C8A79E7D63F9CC2F8CAA9E3DAD221097414A81E3481C5B
          625B16524A03CEF540B4D318B14A7D6201A26EE91DC6F225757FAE993DFDB3D5
          73668CC2B22446409F0B5A6059B611202D092A172D72132C5CA3220F881B0A00
          AC9FD66CAF9933736CF5BC2F8DC1B604961400F4A55D84CC0A1008CBB8368285
          C070A70D2FB8FEC93C2000F9C3A7B7D6CC9B3DBEFAAB73C71ACBA51048014240
          3A9D894CF0B56110307564362ABA6244E97E2110425CD303B272DCA8EA742AC5
          4F9EA90784012330B1BF6950A9C97C898CCA4C830A856461E40FDF8F049C7AFC
          07D7F780529AC1E5C554DD3703475AC41C896D5B14C41C0A8BE20C2888216C61
          AC12421AB2F9462E88DA8400A561F8674A012420473FF78291DAF2E877355AE7
          E780569A1143CBF014C46D1BC7B1B06C8963590829B16C810414021551D190DF
          9C34083415C34AD9FDEDFB9E2E8BC59ECC685D3B73E32B7513D66F5480CE13A0
          94A2B478009EAF711C1BDB249C0C6367325A198E0EB23E58F5EF888025356805
          FB77317CECA827473FF2635AD7ACAA79EB9BF7C8F93BFE520BF832171E7A201E
          73B01DDB582E6DCB80858105220C4CA07404D541E26B40F90A0B905AD3B86317
          433A4F32FAE11FD1B36B2723EEBD9302C7AEDEFE95B9CB0199EF01E5E3C4241E
          202D99175B2D0C25F441647A90675A688CD7F0D9F9C6612EF614F1C0CF57D3FD
          A7E74934B7109325944CFE3CC75EDAF60BA02E5F805626DEAE45008FEA4C230C
          2CBC84022DFFB7F1489115EA7370CF9B9CEE28E6FB0FCEE7C889B394A5CAA818
          319686E7D6D3D3E7D2914CAECACF01E33E1D58EE47ECC80791F561ED2900F055
          D672407B741CDACC84D8BFB8E39167D975E8345D1F279093BFCCD65F2EA3B027
          C9BF7B7A9EFB7557672DA0FA97A1F09532969819061711259A32AB901BB65A2C
          A9D0BECFC5439B284A1FA2E2AE15A44FAD6750F22664E95D6CDAF236E76313F0
          52EFAF6DE86A5B01B8809F1F025F117281101EF6FC001C643712A57D2C017819
          CE1FDC4471FA2023EFAE25D5F25BDCEE134C18328D35F51B39DD263879FCE8BA
          CEF3C76A43F8C3B1C2FC32F47D850E9E1F1EAA061A72C32512E57BD812B47F15
          FEEE468AFB0E70CBD7EA48B76D277DE918FEC069BCBFFD156E7715EF9C912F74
          7ED4BC124801DE8C81954A25CF9027C0E0028A6FEA2ED807D0F0BE52CA249CF2
          5CCE375E85F73632FA1B2BB9D2B48E4CE709C4A0E91CDFF62A8984A6E35377B2
          E7BDE7D70069C003F47167245E5C21F33CE02914845D0EAD4D290633074E169E
          E26CC3068ABAF73166C10AAE1C5A4BA6BD093DF0568EBEBA8DCB973DAC710B19
          30F57E027806D00F2CDDA8415176739CBC24544A199A461978FFE3562B8DC4C7
          F3D29C6B7891922BFB19B3B08EEE036BF02E35A387CEA2E9E51D2492E04C5CC4
          C46F3DC6969D4708E1801E57F411D3CBDB5930F822F94968E03AE8E52A8A7976
          AD41EA2CBC8FF67F6CA0A4FB1D2AABEAF878FF6AD2175AB06E9EC191FAD7B892
          D23893AA98B0F0312C3B4E6B5B67AE1DCC4E6EC629EFC273A3C348E45681CE6D
          B118AB8DF5161AD74D7266CFEF29BBBC8FCAC5B57436ACC6BDD08C533183835B
          5F27D10BB1C9554C5AF4332CBB002D2C233E97E3BB3E998C422BF23DE0850288
          CE54B3CA5AEEA7F8CFDFB650D07B9EF18B96D1B5FB57B81D2D38A3667060EB2E
          7A931A7BCA5578D555B81327A32C6242A2FAFD292D8DFBF8198D82BC1C206C44
          982F46BDF215427B5C687D8FEEA63DCC5FFF3AED7FFC3A6E7B33F698A934D6FF
          95449FC0B9B58A298B97E0140CC0D3E60F2B02617A45EE28295084864602029E
          CA0A004A8B62686DAA01D775C9A432741E6D60C4D479747C7084E4E963C4C7DE
          46E34BBB49A4213EB58AE9DF799C82C262100E314B22826A52D1BB0A009EEB9B
          96AFC917E0BAA9BEBD4FD46D9B23B44005593F747021C306C738D3F4214FAC5C
          CE95B646CE7D7A311FEE6BA5478F2031643C832A1750FFDA615ADBBA1012B416
          611EE1A67AF785DD0F80AC80E05EEEBBA1041CA02098329836503C69FADD0FCD
          9BFDC525CFDC3F9193EF36F2C1C1C374775CA2A5FDE2963F1C3BB70EE80E6A5D
          41747404D0149004DCA647CB15C0CB7F4F41BE07C8042AFB00114C07D04525E5
          F75AC5157CAFBA1ECE35A7C6C57BDF3ED995A87FF354E75E2011C0FDEBBC98FA
          80D6993012791E88AEF55BDBC0C0CAC9F32F745E3CDB9A492776241397B67B6E
          F21CD01B5897092DE71AE3E9F145E1BD7C01D71AC228430621290AC4B8403A8C
          69087E6A5CA1E6FF18FF05EE11264630DDE5080000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000002B744558745469746C650053657475703B437573746F6D697A3B4465
          7369676E3B53657474696E673B50726F70657274381FB5210000096F49444154
          785EA5567B7054D51DFEF6EEDD6437316C1E04121342480884902AA09006E411
          218040159929C1542538C5E2D48E222A3830016CA538B60E582B152818A98101
          81F20A0F85407824BC04250592051260CD83D78624FBBC7BEFE9EF9CB9F74EA4
          FEC3F4DC7C39B37BCF39DFF77B9EB5E0E107DF2311ACFACC0723A8044DE02186
          4CC0B2951B7F9E8A897F62620C5834B75890BF5DFAC9134E67FC49064D506B60
          38537D227FF7D6CFCF0060A51FAE674CDF241E4DCC80F88A0980B0BC740E6483
          EB9DDF4F47D76193ADA67794B0CA00980222ED8EA251F98FE1974FE6808FEAD3
          B5A83D77AE08C07982F6FEFC590F7A4C707BEE7B3933480F96AFF8D2F4C0CF11
          770523314280EE729B64952666A43F0A5F2084901246AF941E9024790280D207
          C220E9E0438D7346AB77DA3A356EBDA6AAE60252A4FD847CC2AF5E702CF9E88B
          1D848AB90B3FCE0310C1895F9AFD4E9F05EF7FB6D01913939398E014E4E1B08A
          F83827121262073CF3FCEC85538B6667027070CCFCDD82516F2D5AB967EEC215
          DB33FBFDC20940EE1EFB8844FC5035CDF4008F91E9AEF144FE54C1C42DD3268F
          7EC66A9570F8F8F9C2451FACA9D0342DE08C753E37B07F6FEB90C7FA41515441
          AED1DE0E5F10AFBFF6228E1D3F33FFD63DEFDBE91903F6C22245A7A525178CCE
          1F2C84026CE3F64D6B8A1BAF5EBC9F181FA3BCB1E06366C667E95F3760F1BC97
          447C4B3FFCE78EA2A9E32667928B29F6B04A125CD76EC21F0822373B03926441
          20A420180C435135903088C4E26E9265F2A284CBF50D88723890999182F6CE00
          3CED9DB879C38D55ABCAF6EFFDF79A6900026327CDD20E56AC373CA0991E601A
          544D15D69172158C518C53932088152225A81AE3C43A20669510082A604C4352
          721209B7E0C7560FDADABCB0CA568443E24CD9C82D23074C0164AD48B67BF76E
          FFB1F2F8B9299464123F8CB8A02AC24A681C1A9F0D722688359521CC4B8D0B21
          F1C150185A98CEE486682ABAD9EDD8B7BF129EBB2D7FD1FB05E3FBCD24A40F66
          D1FFFDA30517DC3FB6EEAF27B74B168B10C785A826299118507936EB228888C8
          851035ACF2F0086FC964FDA53A175CAE2B87CF54579CE6744280FA8000C6600E
          728FDFEB0DC06295B8952654DD620B3DF6081BA2A32228D69170D8236021B161
          DD03E44C3E0B0100280C1DF459F3A1CB387AA8DCD2B549587448334ADEEC3B60
          E0A0DAB75E2BB20695B070A7E97A5513165D715DC3CE3DDFA2A1C12D3CD7273D
          0DE3278EA67E404947C27988949082905E2571B1D128FF6ABB76AAE6705E4D55
          C5450021C313B241AC43EED133F5D5DCFEE9569E7441452162E83167827CCFDE
          8328DFB8A32518F096DE6FBB7D02D02C2D2D4D23CE5FB8B8E4D7D32627E5E50F
          4587D7FF13E1814008997D33A4A61F9B7E0B542C06E0D745289CDC5A32675176
          4CB7D822ABCD3AD919D36DC8AB339F85DDEE809736323DD9C8C7686C68C49FFE
          FCE9D5862B3F4CB856FF5D3380B06E80DC276B504AFF8143F7CC9BFB6A5F5B64
          14BC7EDA2B046862AF4D62D8B9F3003C1ECF45BFDFBBF7EEADE6CDC72AB75F90
          B980F884C4DA31239F4076563AB931112145430777A56A261D1C9111F87ADB3E
          B2C6B74C270F11545D80DAE03ADF94969EBD7CDF81236B8B5F98C6F71B9E1350
          25A0B8F879A84A28E772DDD59CCAC335F300C40BD77382C231C3D03D210E9E0E
          3FDA3A7CBC668998438351322DAD77D0DA74F5A06EB97AC7D3C16EDD6D377ABF
          D2E0FAFE506BCB5D748B8982A69727CD424828A4C2DD720FB7DA7CC8C919208C
          13DD1F8028213EFCA110C28AF6BF754EE0F52CCB369EED66E2D23BD6B57A2C54
          B75659862C5921F631BD3768106731A6193CC238B10500F3797DD8BDBF0A77EE
          DC4364A40CA613AB2A8193AB4C78A457AF646464E51670E504A96782534AEAEE
          34123822F7F1E1637BF74EA5F5BAE754CDEC9A9285213E36069A12C4C993670D
          AF2A7CA3EABEDE30E85FE53B96BFFFC1A7B5A54B57A2B3A35364BF10111642D0
          E90BA2B07014121293DF23A21400764EAAC3913B68784A8FA494F9630BF22984
          5EA36F88D9221A9A8AB5ABCBB066F5FABABDBB767F5277F1EC53008232006DFF
          AEF5FF01B094B06CECA499CB8E54D5BC3E69CA388A9B02D30B84C4C4048C1F37
          322BC21651959533B8D47DDD55CD0392DABBDF88EEDD9397148CC9EBC9D7B81A
          9B0431D3C36777D871EEF40F68725F5F577D641B2F432F21405064A321F05980
          85D6D65DBDF9DA54D96ABDAF931B22DAA92CFB6665E0D147937AD6D6D67DDE9C
          D55F58979CD4034306E720B17B3CDCCDF7E0236F99770663B05A80EFBFFF416B
          6D6E580FE0BE4EAE129848A892398BF1C53F968A9E40701495BCBBA178FA94E7
          7AF74983970EA3FB9CA0F264156E95258932DD012765BBCD26537E90B84E1F6E
          DD6913A112AD5D086088B4D9E072D563F78E9DDF9CACDAFE328036429000A313
          1A19D9F52E887144D9451279FD01A396CD4C0E8455F86E07D174CB6310752135
          D6894486A286E17038F859D15D5A3F060D9BC4CE9FAA80A4131ADCD2F82933F3
          D27BF77A3ABB7F26FFCDA7136B309B9229A6CB4DA89A254BD0D7E9DF05430A52
          7BA5212535757846BF27F300C8A2F7A861F336148B8D3B21C619F76EE1D8E1E8
          E8F4F39E2EDE49562BFFBD088DE9F96008613AB1984DCBC55A2BC168E33E9F1F
          43F386213A26EE4D5D80E5C2D9031643801902434C381C86A7DD2B7E8E455128
          DCD76FE2D2A53AD8236D888C906101D3EF7FD33B206A44D27B4704C5BCBE1ECD
          EE1B745D3B204912172A42A1D200C074981E1007E82FD49AA3BB8BD7AEDBF4ED
          8DC61B686E6AC1BAB51BB0A16C63D5D6CDDBF7AF5BFB955673E21482812037C2
          0C09204109F871BCEA1856AF5AADEDD8BAEDE0A60DE527CABFDC8016B71B376F
          5CC7D6F28D55D7EA4FCFD2EF10D62F77B42902CFCF7803379AEEC2E8680989A9
          89A30B5FDC37725C71E5E343C74F0490C0919D9B3F7854E18C15D35F7E9B5554
          9E63655B0FB3F55F57B22D7BABD984675F61B4F66FC9A9FD799C9308C9E99983
          A7E60C7ABA2AFBB13107ED8E983400D17AA559FA0D1C09733C3BFD0F6874DF46
          C3CDDBA6084294D860763CF3BBA4B1934AEA2B0E9D6265DB0EB33212F059D92E
          F6E4F0E75C0052093104BB8E4708B10427C16190D79C77C11060E680281F7AAE
          5C6F15371B21A0234450748408BE50D07FF0F2251762BB45C36E8F10310FF87D
          87BA74B8A00E3FA19343FFAC9DF8CEC573D31CB29103252573C1F8A3328C2898
          2112C5B8EAF85C7D64B345EF96A1F676CF96DDBB0ECC61BB0E883DFCCFD7E9D9
          D2A5C36164E16FD8D16FBE32A9C8627158C94BAFE0FF1946B78C22C4117A107A
          12E209D146893D0CC17F0161B32CB90E1B30110000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000011744558745469746C65005065726D697373696F6E3BAC
          69E97A000007FC49444154785E95967B6C5C4715C6BFB9F7EEAEBD5EDBF16B37
          7E3EE2384E71490854A40135D036212152416D1D4AD502915090282A82F60F4A
          919A44E5212A1AF10FE2A142254A51689A92170929C1D036010A8A42AAA4916B
          D7491C274EBDCE3ADEEEE33EE6C13D77E7126F9DE7AC8E66359A3BDFEF7CE7CC
          DDB594520807630CD7184C87A183CD0AA543CE0AE8B53963B6A67535B5E7B7FD
          119C0B6C7C78E0FFC28B16F7C7EE7DF02B9F332DEB3ECF13BD5CCA5B3DCF83E3
          3AC70B057BD82E1676BE7E60D7EEF4C4B8038003C017BEF6985212D8FEDCD632
          81EB02146D078F6CF86298B1F98DC7BFD73FBFADFD375DADCD1F69694E21D558
          8FDA9AEA209BF45466E999F189A527474607E289C4B173674E6D1CDCF3D27100
          DE4BBFDA2A06BEFA2D05E0A600668B479E78FAD9C7FB7ABA9E5AB8A02B9A6C6C
          C07BE9299C1C398D42BE08D33490A88A23D9508F9EAE762CE86C5F7AF478F250
          A2A6EE07BB5FFC25A5EDBCFCEB9F0A00F2660042F1E8779FFEC98FFB6F59F468
          7FDF426473050CBEF12F9C3E7B0E97B259146C1B966121168B625E6D0D7A3ADB
          B0B0BB03CB972D8932C5B6E04B5F4FED7EE1E7DF0160877D723300D6379FD8F2
          606747FBA3B72CEAF1B3BE88378F1CC3E8E9B174667A7AA75DCC1F7CEFFCD87F
          2DCBC2FCB6AE659395F1555317339F9FCEBEDFB464712F16F574F9C0F9473E75
          CF036FBDB6E70F2F901300C4F50174F67DB72EAD8A27AA7FB8B8B71B39DFEA7F
          FEE7288E9D78FB58F6D2F4B383BBB7ED04E0CDB2F52C80FD6B06BE7C389F2F7C
          3B16892CE96A6F45AAA9C177ABE6C9FA64F3AECCE44446EF5737E280F9C93BD7
          0E74B7B7A69A9349BCFAF7C3181A1E494FA527B71EDABFE31500AECE263C8C53
          1C78F9B73B56DFF7103B3134FC4C536343632AD988C6BABA8EDE251FBFFFCD83
          BB9ED7FB68A86B0118B4CE2C6B6D475B73D070C3EF9EC2F90B13BB7DF15D5A9C
          FFF5D0BF95920AC1472AF5994FAF2018E72FAFBCB8F39E8736AEF49FDBD0EC03
          44235118A6B906C0EF42F01B7200124B5B5249BC333AE643A491CBCE0C86077C
          401C120AFB07FFA13E7BD727048938F9C2DF2E4CA637F42DEC463C5E0905E3A3
          5A8B5DB1071863737A40024D75F36A3193CDE1622683A989F1A3610DDF38B80F
          57198A0027C6478F76F7F6221EAB402C1683942249498500A19E52AADC81F5EB
          D763DFBE7D06E7DC5240226299B08B45140A454C9D3B35DDD2D2627475759947
          8E1C096B5846BE72E54A363A3A6A8E9E7C6BFAF695AB615A2618180417918A8A
          0A0AA3B5B5959D3871626E0F90B8E3384667678F99B974312A8550B6E332DB75
          21A5444343B22A999CCFE3F13A8F73B3DC313D62B11A63FEFCF6A8694609DE77
          2F0BCE399412AAA1295539AFA62E5A5B1BE7BE96DABE7DBB2A0348A7AB981019
          EB47F7B7AE6AAA6AFFFED15CDA28BEBD179DDEBB58BB4060EDDD1F1A9152D161
          6429A492501228AD49084133FCB9125276E01D750A7258A2C319C71D2987DDB6
          B86DE7641E9BFE74AE7ABFAF6503D000BA16EBD63DCC1C271669A9319EEB1BD8
          985C9E6C0D0E5E74C732DC4B7B495095000225C501082821017080A0A4075028
          0F770A117CBF5B2621E5877171EC7CFFEBBF7FED178611E98BC53C57117508B0
          65CB1648E9B288EF1B6332196F4C42148721B90DC628530590B8062131252582
          FE0F846400A444603794A4EF34BB25602E501973E89C46D364166991E6A64D9B
          2E97201AB5991096111CA05C086F062CD09581CD0CFEAC9416232802D1824A96
          C425C1680072228028954C382EA490304DD3304D9BCD69425D0A16242B1C80BB
          812023015AD3A28C662570E0D018B6ED1B0DD61E58D38155CB53409839954770
          48CA5E6800EEE83E510680B9003A58D054D226FB098804758625FBA51F346FDB
          3B8293631EE2D575F8F31189D52B2A209C4902A2AC75094A4130CAF3E0098550
          FC4A008C42D201242E6C7D9882D2D64B083021B5AD1C95D5F36045A330AD088C
          480DDC99B3502A14D533ED25375C4E70D704A06064BBF48A906E00506A3EED42
          60A7FEBEEEF67AFC6CAF0D1806EEBA2D09296C7A4EF746E8020734B0703D8872
          0768561F0430824DBC00E9D93A1B098420410D39A43FB7D41BC85ECA2051D788
          E67A13DECC38A4E3D033E12DD1575337A2C72144E0C0557B80052143078A25EB
          83AB154094B2D7198D9C9981E31451C13D0C9FC9A0379105776D208416A5392C
          037709405DBF048200DCF721BCA216A310FA5DE0910B01CCF05816CC30C13D8E
          53672F81F51BE45A98BD9E7503130CD70E5C1F40C273F210C52200B2900445C9
          81B0BE7E0C8DE5C158053CCE3174DA07401394EB946E8A980541A5931CC25541
          E9C0B4D35705E08072F2BA0464A5CE42E91BA16146CED940A41282730C9F9D01
          580AD275C23D0148082109C2A304009830AE7A0D6950C6DC2940B8B6A60FEBAF
          9DD0AFE5573735A1BAFB63608651CA9A3B109E3B0B9AF6E9D211045710C202B3
          18AE08502858B02A18D529C85E781E0996BF0BE8605CB67666E870A92C425D2E
          970A42FF4885CF96B2A726148CC12958730118B324E072CEE58C9DCDD52AC72D
          1DA421A04BA02D9E5512A96F890A0174E3D15C0A622EDA016716102E63515906
          B079F366B662C57A95A8B0ECF17CE4317730F30C8006496E08BA997E08038244
          0419C120399525102DAD53969461C05ACA9880688DB8A4C4F4B4997852322B9F
          CF43FA9A65BF86AAAD0D22972B14F65CA8DB6128BE1F505128D3309462656FAF
          F231773DEC7313CC0FC82803186131C717CF59A2906B6B4B70D22C2B81FF1789
          FE96F174BA2A6759F9A269C2A09F685C7B30DCC070DD0AFD2AA8E2F39A0C415A
          E1F81F3371F891D17E230E0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F400000025744558745469746C6500436F70793B426172733B526962626F6E3B
          5374616E646172643B436C6F6E656D0EDF5B0000057B49444154785E9D966FA8
          1CE515C67FE79DB97BD3264B3F09458A16ADD70F516323681383F562488A4844
          2828164429A4B548A129A237B635BDDA8622041411691114C42F1614D18A70EB
          9F264255B4C44AD5226D28422842B4DA9BBB3B33EF797ADD7D9997C1DD4DE859
          06CE0ECB9C679EF99D67D62431A9FAFD3EA9C2C38F1F5EC16C11093040743A81
          0432C60DF09F4F57EFD97FDBD5CB8003FACDC32B428E803B6FDD452A4A669701
          86D9E2F7F66C6152555543139DA6890CEBC8DA5AC3894F4E32A89A9FFFF2D053
          76F7BEEB968178C70F77F2E737FFAE95573F00E80A303326D5A64D9B005A97A2
          3B9241EB01B800406608C3255E7BFB43F6DE70292707CDCF967EFD7B3BB8FFBB
          CB40F3AD4B16F8C57DCF08382D07ACAA2A2BCB32B83B92882EA0F51A01160C13
          94211083036258D7005C76F15944F7BBF61D78C20E1DB8712462F9F63D0E689A
          00836C7D8CD1CC2C7CEDAB7DDC7D74C8F3F39740886006065618C2A8063500A1
          086CDFFA75BC8EFBABA547EDC183372F0335898B8902EE7FF4D531702E0C4388
          BFBEFF11EFAC1FD380BB60E10CB6AD0F9284476730AC0028831109ECB8EC1B34
          EE4BC37DBFE57787F67644949380FBF14DDBA6025747A7A923C3BA1901F7D1C7
          AB7CFAD9803FBDFEC1BAE567836038AC3183B23042308A425CB563018F71A96A
          1EE2B1077E7400501690CB94A86ADC9177818B0E123886CB685CBCFCDA3FF8E9
          F7AFE0D917DFE5C87A7FE1E633E96FEC71C7AF9EC6A1750CC48E4BCF65E1BC73
          96807B813881814CBC3B193840E99982A3221043C07086550DC0E2F6F35839F2
          3EAFFFE518D77D670B83AAA16A228AD04451C74861F0AFE39F0114D320A4134C
          09326B7B278440908F80738CE15A0540510476EE389F175EFA1B6F1CFD27576E
          5B40A14451B86B9413C140FE610BF94407DCD36C07ACE50CE100388C44984570
          B19681C308EC5EDCCC732B6FF3E29177D9B57801A15720416C4ACA021CCFDB06
          7C0142A5B8541A47EA25DAF2B47AC2260277EDEE8B78EA0F6FF1FCCA51AED9F5
          4D2C046CCE982B0C6FC802263A20B576A390AC1060092AB50ECECD177CA5BF81
          1FDCF904EEEA00B7FBCACDBC77EC2475DDD09B9FC7828DC2CADD670AC0DB6C05
          703C275F2BDCDD0985F1E50D3D6EBEFE72FE7B724055D5C446D48DD3C44869B6
          9E1FFF267A83D4A308612442640133B70029C715F99C003300A3578E1DE86F9C
          27A67CA8D38BA92C6C74CE5D48421AB3E351A780300A1011A0BB0DD9010C5C98
          416FAEC025A482D82BE84527363E12E02401CA37E25227F22740A80C9D916FDE
          8D56461B0F46BADE18C41012C0C65C3906CE951D90382503E61E532B945A7594
          90604CBDA53E090F165070CA22E01E9184B291C4F4653603CA778C921872657B
          5AF2B3684130C3424038D145FAE4DFCE0E22471938D48AB0E43DB8BA92D46D90
          A048C0C91D8FE041EDDB726610354D8E20243C8F41DEFD47286534BB090E4AC0
          29392025F1D22C063234DEBD2202B23043E468508E0A7021AC052E0D24CD47A7
          82501E11A0AEB769887598686F3DB94AE83E8E18D3E0165265A766E7408ED4EC
          8081BA562868428A3A109293CE865EE04BBD403957220CF7BC431319F0D6AB2E
          601946E50DF134388583E4A031FD620CDCF37F7C8763C7570956804135583B0C
          0C019FB905DEEE8C65D07CDC39B9A4D68EFC12039480DB77EB9EAD65597E1242
          A881080C80B524405F142047AD0386486001DE12E94040780634CBEAA45ED334
          278013EB22EA10828038E95FB1E5E798C112C2276C8208A0CEC06EE5F8C5DDEB
          75113550F57ABD7C89295B204521A0BF712ED32EBAA104F9BC947BD4119480F3
          CFABAA2A0D8743C1F42876A05E1BACBEF293BB9FFCB6484E5B0A204BC3D4DD12
          29F748C83217F5B00B1CC034014AC7F09143B7EC01E68102303A75DADF13325D
          E0A60BC82232A9B3069D7E65E0A6D4FF00EBFB1275126F380F0000000049454E
          44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C00000013744558745469746C6500436865636B427574746F6E73
          3B8852EE910000043049444154785EC557CD8A5C4514AEBA46F302AE74A58BAC
          850CC1C926220ABA729C1950E2FCF4CC44C18D883B411071A5A0AE746162CF4C
          821B9D246E46505C4441140D3E813EC7C4EE5BE778FAFCDCAF987BD3BD09789A
          DB5575EEE9FACE7F55E764341B9BF1B7777F6A9AE6993444AC5F2AC932E0675C
          CBD87BAC2B314E54E8CE95572F3C2FABA21CE19D49A03C03DF5C792A3D3862F9
          E44ECD839B7FCD8C6B5401A75A814C6E5A8C7D1A32CDACE32C409C6464F744B8
          8254AE11582665647FB8A70003183879009273D8E70C05B3B563D461CACCCE23
          170635CCD08A0A2546B86DEE5FF130B3CB406EFFC677B152979B04E4638BB640
          8130F64CCE19212058CEE6CFF4FEA7C7C673E0985F5A3E979EBD782E8D05FCAB
          835B69B4F19202193C88B161228420CD703D0941DC690CF31F7FECD1F4FA2B17
          209305C410C4F2DBE9DAFECDB4B3B5EA96DA4B562168403234B22622C4653809
          091E706BDA52DC0A0708F0EB33F0A33412F0DDED55C870C6063A0311733F07EA
          051187274C73CE693A3105C60218FCF1E1AD7455C0B73757D2DE68AD8EB3CE49
          C678989C3FFB14A833EC012217468369DB56A6ACD646E25C1B1FA59DED55015F
          4FBFFEF94FBAB8F4A4CA1C1EDD75E361F9687D29250F4F410EF414B02A60383B
          5C3E991675DD68E3E5745580054863BEB7BDA612777EFB3B2D2F3DA1C9B1B576
          3E318A1CDECCE609221A5200C4C581098DA46D8B8EBBE2EA50706F67BD2BC1D2
          92CB577147BBB6AA206134AAC0FC1014A2CEF6E4C9D4AA07E4A502AFA1D04281
          48D228FD3A809C7D142E2309EF5F056409C41C81B0E6F1E167DF2B0F350D253A
          492C21CB5C07634E0EA04C6C3410B5F5BDB75FB068D400A72656BD883E442147
          1A0A1A28C3FF91FA212864969A453A7CF4F90F83ADB83E2FDE7DEBC5084BD762
          41C80F9AD307B225A1EDC8F89DB6E2D756CEEB2A9A5C4D07DFFCA180D08DE409
          2FE3741091C539C0442A4CD0C25A712C38AC07C074DABA021972A847575C39C8
          813965E8BEF2D330592B26C6F64A287251A0A06A94E50AB2AFB3EF2743615E70
          18B9203CC05D2BE65C5F0BA1C7B485025F7EFDBB0930DEBFB1B9DC2DA82C2AC3
          380B18BC895AC88828E744089A764A76EBAF5C7E1A25ABDEC75EA4657EFF32CC
          71256374349D2B801A90C33BB837782B8EB97B1ECD28649D117D06984365188D
          88DC42C4B88B3252D05B312EA37E19E1B8B4007C6112868BDCF2AC63D656FCC9
          173F2E68C5087D1C660C982E0634BF0C91845C95D03B6F3E17E1EC13E3E40301
          02258B0BCB5015E4FA4AC60C9719302CC41F0D10B890AB89C1581C02268D3312
          09B90F189BC110F2EACF0C49781ABBE8BEF3AF64446482671F794856C0C0390F
          F6A99798D7ECCA2D8C2AA09E02CE9C4E26273F7FF0F1F125580952ED07CE654B
          FA53DE3259E34048004E7E99E1D44AE4AA1F3C2CCF597F1ABCEB11F80B09FE70
          D07FE5390925EA3F26ECCC22CFBDF400A8A72894A03A55FF0389E78CEFA92A30
          5E0000000049454E44AE426082}
      end>
  end
  object datUsers: TADODataSet
    Connection = dmGASBinder.dbGASBinder
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'[UserID]'#13#10#9',[Status]'#13#10#9',[SecurityLevel]'#13#10#9',[AllowedCols' +
      ']'#13#10#9',[LastLogonDate]'#13#10#9',[WorkstationID]'#13#10#9',[eMail]'#13#10#9',[LastChang' +
      'eDt]'#13#10#9',[LastChangeBy]'#13#10#9',[ActiveWorkstationID]'#13#10#9',[FullName]'#13#10#9 +
      ',[woRegion]'#13#10#9',[NotifyLead]'#13#10#9',[NotifyNewLead]'#13#10#9',[NotifyNewCont' +
      'ractor]'#13#10#9',[NotifyNewJob]'#13#10#9',[NotifyNewDoorSample]'#13#10#9',[NotifyNew' +
      'RFA]'#13#10#9',[NotifySiteFail]'#13#10#9',[NotifyCommittedChange]'#13#10#9',[NotifyMT' +
      'OApproval]'#13#10#9',[AllowETigerEdit]'#13#10#9',[AllowInstallCosting]'#13#10#9',[Pro' +
      'ductionPM]'#13#10#9',[ProductionDES]'#13#10#9',[ReassignErrors]'#13#10#9',[AllowEmplo' +
      'yee]'#13#10#9',[Emp_Title]'#13#10#9',[AllowWages]'#13#10#9',[AllowSuggest]'#13#10#9',[AllowE' +
      'ditWO]'#13#10#9',[AllowDepositField]'#13#10#9',[AllowPDMeeting]'#13#10#9',[AllowError' +
      'Cost]'#13#10#9',[AllowMTO]'#13#10#9',[ApproveMTO]'#13#10#9',[AllowProdSurvey]'#13#10#9',[All' +
      'owPrePaid]'#13#10#9',[AllowMfgForm]'#13#10#9',[AllowTimeEst]'#13#10#9',[AllowEditCA]'#13 +
      #10#9',[AllowHelpDesk]'#13#10#9',[AllowScoreForm]'#13#10#9',[AllowLeads]'#13#10#9',[Allow' +
      'Crew]'#13#10#9',[AllowErrorKey]'#13#10#9',[AllowScore]'#13#10#9',[AllowWoSc]'#13#10#9',[Allo' +
      'wToogle]'#13#10#9',[AllowProcess]'#13#10#9',[JDE_Edit]'#13#10#9',[JDE_Admin]'#13#10#9',[JDE_' +
      'God]'#13#10#9',[pd_PreEng]'#13#10#9',[CustomApps_Email]'#13#10#9',[WindowsAuth]'#13#10#9',[C' +
      'anRunSP]'#13#10#9',[AllowPTO]'#13#10#9',[AllowSchedule]'#13#10#9',[AllowCloseBid]'#13#10#9',' +
      '[AllowOffice]'#13#10#9',[NotifyNewFinish]'#13#10#9',[AllowPDS]'#13#10#9',[AllowAdmin]' +
      #13#10#9',[AllowMeetingCancel]'#13#10#9',[AllowVendor]'#13#10#9',[NotifyScorecard]'#13#10 +
      #9',[AllowProductionSched]'#13#10#9',[AllowPO]'#13#10#9',[ShowSites]'#13#10#9',[AllowMT' +
      'OAdmin]'#13#10#9',[AllowProductLine]'#13#10#9',[IsEngineering]'#13#10#9',[AllowMTODel' +
      'ete]'#13#10#9',[AllowProposedRep]'#13#10#9',[AllowHR]'#13#10#9',[AllowSurveys]'#13#10#9',[Al' +
      'lowProfile]'#13#10#9',[AllowPCTPM]'#13#10#9',[AllowJobSchedule]'#13#10#9',[AllowOpera' +
      'tions]'#13#10#9',[AllowExecutive]'#13#10#9',[AllowPOGold]'#13#10#9',[AllowPOPlatinum]' +
      #13#10#9',[AllowPLSilver]'#13#10#9',[AllowPLGold]'#13#10#9',[NotifyGFCChange]'#13#10#9',[No' +
      'tifyGFCChangePD]'#13#10#9',[NotifyCustomMaterial]'#13#10#9',[AllowAppSilver]'#13#10 +
      #9',[AllowAppGold]'#13#10#9',[AllowSales]'#13#10#9',[AllowKPI]'#13#10#9',[AllowMeasureI' +
      'ssues]'#13#10#9',[AllowReassignCustomApps]'#13#10#9',[AllowTimeTracking]'#13#10#9',[A' +
      'llowPriceSchedule]'#13#10#9',[AllowOvertime]'#13#10#9',[ProductionBidandMerch]' +
      #13#10#9',[ProductionOP]'#13#10#9',[AllowTimeCardExceptions]'#13#10#9',[AllowRoomCha' +
      'nge]'#13#10#9',[AllowLotSales]'#13#10#9',[AllowFinalizeJobs]'#13#10#9',[AllowMeasure]' +
      #13#10#9',[AllowOptionsCategories]'#13#10#9',[AllowProjectSetup]'#13#10#9',[AllowArc' +
      'hive]'#13#10#9',[AllowCustomSalesManagement]'#13#10#9',[AllowELT]'#13#10#9',[AllowPSM' +
      ']'#13#10#9',[AllowAllProductionAudits]'#13#10#9',[AllowTimeTasks]'#13#10#9',[NotifyNe' +
      'wBid]'#13#10#9',[AllowAccounting]'#13#10'FROM [gasBinder].[dbo].[Users]'#13#10
    Parameters = <>
    Left = 176
    Top = 376
  end
  object dsUsers: TDataSource
    DataSet = cdsUsers
    Left = 176
    Top = 520
  end
  object ActionList1: TActionList
    Images = cxImageList1
    OnUpdate = ActionList1Update
    Left = 920
    Top = 64
    object acSave: TAction
      Caption = 'acSave'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object cdsUsers: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsers'
    Left = 176
    Top = 472
  end
  object dspUsers: TDataSetProvider
    DataSet = datUsers
    Left = 176
    Top = 424
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 640
    Top = 64
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styBold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 328
    Top = 256
  end
end
