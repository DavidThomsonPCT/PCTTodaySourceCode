object frmShowroomJobDEF: TfrmShowroomJobDEF
  Left = 1934
  Top = 50
  Caption = 'Schedule Appointment'
  ClientHeight = 960
  ClientWidth = 1216
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 13
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 743
    Width = 1216
    Height = 217
    Align = alClient
    Buttons = []
    Caption = 'Follow-Up Information'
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
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 1208
      Height = 186
      Align = alClient
      TabOrder = 0
      OnEnter = grdFollowUpEnter
      object tvFollowUp: TcxGridDBTableView
        OnDblClick = tvFollowUpDblClick
        OnCanFocusRecord = tvFollowUpCanFocusRecord
        OnEditing = tvFollowUpEditing
        OnEditKeyDown = tvFollowUpEditKeyDown
        DataController.DataSource = dsMeetingFollowup
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmShowroomMeeting.styOddRow
        Styles.Header = dmShowroomMeeting.styBold
        OnColumnHeaderClick = tvFollowUpColumnHeaderClick
        object tvFollowUpID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvFollowUpLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'datelogged'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 82
        end
        object tvFollowUpUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'userlogged'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 89
        end
        object tvFollowUpFollowUpSource: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Cab'
            'App'
            'SS'
            'FL'
            'DS'
            'WC')
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvFollowUpContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ValidateOnEnter = True
          HeaderAlignmentHorz = taCenter
          Width = 107
        end
        object tvFollowUpComments: TcxGridDBColumn
          Caption = 'Followup Comments'
          DataBinding.FieldName = 'why'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.ValidateOnEnter = True
          HeaderAlignmentHorz = taCenter
          Width = 552
        end
        object tvFollowUpActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              SortOrder = soAscending
              FieldName = 'ActionTaken'
            end>
          Properties.ListSource = dsActionTaken
          HeaderAlignmentHorz = taCenter
          Width = 188
        end
        object tvFollowUpFollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'changeto'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ImmediatePost = True
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
      end
      object lvFollowUp: TcxGridLevel
        GridView = tvFollowUp
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1216
    Height = 245
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object gbJobInfo: TGroupBox
      Left = 3
      Top = 24
      Width = 500
      Height = 91
      Caption = 'Job Information'
      TabOrder = 0
      object lbljobnum: TLabel
        Left = 9
        Top = 25
        Width = 28
        Height = 13
        Caption = 'Job #'
      end
      object lblpart: TLabel
        Left = 102
        Top = 25
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object lblJobOwner: TLabel
        Left = 284
        Top = 56
        Width = 32
        Height = 13
        Caption = 'Owner'
      end
      object lblBuyer: TLabel
        Left = 288
        Top = 25
        Width = 28
        Height = 13
        Caption = 'Buyer'
      end
      object lblSalesRep: TLabel
        Left = 171
        Top = 25
        Width = 47
        Height = 13
        Caption = 'Sales Rep'
      end
      object lbljobname: TLabel
        Left = 10
        Top = 56
        Width = 27
        Height = 13
        Caption = 'Name'
      end
      object edOwner: TcxDBTextEdit
        Left = 322
        Top = 53
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 172
      end
      object edBuyer: TcxDBTextEdit
        Left = 322
        Top = 22
        DataBinding.DataField = 'Buyer'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 172
      end
      object edSalesRep: TcxDBTextEdit
        Left = 222
        Top = 22
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 40
      end
      object edjobname: TcxDBTextEdit
        Left = 43
        Top = 53
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 219
      end
      object edtJobNum: TcxCurrencyEdit
        Left = 43
        Top = 22
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DecimalPlaces = 0
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnEnter = edtJobNumEnter
        OnExit = edtJobNumExit
        OnKeyDown = edtJobNumKeyDown
        Width = 47
      end
      object cbPart: TcxComboBox
        Left = 126
        Top = 22
        Properties.OnCloseUp = cbPartPropertiesCloseUp
        Style.BorderColor = clWindowFrame
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnExit = cbPartPropertiesCloseUp
        Width = 43
      end
    end
    object gbjobsiteinfo: TGroupBox
      Left = 4
      Top = 126
      Width = 499
      Height = 114
      Caption = 'Job Site Information'
      TabOrder = 1
      object lblcity: TLabel
        Left = 38
        Top = 79
        Width = 19
        Height = 13
        Caption = 'City'
      end
      object lblstate: TLabel
        Left = 204
        Top = 79
        Width = 26
        Height = 13
        Caption = 'State'
      end
      object lblzip: TLabel
        Left = 300
        Top = 79
        Width = 14
        Height = 13
        Caption = 'Zip'
      end
      object lblsuitepobox: TLabel
        Left = 22
        Top = 46
        Width = 35
        Height = 26
        Alignment = taRightJustify
        Caption = 'Suite / PO Box'
        WordWrap = True
      end
      object lblstreetnum: TLabel
        Left = 16
        Top = 25
        Width = 41
        Height = 13
        Caption = 'Street #'
      end
      object Label18: TLabel
        Left = 145
        Top = 26
        Width = 30
        Height = 13
        Caption = 'Street'
      end
      object edStreetNum: TcxDBTextEdit
        Left = 64
        Top = 22
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 62
      end
      object edCity: TcxDBTextEdit
        Left = 64
        Top = 76
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 122
      end
      object edState: TcxDBTextEdit
        Left = 236
        Top = 76
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 35
      end
      object edZip: TcxDBTextEdit
        Left = 320
        Top = 76
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 50
      end
      object edSuitePOBox: TcxDBTextEdit
        Left = 64
        Top = 49
        DataBinding.DataField = 'SuitePOBox'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 62
      end
      object edStreetName: TcxDBTextEdit
        Left = 181
        Top = 22
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 304
      end
    end
    object GroupBox1: TGroupBox
      Left = 505
      Top = 24
      Width = 268
      Height = 216
      Caption = 'Project Information'
      TabOrder = 2
      object Label12: TLabel
        Left = 4
        Top = 186
        Width = 76
        Height = 26
        Alignment = taRightJustify
        Caption = 'Showroom Last Visited'
        WordWrap = True
      end
      object Label11: TLabel
        Left = 6
        Top = 168
        Width = 74
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinet Budget'
      end
      object Label7: TLabel
        Left = 28
        Top = 93
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Status'
      end
      object lblMarket: TLabel
        Left = 18
        Top = 68
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Project Type'
      end
      object Label20: TLabel
        Left = 36
        Top = 143
        Width = 42
        Height = 13
        Caption = 'Designer'
      end
      object Label4: TLabel
        Left = 35
        Top = 118
        Width = 43
        Height = 13
        Caption = 'Architect'
      end
      object Label3: TLabel
        Left = 27
        Top = 36
        Width = 52
        Height = 26
        Caption = 'Contractor Job Status'
        WordWrap = True
      end
      object lblcontractor: TLabel
        Left = 26
        Top = 19
        Width = 52
        Height = 13
        Caption = 'Contractor'
      end
      object edContractor: TcxDBTextEdit
        Left = 84
        Top = 16
        DataBinding.DataField = 'ContractorName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 175
      end
      object edtBidType: TcxDBTextEdit
        Left = 85
        Top = 65
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 175
      end
      object edtJobStatus: TcxDBTextEdit
        Left = 85
        Top = 90
        DataBinding.DataField = 'JobStatus'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 175
      end
      object edtCabinetBudget: TcxDBTextEdit
        Left = 86
        Top = 165
        DataBinding.DataField = 'CabinetBudget'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 175
      end
      object edtShowroomLastVisit: TcxDBTextEdit
        Left = 86
        Top = 190
        DataBinding.DataField = 'ShowroomLastVisit'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 175
      end
      object edtArchitect: TcxDBLookupComboBox
        Left = 86
        Top = 115
        DataBinding.DataField = 'ArchitectID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBusiness
        TabOrder = 5
        Width = 175
      end
      object edtDesigner: TcxDBLookupComboBox
        Left = 86
        Top = 140
        DataBinding.DataField = 'DesignerID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBusiness
        TabOrder = 6
        Width = 175
      end
      object cbCustomerJobStatus: TcxDBComboBox
        Left = 84
        Top = 41
        DataBinding.DataField = 'CustomerJobStatus'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          ''
          'Contractor Awarded'
          'Contractor Bidding'
          'Contractor Not Awarded')
        Properties.OnCloseUp = cbCustomerJobStatusPropertiesCloseUp
        Properties.OnDrawItem = cbCustomerJobStatusPropertiesDrawItem
        StyleHot.Color = clWindow
        TabOrder = 7
        Width = 175
      end
    end
    object gbProductLines: TGroupBox
      Left = 776
      Top = 24
      Width = 433
      Height = 214
      Align = alRight
      Caption = 'Product Lines Summary'
      TabOrder = 3
      object grdPLSummary: TcxGrid
        Left = 2
        Top = 13
        Width = 427
        Height = 198
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          OnCellClick = tvPLSummaryCellClick
          DataController.DataSource = dsProductLineSummary
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPLSummaryJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPLSummaryJobNum: TcxGridDBColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNumPart'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 100
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvPLSummaryProductSalesRep: TcxGridDBColumn
            Caption = 'Prod. Sales Rep'
            DataBinding.FieldName = 'ProductSalesRep'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Committed Delivery'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
  end
  object pnlContacts: TJvCaptionPanel
    Left = 0
    Top = 286
    Width = 1216
    Height = 201
    Align = alTop
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdJobContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 1208
      Height = 170
      Align = alClient
      TabOrder = 0
      object tvJobContacts: TcxGridDBTableView
        PopupMenu = pmContacts
        OnDblClick = tvJobContactsDblClick
        OnEditing = tvJobContactsEditing
        DataController.DataSource = dsJobContacts
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmJobContacts.styOdd
        object tvJobContactsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobContactsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobContactsRoleType: TcxGridDBColumn
          Caption = 'Role'
          DataBinding.FieldName = 'RoleType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvJobContactsRoleTypeStylesGetContentStyle
          Width = 130
        end
        object tvJobContactsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 177
        end
        object tvJobContactsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 182
        end
        object tvJobContactsPhone: TcxGridDBColumn
          Caption = 'Office'
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJobContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 251
        end
        object tvJobContactsName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvJobContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvJobContactsCompanyName: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'CompanyName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 170
        end
        object tvJobContactsSort: TcxGridDBColumn
          DataBinding.FieldName = 'Sort'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 33
        end
      end
      object lvJobContacts: TcxGridLevel
        GridView = tvJobContacts
      end
    end
  end
  object pnlAppointAttendee: TPanel
    Left = 0
    Top = 487
    Width = 1216
    Height = 256
    Align = alTop
    TabOrder = 3
    object Splitter1: TSplitter
      Left = 601
      Top = 1
      Height = 254
      ExplicitLeft = 640
      ExplicitTop = 56
      ExplicitHeight = 100
    end
    object pnlAppointment: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 600
      Height = 254
      Align = alLeft
      Buttons = []
      Caption = 'Appointment Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label2: TLabel
        Left = 328
        Top = 27
        Width = 39
        Height = 13
        Caption = 'Logged:'
      end
      object Label5: TLabel
        Left = 56
        Top = 27
        Width = 91
        Height = 13
        Caption = 'Appointment Date:'
      end
      object Label8: TLabel
        Left = 78
        Top = 73
        Width = 63
        Height = 13
        Caption = 'Product Line:'
      end
      object Label9: TLabel
        Left = 103
        Top = 97
        Width = 44
        Height = 13
        Caption = 'Location:'
      end
      object Label6: TLabel
        Left = 57
        Top = 50
        Width = 90
        Height = 13
        Caption = 'Appointment Time:'
      end
      object Label17: TLabel
        Left = 295
        Top = 74
        Width = 72
        Height = 13
        Caption = 'Lunch Needed:'
      end
      object Label21: TLabel
        Left = 20
        Top = 187
        Width = 84
        Height = 13
        Caption = 'Meeting Purpose:'
      end
      object Label1: TLabel
        Left = 299
        Top = 50
        Width = 68
        Height = 13
        Caption = 'Scheduled By:'
      end
      object Label10: TLabel
        Left = 313
        Top = 97
        Width = 54
        Height = 13
        Caption = '# Lunches:'
      end
      object edtAppointment_StartDate: TcxDBDateEdit
        Left = 153
        Top = 24
        DataBinding.DataField = 'Appointment_Start'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = edtAppointment_StartDateExit
        Width = 121
      end
      object mComments: TcxDBMemo
        Left = 110
        Top = 184
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsMeeting
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        OnExit = mCommentsExit
        Height = 57
        Width = 462
      end
      object cbMeetingType: TcxDBComboBox
        Left = 153
        Top = 70
        DataBinding.DataField = 'Meeting_Type'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Cabinets'
          'Appliance'
          'Solid Surface'
          'Flooring'
          'Design Service'
          'Window Covering')
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnExit = cbMeetingTypeExit
        Width = 121
      end
      object cbLocation: TcxDBComboBox
        Left = 153
        Top = 94
        DataBinding.DataField = 'Location'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Pleasanton'
          'Brentwood')
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        OnExit = cbLocationExit
        Width = 121
      end
      object edtScheduledBy: TcxDBLookupComboBox
        Left = 373
        Top = 47
        DataBinding.DataField = 'ScheduledBy'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsScheduledBy
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        OnExit = edtScheduledByExit
        Width = 82
      end
      object cbTime: TcxComboBox
        Left = 153
        Top = 46
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          '6:00 AM'
          '6:30 AM'
          '7:00 AM'
          '7:30 AM'
          '8:00 AM'
          '8:30 AM'
          '9:00 AM'
          '9:30 AM'
          '10:00 AM'
          '10:30 AM'
          '11:00 AM'
          '11:30 AM'
          '12:00 PM'
          '12:30 PM'
          '1:00 PM'
          '1:30 PM'
          '2:00 PM'
          '2:30 PM'
          '3:00 PM'
          '3:30 PM'
          '4:00 PM'
          '4:30 PM'
          '5:00 PM')
        Properties.OnCloseUp = cbTimePropertiesCloseUp
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnExit = cbTimeExit
        Width = 121
      end
      object lbLoggedInBy: TcxDBLabel
        Left = 373
        Top = 24
        DataBinding.DataField = 'LoggedIn_By'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        StyleDisabled.BorderStyle = ebsUltraFlat
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Height = 21
        Width = 82
        AnchorX = 414
      end
      object edtLunchCount: TcxDBCurrencyEdit
        Left = 373
        Top = 94
        DataBinding.DataField = 'LunchCount'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        OnExit = edtLunchCountExit
        Width = 45
      end
      object edtLunchNeeded: TcxDBImageComboBox
        Left = 373
        Top = 70
        DataBinding.DataField = 'LunchNeeded'
        DataBinding.DataSource = dsMeeting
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
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        OnExit = edtLunchNeededExit
        Width = 45
      end
      object gbOffered: TcxGroupBox
        Left = 19
        Top = 116
        Caption = 'Requested Product specialist in meeting'
        TabOrder = 7
        Height = 62
        Width = 552
        object Label22: TLabel
          Left = 43
          Top = 15
          Width = 42
          Height = 13
          Alignment = taCenter
          Caption = 'Cabinets'
        end
        object Label13: TLabel
          Left = 137
          Top = 15
          Width = 51
          Height = 13
          Alignment = taCenter
          Caption = 'Appliances'
        end
        object Label14: TLabel
          Left = 484
          Top = 15
          Width = 62
          Height = 13
          Alignment = taCenter
          Caption = 'Solid Surface'
          Visible = False
          WordWrap = True
        end
        object Label15: TLabel
          Left = 234
          Top = 15
          Width = 81
          Height = 13
          Alignment = taCenter
          Caption = 'Counter/Flooring'
        end
        object Label19: TLabel
          Left = 344
          Top = 15
          Width = 75
          Height = 13
          Alignment = taCenter
          Caption = 'Design Services'
        end
        object Label16: TLabel
          Left = 448
          Top = 15
          Width = 84
          Height = 13
          Alignment = taCenter
          Caption = 'Window Covering'
          WordWrap = True
        end
        object edtOfferCabinets: TcxDBImageComboBox
          Left = 40
          Top = 29
          DataBinding.DataField = 'OfferCabinets'
          DataBinding.DataSource = dsMeeting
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
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferAppliances: TcxDBImageComboBox
          Left = 146
          Top = 29
          DataBinding.DataField = 'OfferApplinaces'
          DataBinding.DataSource = dsMeeting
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
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferCounterTops: TcxDBImageComboBox
          Left = 493
          Top = 29
          DataBinding.DataField = 'OfferCounterTops'
          DataBinding.DataSource = dsMeeting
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
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Visible = False
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferFlooring: TcxDBImageComboBox
          Left = 253
          Top = 29
          DataBinding.DataField = 'OfferFlooring'
          DataBinding.DataSource = dsMeeting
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
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferServices: TcxDBImageComboBox
          Left = 360
          Top = 29
          DataBinding.DataField = 'OfferServices'
          DataBinding.DataSource = dsMeeting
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
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferWindow: TcxDBImageComboBox
          Left = 467
          Top = 29
          DataBinding.DataField = 'OfferWindowCoverings'
          DataBinding.DataSource = dsMeeting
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
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          OnExit = edtOfferCabinetsExit
          Width = 50
        end
      end
      object edtLoggedInDate: TcxDBDateEdit
        Left = 461
        Top = 24
        DataBinding.DataField = 'LoggedIn_Date'
        DataBinding.DataSource = dsMeeting
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 75
      end
    end
    object pnlAttendees: TJvCaptionPanel
      Left = 604
      Top = 1
      Width = 611
      Height = 254
      Align = alClient
      Buttons = []
      Caption = 'Attendees'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdAttendees: TcxGrid
        Left = 1
        Top = 24
        Width = 603
        Height = 223
        Align = alClient
        TabOrder = 0
        OnEnter = grdAttendeesEnter
        object tvAttendees: TcxGridDBTableView
          OnDblClick = tvAttendeesDblClick
          OnEditing = tvAttendeesEditing
          DataController.DataSource = dsAttendees
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvAttendeesFirstName
            end>
          NewItemRow.InfoText = 'Double Click here to add a new attendee'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Appending = True
          OptionsData.CancelOnExit = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmShowroomMeeting.styOddRow
          Styles.Header = dmShowroomMeeting.styBold
          object tvAttendeesAttendeeID: TcxGridDBColumn
            Caption = 'Attendee ID'
            DataBinding.FieldName = 'AttendeeID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvAttendeesMeetingID: TcxGridDBColumn
            Caption = 'Meeting ID'
            DataBinding.FieldName = 'ShowroomMeetingID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvAttendeesFullName: TcxGridDBColumn
            Caption = 'Full Name'
            DataBinding.FieldName = 'FullName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 129
          end
          object tvAttendeesFirstName: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'FirstName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            FooterAlignmentHorz = taCenter
            Width = 102
          end
          object tvAttendeesLastName: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'LastName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 164
          end
          object tvAttendeesTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Owner'
              'Contractor'
              'Designer'
              'Architect'
              'Job Super'
              'Friend')
            HeaderAlignmentHorz = taCenter
            Width = 122
          end
          object tvAttendeesEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 211
          end
          object tvAttendeesTelephone: TcxGridDBColumn
            Caption = 'Phone'
            DataBinding.FieldName = 'Telephone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 104
          end
        end
        object lvAttendees: TcxGridLevel
          GridView = tvAttendees
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1216
    Height = 41
    Align = alTop
    TabOrder = 4
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 278
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmShowroomMeeting.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 4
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
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnSendInvites: TToolButton
        Left = 94
        Top = 0
        Hint = 'Send Invites'
        Caption = 'Send Invites'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSendInvitesClick
      end
      object ToolButton3: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 21
        Style = tbsSeparator
      end
      object btnContractor: TToolButton
        Left = 141
        Top = 0
        Hint = 'Contractor'
        Caption = 'Contractor'
        ImageIndex = 21
        ParentShowHint = False
        ShowHint = True
        OnClick = btnContractorClick
      end
      object ToolButton2: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 35
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 188
        Top = 0
        Caption = 'Admin Mode'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object sep4: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'sep4'
        ImageIndex = 26
        Style = tbsSeparator
      end
      object btnCancelMeeting: TToolButton
        Left = 235
        Top = 0
        Hint = 'Cancel Meeting'
        Caption = 'Cancel Meeting'
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelMeetingClick
      end
    end
    object btnJobFolderLink: TButton
      Left = 1056
      Top = 9
      Width = 123
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 1
      OnClick = btnJobFolderLinkClick
    end
    object btnInputForm: TcxButton
      Left = 824
      Top = 10
      Width = 123
      Height = 25
      Caption = 'Input Form'
      TabOrder = 2
      OnClick = btnInputFormClick
    end
  end
  object alDB: TActionList
    Images = dmShowroomMeeting.imgList
    OnUpdate = alDBUpdate
    Left = 316
    Top = 356
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 256
    Top = 114
  end
  object dsMeeting: TDataSource
    DataSet = datMeeting
    Left = 152
    Top = 414
  end
  object dsAttendees: TDataSource
    DataSet = datAttendees
    Left = 600
    Top = 454
  end
  object dsScheduledBy: TDataSource
    DataSet = qryScheduledBy
    Left = 440
    Top = 461
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 104
    Top = 292
  end
  object pmContacts: TPopupMenu
    OnPopup = pmContactsPopup
    Left = 224
    Top = 353
    object AssignRole1: TMenuItem
      Caption = 'Assign Role'
      OnClick = AssignRole1Click
    end
    object UnassignRole1: TMenuItem
      Caption = 'Un-Assign Role'
      OnClick = UnassignRole1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object EditContact1: TMenuItem
      Caption = 'Edit Contact'
      OnClick = EditContact1Click
    end
  end
  object dsMeetingFollowup: TDataSource
    DataSet = datMeetingFollowup
    Left = 136
    Top = 720
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 937
    Top = 770
  end
  object dsBusiness: TDataSource
    DataSet = qryBusiness
    Left = 744
    Top = 300
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 868
    Top = 225
  end
  object srProductLines: TcxStyleRepository
    Left = 868
    Top = 112
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
  end
  object datJobInfo: TFDQuery
    AfterOpen = datJobInfoAfterOpen
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.ContractorID'
      #9',C.Name AS ContractorName'
      #9',CTL.CustomerJobStatus'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',JD.ArchitectID'
      #9',A.Name AS Archiect'
      #9',CTL.bidtype'
      #9',JD.JobStatus'
      #9',JD.CabinetBudget'
      #9',JD.ShowroomLastVisit'
      #9',JD.JobFolderLink'
      #9',CP.UsesAppliances'
      #9',CP.UsesCabs'
      #9',CP.UsesCounters'
      #9',CP.UsesFlooring'
      #9',CP.UsesWindowCovers'
      #9',ISNULL(JD.Role_Contractor,0) AS Role_Contractor'
      #9',ISNULL(JD.Role_Buyer,0) AS Role_Buyer'
      #9',ISNULL(JD.Role_Owner,0) AS Role_Owner'
      #9',ISNULL(JD.Role_Designer,0) AS Role_Designer'
      #9',ISNULL(JD.Role_JobSuper,0) AS Role_JobSuper'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN Contractor_Profile CP ON CP.ContractorID = JD.C' +
        'ontractorID'
      
        #9'LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) D ON D.ID = J' +
        'D.DesignerID'
      
        #9'LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) A ON A.ID = J' +
        'D.ArchitectID'
      'WHERE JD.ID = :JobID')
    Left = 219
    Top = 113
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobContacts: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      
        ';WITH JobContacts (JobID,ID,First_Name,Last_Name,Phone,Cell,Emai' +
        'l,Name,Title,RoleType,CompanyName, Sort) AS'
      #9'(SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Buyer'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',2 AS Sort'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Contractor'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',1 AS Sort'
      #9'FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Contracto' +
        'r'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'CustomerService'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',7 AS Sort'
      #9'FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_CustomerS' +
        'ervice'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Designer'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',5 AS Sort'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Designer'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'JobSuper'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',6 AS Sort'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_JobSuper'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Other'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',8 AS Sort'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Owner'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',3 AS Sort'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Owner 2'#39' AS RoleType'
      
        #9#9',CASE WHEN LC.JobNumber IS NOT NULL THEN '#39'Job Contact'#39' ELSE C.' +
        'Name END AS Company_Name'
      #9#9',4 AS Sort'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner_2'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.ContractorID'
      #9'WHERE JD.ID = @JOBID'
      #9')'
      ''
      'SELECT * '
      'FROM JobContacts '
      'ORDER BY Sort')
    Left = 100
    Top = 239
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobNum: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM VARCHAR(10) = :JobNum'
      'SELECT '
      #9' JD.JobNum, COUNT(DISTINCT JD.Part) AS PartCount'
      'FROM PCJobData JD'
      'WHERE JD.JobNum = @JOBNUM '
      'GROUP BY JD.JobNum')
    Left = 196
    Top = 255
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPart: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Part '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      
        'ORDER BY CASE WHEN ISNUMERIC(LEFT(Part,1)) = 0 THEN '#39' '#39'+Part ELS' +
        'E RIGHT('#39'000000'#39' + CAST(CAST(dbo.NumericOnly(Part) AS INT) AS VA' +
        'RCHAR(6)),6) END ')
    Left = 260
    Top = 263
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobID: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM VARCHAR(10) = :JobNum'
      'DECLARE @PART VARCHAR(10) = :Part'
      'SELECT DISTINCT'
      #9' JD.ID'
      'FROM PCJobData JD'
      'WHERE JD.JobNum = @JOBNUM AND JD.Part = @PART')
    Left = 316
    Top = 263
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySenderEmail: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT eMail '
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID')
    Left = 412
    Top = 255
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBusiness: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name '
      'FROM Contractor '
      'ORDER BY Name'
      '')
    Left = 745
    Top = 249
  end
  object datMeeting: TFDQuery
    AfterOpen = datMeetingAfterOpen
    BeforePost = datMeetingBeforePost
    AfterScroll = datMeetingAfterScroll
    OnNewRecord = datMeetingNewRecord
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' ShowroomMeetingID'
      #9',JobID'
      #9',LoggedIn_Date'
      #9',LoggedIn_By'
      #9',Appointment_Start'
      #9',Appointment_End'
      #9',Meeting_Type'
      #9',Location'
      #9',LunchNeeded'
      #9',LunchYesNo'
      #9',LunchCount'
      #9',Comments'
      #9',OfferApplinaces'
      #9',OfferCounterTops'
      #9',OfferFlooring'
      #9',OfferWindowCoverings'
      #9',OfferCabinets'
      #9',OfferServices'
      #9',CancelledDate'
      #9',CancelledBy'
      #9',CancelledReason'
      #9',ScheduledBy'
      'FROM ShowroomMeeting'
      'WHERE ShowroomMeetingID= :ShowroomMeetingID')
    Left = 120
    Top = 414
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryInviteList: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @listStr VARCHAR(MAX)'
      'SELECT @listStr = COALESCE(@listStr+'#39';'#39' ,'#39#39') + Email'
      'FROM MeetingAttendees '
      'WHERE ShowroomMeetingID = :ShowroomMeetingID'
      'SELECT @listStr AS EmailList')
    Left = 488
    Top = 342
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryScheduledBy: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep'
      'FROM SalesReps'
      'WHERE Active = 1 '
      '')
    Left = 440
    Top = 414
  end
  object datMeetingFollowup: TFDQuery
    BeforePost = datMeetingFollowupBeforePost
    OnNewRecord = datMeetingFollowupNewRecord
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',fielda'
      #9',JobID'
      #9',datelogged'
      #9',userlogged'
      #9',chagefrom'
      #9',Contact'
      #9',why'
      #9',changeto'
      #9',wonum'
      #9',StatusID'
      #9',Blank'
      #9',JobID_New'
      #9',ActionTaken'
      #9',FollowUpSource'
      'FROM  ChangeLog'
      'WHERE JobID_New = :JobID'
      'ORDER BY ID DESC')
    Left = 97
    Top = 720
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updJobRole: TFDCommand
    Connection = dmShowroomMeeting.conMPCS
    Left = 529
    Top = 249
  end
  object qryActionTaken: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM FollowupActions'
      'ORDER BY ActionTaken'
      '')
    Left = 868
    Top = 768
  end
  object datAttendees: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' AttendeeID'
      #9',ShowroomMeetingID'
      #9',FirstName'
      #9',LastName'
      #9',FullName'
      #9',Email'
      #9',Telephone'
      #9',Title'
      'FROM MeetingAttendees'
      'WHERE ShowroomMeetingID = :ShowroomMeetingID')
    Left = 568
    Top = 454
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        ParamType = ptInput
      end>
  end
  object spViewProductLines: TFDStoredProc
    Connection = dmShowroomMeeting.conMPCS
    StoredProcName = 'mpcs.dbo.spViewProductLineswithAM'
    Left = 872
    Top = 177
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@JOBID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 3
        Name = '@HIDEBLANK'
        DataType = ftBoolean
        ParamType = ptInput
      end>
  end
end
