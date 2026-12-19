inherited frmContractorDetail: TfrmContractorDetail
  Left = 2219
  Top = 79
  Caption = 'Contractor Detail'
  ClientHeight = 658
  ClientWidth = 848
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 866
  ExplicitHeight = 699
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 639
    Width = 848
    ExplicitTop = 639
    ExplicitWidth = 848
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 848
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmWorkorder.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnContractorHistory: TToolButton
      Left = 9
      Top = 0
      Hint = 'View Contractor History'
      Caption = 'View Contractor History'
      ImageIndex = 13
      ParentShowHint = False
      ShowHint = True
      OnClick = btnContractorHistoryClick
    end
    object ToolButton2: TToolButton
      Left = 50
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 14
      Style = tbsSeparator
    end
  end
  object gbContractorData: TGroupBox [2]
    Left = 0
    Top = 47
    Width = 848
    Height = 169
    Align = alTop
    Caption = 'Contractor Information'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 2
    object lblCompanyName: TLabel
      Left = 68
      Top = 18
      Width = 75
      Height = 13
      Caption = 'Company Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblOwner: TLabel
      Left = 549
      Top = 18
      Width = 32
      Height = 13
      Caption = 'Owner'
      FocusControl = edtOwner
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStreet_Name: TLabel
      Left = 83
      Top = 66
      Width = 60
      Height = 13
      Caption = 'Street Name'
      FocusControl = edtStreet_Name
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAddress2: TLabel
      Left = 95
      Top = 90
      Width = 48
      Height = 13
      Caption = 'Address 2'
      FocusControl = edtAddress2
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCity: TLabel
      Left = 124
      Top = 114
      Width = 19
      Height = 13
      Caption = 'City'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblZip: TLabel
      Left = 129
      Top = 138
      Width = 14
      Height = 13
      Caption = 'Zip'
      FocusControl = edtZip
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStatus: TLabel
      Left = 550
      Top = 42
      Width = 31
      Height = 13
      Caption = 'Status'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAssignedSalesPerson: TLabel
      Left = 474
      Top = 66
      Width = 107
      Height = 13
      Caption = 'Assigned Sales Person'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblBillingTerms: TLabel
      Left = 523
      Top = 90
      Width = 58
      Height = 13
      Caption = 'Billing Terms'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStreetNumber: TLabel
      Left = 73
      Top = 42
      Width = 70
      Height = 13
      Caption = 'Street Number'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLoggedInBy: TLabel
      Left = 518
      Top = 116
      Width = 63
      Height = 13
      Caption = 'Logged In By'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLogInDate: TLabel
      Left = 525
      Top = 140
      Width = 56
      Height = 13
      Caption = 'Log In Date'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtOwner: TDBEdit
      Left = 586
      Top = 16
      Width = 200
      Height = 19
      TabStop = False
      Color = clBtnFace
      Ctl3D = False
      DataField = 'Owner'
      DataSource = dmWorkorder.dsContractor
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaption
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object edtStreet_Name: TDBEdit
      Left = 148
      Top = 64
      Width = 200
      Height = 19
      TabStop = False
      Color = clBtnFace
      Ctl3D = False
      DataField = 'Street_Name'
      DataSource = dmWorkorder.dsContractor
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaption
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object edtAddress2: TDBEdit
      Left = 148
      Top = 88
      Width = 200
      Height = 19
      TabStop = False
      Color = clBtnFace
      Ctl3D = False
      DataField = 'Address2'
      DataSource = dmWorkorder.dsContractor
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaption
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object edtZip: TDBEdit
      Left = 148
      Top = 136
      Width = 200
      Height = 19
      TabStop = False
      Color = clBtnFace
      Ctl3D = False
      DataField = 'Zip'
      DataSource = dmWorkorder.dsContractor
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaption
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object cbCity: TcxDBComboBox
      Left = 148
      Top = 112
      TabStop = False
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfOffice11
      Style.StyleController = StyCtrlEditBoxes
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.TextColor = clInactiveCaption
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.Kind = lfOffice11
      StyleReadOnly.LookAndFeel.Kind = lfOffice11
      TabOrder = 3
      Width = 200
    end
    object cbStatus: TcxDBComboBox
      Left = 586
      Top = 40
      TabStop = False
      DataBinding.DataField = 'AcctStatus'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Style.Color = clBtnFace
      Style.StyleController = StyCtrlEditBoxes
      StyleDisabled.TextColor = clInactiveCaption
      TabOrder = 6
      Width = 200
    end
    object cbAssignedSalesPerson: TcxDBComboBox
      Left = 586
      Top = 64
      TabStop = False
      DataBinding.DataField = 'Sales_Person'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      Style.StyleController = StyCtrlEditBoxes
      StyleDisabled.TextColor = clInactiveCaption
      TabOrder = 7
      Width = 200
    end
    object cbBillingTerms: TcxDBComboBox
      Left = 586
      Top = 88
      TabStop = False
      DataBinding.DataField = 'Billing_Terms'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      Style.StyleController = StyCtrlEditBoxes
      TabOrder = 8
      Width = 200
    end
    object edLogInDate: TDBEdit
      Left = 586
      Top = 136
      Width = 200
      Height = 19
      TabStop = False
      Color = clBtnFace
      Ctl3D = False
      DataField = 'LogInDate'
      DataSource = dmWorkorder.dsContractor
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaption
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
    object edLoggedInBy: TDBEdit
      Left = 586
      Top = 112
      Width = 200
      Height = 19
      TabStop = False
      Color = clBtnFace
      Ctl3D = False
      DataField = 'LoggedInBy'
      DataSource = dmWorkorder.dsContractor
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaption
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object edtStreetNumber: TcxDBMaskEdit
      Left = 148
      Top = 40
      TabStop = False
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfStandard
      Style.StyleController = StyCtrlEditBoxes
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleDisabled.TextColor = clInactiveCaption
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleHot.LookAndFeel.Kind = lfStandard
      StyleReadOnly.LookAndFeel.Kind = lfStandard
      TabOrder = 0
      Width = 200
    end
    object edCompanyName: TcxDBTextEdit
      Left = 148
      Top = 16
      TabStop = False
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      Style.BorderStyle = ebsOffice11
      Style.StyleController = StyCtrlEditBoxes
      StyleDisabled.TextColor = clInactiveCaption
      TabOrder = 11
      Width = 200
    end
  end
  object gbGeneralComments: TGroupBox [3]
    Left = 0
    Top = 216
    Width = 848
    Height = 63
    Align = alTop
    Caption = 'General Comments'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 3
    object memoComments: TcxDBMemo
      Left = 2
      Top = 15
      Align = alClient
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmWorkorder.dsContractor
      Enabled = False
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.StyleController = StyCtrlEditBoxes
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 46
      Width = 844
    end
  end
  object gbContacts: TGroupBox [4]
    Left = 0
    Top = 279
    Width = 848
    Height = 166
    Align = alTop
    Caption = 'Contact Information'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 4
    object grdContacts: TcxGrid
      Left = 2
      Top = 15
      Width = 848
      Height = 149
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 844
      object grdContactsDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = grdContactsDBTableView1Editing
        DataController.DataSource = dmWorkorder.dsLeads_Contacts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Contact'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = frmWorkOrder.styEvenRow
        OnCustomDrawColumnHeader = grdFollowUpDBTableView1CustomDrawColumnHeader
        object grdContactsDBTableView1Name: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 147
        end
        object grdContactsDBTableView1Title: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 131
        end
        object grdContactsDBTableView1Phone: TcxGridDBColumn
          Caption = 'Office Phone'
          DataBinding.FieldName = 'Phone'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 110
        end
        object grdContactsDBTableView1Cell: TcxGridDBColumn
          Caption = 'Cell Phone'
          DataBinding.FieldName = 'Cell'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 110
        end
        object grdContactsDBTableView1Fax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 110
        end
        object grdContactsDBTableView1Email: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 219
        end
        object grdContactsDBTableView1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 30
        end
      end
      object grdContactsDBTableView2: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
      end
      object grdContactsLevel1: TcxGridLevel
        GridView = grdContactsDBTableView1
      end
    end
  end
  object gbFollowup: TGroupBox [5]
    Left = 0
    Top = 445
    Width = 848
    Height = 194
    Align = alClient
    Caption = 'Followup Information'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 5
    object grdFollowUp: TcxGrid
      Left = 2
      Top = 15
      Width = 848
      Height = 178
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 844
      ExplicitHeight = 177
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmWorkorder.dsLeads_FollowUp
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = frmWorkOrder.styEvenRow
        OnCustomDrawColumnHeader = grdFollowUpDBTableView1CustomDrawColumnHeader
        object grdFollowUpDBTableView1EntryDate: TcxGridDBColumn
          Caption = 'Date'
          DataBinding.FieldName = 'EntryDate'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object grdFollowUpDBTableView1UserName: TcxGridDBColumn
          Caption = 'User Name'
          DataBinding.FieldName = 'UserName'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object grdFollowUpDBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object grdFollowUpDBTableView1Comments: TcxGridDBColumn
          Caption = 'Follow-up Comments'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
        object grdFollowUpDBTableView1NextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = grdFollowUpDBTableView1
      end
    end
  end
  object StyCtrlEditBoxes: TcxEditStyleController
    Style.BorderStyle = ebsOffice11
    Style.LookAndFeel.Kind = lfOffice11
    Style.ButtonStyle = btsOffice11
    StyleDisabled.BorderColor = clBlack
    StyleDisabled.BorderStyle = ebsOffice11
    StyleDisabled.LookAndFeel.Kind = lfOffice11
    StyleDisabled.TextColor = clBlack
    StyleDisabled.ButtonStyle = btsOffice11
    StyleFocused.LookAndFeel.Kind = lfOffice11
    StyleHot.LookAndFeel.Kind = lfOffice11
    StyleReadOnly.LookAndFeel.Kind = lfOffice11
    Left = 370
    Top = 63
    PixelsPerInch = 96
  end
end
