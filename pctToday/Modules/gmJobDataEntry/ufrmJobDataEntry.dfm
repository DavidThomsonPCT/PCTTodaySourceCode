inherited frmJobDataEntry: TfrmJobDataEntry
  Left = 462
  Top = 22
  BorderStyle = bsSingle
  Caption = 'Job Data Entry Form'
  ClientHeight = 995
  ClientWidth = 965
  StyleElements = [seFont, seClient, seBorder]
  OnMouseWheel = FormMouseWheel
  ExplicitWidth = 983
  ExplicitHeight = 1036
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 976
    Width = 965
    ExplicitTop = 976
    ExplicitWidth = 965
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 965
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmJobDataEntry.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object Separator1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'Separator1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Hint = 'Post all changes'
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Hint = 'Cancel Changes'
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object Separator3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'Separator3'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnClearForm: TToolButton
      Left = 94
      Top = 0
      Hint = 'Clear the form'
      Caption = 'Clear Form'
      ImageIndex = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnClearFormClick
    end
    object Separator4: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'Separator4'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnAddOn: TToolButton
      Left = 141
      Top = 0
      Hint = 'Create an Add-On'
      Caption = 'Add-On'
      Enabled = False
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = btnAddOnClick
    end
    object btnSplitJob: TToolButton
      Left = 180
      Top = 0
      Hint = 'Split this Job'
      Caption = 'Split Job'
      Enabled = False
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSplitJobClick
    end
    object btnContractChange: TToolButton
      Left = 219
      Top = 0
      Hint = 'Add a Contract Change'
      Caption = 'btnContractChange'
      Enabled = False
      ImageIndex = 6
      OnClick = btnContractChangeClick
    end
    object btnRepair: TToolButton
      Left = 258
      Top = 0
      Hint = 'Create -R file...'
      Caption = 'Repair'
      Enabled = False
      ImageIndex = 21
      OnClick = btnRepairClick
    end
    object btnLostJob: TToolButton
      Left = 297
      Top = 0
      Hint = 'View Lost Job Information'
      Caption = 'btnLostJob'
      ImageIndex = 9
      ParentShowHint = False
      ShowHint = True
      OnClick = btnLostJobClick
    end
    object Separator6: TToolButton
      Left = 336
      Top = 0
      Width = 8
      Caption = 'Separator6'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object btnEditMode: TToolButton
      Left = 344
      Top = 0
      Hint = 'Enter Edit Mode...'
      Caption = 'btnEditMode'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnEditModeClick
    end
    object btnAdminMode: TToolButton
      Left = 383
      Top = 0
      Hint = 'Enter Admin Mode'
      Caption = 'Silver Key'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnAdminModeClick
    end
    object btnGodMode: TToolButton
      Left = 422
      Top = 0
      Hint = 'Enter God Mode'
      Caption = 'Golden Key'
      ImageIndex = 5
      Visible = False
      OnClick = btnGodModeClick
    end
    object btnMargin: TToolButton
      Left = 461
      Top = 0
      Hint = 'Margin Reporting...'
      Caption = 'btnMargin'
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnMarginClick
    end
    object btnServices: TToolButton
      Left = 500
      Top = 0
      Hint = 'Order Services...'
      Caption = 'Services'
      ImageIndex = 13
      OnClick = btnServicesClick
    end
    object ToolButton2: TToolButton
      Left = 539
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 15
      Style = tbsSeparator
    end
    object btnNotifySalesRep: TToolButton
      Left = 547
      Top = 0
      Hint = 'Notify Sales Rep of Green Folder Complete...'
      Caption = 'Green Folder Notification'
      ImageIndex = 14
      OnClick = btnNotifySalesRepClick
    end
    object btnLinkRecord: TToolButton
      Left = 586
      Top = 0
      Hint = 'Link Job Lead'
      Caption = 'Link Job Lead'
      ImageIndex = 16
      OnClick = btnLinkRecordClick
    end
    object btnErrorReport: TToolButton
      Left = 625
      Top = 0
      Hint = 'Error Report'
      Caption = 'Error Report'
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      OnClick = btnErrorReportClick
    end
    object btnCSJob: TToolButton
      Left = 664
      Top = 0
      Hint = 'Create S Job...'
      Caption = 'btnCSJob'
      ImageIndex = 22
      OnClick = btnCSJobClick
    end
    object ToolButton4: TToolButton
      Left = 703
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 19
      Style = tbsSeparator
    end
    object ToolButton3: TToolButton
      Left = 711
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 20
      Style = tbsSeparator
    end
  end
  object pnlJobBack: TPanel [2]
    Left = 1
    Top = 38
    Width = 736
    Height = 938
    BorderWidth = 3
    BorderStyle = bsSingle
    TabOrder = 2
    object pnlBasicJobInfo: TJvCaptionPanel
      Left = 4
      Top = 4
      Width = 724
      Height = 205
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
      ParentShowHint = False
      Resizable = False
      ShowHint = True
      TabOrder = 0
      OnEnter = OnEnterPanel
      object lblLeadType: TLabel
        Left = 474
        Top = 72
        Width = 50
        Height = 13
        Caption = 'Lead Type'
      end
      object lblJobNum: TcxLabel
        Left = 36
        Top = 20
        Caption = 'Job #'
        FocusControl = edJobNum
        TabOrder = 18
      end
      object lblPart: TcxLabel
        Left = 44
        Top = 44
        Caption = 'Part'
        TabOrder = 19
      end
      object lblContractor: TcxLabel
        Left = 12
        Top = 70
        Caption = 'Contractor'
        TabOrder = 20
      end
      object lblJobName: TcxLabel
        Left = 17
        Top = 122
        Caption = 'Job Name'
        TabOrder = 21
      end
      object lblProjectType: TcxLabel
        Left = 3
        Top = 148
        Caption = 'Project Type'
        TabOrder = 22
      end
      object cbProjectType: TcxDBComboBox
        Left = 74
        Top = 148
        BeepOnEnter = False
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Additional'
          'Commercial'
          'Custom'
          'Infill'
          'Multi-Family'
          'Production'
          'Rebuild'
          'Remodel'
          'Samples')
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 5
        Visible = False
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object edJobName: TcxDBTextEdit
        Left = 74
        Top = 121
        BeepOnEnter = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        ParentFont = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 4
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cbContractor: TcxDBComboBox
        Left = 74
        Top = 69
        BeepOnEnter = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        ParentFont = False
        ParentShowHint = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownRows = 15
        Properties.Sorted = True
        Properties.OnChange = cbContractorPropertiesChange
        Properties.OnEditValueChanged = EditValueChanged
        Properties.OnValidate = cbContractorPropertiesValidate
        ShowHint = True
        Style.Color = clWhite
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 2
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cbPartNumber: TcxComboBox
        Tag = -2
        Left = 74
        Top = 43
        BeepOnEnter = False
        ParentFont = False
        Properties.CaseInsensitive = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.IncrementalSearch = False
        Properties.OnCloseUp = cbPartNumberPropertiesCloseUp
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 1
        OnClick = cbPartNumberClick
        OnEnter = cbPartNumberEnter
        OnExit = cbPartNumberExit
        OnKeyDown = cbPartNumberKeyDown
        OnKeyPress = cbPartNumberKeyPress
        Width = 66
      end
      object edJobNum: TcxMaskEdit
        Tag = -2
        Left = 74
        Top = 19
        BeepOnEnter = False
        ParentFont = False
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 0
        OnEnter = edJobNumEnter
        OnExit = edJobNumExit
        OnKeyDown = edJobNumKeyDown
        OnKeyPress = edJobNumKeyPress
        Width = 121
      end
      object lblStreetAddress: TcxLabel
        Left = 266
        Top = 20
        Caption = 'Street #'
        TabOrder = 23
      end
      object lblJobLocation: TcxLabel
        Left = 247
        Top = 96
        Caption = 'Job Location'
        TabOrder = 24
      end
      object lblLead_Provider: TcxLabel
        Left = 454
        Top = 44
        Caption = 'Lead Provider'
        TabOrder = 25
      end
      object lblLead_Category: TcxLabel
        Left = 449
        Top = 96
        Caption = 'Lead Category'
        TabOrder = 26
      end
      object lblLead_Source: TcxLabel
        Left = 461
        Top = 122
        Caption = 'Lead Source'
        TabOrder = 27
      end
      object edLead_Provider: TcxDBTextEdit
        Left = 528
        Top = 43
        BeepOnEnter = False
        DataBinding.DataField = 'Lead_Provider'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 13
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cbJobLocation: TcxDBComboBox
        Left = 317
        Top = 95
        BeepOnEnter = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        ParentFont = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Sorted = True
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleDisabled.ButtonStyle = btsDefault
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 10
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object edStreetNum: TcxDBTextEdit
        Left = 317
        Top = 19
        BeepOnEnter = False
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 6
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object lblNumberOfUnits: TcxLabel
        Left = 472
        Top = 20
        Caption = '# of Units'
        TabOrder = 28
      end
      object edNumberOfUnits: TcxDBMaskEdit
        Left = 528
        Top = 19
        BeepOnEnter = False
        DataBinding.DataField = 'Number_Of_Units'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 12
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object lblSalesInitial: TcxLabel
        Left = 10
        Top = 96
        Caption = 'Sales Initial'
        TabOrder = 29
      end
      object lblCustomerExpectedDelivery: TcxLabel
        Left = 207
        Top = 122
        Caption = 'Target Delivery Date'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 30
        Width = 104
        AnchorX = 311
      end
      object edFollowUpDate: TcxDBDateEdit
        Left = 317
        Top = 147
        BeepOnEnter = False
        DataBinding.DataField = 'nextfollowupdate'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        Properties.OnEditValueChanged = EditValueChanged
        Properties.OnInitPopup = edFollowUpDatePropertiesInitPopup
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 11
        OnEnter = edFollowUpDatePropertiesInitPopup
        OnExit = OnExitEditObject
        Width = 121
      end
      object lblFollowUpDate: TcxLabel
        Left = 235
        Top = 148
        Caption = 'Follow Up Date'
        TabOrder = 31
      end
      object lblLogInDate: TcxLabel
        Left = 464
        Top = 149
        Caption = 'Log In Date'
        TabOrder = 32
      end
      object edLogInDate: TcxDBDateEdit
        Left = 528
        Top = 148
        TabStop = False
        BeepOnEnter = False
        DataBinding.DataField = 'loggedin'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        Enabled = False
        ParentFont = False
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 17
        OnEditing = edLogInDateEditing
        OnExit = OnExitEditObject
        Width = 121
      end
      object cbLeadType: TcxDBLookupComboBox
        Left = 528
        Top = 69
        BeepOnEnter = False
        DataBinding.DataField = 'Lead_Type'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.KeyFieldNames = 'TypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobDataEntry.dsLeadTypes
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 14
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cbLeadCategory: TcxDBLookupComboBox
        Left = 528
        Top = 95
        BeepOnEnter = False
        DataBinding.DataField = 'Lead_Category'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.KeyFieldNames = 'CatID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmJobDataEntry.dsLeadCategories
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 15
        OnEnter = cbLeadCategoryEnter
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cbLeadSource: TcxDBComboBox
        Left = 528
        Top = 121
        BeepOnEnter = False
        DataBinding.DataField = 'Lead_Source'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        Properties.OnEditValueChanged = EditValueChanged
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 16
        OnEnter = cbLeadSourceEnter
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cxLabel4: TcxLabel
        Left = 247
        Top = 44
        Caption = 'Street Name'
        TabOrder = 33
      end
      object edStreetName: TcxDBTextEdit
        Left = 317
        Top = 43
        BeepOnEnter = False
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 7
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object cxLabel5: TcxLabel
        Left = 238
        Top = 70
        Caption = 'Suite / PO Box'
        TabOrder = 34
      end
      object edSuitePOBox: TcxDBTextEdit
        Left = 317
        Top = 70
        BeepOnEnter = False
        DataBinding.DataField = 'SuitePOBox'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 8
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 43
      end
      object edSalesInitial: TcxDBComboBox
        Left = 74
        Top = 95
        BeepOnEnter = False
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        ParentFont = False
        ParentShowHint = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Sorted = True
        Properties.OnChange = edSalesInitialPropertiesChange
        Properties.OnEditValueChanged = EditValueChanged
        ShowHint = True
        Style.Color = clWhite
        Style.LookAndFeel.ScrollbarMode = sbmClassic
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
        StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
        StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
        StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
        TabOrder = 3
        OnKeyDown = cbContractorKeyDown
        Width = 121
      end
      object edCustExpected: TcxDBDateEdit
        Left = 317
        Top = 121
        BeepOnEnter = False
        DataBinding.DataField = 'Customer_Expected_Delivery'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        ParentFont = False
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        Properties.OnInitPopup = edCustomerExpectedEnter
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 35
        OnEnter = edCustExpectedEnter
        Width = 121
      end
      object edZip: TcxDBTextEdit
        Left = 387
        Top = 68
        BeepOnEnter = False
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        ParentFont = False
        Properties.OnEditValueChanged = EditValueChanged
        Style.Color = clWhite
        Style.StyleController = dmJobDataEntry.cxNormalEditStyle
        TabOrder = 9
        OnExit = OnExitEditObject
        OnKeyDown = cbContractorKeyDown
        Width = 51
      end
      object cxLabel3: TcxLabel
        Left = 366
        Top = 70
        Caption = 'Zip'
        TabOrder = 36
      end
      object lblLot: TcxLabel
        Left = 142
        Top = 44
        Caption = 'Lot'
        TabOrder = 37
      end
      object edLot_Num: TcxDBTextEdit
        Left = 161
        Top = 43
        DataBinding.DataField = 'Lot_Num'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        Properties.OnEditValueChanged = EditValueChanged
        TabOrder = 38
        Width = 34
      end
      object lcbProjectType: TcxDBLookupComboBox
        Left = 74
        Top = 148
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
        Properties.KeyFieldNames = 'Description'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmJobDataEntry.dsProjectType
        TabOrder = 39
        Width = 121
      end
      object cxLabel26: TcxLabel
        Left = 0
        Top = 176
        Caption = 'Project Name'
        TabOrder = 40
      end
      object cbProjectID: TcxDBLookupComboBox
        Left = 74
        Top = 175
        DataBinding.DataField = 'ProjectID'
        DataBinding.DataSource = dmJobDataEntry.dsPCJobData
        Properties.Alignment.Horz = taLeftJustify
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjects
        TabOrder = 41
        Width = 121
      end
      object btnSelectProducts: TButton
        Left = 528
        Top = 175
        Width = 121
        Height = 21
        Caption = 'Select Products'
        Enabled = False
        TabOrder = 42
        OnClick = btnSelectProductsClick
      end
      object lbNewPart: TcxTextEdit
        Left = 201
        Top = 43
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 43
        Width = 41
      end
    end
    object sbEditPanels: TScrollBox
      Left = 4
      Top = 406
      Width = 724
      Height = 524
      HorzScrollBar.Smooth = True
      HorzScrollBar.Visible = False
      VertScrollBar.Position = 1
      VertScrollBar.Smooth = True
      VertScrollBar.Tracking = True
      Align = alClient
      Color = clBtnFace
      Padding.Top = 3
      ParentColor = False
      TabOrder = 1
      object pnlNewBid: TJvCaptionPanel
        Left = 0
        Top = 2
        Width = 703
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Bid Information'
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
        OnEnter = OnEnterPanel
        object Label4: TLabel
          Left = 24
          Top = 77
          Width = 71
          Height = 13
          Alignment = taRightJustify
          Caption = 'Job Folder Link'
          WordWrap = True
        end
        object lblBidAmount: TcxLabel
          Left = 37
          Top = 22
          Caption = 'Bid Amount'
          TabOrder = 6
        end
        object edBidAmount: TcxDBCurrencyEdit
          Left = 101
          Top = 21
          BeepOnEnter = False
          DataBinding.DataField = 'bidamount'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.Color = clWhite
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cbBidLogType: TcxDBComboBox
          Left = 101
          Top = 48
          BeepOnEnter = False
          DataBinding.DataField = 'bidlogtype'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          ParentFont = False
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Items.Strings = (
            'Draw'
            'LF'
            'Measure-Draw')
          Properties.Sorted = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 1
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblBidType: TcxLabel
          Left = 50
          Top = 47
          Caption = 'Bid Type'
          TabOrder = 7
        end
        object lblBidFootage: TcxLabel
          Left = 290
          Top = 21
          Caption = 'LF Bid'
          TabOrder = 8
        end
        object edBidFootage: TcxDBMaskEdit
          Left = 328
          Top = 20
          BeepOnEnter = False
          DataBinding.DataField = 'LFbid'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          ParentFont = False
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '\d+'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 3
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblBidDate: TcxLabel
          Left = 509
          Top = 22
          Caption = 'Bid Date'
          TabOrder = 9
        end
        object edBidDate: TcxDBDateEdit
          Left = 559
          Top = 21
          BeepOnEnter = False
          DataBinding.DataField = 'bidsubmitted'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 5
          OnEnter = edBidDateEnter
          OnExit = edBidDateExit
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cbContrJobStatus: TcxDBComboBox
          Left = 328
          Top = 47
          BeepOnEnter = False
          DataBinding.DataField = 'CustomerJobStatus'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          ParentFont = False
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Items.Strings = (
            'Bidding'
            'Awarded')
          Properties.OnEditValueChanged = EditValueChanged
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 4
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblContrJobStatus: TcxLabel
          Left = 263
          Top = 39
          Caption = 'Contractor Job Status'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 10
          Width = 59
          AnchorX = 322
        end
        object cxLabel7: TcxLabel
          Left = 486
          Top = 76
          Caption = 'Lost Bid Date'
          TabOrder = 11
        end
        object edLostBidDate: TcxDBDateEdit
          Left = 559
          Top = 74
          BeepOnEnter = False
          DataBinding.DataField = 'bidresultdate'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          Enabled = False
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.ShowTime = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 12
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edCloseDate: TcxDBDateEdit
          Left = 559
          Top = 48
          DataBinding.DataField = 'Qualifying_Close_Date'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          Properties.DateButtons = [btnClear, btnToday]
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleDisabled.TextColor = clWindowText
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 13
          Width = 121
        end
        object cxLabel19: TcxLabel
          Left = 497
          Top = 41
          Caption = 'Qualifying Close Date'
          Properties.WordWrap = True
          TabOrder = 14
          Width = 56
        end
        object edJobFolderLink: TcxDBHyperLinkEdit
          Left = 101
          Top = 74
          DataBinding.DataField = 'JobFolderLink'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.SingleClick = True
          Properties.OnEditValueChanged = EditValueChanged
          Properties.Prefix = ''
          TabOrder = 2
          OnKeyDown = cbContractorKeyDown
          Width = 348
        end
      end
      object pnlNewSales: TJvCaptionPanel
        Left = 0
        Top = 106
        Width = 703
        Height = 134
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Sales Information'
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
        OnEnter = OnEnterPanel
        object lblBuyer: TcxLabel
          Left = 63
          Top = 23
          Caption = 'Buyer'
          TabOrder = 11
        end
        object lblOwner: TcxLabel
          Left = 59
          Top = 49
          Caption = 'Owner'
          TabOrder = 12
        end
        object lblWoodType: TcxLabel
          Left = 36
          Top = 75
          Caption = 'Wood Type'
          TabOrder = 13
        end
        object edWoodType: TcxDBTextEdit
          Left = 101
          Top = 74
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'Wood_Type'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 2
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edOwner: TcxDBTextEdit
          Left = 101
          Top = 48
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'Owner'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 1
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edBuyer: TcxDBTextEdit
          Left = 101
          Top = 21
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'Buyer'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblSalesAmount: TcxLabel
          Left = 258
          Top = 49
          Caption = 'Sold Amount'
          TabOrder = 14
        end
        object lblInstall: TcxLabel
          Left = 520
          Top = 23
          Caption = 'Install'
          TabOrder = 15
        end
        object cbInstall: TcxDBComboBox
          Left = 559
          Top = 22
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'Install'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Items.Strings = (
            'Y'
            'N'
            'WILL CALL')
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 7
          OnClick = EditValueChanged
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edSoldAmount: TcxDBCurrencyEdit
          Left = 328
          Top = 48
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'Sales_Amount'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 4
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblSalesFootage: TcxLabel
          Left = 284
          Top = 75
          Caption = 'LF Sold'
          TabOrder = 16
        end
        object lblSalesDate: TcxLabel
          Left = 267
          Top = 23
          Caption = 'Sales Date'
          TabOrder = 17
        end
        object edSalesDate: TcxDBDateEdit
          Left = 328
          Top = 21
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'Approved_Sales'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 3
          OnEnter = edSalesDateEnter
          OnExit = edSalesDateExit
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edSoldFootage: TcxDBMaskEdit
          Left = 328
          Top = 74
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'LF_SIZE'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '\d+'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 5
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel11: TcxLabel
          Left = 461
          Top = 40
          Caption = 'Design Agreement Recv'#39'd Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 18
          Width = 92
          AnchorX = 553
        end
        object edDesignAgrDate: TcxDBDateEdit
          Left = 559
          Top = 48
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'DesignAgreementDate'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 8
          Width = 121
        end
        object cxLabel14: TcxLabel
          Left = 458
          Top = 68
          Caption = 'Design Agreement Recv'#39'd Amt'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 19
          Width = 95
          AnchorX = 553
        end
        object edDesignAgrAmount: TcxDBCurrencyEdit
          Left = 560
          Top = 74
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'DesignAgreementAmount'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 9
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel9: TcxLabel
          Left = 4
          Top = 95
          Caption = 'Customer Expected Delivery'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 20
          Width = 91
          AnchorX = 95
        end
        object edCustomerExpected: TcxDBDateEdit
          Left = 101
          Top = 101
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Customer_Expected_Delivery'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.OnInitPopup = edCustomerExpectedEnter
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 21
          OnEnter = edCustomerExpectedEnter
          OnExit = edBidDateExit
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel6: TcxLabel
          Left = 261
          Top = 102
          Caption = 'Department'
          TabOrder = 22
        end
        object cbDepartment: TcxDBComboBox
          Left = 328
          Top = 101
          BeepOnEnter = False
          DataBinding.DataField = 'Department'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          ParentShowHint = False
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Sorted = True
          Properties.OnEditValueChanged = EditValueChanged
          ShowHint = True
          Style.Color = clWhite
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 6
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblCompSalesDate: TcxLabel
          Left = 484
          Top = 98
          Caption = 'Green Folder Completed'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 23
          Width = 69
          AnchorX = 553
        end
        object edCompSalesDate: TcxDBDateEdit
          Left = 560
          Top = 101
          BeepOnEnter = False
          DataBinding.DataField = 'Green_Folder_Completed'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 10
          OnEnter = edCompSalesDateEnter
          OnExit = OnExitEditObject
          Width = 121
        end
      end
      object pnlSalesEng: TJvCaptionPanel
        Left = 0
        Top = 240
        Width = 703
        Height = 83
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Sales & Field Engineering'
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
        OnEnter = OnEnterPanel
        object edImplementSalesIssues: TcxDBDateEdit
          Left = 328
          Top = 51
          BeepOnEnter = False
          DataBinding.DataField = 'Implement_Sales_Issues'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 3
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblImplementSalesIssues: TcxLabel
          Left = 234
          Top = 46
          AutoSize = False
          Caption = 'Implement Sales Issues'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 6
          Height = 30
          Width = 88
          AnchorX = 322
        end
        object cxLabel17: TcxLabel
          Left = 7
          Top = 53
          Caption = 'Sales Eng Review'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 7
          AnchorX = 95
        end
        object edSalesEngReview: TcxDBDateEdit
          Left = 101
          Top = 51
          BeepOnEnter = False
          DataBinding.DataField = 'SalesEngReview'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 1
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel18: TcxLabel
          Left = 453
          Top = 51
          AutoSize = False
          Caption = 'Sales Eng Complete'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 8
          Height = 17
          Width = 100
          AnchorX = 553
        end
        object edSalesEngComp: TcxDBDateEdit
          Left = 559
          Top = 50
          BeepOnEnter = False
          DataBinding.DataField = 'ClosedBySalesEng'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 5
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblSalesFieldMeasure: TcxLabel
          Left = 38
          Top = 17
          Caption = 'Sales Field Measure'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 9
          Width = 57
          AnchorX = 95
        end
        object edSalesFieldMeasure: TcxDBDateEdit
          Left = 101
          Top = 23
          BeepOnEnter = False
          DataBinding.DataField = 'Sales_Field_Measure'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblScheduledForMeasure: TcxLabel
          Left = 257
          Top = 17
          AutoSize = False
          Caption = 'Scheduled For Measure'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 10
          Height = 30
          Width = 65
          AnchorX = 322
        end
        object edScheduledForMeasure: TcxDBDateEdit
          Left = 328
          Top = 23
          BeepOnEnter = False
          DataBinding.DataField = 'Scheduled_For_Measure'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 2
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblFinalFieldMeasure: TcxLabel
          Left = 458
          Top = 24
          Caption = 'Final Field Measure'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 11
          Width = 95
          AnchorX = 553
        end
        object edFinalFieldMeasure: TcxDBDateEdit
          Left = 559
          Top = 23
          BeepOnEnter = False
          DataBinding.DataField = 'Final_Field_Measure'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 4
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
      end
      object pnlMfg: TJvCaptionPanel
        Left = 0
        Top = 865
        Width = 703
        Height = 82
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Manufacturing'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        OnEnter = OnEnterPanel
        object lblOrder: TcxLabel
          Left = 63
          Top = 50
          Caption = 'Order'
          TabOrder = 6
        end
        object edOrder: TcxDBTextEdit
          Left = 101
          Top = 49
          BeepOnEnter = False
          DataBinding.DataField = 'Orders'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 1
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edPercentOfJobComplete: TcxDBMaskEdit
          Left = 328
          Top = 49
          BeepOnEnter = False
          DataBinding.DataField = 'Percent_Complete_of_Job'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '[01]|([0][.]\d\d)|([0][.]\d)|([.]\d\d)|([.]\d)'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 3
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblPercentOfJobComplete: TcxLabel
          Left = 233
          Top = 49
          AutoSize = False
          Caption = '% Job Complete'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 7
          Height = 25
          Width = 89
          AnchorX = 322
        end
        object edMfgComplete: TcxDBDateEdit
          Left = 559
          Top = 49
          DataBinding.DataField = 'Closed_by_Mfg'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          TabOrder = 5
          Width = 121
        end
        object cxLabel16: TcxLabel
          Left = 483
          Top = 50
          Caption = 'Mfg Complete'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 8
          Width = 70
          AnchorX = 553
        end
        object lblDoorSupplier: TcxLabel
          Left = 27
          Top = 23
          Caption = 'Door Supplier'
          TabOrder = 9
        end
        object edDoorSupplier: TcxDBTextEdit
          Left = 101
          Top = 22
          BeepOnEnter = False
          DataBinding.DataField = 'Door_Vendor'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblDoorOrderDate: TcxLabel
          Left = 238
          Top = 23
          Caption = 'Door Order Date'
          TabOrder = 10
        end
        object edDoorOrderDate: TcxDBDateEdit
          Left = 328
          Top = 22
          BeepOnEnter = False
          DataBinding.DataField = 'Doors_Needed'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 2
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblConfirmedDoorsDue: TcxLabel
          Left = 496
          Top = 23
          AutoSize = False
          Caption = 'Doors Due'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 11
          Height = 20
          Width = 57
          AnchorX = 553
        end
        object edConfirmedDoorsDue: TcxDBDateEdit
          Left = 559
          Top = 22
          BeepOnEnter = False
          DataBinding.DataField = 'Doors_Due'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 4
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
      end
      object pnlShipping: TJvCaptionPanel
        Left = 0
        Top = 947
        Width = 703
        Height = 78
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Delivery & Installation'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        OnEnter = OnEnterPanel
        DesignSize = (
          697
          72)
        object lblDateShipped: TcxLabel
          Left = 53
          Top = 25
          Caption = 'Shipped'
          TabOrder = 2
        end
        object edDateShipped: TcxDBDateEdit
          Left = 101
          Top = 24
          BeepOnEnter = False
          DataBinding.DataField = 'Shipped'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = edDateShippedPropertiesEditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object memShippingComments: TcxDBMemo
          Tag = -3
          Left = 328
          Top = 24
          DataBinding.DataField = 'Delivery_Comments'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.ScrollBars = ssVertical
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 1
          OnExit = OnExitEditObject
          Height = 44
          Width = 352
        end
        object lblComments: TcxLabel
          Left = 268
          Top = 25
          Anchors = [akLeft, akBottom]
          Caption = 'Comments'
          TabOrder = 3
        end
      end
      object pnlAccounting: TJvCaptionPanel
        Left = 0
        Top = 1025
        Width = 703
        Height = 142
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Accounting'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 5
        OnEnter = OnEnterPanel
        object Label6: TLabel
          Left = 5
          Top = 27
          Width = 106
          Height = 13
          Alignment = taRightJustify
          Caption = 'Design Deposit Rec'#39'vd'
          WordWrap = True
        end
        object Label7: TLabel
          Left = 31
          Top = 81
          Width = 80
          Height = 13
          Alignment = taRightJustify
          Caption = 'Deposit Invoiced'
          WordWrap = True
        end
        object lblPreLienSent: TLabel
          Left = 262
          Top = 27
          Width = 60
          Height = 13
          Alignment = taCenter
          Caption = 'PreLien Sent'
        end
        object lblPreBillSent: TLabel
          Left = 269
          Top = 54
          Width = 53
          Height = 13
          Alignment = taCenter
          Caption = 'PreBill Sent'
        end
        object lblInCollections: TLabel
          Left = 258
          Top = 81
          Width = 64
          Height = 13
          Caption = 'In Collections'
        end
        object lblDeposit: TcxLabel
          Left = 24
          Top = 106
          Caption = 'Deposit Received'
          TabOrder = 3
        end
        object edDepositReceived: TcxDBDateEdit
          Tag = -3
          Left = 117
          Top = 105
          BeepOnEnter = False
          DataBinding.DataField = 'Deposit_Received'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 105
        end
        object lblFinalInvoiceDate: TcxLabel
          Left = 476
          Top = 25
          AutoSize = False
          Caption = 'Final Invoice'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 4
          Height = 22
          Width = 77
          AnchorX = 553
        end
        object edFinalInvoice: TcxDBDateEdit
          Left = 559
          Top = 24
          DataBinding.DataField = 'Final_Invoice'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 1
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edClosedByPayment: TcxDBDateEdit
          Left = 559
          Top = 51
          BeepOnEnter = False
          DataBinding.DataField = 'Closed_by_payment'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 2
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblClosedByPaymentDate: TcxLabel
          Left = 453
          Top = 52
          AutoSize = False
          Caption = 'Closed By Payment'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 5
          Height = 18
          Width = 100
          AnchorX = 553
        end
        object edDesignDepositReceived: TcxDBDateEdit
          Left = 117
          Top = 24
          DataBinding.DataField = 'Design_Deposit_Received'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 6
          Width = 105
        end
        object edDepositInvoiced: TcxDBDateEdit
          Left = 117
          Top = 78
          DataBinding.DataField = 'Deposit_Invoiced'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 7
          Width = 105
        end
        object edPreLienSent: TcxDBDateEdit
          Left = 328
          Top = 24
          DataBinding.DataField = 'PreLien_Sent'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 8
          Width = 121
        end
        object edPreBillSent: TcxDBDateEdit
          Left = 328
          Top = 51
          DataBinding.DataField = 'PreBill_Sent'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.InputKind = ikStandard
          Properties.SaveTime = False
          Properties.ShowTime = False
          Properties.ValidateOnEnter = False
          TabOrder = 9
          Width = 121
        end
        object edInCollections: TcxDBDateEdit
          Left = 328
          Top = 78
          DataBinding.DataField = 'In_Collections'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 10
          Width = 121
        end
        object cxLabel23: TcxLabel
          Left = 474
          Top = 79
          Caption = 'Closed By'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 11
          Width = 51
          AnchorX = 525
        end
        object edClosedByPaymentDate: TcxDBDateEdit
          Left = 607
          Top = 78
          BeepOnEnter = False
          DataBinding.DataField = 'ClosedByPaymentDate'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ReadOnly = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.TextColor = clWindowText
          TabOrder = 12
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 73
        end
        object edClosedByPaymentUser: TcxDBTextEdit
          Left = 531
          Top = 78
          DataBinding.DataField = 'ClosedByPaymentUser'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 13
          Width = 72
        end
        object edDesignDepositAmount: TcxDBCurrencyEdit
          Left = 117
          Top = 51
          OnFocusChanged = OnExitEditObject
          BeepOnEnter = False
          DataBinding.DataField = 'design_deposit_Amount'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.TextColor = clBtnShadow
          TabOrder = 14
          OnKeyDown = cbContractorKeyDown
          Width = 105
        end
        object cxLabel21: TcxLabel
          Left = 33
          Top = 45
          Caption = 'Design Deposit Recv'#39'd Amt'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 15
          Width = 78
          AnchorX = 111
        end
      end
      object pnlFinalizedSales: TJvCaptionPanel
        Left = 0
        Top = 323
        Width = 703
        Height = 542
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Finalized Sales'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        TabStop = True
        OnEnter = OnEnterPanel
        object Label1: TLabel
          Left = 41
          Top = 296
          Width = 54
          Height = 13
          Caption = 'WO Region'
        end
        object Label2: TLabel
          Left = 102
          Top = 321
          Width = 141
          Height = 13
          Caption = 'Job Has Pre Order Materials: '
        end
        object lblFinalizedDate: TcxLabel
          Left = 24
          Top = 132
          Caption = 'Finalized Date'
          TabOrder = 21
        end
        object edFinalizedDate: TcxDBDateEdit
          Left = 101
          Top = 131
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Finalized_Sales'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnEditValueChanged = edFinalizedDatePropertiesEditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 20
          OnEnter = edFinalizedDateEnter
          OnExit = edFinalizedDateExit
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edFinalizedAmount: TcxDBCurrencyEdit
          Left = 101
          Top = 104
          BeepOnEnter = False
          DataBinding.DataField = 'Finalized_Sales_Amount'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 3
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblFinalizedAmount: TcxLabel
          Left = 10
          Top = 105
          Caption = 'Finalized Amount'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 22
          AnchorX = 95
        end
        object lblCommittedDelivery: TcxLabel
          Left = 454
          Top = 24
          AutoSize = False
          Caption = 'Committed Delivery'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 23
          Height = 22
          Width = 99
          AnchorX = 553
        end
        object edCommittedDelivery: TcxDBDateEdit
          Left = 559
          Top = 23
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Committed_Delivery_Date'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 17
          OnEditing = edSiteReadyDateEditing
          OnEnter = edCommittedDeliveryClick
          Width = 121
        end
        object edSiteReadyDate: TcxDBDateEdit
          Tag = -3
          Left = 328
          Top = 23
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Site_Ready_Date'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 14
          OnEditing = edSiteReadyDateEditing
          OnEnter = edCommittedDeliveryClick
          Width = 121
        end
        object lblSiteReadyDate2: TcxLabel
          Left = 266
          Top = 24
          Caption = 'Site Ready'
          TabOrder = 24
        end
        object lblComments2: TcxLabel
          Left = 268
          Top = 158
          Caption = 'Finalized Sales Comments'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 25
          Width = 54
          AnchorX = 322
        end
        object memFinalizedSalesComments: TcxDBMemo
          Left = 328
          Top = 158
          DataBinding.DataField = 'Comments'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.ScrollBars = ssVertical
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 12
          OnExit = OnExitEditObject
          Height = 48
          Width = 352
        end
        object edWoodTypeFinal: TcxDBTextEdit
          Left = 328
          Top = 131
          BeepOnEnter = False
          DataBinding.DataField = 'Wood_Type_Final'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 11
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 352
        end
        object lblWoodTypeFinal: TcxLabel
          Left = 223
          Top = 132
          AutoSize = False
          Caption = 'Wood Type Final'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 26
          Height = 23
          Width = 99
          AnchorX = 322
        end
        object lblFinalizedFootage: TcxLabel
          Left = 55
          Top = 186
          Caption = 'LF Final'
          TabOrder = 27
        end
        object edFinalizedFootage: TcxDBMaskEdit
          Left = 101
          Top = 185
          BeepOnEnter = False
          DataBinding.DataField = 'LF_Size_Final'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '\d+'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 5
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object lblFinishType: TcxLabel
          Left = 264
          Top = 105
          Caption = 'Finish Type'
          TabOrder = 28
        end
        object edFinishType: TcxDBTextEdit
          Left = 328
          Top = 104
          BeepOnEnter = False
          DataBinding.DataField = 'Finish_Type'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 10
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 352
        end
        object edPlannedInstall: TcxDBDateEdit
          Left = 559
          Top = 50
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Planned_Install_Date'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 18
          OnEditing = edPlannedInstallEditing
          OnEnter = edCommittedDeliveryClick
          Width = 121
        end
        object lblPlannedInstall: TcxLabel
          Left = 479
          Top = 51
          Caption = 'Planned Install'
          TabOrder = 29
        end
        object edMfgStartDate: TcxDBDateEdit
          Left = 328
          Top = 50
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Mfg_Start'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ReadOnly = True
          Properties.ShowTime = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 15
          OnEditing = edMfgStartDateEditing
          OnEnter = edCommittedDeliveryClick
          Width = 121
        end
        object cxLabel12: TcxLabel
          Left = 273
          Top = 51
          Caption = 'Mfg Start'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 30
          Width = 49
          AnchorX = 322
        end
        object dbJobPrepDate: TcxDBDateEdit
          Left = 559
          Top = 77
          TabStop = False
          DataBinding.DataField = 'JobPrepComplete'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          TabOrder = 19
          Width = 121
        end
        object cxLabel13: TcxLabel
          Left = 507
          Top = 78
          Caption = 'Job Prep'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 31
          Width = 46
          AnchorX = 553
        end
        object cxLabel2: TcxLabel
          Left = 3
          Top = 267
          Caption = 'Construction Type'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 32
          AnchorX = 95
        end
        object edConstructionType: TcxDBComboBox
          Left = 101
          Top = 266
          BeepOnEnter = False
          DataBinding.DataField = 'Construction_Type'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.DropDownRows = 12
          Properties.Items.Strings = (
            '1/2" Overlay'
            'Beaded Inset'
            'Closet New'
            'Design Project'
            'Frameless - Custom'
            'Frameless - Flush Inset'
            'Frameless - Flush Inset - LF'
            'Frameless - Flush Inset - NS'
            'Frameless - Traditional'
            'Full Overlay'
            'Inset'
            'Samples'
            'WorkOrder'
            'Framed / Frameless')
          Properties.Sorted = True
          Properties.OnEditValueChanged = EditValueChanged
          Properties.OnValidate = edConstructionTypePropertiesValidate
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 8
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 155
        end
        object cxLabel10: TcxLabel
          Left = 42
          Top = 160
          Caption = 'Mfg Hours'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 33
          Width = 53
          AnchorX = 95
        end
        object edMfgHoursPerJob: TcxDBTextEdit
          Left = 101
          Top = 158
          BeepOnEnter = False
          DataBinding.DataField = 'HoursPerJob'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 4
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edQualifier: TcxDBComboBox
          Left = 328
          Top = 77
          TabStop = False
          BeepOnEnter = False
          DataBinding.DataField = 'Committed_Delivery_Qualifier'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.Items.Strings = (
            'Best Guess'
            'Make Call'
            'Place Holder'
            'Verified')
          Properties.ReadOnly = True
          Properties.Sorted = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 16
          OnEnter = edCommittedDeliveryClick
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel15: TcxLabel
          Left = 229
          Top = 78
          AutoSize = False
          Caption = 'Delivery Status'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 34
          Height = 16
          Width = 93
          AnchorX = 322
        end
        object lblServices: TcxLabel
          Left = 51
          Top = 213
          Caption = 'Services'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 35
          Width = 44
          AnchorX = 95
        end
        object edServices: TcxDBTextEdit
          Left = 101
          Top = 212
          BeepOnEnter = False
          DataBinding.DataField = 'Services'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 6
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel20: TcxLabel
          Left = 1
          Top = 78
          Caption = 'Appliance Discount'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 36
          AnchorX = 95
        end
        object edAppDiscountAmount: TcxDBCurrencyEdit
          Left = 101
          Top = 77
          BeepOnEnter = False
          DataBinding.DataField = 'DiscountAmount'
          DataBinding.DataSource = dmJobDataEntry.dsApplianceJobs
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 2
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel22: TcxLabel
          Left = 29
          Top = 51
          Caption = 'Deposit Date'
          TabOrder = 37
        end
        object edFinalSalesDeposit: TcxDBDateEdit
          Tag = -3
          Left = 101
          Top = 50
          BeepOnEnter = False
          DataBinding.DataField = 'Deposit_Received'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Enabled = False
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object edTotalDepositAmount: TcxDBCurrencyEdit
          Left = 101
          Top = 23
          BeepOnEnter = False
          DataBinding.DataField = 'DepositAmountTotal'
          DataBinding.DataSource = dmJobDataEntry.dsJobDepositInfo
          Enabled = False
          ParentFont = False
          Properties.UseDisplayFormatWhenEditing = True
          Properties.UseThousandSeparator = True
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel24: TcxLabel
          Left = 28
          Top = 24
          Caption = 'Total Deposit'
          TabOrder = 38
        end
        object GroupBox1: TGroupBox
          Left = 271
          Top = 209
          Width = 416
          Height = 125
          Caption = 'Services'
          TabOrder = 39
          object cbFinalTouchUp: TcxDBCheckBox
            Left = 28
            Top = 19
            TabStop = False
            Caption = 'Final Touch-Up and Adjustment'
            DataBinding.DataField = 'FinalTouchUp'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbFinalTouchUpPropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 0
          end
          object cbKnobsPulls: TcxDBCheckBox
            Left = 20
            Top = 45
            TabStop = False
            Caption = 'Knobs && Pulls (Drill && Install Only)'
            DataBinding.DataField = 'KnobsPulls'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Enabled = False
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbKnobsPullsPropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 1
          end
          object cbReturnTrip: TcxDBCheckBox
            Left = 92
            Top = 69
            TabStop = False
            Caption = 'Return Install Trip'
            DataBinding.DataField = 'ReturnTrip'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbReturnTripPropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 2
          end
          object cbAppliancePanelMeasure: TcxDBCheckBox
            Left = 4
            Top = 94
            TabStop = False
            Caption = 'Integrated Appliance Panel Measure'
            DataBinding.DataField = 'AppliancePanelMeasure'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbAppliancePanelMeasurePropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 3
          end
          object cbAppliancePanelInstall: TcxDBCheckBox
            Left = 216
            Top = 19
            TabStop = False
            Caption = 'Appliance Panels Installed (On-Site)'
            DataBinding.DataField = 'AppliancePanelInstall'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbAppliancePanelInstallPropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 4
          end
          object cbInstallFinishedFloor: TcxDBCheckBox
            Left = 260
            Top = 45
            TabStop = False
            Caption = 'Install on Finished Flooring'
            DataBinding.DataField = 'InstallFinishedFloor'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbInstallFinishedFloorPropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 5
          end
          object cbTrashPickUp: TcxDBCheckBox
            Left = 267
            Top = 69
            TabStop = False
            Caption = 'Trash Pick-Up Requested'
            DataBinding.DataField = 'TrashPickUpRequest'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbTrashPickUpPropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 6
          end
          object cbFarmhouse: TcxDBCheckBox
            Left = 312
            Top = 94
            TabStop = False
            Caption = 'Farmhouse Sink'
            DataBinding.DataField = 'FarmSink'
            DataBinding.DataSource = dmJobDataEntry.dsJobServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.OnEditValueChanged = cbFarmhousePropertiesEditValueChanged
            Style.TransparentBorder = False
            TabOrder = 7
          end
        end
        object cbWORegion: TcxDBComboBox
          Left = 101
          Top = 293
          DataBinding.DataField = 'woRegion'
          DataBinding.DataSource = dmJobDataEntry.dsJobServices
          Properties.Items.Strings = (
            '1'
            '2'
            '3'
            '4'
            '5')
          TabOrder = 9
          Width = 59
        end
        object grdPartsQty: TcxGrid
          Left = 1
          Top = 342
          Width = 695
          Height = 193
          Align = alBottom
          TabOrder = 13
          RootLevelOptions.DetailTabsPosition = dtpTop
          object tvPartsQty: TcxGridDBTableView
            OnKeyDown = tvPartsQtyKeyDown
            OnEditing = tvPartsQtyEditing
            OnEditKeyDown = tvPartsQtyEditKeyDown
            DataController.DataSource = dsPartsQty
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvPartsQtyPartID
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvPartsQtyTotalPartQty
              end>
            NewItemRow.InfoText = 'Click here to add a Part'
            NewItemRow.Visible = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmJobDataEntry.styOdd
            Styles.Header = dmJobDataEntry.styBold
            OnColumnHeaderClick = tvPartsQtyColumnHeaderClick
            object tvPartsQtyPartsQtyID: TcxGridDBColumn
              DataBinding.FieldName = 'PartsQtyID'
              Visible = False
              Width = 71
            end
            object tvPartsQtyJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              Visible = False
              Width = 74
            end
            object tvPartsQtyPartID: TcxGridDBColumn
              Caption = 'Part'
              DataBinding.FieldName = 'PartID'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.KeyFieldNames = 'PartID'
              Properties.ListColumns = <
                item
                  FieldName = 'Part'
                end>
              Properties.ListSource = dsEngineeringParts
              Width = 142
            end
            object tvPartsQtyTotalPartQty: TcxGridDBColumn
              Caption = 'Qty'
              DataBinding.FieldName = 'TotalPartQty'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
              Width = 88
            end
            object tvPartsQtyComments: TcxGridDBColumn
              DataBinding.FieldName = 'Comments'
              PropertiesClassName = 'TcxMemoProperties'
              Width = 252
            end
          end
          object tvTasks: TcxGridDBTableView
            DataController.DataSource = dsqryTasksQty
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Kind = skCount
                Position = spFooter
                Column = tvTasksDepartment
              end
              item
                Format = '0 Hrs'
                Kind = skSum
                Position = spFooter
                Column = tvTasksTotalBaselineHours
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvTasksDepartment
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvTasksTotalBaselineHours
              end>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmJobDataEntry.styOdd
            Styles.Header = dmJobDataEntry.styBold
            object tvTasksJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              Visible = False
            end
            object tvTasksPartID: TcxGridDBColumn
              DataBinding.FieldName = 'PartID'
              Visible = False
            end
            object tvTasksLaborID: TcxGridDBColumn
              DataBinding.FieldName = 'LaborID'
              Visible = False
            end
            object tvTasksDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvTasksWorkCell: TcxGridDBColumn
              Caption = 'Work Cell'
              DataBinding.FieldName = 'WorkCell'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvTasksTask_Group: TcxGridDBColumn
              DataBinding.FieldName = 'Task_Group'
              Visible = False
              Width = 100
            end
            object tvTasksTask_Type: TcxGridDBColumn
              Caption = 'Task'
              DataBinding.FieldName = 'Task_Type'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvTasksTotalTaskQty: TcxGridDBColumn
              Caption = 'Task Qty'
              DataBinding.FieldName = 'TotalTaskQty'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksCompletedTaskQty: TcxGridDBColumn
              Caption = 'Completed Qty'
              DataBinding.FieldName = 'CompletedTaskQty'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksRemainingTaskQty: TcxGridDBColumn
              Caption = 'Remaining Qty'
              DataBinding.FieldName = 'RemainingTaskQty'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksPercentComplete: TcxGridDBColumn
              Caption = '% Complete'
              DataBinding.FieldName = 'PercentComplete'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksTotalBaselineHours: TcxGridDBColumn
              Caption = 'Total Baseline Hours'
              DataBinding.FieldName = 'TotalBaselineHours'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00;(,0.00)'
              HeaderAlignmentHorz = taCenter
            end
            object tvTasksPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              Visible = False
              Width = 110
            end
            object tvTasksPartType: TcxGridDBColumn
              DataBinding.FieldName = 'PartType'
              Visible = False
              Width = 100
            end
            object tvTasksSort_Dept: TcxGridDBColumn
              DataBinding.FieldName = 'Sort_Dept'
              Visible = False
              Width = 95
            end
            object tvTasksWorkStation: TcxGridDBColumn
              DataBinding.FieldName = 'WorkStation'
              Visible = False
              Width = 100
            end
          end
          object lvPartsQty: TcxGridLevel
            Caption = 'Parts'
            GridView = tvPartsQty
          end
          object lvTasks: TcxGridLevel
            Caption = 'Tasks'
            GridView = tvTasks
          end
        end
        object cbHasPreOrderMaterials: TcxDBCheckBox
          Left = 248
          Top = 320
          DataBinding.DataField = 'HasPreOrderMaterials'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Style.TransparentBorder = False
          TabOrder = 40
          OnClick = cbHasPreOrderMaterialsClick
        end
        object btnPostMfg: TButton
          Left = 12
          Top = 309
          Width = 37
          Height = 34
          Hint = 'Post Mfg Part Quantities'
          ImageIndex = 0
          Images = dmJobDataEntry.ButtonImageList
          TabOrder = 41
          OnClick = btnPostMfgClick
        end
        object btnEmail: TButton
          Left = 57
          Top = 310
          Width = 37
          Height = 34
          Hint = 'Notify Alan of PreOrder'
          ImageIndex = 14
          Images = dmJobDataEntry.ButtonImageList
          TabOrder = 42
          OnClick = btnEmailClick
        end
        object cbCADTool: TcxDBComboBox
          Left = 101
          Top = 239
          DataBinding.DataField = 'CADTool'
          DataBinding.DataSource = dmJobDataEntry.dsPCJobData
          Properties.Alignment.Horz = taLeftJustify
          Properties.Items.Strings = (
            'Cabnetware'
            'Cabinet Vision'
            'N/A')
          Properties.OnEditValueChanged = cbCADToolPropertiesEditValueChanged
          TabOrder = 7
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
        object cxLabel25: TcxLabel
          Left = 47
          Top = 240
          Caption = 'CAD Tool'
          Properties.Alignment.Horz = taCenter
          TabOrder = 43
          AnchorX = 71
        end
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 4
      Top = 209
      Width = 724
      Height = 197
      Align = alTop
      Buttons = []
      Caption = 'Contacts'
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
      object lblEmail: TLabel
        Left = 753
        Top = 23
        Width = 24
        Height = 13
        Caption = 'Email'
      end
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 716
        Height = 166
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
            Width = 85
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 78
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 82
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 82
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 152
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
            Width = 125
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
  object pnlLostJobBack: TPanel [3]
    Left = 737
    Top = 39
    Width = 228
    Height = 937
    Align = alRight
    BorderWidth = 1
    BorderStyle = bsSingle
    TabOrder = 3
    Visible = False
    object pnlLostJobs: TJvCaptionPanel
      Left = 2
      Top = 2
      Width = 220
      Height = 929
      Align = alClient
      Buttons = []
      Caption = 'Lost Sales Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      OutlookLook = True
      ParentFont = False
      TabOrder = 0
      object gbLostJobComments: TcxGroupBox
        Left = 1
        Top = 24
        Align = alTop
        TabOrder = 0
        Height = 171
        Width = 204
        object memLostJobComments: TcxDBMemo
          Left = 12
          Top = 54
          DataBinding.DataField = 'awardreason'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          Enabled = False
          ParentFont = False
          Properties.ScrollBars = ssVertical
          Properties.OnEditValueChanged = EditValueChanged
          Style.StyleController = dmJobDataEntry.cxNormalEditStyle
          TabOrder = 0
          OnExit = OnExitEditObject
          Height = 111
          Width = 183
        end
        object cxLabel1: TcxLabel
          Left = 43
          Top = 14
          Caption = 'Date'
          TabOrder = 1
        end
        object cxLabel8: TcxLabel
          Left = 16
          Top = 39
          Caption = 'Comments'
          TabOrder = 2
        end
        object edLostDate: TcxDBDateEdit
          Tag = -3
          Left = 75
          Top = 13
          BeepOnEnter = False
          DataBinding.DataField = 'Lost_Sales_Date'
          DataBinding.DataSource = dmJobDataEntry.dsCustomteamlog
          Enabled = False
          ParentFont = False
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = EditValueChanged
          TabOrder = 3
          OnExit = OnExitEditObject
          OnKeyDown = cbContractorKeyDown
          Width = 121
        end
      end
      object edtCopyToClipBoard: TEdit
        Left = 24
        Top = 732
        Width = 121
        Height = 21
        TabOrder = 1
        Visible = False
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 772
    Top = 485
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 772
    Top = 425
  end
  inherited tmrCheckUpdate: TTimer
    Left = 772
    Top = 319
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 676
    Top = 144
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 772
    Top = 375
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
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
      ReportDocument.CreationDate = 40105.355861215280000000
      ReportTitle.Text = 'Job Entry Data'
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object popupJobNumber: TJvPopupMenu
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 670
    Top = 71
    object BobScheid1: TMenuItem
      Caption = 'Bob Scheid'
      OnClick = SalesRepClick
    end
    object ConnieDroogas1: TMenuItem
      Caption = 'Connie Droogas'
      OnClick = SalesRepClick
    end
    object EdCook1: TMenuItem
      Caption = 'Ed Cook'
      OnClick = SalesRepClick
    end
    object MikeDelambert1: TMenuItem
      Caption = 'Mike Delambert'
      OnClick = SalesRepClick
    end
    object PaulTaylor1: TMenuItem
      Caption = 'Paul Taylor'
      OnClick = SalesRepClick
    end
    object Production1: TMenuItem
      Caption = 'Production'
      OnClick = SalesRepClick
    end
    object SeanYoung1: TMenuItem
      Caption = 'Sean Young'
      OnClick = SalesRepClick
    end
    object SteveGalligan1: TMenuItem
      Caption = 'Steve Galligan'
      OnClick = SalesRepClick
    end
    object TammyDunson1: TMenuItem
      Caption = 'Tammy Dunson'
      OnClick = SalesRepClick
    end
    object TimSerrano1: TMenuItem
      Caption = 'Tim Serrano'
      OnClick = SalesRepClick
    end
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 772
    Top = 266
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmJobContacts.conMPCS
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
    Left = 773
    Top = 561
  end
  object dsHighlightDates: TDataSource
    DataSet = adodshighlightDates
    Left = 888
    Top = 624
  end
  object adodshighlightDates: TADODataSet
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
    Left = 792
    Top = 624
  end
  object spUpdateJobStage: TADOStoredProc
    Connection = dmJobContacts.conMPCS
    ProcedureName = 'spUpdateJobStage;1'
    Parameters = <>
    Left = 787
    Top = 713
  end
  object qryJobContacts: TADODataSet
    Connection = dmJobContacts.conMPCS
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
        Value = 378897
      end>
    Left = 56
    Top = 284
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 56
    Top = 332
  end
  object pmClearContacts: TPopupMenu
    Left = 152
    Top = 321
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 248
    Top = 319
  end
  object datPartsQty: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT     PQ.PartsQtyID, PQ.JobID, PQ.PartID, PQ.TotalPartQty, ' +
      'PQ.Comments, CP.PartTypeID'#13#10'FROM         _MfgPartsQty AS PQ INNE' +
      'R JOIN'#13#10'                      _vMfgConstructionParts AS CP ON PQ' +
      '.PartID = CP.PartID'#13#10'WHERE     (CP.PartTypeID = 7) AND (PQ.JobID' +
      ' = :JobID)'
    IndexFieldNames = 'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 168
    Top = 472
    object datPartsQtyPartsQtyID: TAutoIncField
      FieldName = 'PartsQtyID'
      ReadOnly = True
    end
    object datPartsQtyJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datPartsQtyPartID: TIntegerField
      FieldName = 'PartID'
    end
    object datPartsQtyTotalPartQty: TFloatField
      FieldName = 'TotalPartQty'
    end
    object datPartsQtyComments: TMemoField
      FieldName = 'Comments'
      BlobType = ftMemo
    end
    object datPartsQtyPartTypeID: TIntegerField
      FieldName = 'PartTypeID'
      ProviderFlags = []
    end
  end
  object dspPartsQty: TDataSetProvider
    DataSet = datPartsQty
    Left = 296
    Top = 480
  end
  object cdsPartsQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPartsQty'
    OnNewRecord = cdsPartsQtyNewRecord
    Left = 352
    Top = 456
  end
  object dsPartsQty: TDataSource
    DataSet = cdsPartsQty
    Left = 400
    Top = 472
  end
  object dsTasksQty: TDataSource
    DataSet = cdsTasksQty
    Left = 408
    Top = 720
  end
  object cdsTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTasksQty'
    OnNewRecord = cdsTasksQtyNewRecord
    Left = 344
    Top = 728
  end
  object dspTasksQty: TDataSetProvider
    DataSet = datTasksQty
    Left = 272
    Top = 704
  end
  object datTasksQty: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[Department]'#13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE ' +
      'JobID = :JobID'
    DataSource = dsPartsQty
    IndexFieldNames = 'JobID;PartID'
    MasterFields = 'JobID;PartID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 200
    Top = 680
  end
  object qryEngineeringParts: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' [ConstructionTypeID]'#13#10#9',[ConstructionType]'#13#10#9',[PartID' +
      ']'#13#10#9',[Part]'#13#10#9',[PartTypeID]'#13#10#9',[PartType]'#13#10'FROM [_vMfgEngineerin' +
      'gParts]'#13#10'ORDER BY [Part]'
    Parameters = <>
    Left = 72
    Top = 496
  end
  object qryPartsTasks: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' [PartsTasksID]'#13#10#9',[PartID]'#13#10#9',[LaborID]'#13#10#9',[Multiplier' +
      ']'#13#10#9',[ConstructionType]'#13#10#9',[Part]'#13#10#9',[Sort_Dept]'#13#10#9',[Department]' +
      #13#10#9',[WorkCell]'#13#10#9',[Workstation]'#13#10#9',[Task_Type]'#13#10'FROM [mpcs].[dbo' +
      '].[_vMfgPartsTasks]'#13#10'WHERE PartID = :PartID'
    Parameters = <
      item
        Name = 'PartID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 148
      end>
    Left = 56
    Top = 696
  end
  object dsEngineeringParts: TDataSource
    DataSet = qryEngineeringParts
    Left = 104
    Top = 488
  end
  object dsPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 136
    Top = 720
  end
  object cmdUpdatePCJobData: TADOCommand
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 496
    Top = 500
  end
  object qryTasksQty: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',TQ.Task_ID AS LaborID'#13#10#9',TQ.' +
      'TotalQty AS TotalTaskQty'#13#10#9',TQ.RemainingQty AS RemainingTaskQty'#13 +
      #10#9',TQ.PercentComplete'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',' +
      'CP.Part'#13#10#9',CP.PartType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.T' +
      'ask_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.' +
      'TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10'FROM ' +
      '[Manuf_Task_Quantities]  TQ'#13#10#9'LEFT OUTER JOIN _vMfgConstructionP' +
      'arts CP ON CP.PartID = TQ.PartID'#13#10#9'INNER JOIN _vMfgTasks MT ON M' +
      'T.LaborID = TQ.Task_ID'#13#10'WHERE JobID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391098'
      end>
    Left = 352
    Top = 480
  end
  object dsqryTasksQty: TDataSource
    DataSet = qryTasksQty
    Left = 424
    Top = 464
  end
  object cmdCreateManufJobQuantities: TADOCommand
    CommandText = 
      'INSERT INTO Manuf_Job_Quantities (JobID)'#13#10'SELECT MTQ.JobID'#13#10'FROM' +
      ' Manuf_Task_Quantities MTQ'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = ' +
      'MTQ.JobID'#13#10#9'LEFT OUTER JOIN Manuf_Job_Quantities MJQ ON MJQ.JobI' +
      'D = MTQ.JobID'#13#10'WHERE MTQ.JobID = :JobID AND  MJQ.JobID IS NULL'#13#10 +
      'GROUP BY JD.JobNum, JD.Part, MTQ.JobID'#13#10'ORDER BY  COUNT(Task_ID)'
    Connection = dmJobContacts.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 496
    Top = 464
  end
  object cmdCreateMTO: TADOCommand
    CommandText = 
      'DECLARE @JOBID'#9'INT = :JobID'#13#10'DECLARE @USERID'#9'VARCHAR(50) = :User' +
      'ID'#13#10'DECLARE @DATE'#9'DATETIME'#13#10#13#10'SET @DATE = CONVERT(VARCHAR(10), G' +
      'ETDATE(), 120)'#13#10';'#13#10'WITH periodsales AS ('#13#10#9#9'SELECT DISTINCT JD.I' +
      'D AS JobID'#13#10#9#9'FROM PCJobData JD '#13#10#9#9#9'LEFT OUTER JOIN MTO M ON JD' +
      '.ID = M.JobID '#13#10#9#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'MERGE MTO su'#13#10'USIN' +
      'G periodsales sa ON su.JobID = sa.JobID'#13#10'WHEN NOT MATCHED BY TAR' +
      'GET THEN'#13#10#9'INSERT (JobID, MTO_LoggedInDate, MTO_LoggedInBy, MTO_' +
      'Stage, MTO_PreOrder_Start_Date, MTO_Preorder_Start_By, HasPreOrd' +
      'erMaterials)'#13#10#9'VALUES (@JOBID, @DATE, @USERID, '#39'1 - MTOs in Prog' +
      'ress'#39',@DATE, @USERID,1);'
    Connection = dmJobContacts.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        Size = -1
        Value = Null
      end>
    Left = 368
    Top = 296
  end
  object qryContractor: TADODataSet
    Connection = dmJobContacts.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, AccountManagerID'#13#10'FROM Contractor'#13#10'WHERE ID = :Contra' +
      'ctorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 867
    Top = 697
  end
  object qryProjects: TADODataSet
    Connection = dmJobDataEntry.dbJobDataEntry
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductProjects'#13#10'WHERE BuilderID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 477
    Top = 293
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 477
    Top = 322
  end
  object updContractorID: TADOCommand
    CommandText = 
      'UPDATE PCJoBData SET ContractorID = C.ID'#13#10'FROM PCJobData JD'#13#10#9'LE' +
      'FT OUTER JOIN Contractor C ON C.Name = JD.Contractor'#13#10'WHERE LEN(' +
      'Contractor) > 0 AND ContractorID IS NULL'#13#10#13#10'UPDATE PCJoBData SET' +
      ' Contractor = C.Name'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Contractor ' +
      'C ON C.ID = JD.ContractorID'#13#10'WHERE LEN(JD.Contractor) = 0 OR JD.' +
      'Contractor IS NULL'
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 309
    Top = 391
  end
  object updSetNoBid: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @JOBID INT = ' +
      ':JobID'#13#10#13#10'DECLARE @USESAPPLIANCES BIT'#13#10'DECLARE @USESCOUNTERS BIT' +
      #13#10'DECLARE @USESFLOORING BIT'#13#10'DECLARE @USESDESIGNSERVIES BIT'#13#10'DEC' +
      'LARE @USESWINDOWCOVERS BIT '#13#10#13#10'DECLARE @FOUNDAPPLIANCES INT'#13#10'DEC' +
      'LARE @FOUNDCOUNTERS INT'#13#10'DECLARE @FOUNDFLOORING INT'#13#10'DECLARE @FO' +
      'UNDDESIGNSERVIES INT'#13#10'DECLARE @FOUNDWINDOWCOVERS INT'#13#10'DECLARE @F' +
      'OUNDBID INT'#13#10#13#10'SET @FOUNDBID = (SELECT COUNT(JobID) FROM Product' +
      'LineBids WHERE JobID = @JOBID)'#13#10#13#10'IF @FOUNDBID = 0'#13#10'BEGIN'#13#10#9'INSE' +
      'RT INTO ProductLineBids (JobID) VALUES (@JOBID)'#13#10'END '#13#10#13#10'SELECT ' +
      #13#10#9' @USESAPPLIANCES = UsesAppliances'#13#10#9',@USESCOUNTERS = UsesCoun' +
      'ters'#13#10#9',@USESFLOORING = UsesFlooring'#13#10#9',@USESDESIGNSERVIES = Use' +
      'sDesignServies'#13#10#9',@USESWINDOWCOVERS = UsesWindowCovers '#13#10'FROM Co' +
      'ntractorProfile'#13#10'WHERE ContractorID = @CONTRACTORID'#13#10#13#10'IF @USESA' +
      'PPLIANCES = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDAPPLIANCES = (SELECT COUNT(ID) ' +
      'FROM Appliance_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUNDAPPLIANCES ' +
      '= 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET RequestApplianceBid = ' +
      '0, NoApplianceBidReasonID = 5 WHERE JobID = @JOBID'#13#10#9'END'#13#10'END'#13#10#13 +
      #10'IF @USESCOUNTERS = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDCOUNTERS = (SELECT COUN' +
      'T(ID) FROM CounterTop_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUNDCOUN' +
      'TERS = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET RequestCounterTop' +
      'Bid = 0, NoCounterTopBidReasonID = 7 WHERE JobID = @JOBID'#13#10#9'END'#13 +
      #10'END'#13#10#13#10'IF @USESFLOORING = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDFLOORING = (SELE' +
      'CT COUNT(ID) FROM Floor_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUNDFL' +
      'OORING = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET RequestFloorBid' +
      ' = 0, NoFloorBidReasonID = 6 WHERE JobID = @JOBID'#13#10#9'END'#13#10'END'#13#10#13#10 +
      'IF @USESDESIGNSERVIES = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDDESIGNSERVIES = (SE' +
      'LECT COUNT(ID) FROM Design_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUN' +
      'DDESIGNSERVIES = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET Request' +
      'DesignBid = 0, NoDesignBidReasonID = 2 WHERE JobID = @JOBID'#13#10#9'EN' +
      'D'#13#10'END'#13#10#13#10'IF @USESWINDOWCOVERS  = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDWINDOWCOV' +
      'ERS = (SELECT COUNT(ID) FROM Window_Jobs WHERE JobID = @JOBID)'#13#10 +
      #9'IF @FOUNDWINDOWCOVERS = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET' +
      ' RequestwindowBid = 0, NoWindowBidReasonID = 5 WHERE JobID = @JO' +
      'BID'#13#10#9'END'#13#10'END'#13#10
    Connection = dmJobContacts.conMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 859
    Top = 321
  end
end
