inherited frmContractorInfo: TfrmContractorInfo
  Left = 1356
  Top = 88
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Contractor Information for'
  ClientHeight = 680
  ClientWidth = 1202
  WindowState = wsMaximized
  ExplicitWidth = 1220
  ExplicitHeight = 721
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 661
    Width = 1202
    ExplicitTop = 661
    ExplicitWidth = 1202
  end
  object gbContractorData: TGroupBox [1]
    Left = 0
    Top = 0
    Width = 1202
    Height = 237
    Align = alTop
    Caption = ' Customer Data '
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 1
    DesignSize = (
      1202
      237)
    object lblCompanyName: TLabel
      Left = 11
      Top = 19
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
    object lblStreet_Name: TLabel
      Left = 26
      Top = 67
      Width = 60
      Height = 13
      Caption = 'Street Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAddress2: TLabel
      Left = 17
      Top = 90
      Width = 69
      Height = 13
      Caption = 'Suite / PO Box'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCity: TLabel
      Left = 67
      Top = 115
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
      Left = 184
      Top = 139
      Width = 14
      Height = 13
      Caption = 'Zip'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStatus: TLabel
      Left = 489
      Top = 18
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
      Left = 413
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
      Left = 459
      Top = 91
      Width = 61
      Height = 13
      Caption = 'Credit Terms'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblPcntRemodel: TLabel
      Left = 782
      Top = 115
      Width = 94
      Height = 13
      Caption = 'Percent of Remodel'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblPcntNewConst: TLabel
      Left = 767
      Top = 91
      Width = 109
      Height = 13
      Caption = 'Percent of New Const.'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLYearVolume: TLabel
      Left = 789
      Top = 67
      Width = 87
      Height = 13
      Caption = 'Last Years Volume'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCYearVolume: TLabel
      Left = 772
      Top = 43
      Width = 104
      Height = 13
      Caption = 'Current Years Volume'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblRanking: TLabel
      Left = 838
      Top = 18
      Width = 38
      Height = 13
      Caption = 'Ranking'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStreetNumber: TLabel
      Left = 16
      Top = 43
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
      Left = 812
      Top = 173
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
      Left = 819
      Top = 197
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
    object lblLicenseNumber: TLabel
      Left = 40
      Top = 163
      Width = 46
      Height = 13
      Caption = 'License #'
      FocusControl = edLicenseNumber
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStatusDetail: TLabel
      Left = 492
      Top = 43
      Width = 28
      Height = 13
      Caption = 'Stage'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLead_Source: TLabel
      Left = 460
      Top = 186
      Width = 59
      Height = 13
      Caption = 'Lead Source'
    end
    object lblLead_Category: TLabel
      Left = 448
      Top = 162
      Width = 71
      Height = 13
      Caption = 'Lead Category'
    end
    object lblLead_Provider: TLabel
      Left = 453
      Top = 114
      Width = 66
      Height = 13
      Caption = 'Lead Provider'
    end
    object lblWebSite: TLabel
      Left = 43
      Top = 210
      Width = 43
      Height = 13
      Caption = 'Web Site'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblState: TLabel
      Left = 60
      Top = 139
      Width = 26
      Height = 13
      Caption = 'State'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLeadType: TLabel
      Left = 470
      Top = 137
      Width = 50
      Height = 13
      Caption = 'Lead Type'
    end
    object Label1: TLabel
      Left = 13
      Top = 186
      Width = 73
      Height = 13
      Caption = 'Customer Type'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object cbAssignedSalesPerson: TcxDBComboBox
      Left = 526
      Top = 63
      DataBinding.DataField = 'Sales_Person'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.DropDownAutoWidth = False
      Properties.DropDownListStyle = lsFixedList
      Properties.ImmediateDropDownWhenKeyPressed = False
      Properties.IncrementalSearch = False
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 9
      Width = 200
    end
    object cbBillingTerms: TcxDBComboBox
      Left = 526
      Top = 88
      DataBinding.DataField = 'Billing_Terms'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Credit'
        'Credit Hold'
        'No Credit')
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 10
      Width = 200
    end
    object edtLYearVolume: TcxDBCurrencyEdit
      Left = 880
      Top = 64
      DataBinding.DataField = 'Last_Years_Volume'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = True
      Properties.UseThousandSeparator = True
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      TabOrder = 17
      Width = 121
    end
    object edtCYearVolume: TcxDBCurrencyEdit
      Left = 880
      Top = 40
      DataBinding.DataField = 'Current_Years_Volume'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = True
      Properties.UseThousandSeparator = True
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      TabOrder = 16
      Width = 121
    end
    object edLogInDate: TDBEdit
      Left = 880
      Top = 194
      Width = 121
      Height = 21
      Color = clBtnFace
      DataField = 'LogInDate'
      DataSource = dmJobLeads.dsContractors
      ReadOnly = True
      TabOrder = 23
    end
    object edLoggedInBy: TDBEdit
      Left = 880
      Top = 170
      Width = 121
      Height = 21
      Color = clBtnFace
      DataField = 'LoggedInBy'
      DataSource = dmJobLeads.dsContractors
      ReadOnly = True
      TabOrder = 21
    end
    object edtStreetNumber: TcxDBMaskEdit
      Left = 95
      Top = 40
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.IgnoreMaskBlank = True
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfStandard
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleFocused.Color = clInfoBk
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleHot.Color = clSkyBlue
      StyleHot.LookAndFeel.Kind = lfStandard
      TabOrder = 0
      Width = 249
    end
    object memoNotesToAdmin: TcxDBMemo
      Left = 1008
      Top = 40
      Anchors = [akLeft, akTop, akRight]
      DataBinding.DataField = 'NotesToAdmin'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ScrollBars = ssVertical
      TabOrder = 19
      Height = 177
      Width = 181
    end
    object lblNotesToAdmin: TcxLabel
      Left = 1008
      Top = 16
      Caption = 'Notes To Administrator:'
    end
    object edLicenseNumber: TcxDBMaskEdit
      Left = 95
      Top = 160
      DataBinding.DataField = 'LicenseNumber'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d\d\d\d\d\d'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 5
      Width = 249
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 526
      Top = 111
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 12
      Width = 200
    end
    object cbLead_Category: TcxDBComboBox
      Left = 526
      Top = 159
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Existing Contractor'
        'Existing Contact'
        'Existing Trade Partner'
        'Magazine'
        'Signage'
        'Brochure'
        'Direct Mail'
        'Prospecting'
        'Other'
        'Unknown')
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 13
      Width = 200
    end
    object cbLead_Source: TcxDBComboBox
      Left = 526
      Top = 183
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Properties.Sorted = True
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 14
      Width = 200
    end
    object cbCustomerType: TcxDBComboBox
      Left = 95
      Top = 184
      DataBinding.DataField = 'Customer_Type'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Contractor'
        'Designer'
        'Investment Group'
        'Owner')
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 6
      Width = 249
    end
    object edtStreet_Name: TcxDBTextEdit
      Left = 95
      Top = 64
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 1
      Width = 249
    end
    object edtAddress2: TcxDBTextEdit
      Left = 95
      Top = 87
      DataBinding.DataField = 'Address2'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 2
      Width = 249
    end
    object edtZip: TcxDBMaskEdit
      Left = 204
      Top = 136
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.EditMask = '00000;1;_'
      Properties.MaxLength = 0
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 4
      Width = 140
    end
    object cbState: TcxDBComboBox
      Left = 95
      Top = 136
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.Alignment.Vert = taBottomJustify
      Properties.Items.Strings = (
        'CA')
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 3
      Width = 60
    end
    object edtRanking: TcxDBTextEdit
      Left = 880
      Top = 15
      DataBinding.DataField = 'Ranking'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 15
      Width = 49
    end
    object edtPcntNewConst: TcxDBTextEdit
      Left = 881
      Top = 87
      DataBinding.DataField = 'Percent_New_Construction'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Style.Color = clBtnFace
      TabOrder = 18
      Width = 121
    end
    object edtPcntRemodel: TcxDBTextEdit
      Left = 880
      Top = 112
      DataBinding.DataField = 'Percent_Remodel'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Style.Color = clBtnFace
      TabOrder = 20
      Width = 121
    end
    object cbStatus: TcxDBLookupComboBox
      Left = 526
      Top = 16
      DataBinding.DataField = 'AcctStatus'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.Alignment.Horz = taLeftJustify
      Properties.IncrementalFiltering = False
      Properties.KeyFieldNames = 'StatusID'
      Properties.ListColumns = <
        item
          FieldName = 'StatusID'
        end>
      Properties.ListSource = dmJobLeads.dsStatus
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      Style.TextColor = clWindowText
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 7
      Width = 200
    end
    object cbStatusDetail: TcxDBLookupComboBox
      Left = 526
      Top = 40
      DataBinding.DataField = 'StatusDetail'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.Alignment.Horz = taLeftJustify
      Properties.IncrementalFiltering = False
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dmJobLeads.dsStatusDetail
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      Style.TextColor = clWindowText
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 8
      Width = 200
    end
    object cbLead_Type: TcxDBComboBox
      Left = 526
      Top = 134
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Referral'
        'Marketing'
        'Prospecting')
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 11
      Width = 200
    end
    object edWebSite: TcxDBHyperLinkEdit
      Left = 95
      Top = 207
      DataBinding.DataField = 'Web_Site'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      TabOrder = 24
      Width = 133
    end
    object edContractorName: TcxDBTextEdit
      Left = 95
      Top = 15
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 25
      Width = 249
    end
    object edCity: TcxDBTextEdit
      Left = 95
      Top = 112
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dmJobLeads.dsContractors
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 26
      Width = 249
    end
  end
  object gbGeneralComments: TGroupBox [2]
    Left = 0
    Top = 237
    Width = 1202
    Height = 82
    Align = alTop
    Caption = 'General Comments'
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 2
    object memoComments: TcxDBMemo
      Left = 2
      Top = 15
      Align = alClient
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmJobLeads.dsContractors
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 65
      Width = 1198
    end
  end
  object GroupBox1: TGroupBox [3]
    Left = 0
    Top = 467
    Width = 1202
    Height = 194
    Align = alClient
    Caption = ' Follow up Information '
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 3
    object cxGrid2: TcxGrid
      Left = 2
      Top = 15
      Width = 1198
      Height = 177
      Align = alClient
      TabOrder = 0
      object gvFollowup: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmJobLeads.dsContractorFollowup
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = styOddRow
        object gvFollowupEntryDate: TcxGridDBColumn
          DataBinding.FieldName = 'EntryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object gvFollowupUserName: TcxGridDBColumn
          DataBinding.FieldName = 'UserName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object gvFollowupFollowUpSource: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvFollowupContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object gvFollowupComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 634
        end
        object gvFollowupNextFollowUp: TcxGridDBColumn
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvFollowup
      end
    end
  end
  object GroupBox2: TGroupBox [4]
    Left = 0
    Top = 319
    Width = 1202
    Height = 148
    Align = alTop
    Caption = ' Contact Information '
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 4
    object cxGrid1: TcxGrid
      Left = 2
      Top = 15
      Width = 1198
      Height = 131
      Align = alClient
      TabOrder = 0
      object gvContacts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmJobLeads.dsContractorContacts
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = styOddRow
        object gvContactsName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 133
        end
        object gvContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 147
        end
        object gvContactsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object gvContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object gvContactsFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object gvContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvContacts
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 528
    Top = 350
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 610
    Top = 350
  end
  inherited tmrCheckUpdate: TTimer
    Left = 434
    Top = 352
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 694
    Top = 334
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end
