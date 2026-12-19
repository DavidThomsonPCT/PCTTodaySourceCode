object frmContractorProfileDEF: TfrmContractorProfileDEF
  Left = 996
  Top = 180
  Caption = 'Contractor Profile Data Entry Form'
  ClientHeight = 701
  ClientWidth = 1232
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlLeft: TPanel
    Left = 0
    Top = 41
    Width = 681
    Height = 660
    Align = alLeft
    TabOrder = 1
    ExplicitHeight = 535
    object pnlContractorInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 679
      Height = 202
      Align = alTop
      Buttons = []
      Caption = 'Contractor Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label5: TLabel
        Left = 53
        Top = 32
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = 'Contractor Name'
      end
      object Label9: TLabel
        Left = 305
        Top = 167
        Width = 18
        Height = 13
        Alignment = taRightJustify
        Caption = 'Fax'
      end
      object Label10: TLabel
        Left = 73
        Top = 59
        Width = 62
        Height = 13
        Alignment = taRightJustify
        Caption = 'Contact/Title'
      end
      object Label8: TLabel
        Left = 94
        Top = 86
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Address'
      end
      object Label12: TLabel
        Left = 88
        Top = 140
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'License #'
      end
      object Label13: TLabel
        Left = 96
        Top = 113
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Website'
      end
      object Label15: TLabel
        Left = 105
        Top = 167
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Phone'
      end
      object edContractorName: TcxDBTextEdit
        Left = 141
        Top = 29
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 309
      end
      object edContactTitle: TcxDBTextEdit
        Left = 141
        Top = 56
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 309
      end
      object edAddress: TcxDBTextEdit
        Left = 141
        Top = 83
        DataBinding.DataField = 'Address'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 309
      end
      object edFax: TcxDBTextEdit
        Left = 329
        Top = 164
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object edPhone: TcxDBTextEdit
        Left = 141
        Top = 164
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 125
      end
      object edLicenseNum: TcxDBTextEdit
        Left = 141
        Top = 137
        DataBinding.DataField = 'LicenseNumber'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 125
      end
      object edWebsite: TcxDBTextEdit
        Left = 141
        Top = 110
        DataBinding.DataField = 'web_site'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 308
      end
    end
    object pnlServices: TJvCaptionPanel
      Left = 1
      Top = 203
      Width = 679
      Height = 456
      Align = alClient
      Buttons = []
      Caption = 'Products and Services Offered'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      ExplicitHeight = 331
      object Label21: TLabel
        Left = 18
        Top = 303
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'Design Services'
      end
      object Label22: TLabel
        Left = 51
        Top = 31
        Width = 42
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinets'
      end
      object Label23: TLabel
        Left = 31
        Top = 167
        Width = 62
        Height = 13
        Alignment = taRightJustify
        Caption = 'Solid Surface'
      end
      object Label24: TLabel
        Left = 55
        Top = 235
        Width = 38
        Height = 13
        Alignment = taRightJustify
        Caption = 'Flooring'
      end
      object Label25: TLabel
        Left = 42
        Top = 99
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appliances'
      end
      object Label26: TLabel
        Left = 9
        Top = 371
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = 'Window Covering'
      end
      object Label27: TLabel
        Left = 170
        Top = 30
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label29: TLabel
        Left = 170
        Top = 98
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label30: TLabel
        Left = 170
        Top = 165
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label31: TLabel
        Left = 170
        Top = 234
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label32: TLabel
        Left = 170
        Top = 302
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label33: TLabel
        Left = 170
        Top = 370
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label34: TLabel
        Left = 435
        Top = 31
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged'
      end
      object Label36: TLabel
        Left = 435
        Top = 99
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged'
      end
      object Label38: TLabel
        Left = 435
        Top = 165
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged'
      end
      object Label40: TLabel
        Left = 435
        Top = 234
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged'
      end
      object Label42: TLabel
        Left = 435
        Top = 303
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged'
      end
      object Label44: TLabel
        Left = 435
        Top = 370
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged'
      end
      object cbCabinetsOffered: TcxDBImageComboBox
        Left = 99
        Top = 27
        DataBinding.DataField = 'UsesCabs'
        DataBinding.DataSource = dsProfile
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
        Properties.OnChange = cbCabinetsOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 50
      end
      object cbDesignServicesOffered: TcxDBImageComboBox
        Left = 99
        Top = 299
        DataBinding.DataField = 'UsesDesignServies'
        DataBinding.DataSource = dsProfile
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
        Properties.OnChange = cbDesignServicesOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 51
      end
      object cbCountertopsOffered: TcxDBImageComboBox
        Left = 99
        Top = 162
        DataBinding.DataField = 'UsesCounters'
        DataBinding.DataSource = dsProfile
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
        Properties.OnChange = cbCountertopsOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 50
      end
      object cbFlooringOffered: TcxDBImageComboBox
        Left = 99
        Top = 231
        DataBinding.DataField = 'UsesFlooring'
        DataBinding.DataSource = dsProfile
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
        Properties.OnChange = cbFlooringOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 50
      end
      object cbAppliancesOffered: TcxDBImageComboBox
        Left = 99
        Top = 95
        DataBinding.DataField = 'UsesAppliances'
        DataBinding.DataSource = dsProfile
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
        Properties.OnChange = cbAppliancesOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 50
      end
      object cbWindowCoveringsOffered: TcxDBImageComboBox
        Left = 99
        Top = 367
        DataBinding.DataField = 'UsesWindowCovers'
        DataBinding.DataSource = dsProfile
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
        Properties.OnChange = cbWindowCoveringsOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 50
      end
      object mCabComments: TcxDBMemo
        Left = 226
        Top = 27
        DataBinding.DataField = 'CabComments'
        DataBinding.DataSource = dsProfile
        Properties.OnChange = cbCabinetsOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Height = 60
        Width = 185
      end
      object mAppComments: TcxDBMemo
        Left = 226
        Top = 93
        DataBinding.DataField = 'AppComments'
        DataBinding.DataSource = dsProfile
        Properties.OnChange = cbAppliancesOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Height = 60
        Width = 185
      end
      object mSSComments: TcxDBMemo
        Left = 226
        Top = 162
        DataBinding.DataField = 'SSComments'
        DataBinding.DataSource = dsProfile
        Properties.OnChange = cbCountertopsOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Height = 60
        Width = 185
      end
      object mFLComments: TcxDBMemo
        Left = 226
        Top = 231
        DataBinding.DataField = 'FLComments'
        DataBinding.DataSource = dsProfile
        Properties.OnChange = cbFlooringOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Height = 60
        Width = 185
      end
      object mDSComments: TcxDBMemo
        Left = 226
        Top = 299
        DataBinding.DataField = 'DSComments'
        DataBinding.DataSource = dsProfile
        Properties.OnChange = cbDesignServicesOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Height = 60
        Width = 185
      end
      object mWCComments: TcxDBMemo
        Left = 226
        Top = 367
        DataBinding.DataField = 'WCComments'
        DataBinding.DataSource = dsProfile
        Properties.OnChange = cbWindowCoveringsOfferedPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Height = 60
        Width = 185
      end
      object edtCabLoggedBy: TcxDBTextEdit
        Left = 476
        Top = 28
        DataBinding.DataField = 'CabLoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 85
      end
      object edtCabLoggedDate: TcxDBDateEdit
        Left = 571
        Top = 27
        DataBinding.DataField = 'CabLoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 90
      end
      object edtAppLoggedBy: TcxDBTextEdit
        Left = 476
        Top = 96
        DataBinding.DataField = 'AppLoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 85
      end
      object edtAppLoggedDate: TcxDBDateEdit
        Left = 571
        Top = 95
        DataBinding.DataField = 'AppLoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 90
      end
      object edtSSLoggedBy: TcxDBTextEdit
        Left = 476
        Top = 162
        DataBinding.DataField = 'SSLoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 85
      end
      object edtSSLoggedDate: TcxDBDateEdit
        Left = 571
        Top = 161
        DataBinding.DataField = 'SSLoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 90
      end
      object edtFLLoggedBy: TcxDBTextEdit
        Left = 476
        Top = 231
        DataBinding.DataField = 'FLLoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 18
        Width = 85
      end
      object edtFLLoggedDate: TcxDBDateEdit
        Left = 571
        Top = 230
        DataBinding.DataField = 'FLLoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 19
        Width = 90
      end
      object edtDSLoggedBy: TcxDBTextEdit
        Left = 476
        Top = 300
        DataBinding.DataField = 'DSLoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 20
        Width = 85
      end
      object edtDSLoggedDate: TcxDBDateEdit
        Left = 571
        Top = 299
        DataBinding.DataField = 'DSLoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 21
        Width = 90
      end
      object edtWCLoggedBy: TcxDBTextEdit
        Left = 476
        Top = 367
        DataBinding.DataField = 'WCLoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 22
        Width = 85
      end
      object edtWCLoggedDate: TcxDBDateEdit
        Left = 571
        Top = 366
        DataBinding.DataField = 'WCLoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 23
        Width = 90
      end
    end
  end
  object pnlRight: TPanel
    Left = 681
    Top = 41
    Width = 551
    Height = 660
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 425
    ExplicitHeight = 535
    object pnlBuying: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 549
      Height = 658
      Align = alClient
      Buttons = []
      Caption = 'Company Buying Profile'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      ExplicitWidth = 423
      ExplicitHeight = 533
      object Label1: TLabel
        Left = 297
        Top = 32
        Width = 81
        Height = 13
        Alignment = taRightJustify
        Caption = 'Areas Worked In'
      end
      object Label2: TLabel
        Left = 311
        Top = 59
        Width = 68
        Height = 13
        Alignment = taRightJustify
        Caption = 'Project Values'
      end
      object Label3: TLabel
        Left = 313
        Top = 107
        Width = 66
        Height = 26
        Alignment = taRightJustify
        Caption = '# of Projects Per Year'
        WordWrap = True
      end
      object Label4: TLabel
        Left = 17
        Top = 139
        Width = 98
        Height = 13
        Alignment = taRightJustify
        Caption = 'Works with Designer'
      end
      object Label6: TLabel
        Left = 55
        Top = 167
        Width = 60
        Height = 13
        Alignment = taRightJustify
        Caption = 'Company Fit'
      end
      object Label11: TLabel
        Left = 15
        Top = 32
        Width = 100
        Height = 13
        Alignment = taRightJustify
        Caption = 'Primary Project Type'
      end
      object Label17: TLabel
        Left = 24
        Top = 368
        Width = 54
        Height = 13
        Caption = 'Comments:'
      end
      object Label14: TLabel
        Left = 24
        Top = 246
        Width = 131
        Height = 13
        Alignment = taCenter
        Caption = 'Previous Cabinet Suppliers:'
        WordWrap = True
      end
      object Label16: TLabel
        Left = 23
        Top = 86
        Width = 91
        Height = 13
        Alignment = taRightJustify
        Caption = 'Submit Proposal To'
      end
      object Label18: TLabel
        Left = 33
        Top = 113
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = 'Years in Business'
      end
      object Label20: TLabel
        Left = 272
        Top = 86
        Width = 106
        Height = 13
        Alignment = taRightJustify
        Caption = 'Average Cabinet Cost'
      end
      object Label19: TLabel
        Left = 63
        Top = 194
        Width = 44
        Height = 13
        Alignment = taRightJustify
        Caption = 'Spoke To'
      end
      object Label7: TLabel
        Left = 342
        Top = 167
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object Label28: TLabel
        Left = 331
        Top = 194
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged Date'
      end
      object memComments: TcxDBMemo
        Left = 24
        Top = 387
        DataBinding.DataField = 'BuyingProfileComments'
        DataBinding.DataSource = dsProfile
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Height = 120
        Width = 495
      end
      object memPrevious: TcxDBMemo
        Left = 24
        Top = 265
        DataBinding.DataField = 'PreviousCabinetSuppliers'
        DataBinding.DataSource = dsProfile
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Height = 75
        Width = 495
      end
      object cbWorkRegion: TcxDBLookupComboBox
        Left = 384
        Top = 29
        DataBinding.DataField = 'Areas'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'Areas'
        Properties.ListColumns = <
          item
            FieldName = 'Areas'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAreas
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 135
      end
      object cbProjectValues: TcxDBLookupComboBox
        Left = 384
        Top = 56
        DataBinding.DataField = 'ProjectValues'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProjectValues'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectValues'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjectValues
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 135
      end
      object cbProjectsPerYear: TcxDBLookupComboBox
        Left = 384
        Top = 110
        DataBinding.DataField = 'ProjectsPerYear'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProjectsPerYear'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectsPerYear'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjectsPerYear
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 135
      end
      object cbUsesDesigner: TcxDBLookupComboBox
        Left = 121
        Top = 137
        DataBinding.DataField = 'UsesDesigner'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'UsesDesigner'
        Properties.ListColumns = <
          item
            FieldName = 'UsesDesigner'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsUsesDesigner
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 135
      end
      object cbCompanyFit: TcxDBLookupComboBox
        Left = 121
        Top = 164
        DataBinding.DataField = 'CompanyFit'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CompanyFit'
        Properties.ListColumns = <
          item
            FieldName = 'CompanyFit'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCompanyFit
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 135
      end
      object cbPrimaryProjectType: TcxDBLookupComboBox
        Left = 121
        Top = 29
        DataBinding.DataField = 'PrimaryConstructionType'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'PrimaryConstructionType'
        Properties.ListColumns = <
          item
            FieldName = 'PrimaryConstructionType'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsConstructionType
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 135
      end
      object cbSubmitProposalTo: TcxDBLookupComboBox
        Left = 121
        Top = 83
        DataBinding.DataField = 'SubmitProposalTo'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SubmitProposalTo'
        Properties.ListColumns = <
          item
            FieldName = 'SubmitProposalTo'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSubmitTo
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 135
      end
      object cbYearsInBusiness: TcxDBLookupComboBox
        Left = 121
        Top = 110
        DataBinding.DataField = 'YearsInBusiness'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'YearsInBusiness'
        Properties.ListColumns = <
          item
            FieldName = 'YearsInBusiness'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsYearsInBusiness
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 135
      end
      object cbAvgCabCost: TcxDBLookupComboBox
        Left = 384
        Top = 83
        DataBinding.DataField = 'AvgCabCost'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'AvgCabCost'
        Properties.ListColumns = <
          item
            FieldName = 'AvgCabCost'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAvgCabCost
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 135
      end
      object edtSpokeTo: TcxDBTextEdit
        Left = 121
        Top = 191
        DataBinding.DataField = 'SpokeTo'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.OnChange = edtSpokeToPropertiesChange
        Style.Color = 11777023
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 135
      end
      object edtLoggedBy: TcxDBTextEdit
        Left = 398
        Top = 164
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 121
      end
      object edtLoggedDate: TcxDBDateEdit
        Left = 398
        Top = 191
        DataBinding.DataField = 'LoggedDate'
        DataBinding.DataSource = dsProfile
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 121
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1232
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1106
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 240
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmLeads.imgLstNavButtons
      ParentColor = False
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
        Action = acSave
      end
      object ToolButton3: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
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
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 141
        Top = 0
        Hint = 'Enable Admin Mode'
        Caption = 'Super User'
        ImageIndex = 20
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton5: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 21
        Style = tbsSeparator
      end
      object ToolButton6: TToolButton
        Left = 188
        Top = 0
        Caption = 'ToolButton6'
        ImageIndex = 21
        OnClick = ToolButton6Click
      end
    end
  end
  object ActionList1: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 407
    Top = 65535
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 19
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      OnExecute = acCancelExecute
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 586
    Top = 65535
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 45273.406229085650000000
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object datProfile: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT TOP 1 *'#13#10'FROM ContractorProfile'#13#10'WHERE ContractorID = :Co' +
      'ntractorID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6387
      end>
    Left = 457
    Top = 90
  end
  object qryContractorInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',C.Areas'#13#10#9',C.ProjectValues'#13#10#9',C.ProjectsPerYear'#13#10 +
      #9',C.UsesDesigner'#13#10#9',C.CompanyFit'#13#10#9',C.Name'#13#10#9',C.Street_Number + ' +
      #39' '#39' + C.Street_Name + '#39' ,'#39' + C.City AS Address'#13#10#9',C.LicenseNumbe' +
      'r'#13#10#9',C.Phone'#13#10#9',C.Fax'#13#10#9',C.BuyingProfile_Comments'#13#10#9',C.Primary_C' +
      'onst_Type'#13#10#9',C.PrimaryContactID'#13#10#9',ISNULL(LC.Name,'#39#39') + '#39'\'#39'+ISNU' +
      'LL(LC.Title,'#39#39') AS ContactNameTitle'#13#10#9',LC.Email'#13#10#9',C.web_site'#13#10#9 +
      ',C.Submit_Proposal_To'#13#10#9',C.Previous_Cabinet_Suppliers'#13#10#9',C.Years' +
      'InBusiness'#13#10#9',C.ShowroomVisit'#13#10#9',C.AvgCabCost'#13#10'FROM Contractor C' +
      #13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = C.PrimaryContact' +
      'ID'#13#10'WHERE C.ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 96080000c
      end>
    Left = 953
    Top = 514
  end
  object dsProfile: TDataSource
    DataSet = cdsProfile
    Left = 457
    Top = 186
  end
  object dsContractorInfo: TDataSource
    DataSet = qryContractorInfo
    Left = 953
    Top = 570
  end
  object dspProfile: TDataSetProvider
    DataSet = datProfile
    Left = 457
    Top = 122
  end
  object cdsProfile: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProfile'
    AfterEdit = cdsProfileAfterEdit
    BeforePost = cdsProfileBeforePost
    OnNewRecord = cdsProfileNewRecord
    Left = 457
    Top = 154
  end
  object qryConstructionType: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT PrimaryConstructionType '#13#10'FROM ContractorProfile' +
      ' '#13#10'ORDER BY PrimaryConstructionType'
    Parameters = <>
    Left = 818
    Top = 320
  end
  object qrySubmitTo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT SubmitProposalTo '#13#10'FROM ContractorProfile '#13#10'ORDE' +
      'R BY SubmitProposalTo'
    Parameters = <>
    Left = 854
    Top = 320
  end
  object qryYearsInBusiness: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT YearsInBusiness '#13#10'FROM ContractorProfile '#13#10'ORDER' +
      ' BY YearsInBusiness'
    Parameters = <>
    Left = 890
    Top = 320
  end
  object qryUsesDesigner: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT UsesDesigner '#13#10'FROM ContractorProfile '#13#10'ORDER BY' +
      ' UsesDesigner'
    Parameters = <>
    Left = 926
    Top = 320
  end
  object qryCompanyFit: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT CompanyFit '#13#10'FROM Contractor '#13#10'ORDER BY CompanyF' +
      'it'
    Parameters = <>
    Left = 962
    Top = 320
  end
  object qryAreas: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT Areas '#13#10'FROM ContractorProfile'#13#10'ORDER BY Areas'
    Parameters = <>
    Left = 998
    Top = 320
  end
  object qryProjectValues: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT ProjectValues '#13#10'FROM Contractor '#13#10'ORDER BY Proje' +
      'ctValues'
    Parameters = <>
    Left = 1034
    Top = 320
  end
  object qryAvgCabCost: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT AvgCabCost '#13#10'FROM Contractor '#13#10'ORDER BY AvgCabCo' +
      'st'
    Parameters = <>
    Left = 1070
    Top = 320
  end
  object qryProjectsPerYear: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT ProjectsPerYear '#13#10'FROM ContractorProfile'#13#10'ORDER ' +
      'BY ProjectsPerYear'
    Parameters = <>
    Left = 1106
    Top = 320
  end
  object dsConstructionType: TDataSource
    DataSet = qryConstructionType
    Left = 818
    Top = 348
  end
  object dsSubmitTo: TDataSource
    DataSet = qrySubmitTo
    Left = 854
    Top = 348
  end
  object dsYearsInBusiness: TDataSource
    DataSet = qryYearsInBusiness
    Left = 890
    Top = 348
  end
  object dsUsesDesigner: TDataSource
    DataSet = qryUsesDesigner
    Left = 926
    Top = 348
  end
  object dsCompanyFit: TDataSource
    DataSet = qryCompanyFit
    Left = 962
    Top = 348
  end
  object dsAreas: TDataSource
    DataSet = qryAreas
    Left = 998
    Top = 348
  end
  object dsProjectValues: TDataSource
    DataSet = qryProjectValues
    Left = 1034
    Top = 348
  end
  object dsAvgCabCost: TDataSource
    DataSet = qryAvgCabCost
    Left = 1070
    Top = 348
  end
  object dsProjectsPerYear: TDataSource
    DataSet = qryProjectsPerYear
    Left = 1106
    Top = 348
  end
  object datNewProfile: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM ContractorProfile'#13#10'WHERE ContractorID = -1'
    Parameters = <>
    Left = 825
    Top = 514
  end
  object dsNewProfile: TDataSource
    DataSet = datNewProfile
    Left = 825
    Top = 562
  end
  object qryAllowProfile: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID, ISNULL(AllowProfile,0) AS AllowProfile'#13#10'FROM gasB' +
      'inder.dbo.Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 641
    Top = 564
  end
end
