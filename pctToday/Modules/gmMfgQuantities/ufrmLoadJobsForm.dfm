object frmLoadJobsForm: TfrmLoadJobsForm
  Left = 2096
  Top = 111
  Caption = 'Load Jobs Data Entry Form'
  ClientHeight = 883
  ClientWidth = 1203
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1203
    Height = 142
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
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
      Left = 829
      Top = 26
      Width = 28
      Height = 13
      Caption = 'Order'
    end
    object Label15: TLabel
      Left = 802
      Top = 53
      Width = 55
      Height = 13
      Caption = 'Shop Hours'
    end
    object Label9: TLabel
      Left = 807
      Top = 77
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 1012
      Top = 53
      Width = 52
      Height = 13
      Caption = 'Hold Hours'
    end
    object lblstreetnum: TLabel
      Left = 387
      Top = 51
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object lblstreetname: TLabel
      Left = 508
      Top = 51
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object lblsuitepobox: TLabel
      Left = 359
      Top = 80
      Width = 69
      Height = 13
      Caption = 'Suite / PO Box'
    end
    object lblcity: TLabel
      Left = 516
      Top = 80
      Width = 19
      Height = 13
      Caption = 'City'
    end
    object lblstate: TLabel
      Left = 639
      Top = 80
      Width = 26
      Height = 13
      Caption = 'State'
    end
    object lblzip: TLabel
      Left = 717
      Top = 80
      Width = 14
      Height = 13
      Caption = 'Zip'
    end
    object lblSiteComments: TLabel
      Left = 357
      Top = 106
      Width = 71
      Height = 13
      Caption = 'Site Comments'
    end
    object lblBuyer: TLabel
      Left = 400
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Buyer'
    end
    object lblJobOwner: TLabel
      Left = 594
      Top = 24
      Width = 32
      Height = 13
      Caption = 'Owner'
    end
    object lblJobnum: TcxLabel
      Left = 37
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 75
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 155
      Top = 24
      Caption = 'Part'
      TabOrder = 2
    end
    object lblContractor: TcxLabel
      Left = 13
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 75
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 266
    end
    object lblJobName: TcxLabel
      Left = 18
      Top = 78
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 75
      Top = 77
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 266
    end
    object edPart: TcxDBTextEdit
      Left = 185
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 46
    end
    object edOrder: TcxDBTextEdit
      Left = 863
      Top = 23
      DataBinding.DataField = 'Orders'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edOrderPropertiesEditValueChanged
      TabOrder = 8
      Width = 121
    end
    object lblJobLocation: TcxLabel
      Left = 2
      Top = 104
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 9
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 75
      Top = 103
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 266
    end
    object mComments: TcxDBMemo
      Left = 863
      Top = 77
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edOrderPropertiesEditValueChanged
      TabOrder = 11
      Height = 45
      Width = 310
    end
    object cxLabel3: TcxLabel
      Left = 1013
      Top = 21
      AutoSize = False
      Caption = 'Eng Start'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      TabOrder = 12
      Height = 19
      Width = 51
      AnchorX = 1064
      AnchorY = 31
    end
    object edEngStart: TcxDBDateEdit
      Left = 1070
      Top = 21
      DataBinding.DataField = 'Eng_Start'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.OnGetDayState = edEngStartPropertiesGetDayState
      TabOrder = 13
      Width = 103
    end
    object edtHoursPerJob: TcxDBCurrencyEdit
      Left = 863
      Top = 50
      DataBinding.DataField = 'HoursPerJob'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0.00'
      TabOrder = 14
      Width = 121
    end
    object edtJobOnHold: TcxDBCurrencyEdit
      Left = 1070
      Top = 50
      DataBinding.DataField = 'JobOnHold'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0 hrs'
      TabOrder = 15
      Width = 103
    end
    object cxLabel1: TcxLabel
      Left = 243
      Top = 24
      Caption = 'Cab.Rep'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 16
      Width = 46
      AnchorX = 289
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 295
      Top = 23
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 46
    end
    object edStreetNum: TcxDBTextEdit
      Left = 434
      Top = 47
      DataBinding.DataField = 'Street_Num_1'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 62
    end
    object edStreetName: TcxDBTextEdit
      Left = 541
      Top = 48
      DataBinding.DataField = 'Street_Name_1'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 246
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 434
      Top = 77
      DataBinding.DataField = 'suitepobox'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 62
    end
    object edCity: TcxDBTextEdit
      Left = 541
      Top = 77
      DataBinding.DataField = 'job_location'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 88
    end
    object edState: TcxDBTextEdit
      Left = 671
      Top = 77
      DataBinding.DataField = 'state'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 35
    end
    object edZip: TcxDBTextEdit
      Left = 737
      Top = 77
      DataBinding.DataField = 'zip'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 50
    end
    object memSiteComments: TcxDBMemo
      Left = 435
      Top = 103
      DataBinding.DataField = 'JobSiteComments'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Height = 21
      Width = 352
    end
    object edBuyer: TcxDBTextEdit
      Left = 434
      Top = 21
      DataBinding.DataField = 'buyer'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 155
    end
    object edOwner: TcxDBTextEdit
      Left = 632
      Top = 21
      DataBinding.DataField = 'owner'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 26
      Width = 155
    end
    object edtFullAddress: TcxDBTextEdit
      Left = 594
      Top = 103
      DataBinding.DataField = 'Full_Address'
      DataBinding.DataSource = dmMfgQuantities.dsShopHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Visible = False
      Width = 246
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 501
    Width = 1203
    Height = 382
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
    TabOrder = 1
    object cxGrid3: TcxGrid
      Left = 1
      Top = 65
      Width = 1195
      Height = 310
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvMasterChangeLog: TcxGridDBTableView
        OnKeyDown = gvMasterChangeLogKeyDown
        OnMouseDown = gvMasterChangeLogMouseDown
        FilterBox.CustomizeDialog = False
        OnCanFocusRecord = gvMasterChangeLogCanFocusRecord
        OnEditing = gvMasterChangeLogEditing
        OnEditKeyDown = gvMasterChangeLogEditKeyDown
        DataController.DataSource = dmMfgQuantities.dsMasterHistory
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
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
        Styles.ContentOdd = dmMfgQuantities.styOdder
        OnColumnHeaderClick = gvMasterChangeLogColumnHeaderClick
        object gvMasterChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvMasterChangeLogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvMasterChangeLogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvMasterChangeLogLogInDateGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvMasterChangeLogLoggedInByGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvMasterChangeLogDeliveryStatus: TcxGridDBColumn
          Caption = 'Delivery Status'
          DataBinding.FieldName = 'DeliveryStatus'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Best Guess'
            'Confirmed'
            'Re-scheduled'
            'Re-scheduled Confirmed')
          Properties.OnValidate = gvMasterChangeLogDeliveryStatusPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 107
        end
        object gvMasterChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDataText = gvMasterChangeLogServicesGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvMasterChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnGetDayState = edEngStartPropertiesGetDayState
          Properties.OnValidate = gvMasterChangeLogSiteReadyPropertiesValidate
          OnGetDataText = gvMasterChangeLogSiteReadyGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnGetDayState = edEngStartPropertiesGetDayState
          Properties.OnValidate = gvMasterChangeLogMfgStartPropertiesValidate
          OnGetDataText = gvMasterChangeLogMfgStartGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnGetDayState = edEngStartPropertiesGetDayState
          Properties.OnValidate = gvMasterChangeLogCommittedDeliveryPropertiesValidate
          OnGetDataText = gvMasterChangeLogCommittedDeliveryGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnGetDayState = edEngStartPropertiesGetDayState
          Properties.OnValidate = gvMasterChangeLogPlannedInstallPropertiesValidate
          OnGetDataText = gvMasterChangeLogPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvMasterChangeLogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 420
        end
        object gvMasterChangeLogCommit7: TcxGridDBColumn
          DataBinding.FieldName = 'Commit7'
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogSite7: TcxGridDBColumn
          DataBinding.FieldName = 'Site7'
          Visible = False
          VisibleForCustomization = False
          Width = 75
        end
        object gvMasterChangeLogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnGetDayState = edEngStartPropertiesGetDayState
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = gvMasterChangeLog
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 1195
      Height = 41
      Align = alTop
      TabOrder = 1
      object Label3: TLabel
        Left = 1047
        Top = 1
        Width = 135
        Height = 13
        Caption = 'Solid Surface Template Date'
      end
      object gbCommentType: TcxRadioGroup
        Left = 4
        Top = 1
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
      object cbSiteReadyCalc: TcxCheckBox
        Left = 525
        Top = 15
        Caption = 'Calculate from Site Ready'
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taLeftJustify
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        TabOrder = 1
        OnClick = cbSiteReadyCalcClick
      end
      object cbMfgStartCalc: TcxCheckBox
        Left = 700
        Top = 15
        Caption = 'Calculate From Mfg Start'
        Style.TransparentBorder = False
        TabOrder = 2
        OnClick = cbMfgStartCalcClick
      end
      object edtScheduledTemplateDate: TcxDBDateEdit
        Left = 1067
        Top = 16
        DataBinding.DataField = 'ScheduledTemplateDate'
        DataBinding.DataSource = dsCounterTop
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 92
      end
      object btnDelEmail: TcxButton
        Left = 900
        Top = 3
        Width = 96
        Height = 34
        Caption = 'Delivery'#13#10'Notification'
        TabOrder = 4
        OnClick = btnDelEmailClick
      end
    end
  end
  object pnlContacts: TJvCaptionPanel
    Left = 0
    Top = 183
    Width = 1203
    Height = 198
    Align = alTop
    Buttons = []
    BorderStyle = bsNone
    Caption = 'Job Contacts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdJobContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 1201
      Height = 173
      Align = alClient
      TabOrder = 0
      object tvJobContacts: TcxGridDBTableView
        PopupMenu = pmClearContacts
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
        Styles.ContentOdd = dmSolidSurfaceTracking.styOddRow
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
          Width = 120
        end
        object tvJobContactsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobContactsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobContactsPhone: TcxGridDBColumn
          Caption = 'Office'
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvJobContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvJobContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 248
        end
        object tvJobContactsDelEmail: TcxGridDBColumn
          Caption = 'Del. Email'
          DataBinding.FieldName = 'DelEmail'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 70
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
          HeaderAlignmentHorz = taCenter
          Width = 196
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
  object pnlBillingContact: TJvCaptionPanel
    Left = 0
    Top = 381
    Width = 1203
    Height = 120
    Align = alTop
    Buttons = []
    Caption = 'Billing Contact (Send Billing To)'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdBillContact: TcxGrid
      Left = 1
      Top = 24
      Width = 1195
      Height = 89
      Align = alClient
      TabOrder = 0
      object tvBillContact: TcxGridDBTableView
        PopupMenu = pmClearBillContact
        DataController.DataSource = dsBillingContacts
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = 'Billing Contact not Assigned'
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        object tvBillContactID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvBillContactRoleType: TcxGridDBColumn
          Caption = 'Role'
          DataBinding.FieldName = 'RoleType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvBillContactFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBillContactLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBillContactPhone: TcxGridDBColumn
          Caption = 'Office'
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvBillContactCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvBillContactEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvBillContactName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvBillContactTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
      end
      object lvBillContact: TcxGridLevel
        GridView = tvBillContact
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1203
    Height = 41
    Align = alTop
    TabOrder = 4
    object Label4: TLabel
      Left = 260
      Top = 14
      Width = 86
      Height = 13
      Caption = 'Copy to Clipboard'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 188
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgQuantities.imgList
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
        Caption = 'btnPost'
        Enabled = False
        ImageIndex = 11
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Caption = 'btnCancel'
        Enabled = False
        ImageIndex = 12
        OnClick = btnCancelClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 141
        Top = 0
        Caption = 'ToolButton3'
        ImageIndex = 23
        OnClick = ToolButton3Click
      end
      object ToolButton5: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 24
        Style = tbsSeparator
      end
    end
    object btnJobName: TcxButton
      Left = 442
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Job Name'
      TabOrder = 1
      OnClick = btnJobNameClick
    end
    object btnProject: TcxButton
      Left = 528
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Project Name'
      TabOrder = 2
      OnClick = btnProjectClick
    end
    object btnAddress: TcxButton
      Left = 615
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Address'
      TabOrder = 3
      OnClick = btnAddressClick
    end
    object btnJobNum: TcxButton
      Left = 356
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Job #'
      TabOrder = 4
      OnClick = btnJobNumClick
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 410
    Top = 254
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid3
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45320.401793807870000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryHighlightDates: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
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
    Left = 184
    Top = 256
  end
  object dsHighlightDates: TDataSource
    DataSet = qryHighlightDates
    Left = 296
    Top = 256
  end
  object qryJobContacts: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC.Billi' +
      'ngContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts ' +
      'LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELE' +
      'CT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',L' +
      'C.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'C' +
      'ustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID ' +
      '= JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13 +
      #10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Ph' +
      'one'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSu' +
      'per'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJo' +
      'bData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role' +
      '_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID' +
      #13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',L' +
      'C.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS Role' +
      'Type'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9 +
      'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHE' +
      'RE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',' +
      'LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.E' +
      'mail'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS S' +
      'ort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN' +
      ' Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS Sort'#13#10#9#9',LC.Bi' +
      'llingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contac' +
      'ts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'S' +
      'ELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 648
    Top = 244
  end
  object dsJobContacts: TDataSource
    DataSet = cdsJobContacts
    Left = 744
    Top = 244
  end
  object pmClearContacts: TPopupMenu
    Left = 944
    Top = 241
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <>
    Left = 880
    Top = 239
  end
  object qryBillingContacts: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH BillingContacts (JobID,ID,F' +
      'irst_Name,Last_Name,Phone,Cell,Email,Name,Title,ProductLine,Role' +
      'Type,BillingContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.Fi' +
      'rst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13 +
      #10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Cabinets'#39' AS ProductLine'#13#10#9#9','#39'Bill' +
      'ing Contact'#39' AS RoleType'#13#10#9#9',JD.BillingContactID'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'INNER JOIN Leads_Contacts LC ON LC.ID = JD.BillingContac' +
      'tID'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#13#10#9'SELECT '#13#10#9#9' AJ.JobID'#13 +
      #10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC' +
      '.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Appliance'#39' AS P' +
      'roducLine'#13#10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',AJ.BillingContac' +
      'tID'#13#10#9'FROM Appliance_Jobs AJ'#13#10#9#9'INNER JOIN Leads_Contacts LC ON ' +
      'LC.ID = AJ.BillingContactID'#13#10#9'WHERE AJ.JobID = @JOBID'#13#10#9'UNION AL' +
      'L'#13#10#13#10#9'SELECT '#13#10#9#9' CJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.La' +
      'st_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC' +
      '.Title'#13#10#9#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9#9','#39'Billing Contact'#39' ' +
      'AS RoleType'#13#10#9#9',CJ.BillingContactID'#13#10#9'FROM CounterTop_Jobs CJ'#13#10#9 +
      #9'INNER JOIN Leads_Contacts LC ON LC.ID = CJ.BillingContactID'#13#10#9'W' +
      'HERE CJ.JobID = @JOBID'#13#10#9'UNION ALL'#13#10#13#10#9'SELECT '#13#10#9#9' FJ.JobID'#13#10#9#9',' +
      'LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cel' +
      'l'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Tile'#39' AS ProductLin' +
      'e'#13#10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',FJ.BillingContactID'#13#10#9'FR' +
      'OM Tile_Jobs FJ'#13#10#9#9'INNER JOIN Leads_Contacts LC ON LC.ID = FJ.Bi' +
      'llingContactID'#13#10#9'WHERE FJ.JobID = @JOBID'#13#10#13#10#9'UNION ALL'#13#10#9'SELECT ' +
      #13#10#9#9' FJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',L' +
      'C.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'W' +
      'ood'#39' AS ProductLine'#13#10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',FJ.Bil' +
      'lingContactID'#13#10#9'FROM Wood_Jobs FJ'#13#10#9#9'INNER JOIN Leads_Contacts L' +
      'C ON LC.ID = FJ.BillingContactID'#13#10#9'WHERE FJ.JobID = @JOBID'#13#10#13#10#9'U' +
      'NION ALL'#13#10#9'SELECT '#13#10#9#9' FJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',' +
      'LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10 +
      #9#9',LC.Title'#13#10#9#9','#39'Carpet'#39' AS ProductLine'#13#10#9#9','#39'Billing Contact'#39' AS' +
      ' RoleType'#13#10#9#9',FJ.BillingContactID'#13#10#9'FROM Carpet_Jobs FJ'#13#10#9#9'INNER' +
      ' JOIN Leads_Contacts LC ON LC.ID = FJ.BillingContactID'#13#10#9'WHERE F' +
      'J.JobID = @JOBID'#13#10#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' DJ.JobID'#13#10#9#9',LC.ID'#13 +
      #10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',' +
      'LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Design Service'#39' AS Produc' +
      'tLine'#13#10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',DJ.BillingContactID'#13 +
      #10#9'FROM Design_Jobs DJ'#13#10#9#9'INNER JOIN Leads_Contacts LC ON LC.ID =' +
      ' DJ.BillingContactID'#13#10#9'WHERE DJ.JobID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SEL' +
      'ECT '#13#10#9#9' WJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10 +
      #9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9 +
      #9','#39'Window Covering'#39' AS ProductLine'#13#10#9#9','#39'Billing Contact'#39' AS Role' +
      'Type'#13#10#9#9',WJ.BillingContactID'#13#10#9'FROM Window_Jobs WJ'#13#10#9#9'INNER JOIN' +
      ' Leads_Contacts LC ON LC.ID = WJ.BillingContactID'#13#10#9'WHERE WJ.Job' +
      'ID = @JOBID'#13#10#9')'#13#10#13#10'SELECT * '#13#10'FROM BillingContacts '#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 402105
      end>
    Left = 88
    Top = 436
  end
  object dsBillingContacts: TDataSource
    DataSet = qryBillingContacts
    Left = 232
    Top = 436
  end
  object pmClearBillContact: TPopupMenu
    Left = 376
    Top = 441
    object MenuItem1: TMenuItem
      Caption = 'Clear'
      OnClick = MenuItem1Click
    end
  end
  object updBillingContact: TADOCommand
    CommandText = 'UPDATE PCJobData SET BillingContactID = NULL'#13#10'WHERE ID = :JobID'
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 576
    Top = 415
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmMfgQuantities.dbMPCS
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
    Left = 488
    Top = 304
  end
  object qryOldNewSendMail: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @OLDSITEREADY DATETIME'#13#10'DEC' +
      'LARE @NEWSITEREADY DATETIME'#13#10#13#10'DECLARE @OLDCOMMITTED DATETIME'#13#10'D' +
      'ECLARE @NEWCOMMITTED DATETIME'#13#10#13#10'DECLARE @OLDPLANNED DATETIME'#13#10'D' +
      'ECLARE @NEWPLANNED DATETIME'#13#10#13#10'IF CURSOR_STATUS('#39'global'#39','#39'cursor' +
      'Table'#39')>=-1'#13#10'BEGIN'#13#10#9'DEALLOCATE cursorTable'#13#10'END'#13#10#13#10' '#13#10'DECLARE c' +
      'ursorTable CURSOR FOR'#13#10'SELECT TOP 2'#13#10#9' SiteReady'#13#10#9',CommittedDel' +
      'ivery'#13#10#9',PlannedInstall'#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID = @' +
      'JOBID'#13#10'ORDER BY ID DESC'#13#10' '#13#10'OPEN cursorTable'#13#10' '#13#10'-- Perform the ' +
      'first fetch.'#13#10'FETCH NEXT FROM cursorTable INTO @NEWSITEREADY, @N' +
      'EWCOMMITTED, @NEWPLANNED'#13#10' '#13#10'-- Check @@FETCH_STATUS to see if t' +
      'here are any more rows to fetch.'#13#10'WHILE @@FETCH_STATUS = 0'#13#10'BEGI' +
      'N'#13#10'   -- This is executed as long as the previous fetch succeeds' +
      '.'#13#10'   -- Do stuff'#13#10' '#13#10#9'FETCH NEXT FROM cursorTable INTO @OLDSITE' +
      'READY, @OLDCOMMITTED, @OLDPLANNED'#13#10'END'#13#10' '#13#10'CLOSE cursorTable;'#13#10'D' +
      'EALLOCATE cursorTable;'#13#10#13#10'SELECT @OLDSITEREADY AS OldSiteReady'#13#10 +
      #9',@NEWSITEREADY AS NewSiteReady'#13#10#9',@OLDCOMMITTED AS OldCommitted' +
      #13#10#9',@NEWCOMMITTED AS NewCommitted'#13#10#9',@OLDPLANNED AS OldPlanned'#13#10 +
      #9',@NEWPLANNED AS NewPlanned'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 408219
      end>
    Left = 704
    Top = 659
  end
  object qryGFCSendMail: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CONVERT(VARCHAR(10),JD.P' +
      'lanned_Install_Date,101) AS Planned_Install_Date'#13#10#9',CONVERT(VARC' +
      'HAR(10),JD.Committed_Delivery_Date,101) AS Committed_Delivery_Da' +
      'te'#13#10#9',CONVERT(VARCHAR(10),JD.Site_Ready_Date,101) AS Site_Ready_' +
      'Date'#13#10#9',CONVERT(VARCHAR(10),JD.Customer_Expected_Delivery,101) A' +
      'S Customer_Expected_Delivery'#13#10#9',CONVERT(VARCHAR(10),JD.Green_Fol' +
      'der_Completed,101) AS Green_Folder_Completed'#13#10#9',JD.Sales_Initial' +
      #13#10#9',JD.Install'#13#10#9',JD.tr_CKatDel AS COD'#13#10#9',CS.UserName'#13#10#9',CS.eMai' +
      'l'#13#10#9',CONVERT(VARCHAR(10),(SELECT TOP 1 C.CalendarDays '#13#10#9'  FROM ' +
      #13#10#9#9'(SELECT TOP (5) CalendarDays '#13#10#9#9' FROM Calendar '#13#10#9#9' WHERE (' +
      'CalendarDays < JD.Committed_Delivery_Date) AND (OfficeWorkdays L' +
      'IKE '#39'Workday'#39') '#13#10#9'  ORDER BY CalendarDays DESC) C'#13#10'ORDER BY C.Ca' +
      'lendarDays),101) AS PaymentDue'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER J' +
      'OIN'#13#10#9#9'(SELECT SR.SalesRep, U.UserName, U.eMail'#13#10#9#9' FROM SalesRe' +
      'ps SR'#13#10#9#9#9'LEFT OUTER JOIN '#13#10#9#9#9#9'(SELECT UserID, UserName, eMail ' +
      'FROM GasBinder.dbo.Users) U ON  U.UserID = SR.CustomerRep'#13#10#9#9') C' +
      'S ON CS.SalesRep = JD.Sales_Initial'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4067430000c
      end>
    Left = 824
    Top = 659
  end
  object qryCounterTop: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobID, ScheduledTemplateDate'#13#10'FROM CounterTop_Jobs'#13#10'WHERE' +
      ' JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 744
    Top = 419
  end
  object dsCounterTop: TDataSource
    DataSet = qryCounterTop
    Left = 808
    Top = 427
  end
  object dspJobContacts: TDataSetProvider
    DataSet = qryJobContacts
    Left = 680
    Top = 242
  end
  object cdsJobContacts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspJobContacts'
    Left = 712
    Top = 242
    object cdsJobContactsJobID: TBCDField
      FieldName = 'JobID'
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object cdsJobContactsID: TIntegerField
      FieldName = 'ID'
      ReadOnly = True
    end
    object cdsJobContactsFirst_Name: TWideStringField
      FieldName = 'First_Name'
      ReadOnly = True
      Size = 50
    end
    object cdsJobContactsLast_Name: TWideStringField
      FieldName = 'Last_Name'
      ReadOnly = True
      Size = 50
    end
    object cdsJobContactsPhone: TWideStringField
      FieldName = 'Phone'
      ReadOnly = True
      Size = 25
    end
    object cdsJobContactsCell: TWideStringField
      FieldName = 'Cell'
      ReadOnly = True
      Size = 25
    end
    object cdsJobContactsEmail: TWideStringField
      FieldName = 'Email'
      ReadOnly = True
      Size = 150
    end
    object cdsJobContactsName: TWideStringField
      FieldName = 'Name'
      ReadOnly = True
      Size = 101
    end
    object cdsJobContactsTitle: TWideStringField
      FieldName = 'Title'
      ReadOnly = True
      Size = 50
    end
    object cdsJobContactsRoleType: TStringField
      FieldName = 'RoleType'
      ReadOnly = True
      Size = 15
    end
    object cdsJobContactsSort: TIntegerField
      FieldName = 'Sort'
      ReadOnly = True
    end
    object cdsJobContactsDelEmail: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'DelEmail'
      ProviderFlags = []
    end
  end
  object insChangelog: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'INSERT INTO ChangeLog_Master '#13#10#9'([J' +
      'obID]'#13#10#9',[LogInDate]'#13#10#9',[LoggedInBy]'#13#10#9',[Contact]'#13#10#9',[Comment]'#13#10 +
      #9',[SelectionsNeeded]'#13#10#9',[SelectionsComplete]'#13#10#9',[POComplete]'#13#10#9',' +
      '[SignedDrawingsComplete]'#13#10#9',[SentForFM]'#13#10#9',[FinalFieldMeasure]'#13#10 +
      #9',[SiteReady]'#13#10#9',[MfgStart]'#13#10#9',[CommittedDelivery]'#13#10#9',[PlannedIn' +
      'stall]'#13#10#9',[NextFollowUp]'#13#10#9',[Commit7]'#13#10#9',[Site7]'#13#10#9',[FollowUpDat' +
      'e]'#13#10#9',[DeliveryStatus]'#13#10#9',[Services]'#13#10#9',[SQL_LogInDate]'#13#10#9',[Cons' +
      'tructionStatusID])'#13#10'SELECT TOP 1 '#13#10'       [JobID]'#13#10'      ,GETDAT' +
      'E()'#13#10'      ,'#39'System'#39#13#10'      ,'#39'System'#39#13#10'      ,'#39'Delivery Notifica' +
      'tion Email Generated'#39#13#10'      ,[SelectionsNeeded]'#13#10'      ,[Select' +
      'ionsComplete]'#13#10'      ,[POComplete]'#13#10'      ,[SignedDrawingsComple' +
      'te]'#13#10'      ,[SentForFM]'#13#10'      ,[FinalFieldMeasure]'#13#10'      ,[Sit' +
      'eReady]'#13#10'      ,[MfgStart]'#13#10'      ,[CommittedDelivery]'#13#10'      ,[' +
      'PlannedInstall]'#13#10'      ,[NextFollowUp]'#13#10'      ,[Commit7]'#13#10'      ' +
      ',[Site7]'#13#10'      ,[FollowUpDate]'#13#10'      ,[DeliveryStatus]'#13#10'      ' +
      ',[Services]'#13#10'      ,[SQL_LogInDate]'#13#10'      ,[ConstructionStatusI' +
      'D]'#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID = @JOBID'#13#10'ORDER BY ID DE' +
      'SC'
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 1008
    Top = 544
  end
end
