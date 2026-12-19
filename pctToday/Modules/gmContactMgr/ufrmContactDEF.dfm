inherited frmContactDEF: TfrmContactDEF
  Left = 651
  Top = 73
  Caption = 'Contact Data Entry Form'
  ClientHeight = 853
  ClientWidth = 962
  ExplicitWidth = 980
  ExplicitHeight = 893
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 834
    Width = 962
    ExplicitTop = 834
    ExplicitWidth = 962
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 962
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmContactMgr.imgLstButtonGlyphs
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object tbSeparator1: TToolButton
      Left = 0
      Top = 0
      Width = 10
      Caption = 'tbSeparator1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 10
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 51
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 10
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 92
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 100
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 141
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 182
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 223
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object pnlContactData: TJvCaptionPanel [2]
    Left = 0
    Top = 240
    Width = 962
    Height = 391
    Align = alTop
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object gbCompanyData: TGroupBox
      Left = 1
      Top = 23
      Width = 946
      Height = 361
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object gbCompanyMailingAddress: TGroupBox
        Left = 364
        Top = 8
        Width = 298
        Height = 158
        Caption = 'Company Mailing Address'
        TabOrder = 0
        object lblStreetNumber: TLabel
          Left = 30
          Top = 39
          Width = 41
          Height = 13
          Caption = 'Street #'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblStreetName: TLabel
          Left = 132
          Top = 32
          Width = 30
          Height = 26
          Alignment = taRightJustify
          Caption = 'Street Name'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object lblAddress2: TLabel
          Left = 36
          Top = 53
          Width = 35
          Height = 26
          Alignment = taRightJustify
          Caption = 'Suite PO Box'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object lblCity: TLabel
          Left = 52
          Top = 85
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
        object lblState: TLabel
          Left = 45
          Top = 109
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
        object lblZip: TLabel
          Left = 147
          Top = 109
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
        object edCompanyStreet_Number: TcxDBTextEdit
          Left = 77
          Top = 36
          DataBinding.DataField = 'Street_Number'
          DataBinding.DataSource = dmContactMgr.dscon
          Enabled = False
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 0
          Width = 50
        end
        object edCompanyStreet_Name: TcxDBTextEdit
          Left = 168
          Top = 36
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dmContactMgr.dscon
          Enabled = False
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 1
          Width = 91
        end
        object edCompanyAddress2: TcxDBTextEdit
          Left = 77
          Top = 59
          DataBinding.DataField = 'Address2'
          DataBinding.DataSource = dmContactMgr.dscon
          Enabled = False
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 2
          Width = 182
        end
        object cbCompanyCity: TcxDBComboBox
          Left = 77
          Top = 82
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dmContactMgr.dscon
          Enabled = False
          Properties.ReadOnly = False
          Properties.Sorted = True
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 3
          Width = 182
        end
        object cbCompanyState: TcxDBComboBox
          Left = 77
          Top = 105
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dmContactMgr.dscon
          Enabled = False
          Properties.Alignment.Vert = taBottomJustify
          Properties.Items.Strings = (
            'CA')
          Properties.ReadOnly = False
          Properties.Sorted = True
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 4
          Width = 50
        end
        object edCompanyZip: TcxDBTextEdit
          Left = 168
          Top = 105
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dmContactMgr.dscon
          Enabled = False
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 5
          Width = 91
        end
        object cbCompanyPrimary: TcxDBCheckBox
          Left = 188
          Top = 6
          TabStop = False
          Caption = 'Primary Address'
          DataBinding.DataField = 'Company_Primary_Address'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          TabOrder = 6
        end
      end
      object gbContactMailingAddress: TGroupBox
        Left = 669
        Top = 9
        Width = 276
        Height = 158
        Caption = 'Contact Mailing Address'
        TabOrder = 2
        object lblContactStreetNum: TLabel
          Left = 16
          Top = 39
          Width = 41
          Height = 13
          Caption = 'Street #'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblContactStreetName: TLabel
          Left = 116
          Top = 30
          Width = 33
          Height = 26
          Alignment = taRightJustify
          Caption = 'Street Name'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object lblSuitePOBox: TLabel
          Left = 22
          Top = 54
          Width = 35
          Height = 26
          Alignment = taRightJustify
          Caption = 'Suite PO Box'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object lblContactCity: TLabel
          Left = 38
          Top = 85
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
        object lblContactState: TLabel
          Left = 31
          Top = 108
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
        object lblContactZip: TLabel
          Left = 135
          Top = 108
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
        object edContactStreet_Number: TcxDBTextEdit
          Left = 64
          Top = 36
          DataBinding.DataField = 'Street_Number'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 1
          Width = 50
        end
        object edContactStreet_Name: TcxDBTextEdit
          Left = 155
          Top = 36
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 2
          Width = 91
        end
        object edContactAddress2: TcxDBTextEdit
          Left = 64
          Top = 59
          DataBinding.DataField = 'Address2'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 3
          Width = 182
        end
        object cbContactState: TcxDBComboBox
          Left = 64
          Top = 105
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Alignment.Vert = taBottomJustify
          Properties.Items.Strings = (
            'CA')
          Properties.ReadOnly = False
          Properties.Sorted = True
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 5
          Width = 50
        end
        object edContactZip: TcxDBTextEdit
          Left = 155
          Top = 105
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 6
          Width = 91
        end
        object cbContactCity: TcxDBLookupComboBox
          Left = 64
          Top = 82
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.KeyFieldNames = 'City'
          Properties.ListColumns = <
            item
              FieldName = 'City'
            end>
          Properties.ListSource = dmContactMgr.dsCities
          TabOrder = 4
          Width = 182
        end
        object cbContactPrimary: TcxDBCheckBox
          Left = 169
          Top = 6
          TabStop = False
          Caption = 'Primary Address'
          DataBinding.DataField = 'Contact_Primary_Address'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          TabOrder = 0
        end
      end
      object gbClose: TGroupBox
        Left = 669
        Top = 172
        Width = 276
        Height = 180
        Caption = 'Marketing Information'
        TabOrder = 5
        object cbQuarterlyNewsletters: TcxDBCheckBox
          Left = 15
          Top = 35
          TabStop = False
          Caption = 'Quarterly Newsletters'
          DataBinding.DataField = 'QuarterlyNewsletters'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 0
        end
        object cbEphoto: TcxDBCheckBox
          Left = 15
          Top = 81
          TabStop = False
          Caption = 'Bi-Weekly E-Photo'
          DataBinding.DataField = 'BiWeeklyEPhoto'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 1
        end
        object cbYearlyCalendar: TcxDBCheckBox
          Left = 15
          Top = 58
          TabStop = False
          Caption = 'Yearly Calendar'
          DataBinding.DataField = 'YearlyCalendar'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 2
        end
        object cbMarketingPacket: TcxDBCheckBox
          Left = 15
          Top = 104
          TabStop = False
          Caption = 'Standard Packet'
          DataBinding.DataField = 'StandardPacket'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 3
        end
        object cbIdeabook: TcxDBCheckBox
          Left = 146
          Top = 58
          TabStop = False
          Caption = 'Idea Book / Brochure'
          DataBinding.DataField = 'IdeaBook'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 4
        end
        object cbPromotions: TcxDBCheckBox
          Left = 147
          Top = 104
          TabStop = False
          Caption = 'Promotions'
          DataBinding.DataField = 'Promotions'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 5
        end
        object cbEMarketing: TcxDBCheckBox
          Left = 146
          Top = 81
          TabStop = False
          Caption = 'E-Marketing'
          DataBinding.DataField = 'EMarketing'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 6
        end
        object cbWebsiteUpdates: TcxDBCheckBox
          Left = 146
          Top = 35
          TabStop = False
          Caption = 'Website Updates'
          DataBinding.DataField = 'WebsiteUpdates'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.NullStyle = nssUnchecked
          TabOrder = 7
        end
      end
      object GroupBox3: TGroupBox
        Left = 365
        Top = 172
        Width = 298
        Height = 180
        Caption = 'E-Information'
        TabOrder = 4
        object lblEmail: TLabel
          Left = 35
          Top = 38
          Width = 63
          Height = 13
          Caption = 'Primary Email'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblEmail2: TLabel
          Left = 23
          Top = 61
          Width = 72
          Height = 13
          Caption = 'Alternate Email'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblLinkedIn: TLabel
          Left = 52
          Top = 84
          Width = 43
          Height = 13
          Caption = 'Linked In'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblUnsubscribePrimaryEmail: TLabel
          Left = 37
          Top = 107
          Width = 124
          Height = 13
          Alignment = taRightJustify
          Caption = 'Unsubscribe Primary Email'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblUnsubscribeAlternateEmail: TLabel
          Left = 28
          Top = 130
          Width = 133
          Height = 13
          Alignment = taRightJustify
          Caption = 'Unsubscribe Alternate Email'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edEmail: TcxDBHyperLinkEdit
          Left = 101
          Top = 35
          DataBinding.DataField = 'Email'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          Properties.Prefix = 'MailTo:'
          TabOrder = 1
          Width = 157
        end
        object edEmail2: TcxDBHyperLinkEdit
          Left = 101
          Top = 58
          DataBinding.DataField = 'Alternate_Email'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          Properties.Prefix = 'MailTo:'
          TabOrder = 2
          Width = 157
        end
        object edLinkedIn: TcxDBHyperLinkEdit
          Left = 101
          Top = 81
          DataBinding.DataField = 'LinkedIn'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          Properties.Prefix = ''
          TabOrder = 3
          Width = 157
        end
        object cbUnsubscribePrimaryEmail: TcxDBDateEdit
          Left = 167
          Top = 104
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Primary'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 4
          Width = 91
        end
        object cbUnsubscribeAlternateEmail: TcxDBDateEdit
          Left = 167
          Top = 127
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Alternate'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 0
          Width = 91
        end
      end
      object gbPhoneInformation: TGroupBox
        Left = 6
        Top = 172
        Width = 352
        Height = 179
        Caption = 'Phone Information'
        TabOrder = 3
        object lblOfficePhoneExt: TLabel
          Left = 241
          Top = 38
          Width = 16
          Height = 13
          Caption = 'Ext'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblType: TLabel
          Left = 233
          Top = 130
          Width = 24
          Height = 13
          Caption = 'Type'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 37
          Top = 153
          Width = 87
          Height = 13
          Caption = 'Best Contact Time'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object rgPrimaryContact: TcxDBRadioGroup
          Left = 67
          Top = 17
          Caption = 'Primary Phone'
          DataBinding.DataField = 'PrimaryPhone'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Items = <
            item
              Caption = 'Office'
            end
            item
              Caption = 'Cell'
            end
            item
              Caption = 'Home'
            end
            item
              Caption = 'Fax'
            end
            item
              Caption = 'Other'
            end>
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          Style.Edges = []
          TabOrder = 7
          Height = 136
          Width = 166
        end
        object edFaxPhone: TcxDBMaskEdit
          Left = 128
          Top = 104
          DataBinding.DataField = 'Fax'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 4
          Width = 100
        end
        object edOfficePhone: TcxDBMaskEdit
          Left = 128
          Top = 35
          DataBinding.DataField = 'Phone'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.ValidateOnEnter = False
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 0
          Width = 100
        end
        object edCellPhone: TcxDBMaskEdit
          Left = 128
          Top = 58
          DataBinding.DataField = 'Cell'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 2
          Width = 100
        end
        object edPhoneExt: TcxDBMaskEdit
          Left = 265
          Top = 35
          DataBinding.DataField = 'Phone_ext'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.EditMask = '!99999;1;_'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 1
          Width = 40
        end
        object edHomePhone: TcxDBMaskEdit
          Left = 128
          Top = 81
          DataBinding.DataField = 'HomePhone'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 3
          Width = 100
        end
        object edOtherPhone: TcxDBMaskEdit
          Left = 128
          Top = 127
          DataBinding.DataField = 'Other_Phone'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 5
          Width = 100
        end
        object cbBestContactTime: TcxDBComboBox
          Left = 128
          Top = 150
          DataBinding.DataField = 'Best_Contact_Time'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Items.Strings = (
            'Before 8am'
            '8am - noon'
            'noon - 4pm'
            '4pm - 8pm'
            'After 8pm')
          TabOrder = 8
          Width = 100
        end
        object cbOtherType: TcxDBComboBox
          Left = 265
          Top = 127
          DataBinding.DataField = 'Other_Phone_Type'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Items.Strings = (
            'Office 2'
            'Cell 2')
          TabOrder = 6
          Width = 75
        end
      end
      object gbContactInformation: TGroupBox
        Left = 9
        Top = 8
        Width = 350
        Height = 158
        Caption = 'Contact Information'
        TabOrder = 1
        object lblContactSalutation: TLabel
          Left = 43
          Top = 39
          Width = 28
          Height = 13
          Caption = 'Prefix'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblContactFirstName: TLabel
          Left = 21
          Top = 63
          Width = 51
          Height = 13
          Caption = 'First Name'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblContactLastName: TLabel
          Left = 21
          Top = 86
          Width = 50
          Height = 13
          Caption = 'Last Name'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblContactTitle: TLabel
          Left = 51
          Top = 109
          Width = 20
          Height = 13
          Caption = 'Title'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblGeneralComments: TLabel
          Left = 207
          Top = 41
          Width = 50
          Height = 13
          Caption = 'Comments'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edContactFirstName: TcxDBTextEdit
          Left = 77
          Top = 59
          DataBinding.DataField = 'First_Name'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 1
          Width = 110
        end
        object edContactLastName: TcxDBTextEdit
          Left = 77
          Top = 82
          DataBinding.DataField = 'Last_Name'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          TabOrder = 2
          Width = 110
        end
        object memoComments: TcxDBMemo
          Left = 207
          Top = 60
          DataBinding.DataField = 'Comments'
          DataBinding.DataSource = dmContactMgr.dscontact
          ParentFont = False
          Properties.ScrollBars = ssVertical
          Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 4
          Height = 66
          Width = 128
        end
        object cbSalutation: TcxDBComboBox
          Left = 77
          Top = 37
          DataBinding.DataField = 'Salutation'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Items.Strings = (
            'Mr.'
            'Ms.'
            'Mrs.')
          TabOrder = 0
          Width = 110
        end
        object cbContactTitle: TcxDBComboBox
          Left = 77
          Top = 106
          DataBinding.DataField = 'Title'
          DataBinding.DataSource = dmContactMgr.dscontact
          Properties.Items.Strings = (
            'Unknown'
            'Accounting'
            'Administrative Assistant'
            'Architect'
            'Assistant'
            'Assistant Project Manager'
            'Associate'
            'CEO'
            'Construction Assistant'
            'Construction Manager'
            'Construction Superintendent'
            'Construction Supervisor'
            'Consultant'
            'Contractor'
            'Design Consultant'
            'Design Coordinator'
            'Design Manager'
            'Designer'
            'Director'
            'Draftsman'
            'Estimator'
            'Executive  Assistant'
            'Field Operations'
            'Field Superintendent'
            'Foreman'
            'General Contractor'
            'General Manager'
            'General Partner'
            'General Superintendent'
            'Homeowner'
            'Installer'
            'Interior Desiger'
            'Job Superintendent'
            'Job Supervisor'
            'Manager'
            'Marketing Assistant'
            'Marketing Director'
            'Marketing Manager'
            'Office  Manager'
            'Office Staff'
            'Operations Manager'
            'Outside Sales'
            'Owner'
            'President'
            'Project Administrator'
            'Project Assistant'
            'Project Coodinator'
            'Project Engineer'
            'Project Manager'
            'Project Superintendent'
            'Receptionist'
            'Secretary')
          TabOrder = 3
          Width = 110
        end
      end
    end
  end
  object pnlFollowup: TJvCaptionPanel [3]
    Left = 0
    Top = 631
    Width = 464
    Height = 203
    Align = alLeft
    Buttons = []
    Caption = 'Contact History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 23
      Width = 448
      Height = 165
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
      object gvContactHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvContactHistoryEditing
        DataController.DataSource = dmContactMgr.dsContactHistory
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <
          item
            Links = <>
            SummaryItems = <
              item
              end>
          end>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.DataRowSizing = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ScrollBars = ssVertical
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        Styles.ContentEven = dmContactMgr.styOddRow
        object gvContactHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 30
        end
        object gvContactHistoryContact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvContactHistoryCompany_Name: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'Company_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvContactHistoryTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvContactHistoryLinked_Date: TcxGridDBColumn
          Caption = 'Linked Date'
          DataBinding.FieldName = 'Linked_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvContactHistoryLinked_By: TcxGridDBColumn
          Caption = 'Linked By'
          DataBinding.FieldName = 'Linked_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvContactHistoryLinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 30
        end
      end
      object Level1: TcxGridLevel
        GridView = gvContactHistory
      end
    end
  end
  object pnlMarketing: TJvCaptionPanel [4]
    Left = 463
    Top = 631
    Width = 499
    Height = 203
    Align = alRight
    Buttons = []
    Caption = 'Marketing History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 4
    object grdMarketing: TcxGrid
      Left = 1
      Top = 23
      Width = 483
      Height = 165
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
      object gvMarketing: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvMarketingEditing
        DataController.DataSource = dmContactMgr.dsmarketing
        DataController.Summary.DefaultGroupSummaryItems = <
          item
          end>
        DataController.Summary.FooterSummaryItems = <
          item
          end>
        DataController.Summary.SummaryGroups = <
          item
            Links = <
              item
              end>
            SummaryItems = <
              item
                Kind = skCount
                FieldName = 'ID'
              end>
          end>
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.DataRowSizing = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ScrollBars = ssVertical
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmContactMgr.styOddRow
        object gvMarketingIssue: TcxGridDBColumn
          DataBinding.FieldName = 'Issue'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvMarketingColumn1: TcxGridDBColumn
          Caption = 'Marketing Type'
          DataBinding.FieldName = 'MarketingType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object gvMarketingExportDate: TcxGridDBColumn
          Caption = 'Export Date'
          DataBinding.FieldName = 'ExportDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvMarketingExportBy: TcxGridDBColumn
          Caption = 'Export By'
          DataBinding.FieldName = 'ExportBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object Level2: TcxGridLevel
        GridView = gvMarketing
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [5]
    Left = 0
    Top = 47
    Width = 962
    Height = 193
    Align = alTop
    Buttons = []
    Caption = 'Company Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 5
    object gbCompanyInformation: TGroupBox
      Left = 1
      Top = 16
      Width = 954
      Height = 165
      TabOrder = 0
      object lblCompany: TLabel
        Left = 65
        Top = 19
        Width = 45
        Height = 13
        Caption = 'Company'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblTitle: TLabel
        Left = 17
        Top = 43
        Width = 93
        Height = 13
        Caption = 'Assigned Sales Rep'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblCustomerType: TLabel
        Left = 37
        Top = 67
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
      object lblTrade: TLabel
        Left = 82
        Top = 91
        Width = 28
        Height = 13
        Caption = 'Trade'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblCompanyStage: TLabel
        Left = 359
        Top = 43
        Width = 76
        Height = 13
        Caption = 'Company Stage'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblCompanyStatus: TLabel
        Left = 356
        Top = 19
        Width = 79
        Height = 13
        Caption = 'Company Status'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblMainPhone: TLabel
        Left = 32
        Top = 115
        Width = 78
        Height = 13
        Caption = 'Company Phone'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblWebsite: TLabel
        Left = 71
        Top = 139
        Width = 39
        Height = 13
        Caption = 'Website'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblLoggedInDate: TLabel
        Left = 361
        Top = 115
        Width = 74
        Height = 13
        Caption = 'Logged In Date'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblLogInDate: TLabel
        Left = 372
        Top = 139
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
      object lblDateClosed: TLabel
        Left = 668
        Top = 19
        Width = 58
        Height = 13
        Caption = 'Date Closed'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblCloseNotes: TLabel
        Left = 669
        Top = 43
        Width = 57
        Height = 13
        Caption = 'Close Notes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblClosedBy: TLabel
        Left = 679
        Top = 91
        Width = 47
        Height = 13
        Caption = 'Closed By'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 664
        Top = 115
        Width = 62
        Height = 13
        Caption = 'Verified Date'
        Color = clBtnFace
        ParentColor = False
      end
      object Label3: TLabel
        Left = 676
        Top = 139
        Width = 51
        Height = 13
        Caption = 'Verified By'
        Color = clBtnFace
        ParentColor = False
      end
      object edAssignedSalesRep: TcxDBTextEdit
        Left = 116
        Top = 40
        DataBinding.DataField = 'Sales_Person'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 0
        Width = 210
      end
      object edCustomerType: TcxDBTextEdit
        Left = 116
        Top = 64
        DataBinding.DataField = 'Customer_Type'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 1
        Width = 210
      end
      object edCompanyStatus: TcxDBTextEdit
        Left = 441
        Top = 16
        DataBinding.DataField = 'AcctStatus'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 2
        Width = 182
      end
      object edCompany: TcxDBTextEdit
        Left = 116
        Top = 16
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 3
        Width = 210
      end
      object edMainPhone: TcxDBMaskEdit
        Left = 116
        Top = 112
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.EditMask = '!\(999\) 999-9999;1;_'
        Properties.MaxLength = 0
        Properties.ValidateOnEnter = False
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 4
        Width = 210
      end
      object edWebsite: TcxDBHyperLinkEdit
        Left = 116
        Top = 136
        DataBinding.DataField = 'Web_Site'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.LinkColor = clGray
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        Properties.Prefix = ''
        Style.BorderColor = clBtnFace
        Style.Color = clBtnFace
        TabOrder = 5
        Width = 210
      end
      object edLoggedInBy: TcxDBTextEdit
        Left = 441
        Top = 136
        DataBinding.DataField = 'LoggedInBy'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        TabOrder = 6
        Width = 182
      end
      object cbLoggedInDate: TcxDBDateEdit
        Left = 441
        Top = 112
        DataBinding.DataField = 'LogInDate'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        TabOrder = 7
        Width = 182
      end
      object edCompanyStage: TcxDBTextEdit
        Left = 441
        Top = 40
        DataBinding.DataField = 'StatusDetailName'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 8
        Width = 182
      end
      object cbTrade: TcxDBComboBox
        Left = 116
        Top = 88
        DataBinding.DataField = 'Trade'
        DataBinding.DataSource = dmContactMgr.dscon
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Appliance Vendor'
          'Design Center'
          'Door Manufacturer'
          'Electricians'
          'Flooring'
          'Granite/Tops'
          'Other Subcontractor'
          'Other Supplier'
          'Plasters/Stucco'
          'Plumber')
        TabOrder = 9
        Width = 210
      end
      object edCloseDate: TcxDBDateEdit
        Left = 733
        Top = 16
        TabStop = False
        DataBinding.DataField = 'CloseDate'
        DataBinding.DataSource = dmContactMgr.dscontact
        Properties.OnEditValueChanged = edCloseDatePropertiesEditValueChanged
        TabOrder = 10
        Width = 182
      end
      object edCloseNotes: TcxDBMemo
        Left = 733
        Top = 40
        TabStop = False
        DataBinding.DataField = 'CloseMemo'
        DataBinding.DataSource = dmContactMgr.dscontact
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
        TabOrder = 11
        Height = 45
        Width = 182
      end
      object edCloseBy: TcxDBTextEdit
        Left = 733
        Top = 88
        DataBinding.DataField = 'CloseBy'
        DataBinding.DataSource = dmContactMgr.dscontact
        Enabled = False
        TabOrder = 12
        Width = 182
      end
      object cbVerifiedDate: TcxDBDateEdit
        Left = 733
        Top = 112
        TabStop = False
        DataBinding.DataField = 'Verified_Date'
        DataBinding.DataSource = dmContactMgr.dscontact
        Properties.OnEditValueChanged = cbVerifiedDatePropertiesEditValueChanged
        TabOrder = 13
        Width = 182
      end
      object edVerifiedBy: TcxDBTextEdit
        Left = 733
        Top = 136
        DataBinding.DataField = 'Verified_By'
        DataBinding.DataSource = dmContactMgr.dscontact
        Enabled = False
        TabOrder = 14
        Width = 182
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 852
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 884
  end
  inherited tmrCheckUpdate: TTimer
    Left = 820
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 744
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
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
      ReportDocument.CreationDate = 44083.412620821760000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
