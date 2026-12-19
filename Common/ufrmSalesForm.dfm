inherited frmSalesForm: TfrmSalesForm
  Left = 2061
  Top = 66
  Caption = 'Sales Bid Follow-Up Form'
  ClientHeight = 893
  ClientWidth = 871
  ExplicitWidth = 889
  ExplicitHeight = 934
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 874
    Width = 871
    ExplicitTop = 874
    ExplicitWidth = 871
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 871
    Height = 39
    ButtonHeight = 41
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmcontacts.imgList
    ParentColor = False
    TabOrder = 1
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
      ImageIndex = 6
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
      ImageIndex = 4
      Style = tbsSeparator
    end
    object btnReopenBid: TToolButton
      Left = 141
      Top = 0
      Hint = 'Reopen Closed Bid'
      Caption = 'btnReopenBid'
      Enabled = False
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnReopenBidClick
    end
    object btnReassignSalesRep: TToolButton
      Left = 180
      Top = 0
      Hint = 'Reassign Sales Rep'
      Caption = 'btnReassignSalesRep'
      Enabled = False
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      OnClick = btnReassignSalesRepClick
    end
    object ToolButton3: TToolButton
      Left = 219
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 19
      Style = tbsSeparator
    end
  end
  object pnljobinfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 871
    Height = 194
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
    TabOrder = 2
    OnResize = pnljobinfoResize
    object gbjobsiteinfo: TGroupBox
      Left = 415
      Top = 21
      Width = 442
      Height = 160
      Caption = 'Job Site Information'
      TabOrder = 0
      object lblcity: TLabel
        Left = 258
        Top = 54
        Width = 19
        Height = 13
        Caption = 'City'
      end
      object lblstate: TLabel
        Left = 251
        Top = 81
        Width = 26
        Height = 13
        Caption = 'State'
      end
      object lblzip: TLabel
        Left = 263
        Top = 108
        Width = 14
        Height = 13
        Caption = 'Zip'
      end
      object lblsuitepobox: TLabel
        Left = 14
        Top = 108
        Width = 69
        Height = 13
        Caption = 'Suite / PO Box'
      end
      object lblstreetname: TLabel
        Left = 23
        Top = 81
        Width = 60
        Height = 13
        Caption = 'Street Name'
      end
      object lblstreetnum: TLabel
        Left = 42
        Top = 54
        Width = 41
        Height = 13
        Caption = 'Street #'
      end
      object lbljobname: TLabel
        Left = 36
        Top = 27
        Width = 47
        Height = 13
        Caption = 'Job Name'
      end
      object lblSiteComments: TLabel
        Left = 12
        Top = 135
        Width = 71
        Height = 13
        Caption = 'Site Comments'
      end
      object edjsstreetnum: TcxDBTextEdit
        Left = 89
        Top = 51
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 150
      end
      object edjscity: TcxDBTextEdit
        Left = 283
        Top = 51
        DataBinding.DataField = 'job_location'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 150
      end
      object edjsstate: TcxDBTextEdit
        Left = 283
        Top = 78
        DataBinding.DataField = 'state'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 50
      end
      object edjszip: TcxDBTextEdit
        Left = 283
        Top = 105
        DataBinding.DataField = 'zip'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 50
      end
      object edjssuitepobox: TcxDBTextEdit
        Left = 89
        Top = 105
        DataBinding.DataField = 'suitepobox'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 150
      end
      object edjsstreetname: TcxDBTextEdit
        Left = 89
        Top = 78
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 150
      end
      object edjobname: TcxDBTextEdit
        Left = 89
        Top = 24
        DataBinding.DataField = 'job_name'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 6
        Width = 150
      end
      object memSiteComments: TcxDBMemo
        Left = 89
        Top = 132
        DataBinding.DataField = 'jobsitecomments'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        TabOrder = 7
        Height = 21
        Width = 344
      end
    end
    object gbJobInfo: TGroupBox
      Left = 4
      Top = 21
      Width = 405
      Height = 160
      Caption = 'Job Information'
      TabOrder = 1
      object lbljobnum: TLabel
        Left = 27
        Top = 27
        Width = 28
        Height = 13
        Caption = 'Job #'
      end
      object lblpart: TLabel
        Left = 139
        Top = 27
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object lblTeam: TLabel
        Left = 133
        Top = 54
        Width = 26
        Height = 13
        Caption = 'Team'
      end
      object lblJobOwner: TLabel
        Left = 21
        Top = 105
        Width = 32
        Height = 13
        Caption = 'Owner'
      end
      object lblBuyer: TLabel
        Left = 25
        Top = 80
        Width = 28
        Height = 13
        Caption = 'Buyer'
      end
      object lblSiteReady: TLabel
        Left = 236
        Top = 81
        Width = 78
        Height = 13
        Alignment = taRightJustify
        Caption = 'Site Ready Date'
        WordWrap = True
      end
      object lblCommittedDel: TLabel
        Left = 221
        Top = 133
        Width = 93
        Height = 13
        Alignment = taRightJustify
        Caption = 'Committed Delivery'
      end
      object lblSalesRep: TLabel
        Left = 8
        Top = 54
        Width = 47
        Height = 13
        Caption = 'Sales Rep'
      end
      object lblUnits: TLabel
        Left = 266
        Top = 27
        Width = 48
        Height = 13
        Caption = '# of Units'
      end
      object lblMarket: TLabel
        Left = 280
        Top = 54
        Width = 33
        Height = 13
        Alignment = taRightJustify
        Caption = 'Market'
      end
      object lblcontractor: TLabel
        Left = 3
        Top = 133
        Width = 52
        Height = 13
        Caption = 'Contractor'
      end
      object Label5: TLabel
        Left = 225
        Top = 101
        Width = 87
        Height = 26
        Alignment = taRightJustify
        Caption = 'Customer Expected Delivery'
        WordWrap = True
      end
      object edJobNum: TcxTextEdit
        Left = 61
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        OnEnter = edJobNumEnter
        OnExit = edJobNumExit
        OnKeyDown = edJobNumKeyDown
        Width = 65
      end
      object cbPart: TcxComboBox
        Left = 165
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        OnEnter = cbPartEnter
        OnExit = cbPartExit
        OnKeyDown = cbPartKeyDown
        Width = 50
      end
      object edTeam: TcxDBTextEdit
        Left = 165
        Top = 51
        DataBinding.DataField = 'team'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 50
      end
      object edJobOwner: TcxDBTextEdit
        Left = 61
        Top = 104
        DataBinding.DataField = 'owner'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 154
      end
      object edBuyer: TcxDBTextEdit
        Left = 61
        Top = 78
        DataBinding.DataField = 'buyer'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 154
      end
      object edSiteReady: TcxDBDateEdit
        Left = 320
        Top = 78
        DataBinding.DataField = 'site_ready_date'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.OnEditValueChanged = edSiteReadyPropertiesEditValueChanged
        Properties.OnInitPopup = edSiteReadyPropertiesInitPopup
        TabOrder = 5
        Width = 80
      end
      object edCommittedDel: TcxDBDateEdit
        Left = 320
        Top = 130
        DataBinding.DataField = 'committed_delivery_date'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        TabOrder = 6
        Width = 80
      end
      object edSalesRep: TcxDBTextEdit
        Left = 61
        Top = 51
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 7
        Width = 65
      end
      object edUnits: TcxDBTextEdit
        Left = 320
        Top = 24
        DataBinding.DataField = 'Number_Of_Units'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 8
        Width = 80
      end
      object cbMarkets: TcxDBComboBox
        Left = 319
        Top = 51
        DataBinding.DataField = 'bidtype'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        TabOrder = 9
        Width = 80
      end
      object edcontractor: TcxDBTextEdit
        Left = 61
        Top = 130
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dmcontacts.dsgrid
        Enabled = False
        Properties.Alignment.Horz = taCenter
        TabOrder = 10
        Width = 150
      end
      object edCustomerExpected: TcxDBDateEdit
        Left = 320
        Top = 103
        DataBinding.DataField = 'Customer_Expected_Delivery'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.OnChange = edCustomerExpectedPropertiesChange
        TabOrder = 11
        Width = 80
      end
    end
  end
  object pnlContacts: TJvCaptionPanel [3]
    Left = 0
    Top = 233
    Width = 871
    Height = 184
    Align = alTop
    Buttons = []
    Caption = 'Contacts & Roles'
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
    OnResize = pnljobinfoResize
    object lblRoleBuyer: TLabel
      Left = 56
      Top = 70
      Width = 28
      Height = 13
      Hint = 
        'Signs and approves final drawings and final contract. Point of c' +
        'ontact for invoice and payment.'
      Caption = 'Buyer'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblRoleBuyerClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object lblRoleContractor: TLabel
      Left = 32
      Top = 50
      Width = 52
      Height = 13
      Hint = 'Point of contact for the job.'
      Caption = 'Contractor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblRoleContractorClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object lblRoleDesigner: TLabel
      Left = 42
      Top = 130
      Width = 42
      Height = 13
      Hint = 'Project design contact.'
      Caption = 'Designer'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblRoleDesignerClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object lblRoleOwner: TLabel
      Left = 9
      Top = 89
      Width = 77
      Height = 13
      Hint = 'Owner of the property.'
      Caption = 'Property Owner'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblRoleOwnerClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object lblRoleJobSuper: TLabel
      Left = 15
      Top = 109
      Width = 71
      Height = 13
      Hint = 
        'Point of contact for the job site and site updates such as deliv' +
        'ery and site ready dates.'
      Caption = 'Job Supervisor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblRoleJobSuperClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object lblRoleOther: TLabel
      Left = 56
      Top = 150
      Width = 28
      Height = 13
      Hint = 'Other contacts that do not fit into above categories.'
      Caption = 'Other'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblRoleOtherClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object lblName: TLabel
      Left = 102
      Top = 29
      Width = 51
      Height = 13
      Caption = 'First Name'
    end
    object lblTitle: TLabel
      Left = 278
      Top = 29
      Width = 20
      Height = 13
      Caption = 'Title'
    end
    object lblOffice: TLabel
      Left = 365
      Top = 29
      Width = 40
      Height = 13
      Caption = 'Office #'
    end
    object lblEmail: TLabel
      Left = 718
      Top = 29
      Width = 24
      Height = 13
      Caption = 'Email'
    end
    object lblCell: TLabel
      Left = 475
      Top = 29
      Width = 28
      Height = 13
      Caption = 'Cell #'
    end
    object Label8: TLabel
      Left = 179
      Top = 29
      Width = 50
      Height = 13
      Caption = 'Last Name'
    end
    object cxGrid1: TcxGrid
      Left = 90
      Top = 68
      Width = 767
      Height = 19
      TabOrder = 0
      object gvBuyer: TcxGridDBTableView
        OnDblClick = gvBuyerDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvBuyerEditing
        DataController.DataSource = dmcontacts.dsBuyer
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        Styles.Background = dmcontacts.cxStyle1
        Styles.Content = dmcontacts.cxStyle1
        Styles.ContentEven = dmcontacts.cxStyle1
        Styles.ContentOdd = dmcontacts.cxStyle1
        Styles.Inactive = dmcontacts.cxStyle1
        object gvBuyerFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvBuyerLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvBuyerTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvBuyerPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvBuyerCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvBuyerEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          Width = 300
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvBuyer
      end
    end
    object cxGrid2: TcxGrid
      Left = 90
      Top = 88
      Width = 767
      Height = 19
      TabOrder = 1
      object gvOwner: TcxGridDBTableView
        OnDblClick = gvOwnerDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvOwnerEditing
        DataController.DataSource = dmcontacts.dsOwner
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        Styles.Background = dmcontacts.cxStyle1
        Styles.Content = dmcontacts.cxStyle1
        Styles.ContentEven = dmcontacts.cxStyle1
        Styles.ContentOdd = dmcontacts.cxStyle1
        Styles.Inactive = dmcontacts.cxStyle1
        object gvOwnerFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvOwnerLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn2: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn3: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn4: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvOwnerEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'mailto:'
          Width = 300
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvOwner
      end
    end
    object cxGrid3: TcxGrid
      Left = 90
      Top = 108
      Width = 767
      Height = 19
      TabOrder = 2
      object gvJobSuper: TcxGridDBTableView
        OnDblClick = gvJobSuperDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvJobSuperEditing
        DataController.DataSource = dmcontacts.dsJobSuper
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        Styles.Background = dmcontacts.cxStyle1
        Styles.Content = dmcontacts.cxStyle1
        Styles.ContentEven = dmcontacts.cxStyle1
        Styles.ContentOdd = dmcontacts.cxStyle1
        Styles.Inactive = dmcontacts.cxStyle1
        object gvJobSuperFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvJobSuperLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn9: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn10: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn11: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvJobSuperEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'mailto:'
          Width = 300
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = gvJobSuper
      end
    end
    object cxGrid4: TcxGrid
      Left = 90
      Top = 128
      Width = 767
      Height = 19
      TabOrder = 3
      object gvDesigner: TcxGridDBTableView
        OnDblClick = gvDesignerDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvDesignerEditing
        DataController.DataSource = dmcontacts.dsDesigner
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        Styles.Background = dmcontacts.cxStyle1
        Styles.Content = dmcontacts.cxStyle1
        Styles.ContentEven = dmcontacts.cxStyle1
        Styles.ContentOdd = dmcontacts.cxStyle1
        Styles.Inactive = dmcontacts.cxStyle1
        object gvDesignerFirst_Name: TcxGridDBColumn
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvDesignerLast_Name: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn16: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn17: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn18: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvDesignerEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'mailto:'
          Width = 300
        end
      end
      object cxGridLevel3: TcxGridLevel
        GridView = gvDesigner
      end
    end
    object cxGrid5: TcxGrid
      Left = 90
      Top = 48
      Width = 767
      Height = 19
      TabOrder = 4
      object gvContractor: TcxGridDBTableView
        OnDblClick = gvContractorDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvContractorEditing
        DataController.DataSource = dmcontacts.dsContractor
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        Styles.Background = dmcontacts.cxStyle1
        Styles.Content = dmcontacts.cxStyle1
        Styles.ContentEven = dmcontacts.cxStyle1
        Styles.ContentOdd = dmcontacts.cxStyle1
        Styles.Inactive = dmcontacts.cxStyle1
        object gvContractorFirst_Name: TcxGridDBColumn
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvContractorLast_Name: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn23: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn24: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn25: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvContractorEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'mailto:'
          Width = 300
        end
      end
      object cxGridLevel4: TcxGridLevel
        GridView = gvContractor
      end
    end
    object cxGrid6: TcxGrid
      Left = 90
      Top = 148
      Width = 767
      Height = 19
      TabOrder = 5
      object gvOther: TcxGridDBTableView
        OnDblClick = gvOtherDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvOtherEditing
        DataController.DataSource = dmcontacts.dsOther
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.FocusRect = False
        OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        Preview.AutoHeight = False
        Styles.Background = dmcontacts.cxStyle1
        Styles.Content = dmcontacts.cxStyle1
        Styles.ContentEven = dmcontacts.cxStyle1
        Styles.ContentOdd = dmcontacts.cxStyle1
        Styles.Inactive = dmcontacts.cxStyle1
        object gvOtherFirst_Name: TcxGridDBColumn
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvOtherLast_Name: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn30: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn31: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn32: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object gvOtherEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'mailto:'
          Width = 300
        end
      end
      object cxGridLevel5: TcxGridLevel
        GridView = gvOther
      end
    end
  end
  object pnlBidInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 417
    Width = 871
    Height = 186
    Align = alTop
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
    TabOrder = 4
    object gbBid: TGroupBox
      Left = 4
      Top = 22
      Width = 329
      Height = 153
      Caption = 'Bid Information'
      TabOrder = 0
      object lblBidDate: TLabel
        Left = 21
        Top = 24
        Width = 40
        Height = 13
        Caption = 'Bid Date'
      end
      object lblBidAmount: TLabel
        Left = 7
        Top = 51
        Width = 54
        Height = 13
        Caption = 'Bid Amount'
      end
      object lblBidLF: TLabel
        Left = 33
        Top = 78
        Width = 28
        Height = 13
        Caption = 'Bid LF'
      end
      object lblBidType: TLabel
        Left = 179
        Top = 24
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bid Type'
      end
      object lblBidComments: TLabel
        Left = 11
        Top = 102
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label7: TLabel
        Left = 165
        Top = 46
        Width = 55
        Height = 26
        Alignment = taRightJustify
        Caption = 'Contractor Job Status'
        WordWrap = True
      end
      object edBidDate: TcxDBDateEdit
        Left = 67
        Top = 21
        DataBinding.DataField = 'bidsubmitted'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 0
        OnExit = edBidDateExit
        Width = 80
      end
      object edBidLF: TcxDBTextEdit
        Left = 67
        Top = 75
        DataBinding.DataField = 'LFbid'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 1
        Width = 80
      end
      object edBidAmount: TcxDBCurrencyEdit
        Left = 67
        Top = 48
        DataBinding.DataField = 'bidamount'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 2
        Width = 80
      end
      object memoComments: TcxDBMemo
        Left = 67
        Top = 102
        DataBinding.DataField = 'comments'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 3
        Height = 46
        Width = 239
      end
      object cbJobStatus: TcxDBComboBox
        Left = 226
        Top = 48
        DataBinding.DataField = 'CustomerJobStatus'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.Items.Strings = (
          'Bidding'
          'Awarded')
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 4
        Width = 80
      end
      object cbbidlogtype: TcxDBComboBox
        Left = 226
        Top = 20
        DataBinding.DataField = 'bidlogtype'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Draw'
          'LF'
          'LF-Draw')
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 5
        Width = 80
      end
    end
    object gbCloseBid: TGroupBox
      Left = 516
      Top = 22
      Width = 341
      Height = 153
      Caption = 'Close Bid Information'
      TabOrder = 1
      DesignSize = (
        341
        153)
      object lblBidResult: TLabel
        Left = 25
        Top = 22
        Width = 65
        Height = 13
        Caption = 'Close Reason'
      end
      object lblResultDate: TLabel
        Left = 201
        Top = 78
        Width = 52
        Height = 13
        Caption = 'Close Date'
      end
      object lblAwardReason: TLabel
        Left = 11
        Top = 102
        Width = 79
        Height = 13
        Alignment = taRightJustify
        Caption = 'Close Comments'
      end
      object lblAwardedTo: TLabel
        Left = 32
        Top = 76
        Width = 58
        Height = 13
        Caption = 'Awarded To'
      end
      object cbBidResult: TcxDBComboBox
        Left = 96
        Top = 19
        DataBinding.DataField = 'bidresult'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.Items.Strings = (
          'Cont. Not Awarded'
          'Lost'
          'Never Built'
          'Never Bid'
          'Infill Sales'
          'Production Sales'
          'Transferred')
        Properties.OnChange = cbBidResultPropertiesChange
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 0
        OnClick = cbBidResultExit
        OnExit = cbBidResultExit
        Width = 100
      end
      object edResultDate: TcxDBDateEdit
        Left = 255
        Top = 75
        DataBinding.DataField = 'bidresultdate'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Properties.OnChange = edResultDatePropertiesChange
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 1
        Width = 80
      end
      object cbAwardedTo: TcxDBComboBox
        Left = 96
        Top = 73
        DataBinding.DataField = 'awardedto'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        Properties.OnPopup = cbAwardedToPropertiesPopup
        TabOrder = 2
        OnClick = LostBidsExit
        OnEditing = cbAwardedToEditing
        OnExit = LostBidsExit
        Width = 100
      end
      object memoAwardReason: TcxDBMemo
        Left = 96
        Top = 99
        Anchors = [akLeft, akTop, akRight]
        DataBinding.DataField = 'awardreason'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 3
        OnExit = LostBidsExit
        Height = 51
        Width = 239
      end
      object lblCloseDetail: TcxLabel
        Left = 30
        Top = 47
        Caption = 'Close Detail'
      end
      object cbBidCloseDetail: TcxDBLookupComboBox
        Left = 96
        Top = 46
        DataBinding.DataField = 'Close_Detail_ID'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Detail'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmLeads.dsBidCloseDetail
        Properties.OnChange = cbBidResultPropertiesChange
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        StyleHot.Color = clWindow
        TabOrder = 5
        OnExit = cbBidCloseDetailExit
        Width = 100
      end
    end
    object GroupBox1: TGroupBox
      Left = 339
      Top = 22
      Width = 171
      Height = 153
      Caption = 'Sales Information'
      TabOrder = 2
      object Label1: TLabel
        Left = 21
        Top = 24
        Width = 51
        Height = 13
        Caption = 'Sales Date'
      end
      object Label2: TLabel
        Left = 7
        Top = 51
        Width = 65
        Height = 13
        Caption = 'Sales Amount'
      end
      object Label3: TLabel
        Left = 33
        Top = 75
        Width = 39
        Height = 13
        Caption = 'Sales LF'
      end
      object Label4: TLabel
        Left = 10
        Top = 117
        Width = 62
        Height = 26
        Alignment = taRightJustify
        Caption = 'Green Folder Complete'
        WordWrap = True
      end
      object edSalesDate: TcxDBDateEdit
        Left = 78
        Top = 21
        DataBinding.DataField = 'Approved_Sales'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 0
        OnExit = edBidDateExit
        Width = 80
      end
      object edSalesLF: TcxDBTextEdit
        Left = 78
        Top = 75
        DataBinding.DataField = 'LF_SIZE'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 1
        Width = 80
      end
      object edSalesAmount: TcxDBCurrencyEdit
        Left = 78
        Top = 48
        DataBinding.DataField = 'Sales_Amount'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 2
        Width = 80
      end
      object edGreenFolderComplete: TcxDBDateEdit
        Left = 78
        Top = 119
        DataBinding.DataField = 'Green_Folder_Completed'
        DataBinding.DataSource = dmLeads.dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = edBidDatePropertiesEditValueChanged
        TabOrder = 3
        OnExit = edBidDateExit
        Width = 80
      end
    end
  end
  object pnlBidFollowUp: TJvCaptionPanel [5]
    Left = 0
    Top = 603
    Width = 871
    Height = 240
    Align = alTop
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
    TabOrder = 5
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 20
      Width = 863
      Height = 213
      Align = alClient
      TabOrder = 0
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = grdFollowUpDBTableView1Editing
        OnEditKeyDown = grdFollowUpDBTableView1EditKeyDown
        DataController.DataSource = dmLeads.dsFollowUp
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnColumnHeaderClick = grdFollowUpDBTableView1ColumnHeaderClick
        object grdFollowUpDBTableView1Login_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'datelogged'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object grdFollowUpDBTableView1User_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'userlogged'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object grdFollowUpDBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object grdFollowUpDBTableView1Comments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'why'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 500
        end
        object grdFollowUpDBTableView1FollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'changeto'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = grdFollowUpDBTableView1
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 770
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 802
  end
  inherited tmrCheckUpdate: TTimer
    Left = 738
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 634
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Job Contacts & Roles')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44207.488388194450000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object cxEditStyleControllerRequired: TcxEditStyleController
    Style.Color = 8421631
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 412
    Top = 1
    PixelsPerInch = 96
  end
  object cxEditStyleControllerNormal: TcxEditStyleController
    Style.Color = clWhite
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.TextColor = clWindowText
    Style.IsFontAssigned = True
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.Color = clBtnFace
    StyleDisabled.TextColor = clGrayText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 488
    Top = 3
    PixelsPerInch = 96
  end
end
