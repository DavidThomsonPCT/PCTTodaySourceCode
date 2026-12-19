inherited frmJobContactsForm: TfrmJobContactsForm
  Left = 951
  Top = 545
  Caption = 'Job Contacts & Roles'
  ClientHeight = 208
  ClientWidth = 877
  Position = poMainFormCenter
  ExplicitWidth = 895
  ExplicitHeight = 249
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 186
    Width = 877
    Height = 22
    ExplicitTop = 186
    ExplicitWidth = 877
    ExplicitHeight = 22
  end
  object pnlContacts: TJvCaptionPanel [1]
    Left = 0
    Top = 0
    Width = 877
    Height = 188
    Align = alTop
    Buttons = []
    Caption = ''
    CaptionColor = clBtnFace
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
    object lblRoleBuyer: TLabel
      Left = 56
      Top = 54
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
      Top = 34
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
      Top = 114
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
      Left = 7
      Top = 73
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
      Left = 13
      Top = 93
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
      Top = 154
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
      Left = 100
      Top = 13
      Width = 51
      Height = 13
      Caption = 'First Name'
    end
    object lblTitle: TLabel
      Left = 276
      Top = 13
      Width = 20
      Height = 13
      Caption = 'Title'
    end
    object lblOffice: TLabel
      Left = 363
      Top = 13
      Width = 40
      Height = 13
      Caption = 'Office #'
    end
    object lblEmail: TLabel
      Left = 716
      Top = 13
      Width = 24
      Height = 13
      Caption = 'Email'
    end
    object lblCell: TLabel
      Left = 473
      Top = 13
      Width = 28
      Height = 13
      Caption = 'Cell #'
    end
    object Label8: TLabel
      Left = 177
      Top = 13
      Width = 50
      Height = 13
      Caption = 'Last Name'
    end
    object lblCustomerService: TLabel
      Left = 0
      Top = 134
      Width = 84
      Height = 13
      Hint = 'Point of contact for Customer Service related issues.'
      Caption = 'Customer Service'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = lblCustomerServiceClick
      OnMouseMove = lblRoleBuyerMouseMove
      OnMouseLeave = lblRoleBuyerMouseLeave
    end
    object cxGrid1: TcxGrid
      Left = 88
      Top = 52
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
      Left = 88
      Top = 72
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
      Left = 88
      Top = 92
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
      Left = 88
      Top = 112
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
      Left = 88
      Top = 32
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
      Left = 88
      Top = 152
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
    object cxGrid7: TcxGrid
      Left = 88
      Top = 132
      Width = 767
      Height = 19
      TabOrder = 6
      object gvCustomerService: TcxGridDBTableView
        OnDblClick = gvCustomerServiceDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvCustomerServiceEditing
        DataController.DataSource = dmcontacts.dsCustomerService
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
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn5: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn6: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn7: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Width = 100
        end
        object cxGridDBColumn12: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'mailto:'
          Width = 300
        end
      end
      object cxGridLevel6: TcxGridLevel
        GridView = gvCustomerService
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 780
    Top = 5
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 812
    Top = 5
  end
  inherited tmrCheckUpdate: TTimer
    Left = 748
    Top = 5
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 384
    Top = 88
  end
end
