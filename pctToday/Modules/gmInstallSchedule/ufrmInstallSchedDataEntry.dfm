inherited frmInstallSchedDataEntry: TfrmInstallSchedDataEntry
  Left = 2631
  Top = 174
  Caption = 'Install Schedule Data Entry'
  ClientHeight = 840
  ClientWidth = 1382
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 821
    Width = 1382
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1382
    Height = 41
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmInstallSchedule.Images
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 87
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnErrors: TToolButton
      Left = 95
      Top = 0
      Caption = 'btnErrors'
      Enabled = False
      ImageIndex = 17
      OnClick = btnErrorsClick
    end
    object ToolButton4: TToolButton
      Left = 134
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 14
      Style = tbsSeparator
    end
    object btnEmail: TToolButton
      Left = 142
      Top = 0
      Caption = 'Email'
      Enabled = False
      ImageIndex = 18
    end
    object ToolButton3: TToolButton
      Left = 181
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 19
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 189
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 228
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 267
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton5: TToolButton
      Left = 306
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object btnGoldenKey: TToolButton
      Left = 314
      Top = 0
      Caption = 'btnGoldenKey'
      Enabled = False
      ImageIndex = 19
      Style = tbsCheck
      OnClick = btnGoldenKeyClick
    end
    object ToolButton7: TToolButton
      Left = 353
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 7
      Style = tbsSeparator
    end
  end
  object pnlContactServices: TPanel [2]
    Left = 0
    Top = 335
    Width = 1382
    Height = 202
    Align = alTop
    TabOrder = 3
    object pnlServices: TJvCaptionPanel
      Left = 924
      Top = 1
      Width = 457
      Height = 200
      Align = alRight
      Buttons = []
      Caption = 'Services'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cbInstallFinishedFloor: TcxDBCheckBox
        Left = 19
        Top = 35
        Caption = 'Final Touch-Up && Adjustment'
        DataBinding.DataField = 'FinalTouchUp'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 0
      end
      object cbTrashPickup: TcxDBCheckBox
        Left = 18
        Top = 77
        Caption = 'Knobs && Pulls (Drill && Install)'
        DataBinding.DataField = 'KnobsPulls'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 1
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 81
        Top = 120
        Caption = 'Return Install Trip'
        DataBinding.DataField = 'ReturnTrip'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 2
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 10
        Top = 163
        Caption = 'Integrated App Panel Measure'
        DataBinding.DataField = 'AppliancePanelMeasure'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 3
      end
      object cxDBCheckBox3: TcxDBCheckBox
        Left = 233
        Top = 35
        Caption = 'App Panels Installed (On-Site)'
        DataBinding.DataField = 'AppliancePanelInstall'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 4
      end
      object cxDBCheckBox4: TcxDBCheckBox
        Left = 254
        Top = 77
        Caption = 'Install on Finished Flooring'
        DataBinding.DataField = 'InstallFinishedFloor'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 5
      end
      object cxDBCheckBox5: TcxDBCheckBox
        Left = 265
        Top = 120
        Caption = 'Trash Pick-Up Requested'
        DataBinding.DataField = 'TrashPickUpRequest'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 6
      end
      object cxDBCheckBox6: TcxDBCheckBox
        Left = 315
        Top = 163
        Caption = 'Farmhouse Sink'
        DataBinding.DataField = 'FarmSink'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 7
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 923
      Height = 200
      Align = alClient
      Buttons = []
      Caption = 'Job Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 915
        Height = 169
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          DataController.KeyFieldNames = 'ID'
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmcontacts.styOddRow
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
            Width = 110
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 211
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
            Width = 120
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
  end
  object pnlDates: TJvCaptionPanel [3]
    Left = 0
    Top = 537
    Width = 1382
    Height = 284
    Align = alClient
    Buttons = []
    Caption = 'Date Change Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    DesignSize = (
      1376
      278)
    object pnlSiteReady: TPanel
      Left = 1
      Top = 24
      Width = 1374
      Height = 23
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object cbCalc: TcxCheckBox
        Left = 13
        Top = 0
        Caption = 'Calculate From Site Ready'
        Style.TransparentBorder = False
        TabOrder = 0
        Transparent = True
      end
    end
    object cxGrid1: TcxGrid
      Left = 13
      Top = 45
      Width = 1343
      Height = 229
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 1
      object gvMasterChangeLog: TcxGridDBTableView
        OnKeyDown = gvMasterChangeLogKeyDown
        OnMouseDown = gvMasterChangeLogMouseDown
        FilterBox.CustomizeDialog = False
        OnCanFocusRecord = gvMasterChangeLogCanFocusRecord
        OnEditing = gvMasterChangeLogEditing
        OnEditKeyDown = gvMasterChangeLogEditKeyDown
        DataController.DataSource = frmInstallSchedule.dsMasterHistory
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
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
        Styles.ContentOdd = dmcontacts.styOddRow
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
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvMasterChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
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
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvMasterChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object gvMasterChangeLogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Delivery/Install'
            'Delivery Only'
            'Will Call')
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvMasterChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnValidate = gvMasterChangeLogSiteReadyPropertiesValidate
          OnGetDataText = gvMasterChangeLogSiteReadyGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogMfgStartPropertiesValidate
          OnGetDataText = gvMasterChangeLogMfgStartGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogCommittedDeliveryPropertiesValidate
          OnGetDataText = gvMasterChangeLogCommittedDeliveryGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = gvMasterChangeLogPlannedInstallPropertiesValidate
          OnGetDataText = gvMasterChangeLogPlannedInstallGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMasterChangeLogComment: TcxGridDBColumn
          Caption = 'Date Change Comments'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 462
        end
        object gvMasterChangeLogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridLevel3: TcxGridLevel
        GridView = gvMasterChangeLog
      end
    end
  end
  object pnlTop: TPanel [4]
    Left = 0
    Top = 41
    Width = 1382
    Height = 294
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object pnlScheduling: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 897
      Height = 220
      Align = alLeft
      Buttons = []
      Caption = 'Job Information'
      CaptionColor = clHighlight
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Verdana'
      CaptionFont.Style = [fsBold]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      OutlookLook = True
      ParentFont = False
      Resizable = False
      TabOrder = 0
      object Label10: TLabel
        Left = 4
        Top = 74
        Width = 62
        Height = 13
        Caption = 'Site Ready'
        Transparent = True
      end
      object Label11: TLabel
        Left = 319
        Top = 74
        Width = 52
        Height = 13
        Caption = 'Mfg Start'
        Transparent = True
      end
      object Label12: TLabel
        Left = 311
        Top = 93
        Width = 63
        Height = 26
        Alignment = taRightJustify
        Caption = 'Committed Delivery'
        Transparent = True
        WordWrap = True
      end
      object Label13: TLabel
        Left = 659
        Top = 51
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Install'
        Transparent = True
        WordWrap = True
      end
      object Label14: TLabel
        Left = 26
        Top = 99
        Width = 36
        Height = 13
        Caption = 'Driver'
        Transparent = True
      end
      object Label15: TLabel
        Left = 295
        Top = 124
        Width = 79
        Height = 13
        Caption = 'Delivery Date'
        Transparent = True
      end
      object Label16: TLabel
        Left = 490
        Top = 75
        Width = 204
        Height = 13
        Alignment = taRightJustify
        Caption = 'Install Complete / Install Scorecard'
        Transparent = True
      end
      object Label17: TLabel
        Left = 27
        Top = 124
        Width = 39
        Height = 13
        Caption = 'Region'
        Transparent = True
      end
      object Label18: TLabel
        Left = 625
        Top = 99
        Width = 69
        Height = 13
        Caption = 'Install Crew'
        Transparent = True
      end
      object Label19: TLabel
        Left = 4
        Top = 150
        Width = 62
        Height = 13
        Caption = 'Comments'
        Transparent = True
      end
      object Label20: TLabel
        Left = 312
        Top = 150
        Width = 62
        Height = 26
        Alignment = taRightJustify
        Caption = 'Delivery Comments'
        Transparent = True
        WordWrap = True
      end
      object Label21: TLabel
        Left = 632
        Top = 150
        Width = 62
        Height = 26
        Alignment = taRightJustify
        Caption = 'Install Comments'
        Transparent = True
        WordWrap = True
      end
      object Label22: TLabel
        Left = 502
        Top = 117
        Width = 40
        Height = 26
        Alignment = taRightJustify
        Caption = 'LF Size Final'
        Transparent = True
        WordWrap = True
      end
      object Label23: TLabel
        Left = 304
        Top = 50
        Width = 70
        Height = 13
        Caption = 'Job Location'
        Transparent = True
      end
      object Label24: TLabel
        Left = 318
        Top = 26
        Width = 56
        Height = 13
        Caption = 'Job Name'
        Transparent = True
      end
      object Label25: TLabel
        Left = 195
        Top = 26
        Width = 57
        Height = 13
        Caption = 'Sales Rep'
        Transparent = True
      end
      object Label26: TLabel
        Left = 131
        Top = 26
        Width = 23
        Height = 13
        Caption = 'Part'
        Transparent = True
      end
      object Label27: TLabel
        Left = 34
        Top = 26
        Width = 32
        Height = 13
        Caption = 'Job #'
        Transparent = True
      end
      object Label28: TLabel
        Left = 5
        Top = 50
        Width = 61
        Height = 13
        Caption = 'Contractor'
        Transparent = True
      end
      object Label4: TLabel
        Left = 712
        Top = 30
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Planned'
        Transparent = True
        WordWrap = True
      end
      object Label5: TLabel
        Left = 813
        Top = 30
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Actual'
        Transparent = True
        WordWrap = True
      end
      object Label6: TLabel
        Left = 625
        Top = 125
        Width = 68
        Height = 13
        Caption = 'Assigned To'
        Transparent = True
      end
      object edPlannedInstallDate: TcxDBDateEdit
        Left = 700
        Top = 47
        DataBinding.DataField = 'planned_install_date'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnEditValueChanged = edPlannedInstallDatePropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 15
        OnEditing = edPlannedInstallDateEditing
        Width = 87
      end
      object memoComments: TcxDBMemo
        Left = 72
        Top = 147
        DataBinding.DataField = 'comments'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = memoCommentsPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 7
        Height = 60
        Width = 211
      end
      object memoDelivery: TcxDBMemo
        Left = 380
        Top = 147
        DataBinding.DataField = 'delivery_comments'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = memoDeliveryPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 14
        Height = 60
        Width = 214
      end
      object memoInstallComments: TcxDBMemo
        Left = 700
        Top = 147
        DataBinding.DataField = 'InstallComments'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = memoInstallCommentsPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 21
        Height = 60
        Width = 181
      end
      object edDriver: TcxDBTextEdit
        Left = 72
        Top = 96
        DataBinding.DataField = 'Driver'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.OnEditValueChanged = edDriverPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.Color = clWindow
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.BorderStyle = ebsSingle
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        StyleReadOnly.LookAndFeel.Kind = lfUltraFlat
        TabOrder = 5
        Width = 100
      end
      object edShipped: TcxDBDateEdit
        Left = 380
        Top = 121
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.OnEditValueChanged = edShippedPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 12
        Width = 100
      end
      object edSiteReady: TcxDBDateEdit
        Left = 72
        Top = 71
        DataBinding.DataField = 'Site_Ready_Date'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 4
        Width = 100
      end
      object edCommittedDelivery: TcxDBDateEdit
        Left = 380
        Top = 96
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 11
        Width = 100
      end
      object edCommCabInst: TcxDBDateEdit
        Left = 700
        Top = 71
        DataBinding.DataField = 'Committed_CabInstall'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnEditValueChanged = edCommCabInstPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 17
        Width = 87
      end
      object edInstallCrew: TcxDBComboBox
        Left = 700
        Top = 95
        DataBinding.DataField = 'InstallCrew'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 19
        OnEnter = edInstallCrewEnter
        Width = 125
      end
      object edRegion: TcxDBTextEdit
        Left = 72
        Top = 121
        DataBinding.DataField = 'Region'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.OnEditValueChanged = edRegionPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 6
        Width = 100
      end
      object edMfgStart: TcxDBDateEdit
        Left = 380
        Top = 71
        DataBinding.DataField = 'Mfg_Start'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 10
        Width = 100
      end
      object edJobName: TcxDBTextEdit
        Left = 380
        Top = 23
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 8
        Width = 214
      end
      object edJobLocation: TcxDBTextEdit
        Left = 380
        Top = 47
        TabStop = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 9
        Width = 214
      end
      object edLFSizeFinal: TcxDBTextEdit
        Left = 548
        Top = 121
        TabStop = False
        DataBinding.DataField = 'LF_Size_Final'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 13
        Width = 46
      end
      object edContractor: TcxDBTextEdit
        Left = 72
        Top = 47
        TabStop = False
        DataBinding.DataField = 'Contractor'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 211
      end
      object edJobnum: TcxDBTextEdit
        Left = 72
        Top = 23
        TabStop = False
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Width = 54
      end
      object edPart: TcxDBTextEdit
        Left = 155
        Top = 23
        TabStop = False
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Width = 36
      end
      object edSalesRep: TcxDBTextEdit
        Left = 253
        Top = 23
        TabStop = False
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Width = 30
      end
      object edtInstallStartDate: TcxDBDateEdit
        Left = 794
        Top = 47
        DataBinding.DataField = 'InstallStartDate'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnEditValueChanged = edPlannedInstallDatePropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 16
        Width = 87
      end
      object edtInstallScorecardDate: TcxDBDateEdit
        Left = 794
        Top = 71
        DataBinding.DataField = 'InstallScorecardDate'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnEditValueChanged = edCommCabInstPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 18
        Width = 87
      end
      object edAssignedTo: TcxDBComboBox
        Left = 700
        Top = 121
        DataBinding.DataField = 'svc_CompletedBy'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.DropDownListStyle = lsFixedList
        Properties.OnEditValueChanged = edInstallCrewPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 20
        OnEnter = edAssignedToEnter
        Width = 125
      end
    end
    object pnlProductLineSummary: TJvCaptionPanel
      Left = 897
      Top = 0
      Width = 485
      Height = 220
      Align = alClient
      Buttons = []
      Caption = 'Product Line Summary'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdPLSummary: TcxGrid
        Left = -1
        Top = 21
        Width = 474
        Height = 192
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          DataController.DataSource = dsProductLineSummary
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideSelection = True
          OptionsSelection.InvertSelect = False
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPLSummaryJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 115
          end
          object tvPLSummaryJobNum: TcxGridDBColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNumPart'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Commit Delv.'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvPLSummaryPlannedInstallDate: TcxGridDBColumn
            Caption = 'Planned Install'
            DataBinding.FieldName = 'PlannedInstallDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
    object pnlSiteInspect: TJvCaptionPanel
      Left = 0
      Top = 220
      Width = 1382
      Height = 74
      Align = alBottom
      Buttons = []
      Caption = 'Site Inspection'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object Label1: TLabel
        Left = 17
        Top = 33
        Width = 99
        Height = 13
        Caption = 'Site Inspect Date'
        Transparent = True
      end
      object Label2: TLabel
        Left = 388
        Top = 33
        Width = 87
        Height = 13
        Caption = 'Site Inspect By'
        Transparent = True
      end
      object Label3: TLabel
        Left = 824
        Top = 33
        Width = 104
        Height = 13
        Caption = 'Site Inspect Notes'
        Transparent = True
      end
      object edSiteInspectDate: TcxDBDateEdit
        Left = 122
        Top = 30
        DataBinding.DataField = 'Site_Inspect_Date'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.DateButtons = [btnClear, btnToday]
        Properties.OnEditValueChanged = edShippedPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 0
        Width = 130
      end
      object cbSiteInspectBy: TcxDBLookupComboBox
        Left = 481
        Top = 30
        DataBinding.DataField = 'Site_Inspect_By'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.KeyFieldNames = 'EmployeeName'
        Properties.ListColumns = <
          item
            FieldName = 'EmployeeName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = frmInstallSchedule.dsAddEmp
        TabOrder = 1
        Width = 214
      end
      object mSiteInspectNotes: TcxDBMemo
        Left = 934
        Top = 22
        DataBinding.DataField = 'Site_Inspect_Notes'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = memoInstallCommentsPropertiesEditValueChanged
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 2
        Height = 43
        Width = 334
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 620
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 652
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 588
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 500
    Top = 0
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 534
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 230
      PrinterPage.GrayShading = True
      PrinterPage.Header = 170
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 280
      PrinterPage.Margins.Right = 170
      PrinterPage.Margins.Top = 440
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.Background.BkColor = clBlack
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.Font.Charset = ANSI_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Verdana'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.Background.BkColor = clBlack
      PrinterPage.PageHeader.Background.Brush.Color = clBlack
      PrinterPage.PageHeader.Background.Mode = bmBrushBitmap
      PrinterPage.PageHeader.Background.Picture.Data = {
        36400000424D3640000000000000360000002800000040000000400000000100
        20000000000000400000000000000000000000000000000000006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC0066CCCC009999FF006699
        CC006699CC006699CC006699CC006699CC0066CCFF009999CC006699CC006699
        CC0099CCCC006699FF009999CC006699CC006699CC006699CC006699FF006699
        CC0099CCCC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC009999CC006699CC006699CC0099CCCC006699FF0099CCCC006699CC0099CC
        FF006699CC006699CC006699CC006666CC00339999006666CC006699CC006666
        CC003366CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC009999FF0099CC
        FF0099CCFF0099CCCC006699FF0066CCCC006699CC006666CC00336699003366
        99003366990033669900336699003366990033669900336699003366CC003366
        9900336699003366990033669900336699003366990033669900336666003333
        990033669900333399003366990033669900336699006666CC003399CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699FF006699
        CC0099CCCC0066CCFF009999CC0066CCFF009999CC006699FF0066CCCC006699
        CC0099CCFF006699CC006699CC006699CC006699CC006699FF006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC00336699003366
        9900336699003366CC0066669900336699006666CC0033669900336699006699
        99003366CC00666699003399CC00666699003366990066669900669999006666
        CC00336699006699CC006699CC006699CC006666CC006699CC003366CC006699
        CC0033669900336699006699CC00336699006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC00669999006699
        CC006699CC006666CC00339999006666CC006699CC0066CCCC009999CC0099CC
        FF006699CC0066CCCC006699CC0099CCFF0066CCCC006699CC009999FF0066CC
        CC009999FF0066CCCC009999FF006699CC0099CCFF006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC0066CCCC009999FF006699
        CC0066CCCC006699CC006699CC0066CCFF006699CC006699CC0066CCFF006699
        CC0099CCCC006699CC006699CC009999CC0066CCCC006699CC006699CC006699
        CC009999FF0066CCCC006699CC006699FF009999CC006699CC006699CC006699
        CC006699CC003366CC006699CC00666699003399CC00666699003366CC003366
        9900336699003333990033669900336699003366990033339900336699003366
        9900336699006666CC0033669900336699006666CC0033669900339999003366
        99003366990033669900336699003366990033669900336699006699CC006699
        CC0066CCCC006699CC009999FF0066CCCC006699CC009999FF0066CCCC006699
        CC006699CC006699FF006699CC009999CC006699FF006699CC006699CC006699
        CC006699FF006699CC0066CCFF006699CC006699FF0099CCCC006699FF009999
        CC0066CCCC006699FF0099CCCC006699CC0066CCCC006699FF0099CCCC006699
        CC006699CC0099CCCC006699CC006699CC006699CC006699CC006699CC0066CC
        CC009999CC0066CCFF006699CC003366CC006699CC006699CC003399CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC003366CC006699CC0099CCFF006699
        CC0099CCFF006699FF0066CCCC006699FF0099CCCC0099CCFF006699CC006699
        CC0099CCCC006699CC006699CC0066CCCC006699FF0099CCCC006699FF009999
        CC0066CCCC009999CC006699CC006699CC006699CC006699CC006699CC0066CC
        CC009999FF006699CC006699CC009999FF006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699FF0099CCCC006699CC0099CCCC006699CC006699CC009999FF006699
        CC006699CC006699CC006699CC006699FF006699CC0066CCCC009999FF006699
        CC006699CC006699FF0066CCCC006699CC0099CCFF006699CC00336699006666
        CC0033669900666699003366990066669900336699006666CC006699CC006699
        CC006699CC006699CC006699CC006699CC006666990033669900336699003366
        990033669900336699003366CC00669999006699CC006699CC006699CC006699
        FF006699CC006699CC006699CC006699CC0066CCCC009999FF006699CC0066CC
        FF006699FF006699CC006699CC006699FF0099CCCC006699FF0066CCFF006699
        CC0099CCCC006699CC006699CC006699FF0066CCCC009999FF0066CCCC006699
        CC009999FF0066CCCC006699CC006699CC006699CC006699CC006699CC006699
        FF0066CCCC009999CC006699CC006699CC006699CC006699CC00336699003366
        9900336699003366990033669900336699003366990033669900336699006666
        CC003399CC00666699003366CC00666699003399CC0066669900339999003366
        99006666CC006699CC006699CC003366CC006699CC0033669900666699003366
        99006666990033669900336699003366CC003366990033669900336699006666
        990066999900336699003399CC00666699003366990066669900336699006699
        CC00336699003366CC006699CC00336699006666CC00339999006666CC003399
        9900336699006666CC00339999003366CC00669999003366CC00666699003366
        CC00666699003366CC003399CC006699CC00336699006699CC0099CCFF0066CC
        CC006699FF0099CCFF006699CC0099CCFF006699CC0099CCFF006699CC0066CC
        CC009999CC006699CC006699CC006699CC006699CC006699CC006666CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC003399CC006699CC006699CC006699CC006666CC006699CC006699CC003366
        9900336699003366CC00666699003366CC003366990033669900336699003366
        99006666CC0033669900336699003366990033669900336699003366CC006699
        CC00336699006699CC006699CC006666CC003366990033669900336699003366
        99003366990033669900336699003366CC0033669900336699006699CC009999
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC0066CCFF006699CC006699CC006699FF006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC0066CC
        FF009999CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC0066CCFF006699CC006699FF0099CCCC006699FF006699CC006699
        CC006699CC006699FF006699CC006699CC006699CC0066CCFF006699CC0066CC
        CC0066CCFF009999CC006699CC006699CC006699CC006699CC0066CCFF006699
        CC006699CC0066CCCC009999CC006699FF0066CCCC006699FF006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC0066CCCC006699FF0099CC
        CC006699FF0066CCCC009999FF006699CC0066CCCC009999FF006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC0099CC
        FF006699CC006699CC009999CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006666CC006699
        CC006699CC003366CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC0099CCCC006699FF0066CCCC009999CC0066CC
        FF009999CC006699CC0066CCCC006699CC006699CC0066CCFF006699CC006699
        CC0066CCCC009999FF0066CCCC006699CC0066CCFF006699CC0099CCCC009999
        FF0099CCCC006699CC009999FF0066CCFF0099CCCC006699FF0099CCCC0066CC
        FF0099CCCC0099CCFF006699CC0099CCFF0066CCCC006699FF0099CCCC006699
        FF006699CC006699CC006699CC006699FF006699CC006699CC006699CC0066CC
        CC009999FF0066CCCC006699CC006699CC006699CC006699CC006699FF0099CC
        CC006699FF006699CC0099CCCC006699FF0099CCCC006699FF0099CCCC006699
        FF0099CCFF0099CCCC0099CCFF006699FF0099CCCC006699FF006699CC006699
        CC0066CCCC006699FF0099CCCC006699FF0099CCFF006699CC006699CC006699
        FF006699CC006699CC006699FF006699CC006699CC009999FF0066CCCC006699
        FF006699CC0066CCFF006699CC0099CCCC006699CC006699CC006699CC009999
        CC006699FF006699CC0066CCFF006699CC006699CC006699FF006699CC006699
        CC006699CC006699CC006666CC003399CC006699CC006699CC006699CC0099CC
        FF006699CC0099CCFF006699FF0099CCCC006699CC0099CCFF006699CC0066CC
        FF006699CC009999CC0066CCFF009999CC0066CCFF009999CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC009999CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699FF006699CC009999CC0066CCFF006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC0066CCCC006699CC006699CC006699CC006699FF006699CC0099CC
        FF006699CC0099CCCC006699CC006699CC0099CCFF006699CC006699CC006699
        CC006699CC006699FF006699CC006699CC0066CCCC006699CC0099CCCC006699
        CC0066CCFF006699CC0099CCFF006699CC0099CCFF006699CC0066CCFF009999
        CC006699FF006699CC0066CCFF006699CC0099CCFF0099CCFF0099CCCC0099CC
        FF0066CCCC009999FF006699CC0066CCCC009999CC0066CCFF006699CC0099CC
        FF006699FF0099CCCC006699FF0099CCCC0099CCFF0066CCCC009999FF0066CC
        CC0099CCFF006699CC0099CCFF009999CC0099CCFF0066CCCC009999FF0066CC
        CC006699CC006699FF0099CCCC0099CCFF0099CCCC006699CC006699CC006699
        CC006666CC003399CC006699CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699FF006699CC006666CC003399CC006666
        CC006699CC006699CC006699CC006699FF006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699FF006699CC006699
        FF009999CC0066CCCC006699CC006699FF006699CC006699CC0099CCCC006699
        CC006699CC0066CCCC006699FF0099CCCC006699FF0099CCCC006699CC0066CC
        FF009999CC006699FF0066CCCC006699FF006699CC009999FF0066CCCC006699
        FF0099CCCC006699FF006699CC006699CC006699FF0066CCCC003366CC003366
        99003399CC006666CC003366CC006699CC006699CC006699CC003399CC006666
        CC006699CC003399CC006699CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC003366CC006699CC006699CC006699CC006699CC003366CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699FF006699CC006699
        CC006699CC0066CCCC006699CC0099CCCC006699CC0066CCCC006699CC006699
        CC006699CC0066CCCC006699FF0066CCCC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        FF006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        FF006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC003366CC006699CC003366CC006666CC003399CC006699CC006699CC006699
        CC006699CC006666CC006699CC003399CC006666CC006699CC006699CC006699
        CC006699CC006699CC006666CC006699CC006699CC006699CC006699FF0099CC
        CC006699FF006699CC0099CCFF006699CC006699FF006699CC006699CC006699
        FF006699CC009999CC006699CC006699CC006699CC006699FF006699CC006699
        CC006699FF006699CC006699CC006699CC006699CC009999FF006699CC006699
        CC006699CC006699CC006699CC006699FF006699CC006699CC006699CC0066CC
        FF006699CC0066CCFF006699CC006699FF006699CC006699CC006699CC006699
        CC006699FF006699CC006699CC006699CC006699CC006699CC003366CC006699
        CC006666CC003399CC006666CC006699CC006699CC003366CC006699CC003366
        CC006666CC003399CC006699CC003366CC006699CC003366CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC0066CCFF006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC0066CC
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC009999
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC0066CC
        CC006699CC0066CCCC006699FF006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC0066CCCC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC003366CC006699CC006699CC003399
        CC006666CC003399CC006666CC006699CC006699CC003366CC006699CC003366
        99006699CC003366CC00669999006699CC003366CC006699CC003366CC006666
        99003366CC006699CC003366CC00666699003399CC006666CC003399CC003366
        CC00666699003399CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699FF009999CC006699CC006699CC0066CCCC006699FF0066CCCC006699
        FF006699CC0066CCFF009999CC006699FF006699CC006699CC006666CC003399
        CC006666CC003366CC003366CC00666699003399CC006666CC003399CC006666
        CC006699CC006699CC006699CC006699CC003366CC006699CC003366CC006699
        CC003399CC003366CC003366CC003366CC006699CC003366CC00336699003366
        CC003366CC006699CC006699CC003366CC006699CC006699CC006699CC006666
        CC003399CC006666CC006699CC006666CC00336699003366CC00336699003399
        CC003366CC0066669900339999006699CC003399CC006666CC006699CC006699
        CC0099CCCC006699FF0099CCCC006699FF0099CCCC006699CC006699CC0099CC
        CC006699CC006699CC0066CCCC006699CC006699CC006699CC003399CC006666
        CC006699CC006699CC006699CC006699CC006699FF006699CC006699CC006699
        CC006699CC006699FF006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006666CC006699CC006699CC006699CC006699CC006699CC003366
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC003399CC006666CC006699CC006699CC006666
        CC00669999003366CC006666CC003366CC0066669900336699003366CC003366
        99003366CC00336699003399CC0033669900336699006666CC003399CC003366
        CC00336699003366CC00336699003366CC006699CC006699CC006699CC006699
        CC006699CC006699CC0066CCCC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699FF006699CC006699CC006699CC006699FF006699CC006699CC006699
        CC006699CC006699CC006699CC006699FF006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC003399
        CC006699CC006699CC003399CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006666CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC003366CC006699CC003399CC006666CC006699CC006699
        CC006699CC006699CC006699FF009999CC006699FF006699CC006699FF006699
        CC006699CC006699CC006699CC0066CCFF006699CC006699FF0099CCCC006699
        CC006699CC0066CCCC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699FF006699CC006699
        CC006699FF006699CC006699CC006699CC006699CC006699CC006699CC009999
        FF006699CC006699CC006699CC006699CC009999CC0066CCFF006699CC006699
        CC006699CC0066CCCC006699FF006699CC006699FF006699CC006699CC006699
        CC0066CCFF009999CC0066CCFF006699CC006699CC006699CC006699CC003366
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006666CC003366990033669900336699003366CC003366
        99006699CC00336699006699CC006666CC00669999006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC0066CCFF009999CC0066CCFF006699CC0066CC
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC0066CCCC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC003366CC006666
        99003366CC003366990033669900336699003333990033669900336699003366
        CC006666CC00336699003366CC0033669900336699006666CC00336699006666
        CC00336699003366CC003366CC003399CC006666CC003399CC006666CC003366
        CC006666CC003399CC006666CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC003399CC006699CC003366
        CC006699CC006699CC006699CC003366CC006699CC003399CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699FF006699CC003366CC003366
        99006699CC006699CC006666CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006666CC003399CC00666699003399CC006666CC003399
        CC006666CC003366CC006699CC003366CC006699CC006699CC003399CC006666
        CC006699CC003399CC006666CC00336699003366CC00339999003366CC006666
        CC003399CC006699CC003399CC00666699003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC009999CC006699CC006699
        CC006699CC006699CC006699FF006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699FF006699
        CC006699CC006699CC006699CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC003399CC006666CC006699CC006699
        CC006699CC006699CC006699CC003366CC00669999003366CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699FF006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        FF006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC0066CCCC009999CC006699CC006699CC0066CC
        FF009999CC006699CC0066CCFF006699CC0066CCFF006699CC009999CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC0066CCCC006699CC006699CC006699CC006699FF0066CCCC006699CC006699
        CC006699CC006699CC006699FF006699CC0099CCCC006699CC0066CCCC009999
        FF0066CCCC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC0066CCFF006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC0099CCCC006699CC0066CCFF009999
        CC006699CC0066CCFF009999CC006699CC006699FF0066CCCC006699FF009999
        CC006699CC0066CCFF006699CC009999CC006699CC006699CC0066CCCC006699
        FF006699CC0066CCFF006699CC006699FF006699CC006699CC0066CCFF006699
        CC006699CC006699FF006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC003399CC00666699006699CC003366CC006666CC006699CC003366
        99006699CC006666CC00669999003366CC006699CC00669999006666CC003399
        99006666CC00339999006666CC00669999006666CC006699CC00339999006666
        CC003399CC00666699003366CC006699CC003366CC0066669900336699006699
        CC003399CC00666699003366CC006699CC00669999006666CC00339999006699
        CC006699CC006699CC006699CC0066CCCC006699CC0099CCCC006699FF006699
        CC0099CCCC006699CC006699CC0066CCCC009999CC0066CCCC006699CC009999
        CC0066CCCC009999CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006666CC003366CC0033669900336699003366CC00336699003366
        CC006666CC003399CC006699CC003366CC006699CC003366CC006699CC003366
        CC006666CC003399CC006666CC003366CC00336699003399CC006666CC003366
        CC006699CC006666CC003399CC00666699003366CC003366CC00336699003366
        CC006666CC006699CC00336699006699CC006666CC003399CC006666CC006699
        CC006699CC00336699006666CC003366CC006666CC003366CC00336699003366
        9900336699006666CC003399CC00666699003399CC006666CC00336699003366
        CC003399CC003366CC006699CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006666CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC00336699006699CC006699
        CC006699CC006699CC006699CC003399CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        FF006699CC006699CC006699FF006699CC006699CC006699FF006699CC006699
        CC006699CC006699CC006699CC009999CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC009999FF0066CCCC006699CC0066CCFF006699CC006699CC006699CC006699
        FF006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC0066CCFF006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC0099CCCC006699CC006699CC006699
        CC0066CCCC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC009999CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699FF006699CC006699CC006699CC006699
        FF009999CC006699FF006699CC006699CC006699CC006699CC006699CC006666
        99006699CC006699CC006699CC006666CC003399CC00669999006699CC006699
        CC006699CC006699CC00669999003366CC006699CC006699CC006699CC006699
        CC006666CC006699CC00669999006699CC006699CC006666CC006699CC006699
        CC006699CC003366CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC003399
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC0066CCCC006699CC006699CC0099CCCC006699CC006699CC003366CC006699
        CC003366CC00336699003399CC006666CC006699CC006666CC003399CC006666
        CC003399CC006666CC003366CC006699CC006666CC006699CC006666CC006666
        CC003399CC006666CC003366CC003399CC00336699003366CC006699CC003366
        99006699CC00669999003366CC00336699003366990033669900336699003366
        CC006699CC003366CC006699CC006699CC006666CC003399CC006666CC006699
        CC003366CC00666699003399CC006699CC006699CC006699CC006699CC006666
        CC006699CC006699CC00336699006699CC006699CC006699CC006699CC003366
        99006666CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006666CC006699CC006699CC006699CC006699CC006699CC006666
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006666CC006699CC006666CC006699CC003399
        CC006666CC003366CC006699CC003366CC006699CC003366CC006699CC006666
        CC006699CC006699CC006666CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006666CC003399CC006666CC006699CC006699
        CC003399CC006666CC006699CC003399CC00666699003366CC006699CC006699
        CC006699CC003399CC006666CC006699CC003366CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699FF006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC003399
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699FF006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC0066CCCC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC0066CCCC009999FF006699
        CC006699CC006699CC006699CC006699FF006699CC006699CC006699CC006699
        FF006699CC006699CC006699CC006699CC006699FF006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC0066CCCC006699
        CC006699CC006699CC006699CC006699CC006699FF006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC009999CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC009999
        CC006699CC0066CCFF006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC00666699006699CC006666CC003399CC006666CC006699CC006666
        CC00669999006666CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC0066CCFF006699CC0066CCCC006699CC003366CC003399
        99006666CC00336699003399CC00336699003366CC00336699006666CC003366
        990033669900666699003366CC00669999006666CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC00669999006699CC006699CC006699CC006699
        CC006699CC006699CC003399CC006699CC00669999006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC003399CC00666699006699
        CC006699CC006699CC00336699006666CC00336699006666CC00666699003366
        CC00336699006666CC00336699003366CC00666699003366CC00336699006699
        CC003366CC006699CC006699CC003366CC00669999003366CC00336699003366
        CC003366990033669900669999003366CC0066669900336699006699CC003399
        CC006666CC003399CC006699CC006666CC006699CC006699CC00336699006699
        CC003399CC006666CC00669999006666CC006699CC006699CC006699CC006666
        99006699CC00336699006666CC00666699006699CC00336699006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006666CC003399CC006666
        CC00336699006666CC006699CC006699CC003399CC006699CC006699CC006699
        CC006699CC003399CC006699CC006699CC003399CC006699CC006666CC006699
        CC00336699006666CC003399CC00666699003366CC006699CC00669999003399
        CC006699CC006699CC003366CC006699CC003399CC006666CC00336699003366
        99006699CC006666CC00339999006699CC006666CC00339999006666CC003399
        99006666CC00669999003399CC0033669900666699003399CC006666CC006699
        CC006699CC006699CC00339999006699CC006699CC006699CC006699CC006666
        CC003399990066669900339999006666CC00336699006699CC006699CC006699
        CC006699CC003399CC006699CC006666CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006666CC006699CC006699CC00669999003366
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006666CC006699CC006699CC006699CC006699CC006699CC006666CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006666
        CC006699CC003366CC006699CC006699CC003366CC0066669900339999003366
        9900336699006699CC006666CC00669999003366CC00336699006699CC003366
        99006699CC006666CC006699CC006699CC006699CC006699CC006699CC003399
        CC006699CC006666CC006699CC006699CC006699CC006699CC006666CC006699
        CC003366CC006699CC006666CC003399CC006699CC006666CC003399CC006699
        CC006699CC003366CC00666699003399CC00666699006699CC003399CC006666
        CC00339999006699CC003366CC006699CC006666CC00339999006666CC003399
        99006666CC00336699003366CC0033669900336699003366CC00339999006666
        CC00339999006666CC003366990066669900336699006699CC006666CC006666
        99003399CC00669999003366CC003399CC00666699006699CC00666699003399
        CC00669999003366CC006699CC003399CC006699CC006699CC006666CC006699
        CC006699CC006699CC006699CC003399CC006699CC006699CC006699CC003399
        CC00669999006666CC00339999006666CC00339999006666CC006699CC006699
        99003366CC00669999006699CC006699CC006699CC003366CC00669999003366
        CC006699CC00666699003366CC00666699003399CC00666699003366CC006699
        CC006699CC006699CC006699CC006699CC006666CC00669999006666CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC00669999003399
        CC006699CC006666CC00669999006666CC006699CC003399CC006699CC006666
        CC006699CC006699CC006699CC006666CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006666
        CC006699CC003399CC006666CC006699CC006699CC003399CC006666CC006699
        CC006699CC006666CC003399CC006666CC003399CC006666CC006699CC006699
        CC006666CC003399CC006699CC006666CC006699CC006699CC006699CC006699
        CC006666CC006699CC003366CC00669999003399CC006699CC006699CC006666
        99003366CC00669999003366CC00336699006666CC003399CC006666CC006699
        CC00669999003399CC006699CC006699CC006699CC006666CC006699CC003399
        CC006699CC006699CC006699CC006699CC006699CC003366CC006699CC006699
        CC006699CC006699CC003399CC006666CC006699CC006699CC003399CC006699
        CC006699CC006699CC006699CC003399CC006666CC006699CC006699CC006666
        CC003399CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006666CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006666CC006699CC006666CC006699CC006699CC006699CC006699CC006699
        CC006699CC003399CC006666CC003399CC006699CC006699CC006699CC003399
        CC006699CC006666CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC009999CC006699CC006699CC006699
        CC006699CC006699CC006699CC00336699006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC00669999006699CC006666CC00669999006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC003399CC006699CC006699CC006699CC006699CC00666699003366
        CC00336699006666CC006699CC006699CC006699CC0033999900336699003366
        9900666699003366CC0033669900336699003366990033669900336699003366
        CC0033669900666699006699CC003399CC006666990033669900336699003366
        99003366990033669900669999003366CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006666CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC003399CC006666
        99003399CC00666699003399CC0066669900336699003366CC00666699003366
        CC00336699003366990033669900336699003366990033669900336699003366
        9900336699003366CC00336699006666CC0033669900336699006699CC003366
        99003366CC0033669900336699006666CC00339999006666CC006666CC003366
        CC00666699003366CC006699CC006666CC003399CC00666699003366CC006666
        99003399CC006666990033669900339999006666CC003366CC00666699003399
        CC00669999006699CC003366990033669900336699006666CC00336699006699
        CC006666CC00669999006699CC006699CC006699CC003366CC00666699003366
        CC00336699006666CC00339999006666CC00336699006666CC003399CC006666
        99006699CC003366CC006699CC006699CC003366CC006699CC006699CC006699
        CC006666CC003399CC00666699003399CC006666CC003399CC006666CC006699
        CC00669999006666CC003399CC00666699003366CC0033669900336699003366
        99003366990033669900336699006666990033999900666699006699CC003399
        CC00666699006699CC006699CC006666CC00339999006699CC00336699006699
        CC006666CC006699CC006699CC006699CC006666CC00339999003366CC003366
        99003399CC006666CC00339999006666CC00336699006699CC00336699003366
        99006666CC006699CC003366CC006666CC00339999006699CC006699CC003366
        99006699CC00666699003399CC00666699006699CC006699CC00336699006699
        CC0033669900666699003399CC0066669900339999006699CC00336699006699
        CC006699CC006699CC00669999006699CC00669999006699CC006699CC006699
        99006699CC006699CC006699CC006699CC006666CC006699CC006699CC006699
        99006699CC00336699006699CC006699CC006666CC006699CC00666699003399
        CC00666699003399CC0066669900336699006699CC00666699006699CC006699
        CC006666CC006699CC006699CC006699CC003399CC006666CC006699CC006699
        CC006699CC006699CC00339999006699CC003399CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006666CC006699CC006699
        CC006699CC006699CC006699CC006666CC006699CC006699CC006699CC006666
        CC006699CC006699CC006699CC00336699006699CC00339999006699CC006666
        CC006699CC006699CC006666CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006666
        CC00339999006666CC006699CC006666CC00669999006666CC006666CC003399
        99006666CC003399CC006666CC00339999003366CC00666699003366CC003399
        99006666CC00336699006666CC00339999003366CC0066999900336699006666
        CC00336699003399CC00336699006699CC003366CC00339999006666CC003399
        99003366CC00666699003366CC006699CC006666CC006699CC006666CC003399
        99006666CC0033669900339999003366990066669900336699003366CC006699
        99003366CC00666699003399CC006699CC003366CC006699CC00336699006699
        CC006699CC006699CC006699CC006699CC009999CC006699CC00336699003366
        CC006699CC00339999006666CC00336699003366CC00336699003399CC006666
        CC006699CC006699CC006666CC006699CC006699CC006699CC003366CC006666
        99003366CC0033669900336699003366CC00666699003366CC006699CC003366
        99006699CC006699CC006666CC00339999006666CC006699CC006666CC006699
        CC006666CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006666CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC00666699006699CC006699CC006699CC006699
        CC00336699003366CC00336699003366CC00336699003366CC006699CC006699
        CC006666CC006699CC003366CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC0066CCCC006699CC009999CC006699CC006699FF006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC0090A9AD006699CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC003366CC006699
        CC006699CC006699CC006699CC006699CC006699CC006699CC006699CC006699
        CC006699CC003399CC006666CC006699CC006699CC006699CC006699FF006699
        CC006699CC006699CC006699CC006699CC006699CC003366CC006699CC003366
        CC00336699006666CC00336699003366CC00666699003366CC003366CC006666
        CC006699CC006666CC006699CC006666CC006699CC006699CC006699CC006666
        CC006699CC006666CC006699CC006699CC006699CC006699CC006699CC006699
        CC006666CC003399CC00666699003366CC006699CC003366CC003366CC006666
        CC006699CC006666CC003399CC006666CC006699CC003366CC006699CC006699
        CC006666CC003366CC006699CC006699CC006699CC006699CC00}
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Install Schedule Data Entry Form')
      PrinterPage.PageHeader.Font.Charset = ANSI_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Verdana'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45489.471210231480000000
      ShrinkToPageWidth = True
      OptionsPagination.ControlDetails = False
      OptionsPagination.Controls = False
      OptionsTransparent.Graphics = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E310D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E320D0A7063745365637572
        655374617475734261720D0A}
      AggregatedReportLinks = {}
    end
  end
  object qryInstallServices: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'jobid'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM JobServices'
      'WHERE JobID = :jobid')
    Left = 324
    Top = 374
  end
  object dsInstallServices: TDataSource
    DataSet = qryInstallServices
    Left = 426
    Top = 374
  end
  object qryJobContacts: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort) AS'#13#10#9 +
      '(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE J' +
      'D.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.F' +
      'irst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email' +
      #13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS ' +
      'Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON' +
      ' LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9'FROM PCJobData ' +
      'JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Custo' +
      'merService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Designer'#39' AS ' +
      'RoleType'#13#10#9#9',5 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Le' +
      'ads_Contacts LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9'FROM P' +
      'CJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.R' +
      'ole_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD' +
      '.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9 +
      #9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS R' +
      'oleType'#13#10#9#9',8 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Lea' +
      'ds_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS Sort'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Own' +
      'er'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC' +
      '.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13 +
      #10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13 +
      #10#9#9',4 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 128
    Top = 420
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 128
    Top = 468
  end
  object updJobRole: TADOCommand
    Connection = dmInstallSchedule.dbMPCS
    Parameters = <>
    Left = 256
    Top = 447
  end
  object pmClearContacts: TPopupMenu
    Left = 368
    Top = 457
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object srProductLines: TcxStyleRepository
    Left = 1080
    Top = 144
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
    object styTile: TcxStyle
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
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLines;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 400451
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Left = 1008
    Top = 89
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 1008
    Top = 145
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 218
    Top = 670
  end
  object qryAssignedTo: TADOQuery
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      'FROM vCompletedBy '
      'ORDER BY svc_CompletedBy')
    Left = 308
    Top = 670
  end
end
