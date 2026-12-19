object frmContactCRUD: TfrmContactCRUD
  Left = 0
  Top = 0
  Caption = 'New Contact'
  ClientHeight = 855
  ClientWidth = 962
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 962
    Height = 45
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 958
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 960
      Height = 47
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmContacts.ButtonImageList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 956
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
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 45
    Width = 962
    Height = 810
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 958
    ExplicitHeight = 809
    object pnlContactData: TJvCaptionPanel
      Left = 1
      Top = 387
      Width = 960
      Height = 422
      Align = alClient
      Buttons = []
      Caption = 'Contact Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -12
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      ExplicitWidth = 956
      ExplicitHeight = 421
      object gbCompanyData: TGroupBox
        Left = 1
        Top = 24
        Width = 952
        Height = 390
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 948
        object gbCompanyMailingAddress: TGroupBox
          Left = 364
          Top = 8
          Width = 298
          Height = 145
          Caption = 'Company Mailing Address'
          TabOrder = 0
          object lblStreetNumber: TLabel
            Left = 30
            Top = 45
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
            Left = 147
            Top = 36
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
            Top = 61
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
            Top = 91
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
            Top = 114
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
            Left = 162
            Top = 115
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
            Top = 42
            DataBinding.DataField = 'Street_Number'
            DataBinding.DataSource = dsContact
            Enabled = False
            StyleFocused.Color = clInfoBk
            StyleHot.Color = clSkyBlue
            TabOrder = 0
            Width = 50
          end
          object edCompanyStreet_Name: TcxDBTextEdit
            Left = 183
            Top = 42
            DataBinding.DataField = 'Street_Name'
            DataBinding.DataSource = dsContact
            Enabled = False
            TabOrder = 1
            Width = 91
          end
          object edCompanyAddress2: TcxDBTextEdit
            Left = 77
            Top = 65
            DataBinding.DataField = 'Address2'
            DataBinding.DataSource = dsContact
            Enabled = False
            TabOrder = 2
            Width = 197
          end
          object cbCompanyState: TcxDBComboBox
            Left = 77
            Top = 111
            DataBinding.DataField = 'State'
            DataBinding.DataSource = dsContact
            Enabled = False
            Properties.Alignment.Vert = taBottomJustify
            Properties.Items.Strings = (
              'CA')
            Properties.ReadOnly = False
            Properties.Sorted = True
            TabOrder = 3
            Width = 50
          end
          object edCompanyZip: TcxDBTextEdit
            Left = 183
            Top = 111
            DataBinding.DataField = 'Zip'
            DataBinding.DataSource = dsContact
            Enabled = False
            TabOrder = 4
            Width = 91
          end
          object cbCompanyPrimary: TcxDBCheckBox
            Left = 175
            Top = 15
            TabStop = False
            Caption = 'Primary Address'
            DataBinding.DataField = 'Company_Primary_Address'
            DataBinding.DataSource = dsContact
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            TabOrder = 5
          end
          object cbCompanyCity: TcxDBLookupComboBox
            Left = 77
            Top = 88
            DataBinding.DataField = 'City'
            DataBinding.DataSource = dsContact
            Enabled = False
            Properties.KeyFieldNames = 'City'
            Properties.ListColumns = <
              item
                FieldName = 'City'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsCities
            TabOrder = 6
            Width = 197
          end
        end
        object gbContactMailingAddress: TGroupBox
          Left = 669
          Top = 9
          Width = 276
          Height = 144
          Caption = 'Contact Mailing Address'
          TabOrder = 2
          object lblContactStreetNum: TLabel
            Left = 16
            Top = 44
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
            Top = 37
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
            Top = 60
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
            Top = 90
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
            Top = 114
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
            Top = 114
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
            Top = 42
            DataBinding.DataField = 'Street_Number'
            DataBinding.DataSource = dsContact
            StyleFocused.Color = clInfoBk
            StyleHot.Color = clSkyBlue
            TabOrder = 1
            Width = 50
          end
          object edContactStreet_Name: TcxDBTextEdit
            Left = 155
            Top = 42
            DataBinding.DataField = 'Street_Name'
            DataBinding.DataSource = dsContact
            TabOrder = 2
            Width = 91
          end
          object edContactAddress2: TcxDBTextEdit
            Left = 64
            Top = 64
            DataBinding.DataField = 'Address2'
            DataBinding.DataSource = dsContact
            TabOrder = 3
            Width = 182
          end
          object cbContactState: TcxDBComboBox
            Left = 64
            Top = 111
            DataBinding.DataField = 'State'
            DataBinding.DataSource = dsContact
            Properties.Alignment.Vert = taBottomJustify
            Properties.Items.Strings = (
              'CA')
            Properties.ReadOnly = False
            Properties.Sorted = True
            TabOrder = 5
            Width = 50
          end
          object edContactZip: TcxDBTextEdit
            Left = 155
            Top = 111
            DataBinding.DataField = 'Zip'
            DataBinding.DataSource = dsContact
            TabOrder = 6
            Width = 91
          end
          object cbContactCity: TcxDBLookupComboBox
            Left = 64
            Top = 87
            DataBinding.DataField = 'City'
            DataBinding.DataSource = dsContact
            Properties.KeyFieldNames = 'City'
            Properties.ListColumns = <
              item
                FieldName = 'City'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsCities
            TabOrder = 4
            Width = 182
          end
          object cbContactPrimary: TcxDBCheckBox
            Left = 149
            Top = 18
            TabStop = False
            Caption = 'Primary Address'
            DataBinding.DataField = 'Contact_Primary_Address'
            DataBinding.DataSource = dsContact
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            TabOrder = 0
          end
        end
        object gbClose: TGroupBox
          Left = 669
          Top = 161
          Width = 276
          Height = 179
          Caption = 'Marketing Information'
          TabOrder = 5
          object cbQuarterlyNewsletters: TcxDBCheckBox
            Left = 15
            Top = 35
            TabStop = False
            Caption = 'Quarterly Newsletters'
            DataBinding.DataField = 'QuarterlyNewsletters'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 0
          end
          object cbEphoto: TcxDBCheckBox
            Left = 15
            Top = 81
            TabStop = False
            Caption = 'Bi-Weekly E-Photo'
            DataBinding.DataField = 'BiWeeklyEPhoto'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 1
          end
          object cbYearlyCalendar: TcxDBCheckBox
            Left = 15
            Top = 58
            TabStop = False
            Caption = 'Yearly Calendar'
            DataBinding.DataField = 'YearlyCalendar'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 2
          end
          object cbMarketingPacket: TcxDBCheckBox
            Left = 15
            Top = 104
            TabStop = False
            Caption = 'Standard Packet'
            DataBinding.DataField = 'StandardPacket'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 3
          end
          object cbIdeabook: TcxDBCheckBox
            Left = 146
            Top = 58
            TabStop = False
            Caption = 'Idea Book / Brochure'
            DataBinding.DataField = 'IdeaBook'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 4
          end
          object cbPromotions: TcxDBCheckBox
            Left = 147
            Top = 104
            TabStop = False
            Caption = 'Promotions'
            DataBinding.DataField = 'Promotions'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 5
          end
          object cbEMarketing: TcxDBCheckBox
            Left = 146
            Top = 81
            TabStop = False
            Caption = 'E-Marketing'
            DataBinding.DataField = 'EMarketing'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 6
          end
          object cbWebsiteUpdates: TcxDBCheckBox
            Left = 146
            Top = 35
            TabStop = False
            Caption = 'Website Updates'
            DataBinding.DataField = 'WebsiteUpdates'
            DataBinding.DataSource = dsContact
            Properties.NullStyle = nssUnchecked
            TabOrder = 7
          end
        end
        object GroupBox3: TGroupBox
          Left = 364
          Top = 161
          Width = 298
          Height = 179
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
            DataBinding.DataSource = dsContact
            Properties.SingleClick = True
            Properties.UsePrefix = upOnlyOnExecute
            Properties.Prefix = 'MailTo:'
            TabOrder = 1
            Width = 173
          end
          object edEmail2: TcxDBHyperLinkEdit
            Left = 101
            Top = 58
            DataBinding.DataField = 'Alternate_Email'
            DataBinding.DataSource = dsContact
            Properties.SingleClick = True
            Properties.UsePrefix = upOnlyOnExecute
            Properties.Prefix = 'MailTo:'
            TabOrder = 2
            Width = 173
          end
          object edLinkedIn: TcxDBHyperLinkEdit
            Left = 101
            Top = 81
            DataBinding.DataField = 'LinkedIn'
            DataBinding.DataSource = dsContact
            Properties.SingleClick = True
            Properties.UsePrefix = upNever
            Properties.Prefix = ''
            TabOrder = 3
            Width = 173
          end
          object cbUnsubscribePrimaryEmail: TcxDBDateEdit
            Left = 167
            Top = 104
            TabStop = False
            DataBinding.DataField = 'Unsubscribe_Primary'
            DataBinding.DataSource = dsContact
            TabOrder = 4
            Width = 107
          end
          object cbUnsubscribeAlternateEmail: TcxDBDateEdit
            Left = 167
            Top = 127
            TabStop = False
            DataBinding.DataField = 'Unsubscribe_Alternate'
            DataBinding.DataSource = dsContact
            TabOrder = 0
            Width = 107
          end
        end
        object gbPhoneInformation: TGroupBox
          Left = 9
          Top = 161
          Width = 350
          Height = 179
          Caption = 'Phone Information'
          TabOrder = 3
          object lblOfficePhoneExt: TLabel
            Left = 244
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
            Left = 236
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
            DataBinding.DataSource = dsContact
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
            Style.Edges = []
            TabOrder = 7
            Height = 136
            Width = 166
          end
          object edFaxPhone: TcxDBMaskEdit
            Left = 128
            Top = 104
            DataBinding.DataField = 'Fax'
            DataBinding.DataSource = dsContact
            Properties.EditMask = '!\(999\) 999-9999;1;_'
            Properties.MaxLength = 0
            TabOrder = 4
            Width = 100
          end
          object edOfficePhone: TcxDBMaskEdit
            Left = 128
            Top = 35
            DataBinding.DataField = 'Phone'
            DataBinding.DataSource = dsContact
            Properties.EditMask = '!\(999\) 999-9999;1;_'
            Properties.MaxLength = 0
            TabOrder = 0
            Width = 100
          end
          object edCellPhone: TcxDBMaskEdit
            Left = 128
            Top = 58
            DataBinding.DataField = 'Cell'
            DataBinding.DataSource = dsContact
            Properties.EditMask = '!\(999\) 999-9999;1;_'
            Properties.MaxLength = 0
            TabOrder = 2
            Width = 100
          end
          object edPhoneExt: TcxDBMaskEdit
            Left = 265
            Top = 35
            DataBinding.DataField = 'Phone_ext'
            DataBinding.DataSource = dsContact
            Properties.EditMask = '!99999;1;_'
            Properties.MaxLength = 0
            TabOrder = 1
            Width = 40
          end
          object edHomePhone: TcxDBMaskEdit
            Left = 128
            Top = 81
            DataBinding.DataField = 'HomePhone'
            DataBinding.DataSource = dsContact
            Properties.EditMask = '!\(999\) 999-9999;1;_'
            Properties.MaxLength = 0
            TabOrder = 3
            Width = 100
          end
          object edOtherPhone: TcxDBMaskEdit
            Left = 128
            Top = 127
            DataBinding.DataField = 'Other_Phone'
            DataBinding.DataSource = dsContact
            Properties.EditMask = '!\(999\) 999-9999;1;_'
            Properties.MaxLength = 0
            TabOrder = 5
            Width = 100
          end
          object cbBestContactTime: TcxDBComboBox
            Left = 128
            Top = 150
            DataBinding.DataField = 'Best_Contact_Time'
            DataBinding.DataSource = dsContact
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
            DataBinding.DataSource = dsContact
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
          Height = 145
          Caption = 'Contact Information'
          TabOrder = 1
          object lblContactSalutation: TLabel
            Left = 46
            Top = 45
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
            Left = 23
            Top = 68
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
            Left = 24
            Top = 91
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
            Left = 54
            Top = 115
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
            Top = 46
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
          object Label6: TLabel
            Left = 7
            Top = 19
            Width = 67
            Height = 13
            Caption = 'Billing Contact'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edContactFirstName: TcxDBTextEdit
            Left = 79
            Top = 65
            DataBinding.DataField = 'First_Name'
            DataBinding.DataSource = dsContact
            TabOrder = 2
            Width = 110
          end
          object edContactLastName: TcxDBTextEdit
            Left = 79
            Top = 88
            DataBinding.DataField = 'Last_Name'
            DataBinding.DataSource = dsContact
            TabOrder = 3
            Width = 110
          end
          object memoComments: TcxDBMemo
            Left = 207
            Top = 65
            DataBinding.DataField = 'Comments'
            DataBinding.DataSource = dsContact
            ParentFont = False
            Properties.ScrollBars = ssVertical
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 5
            Height = 68
            Width = 128
          end
          object cbSalutation: TcxDBComboBox
            Left = 79
            Top = 42
            DataBinding.DataField = 'Salutation'
            DataBinding.DataSource = dsContact
            Properties.Items.Strings = (
              'Mr.'
              'Ms.'
              'Mrs.')
            TabOrder = 1
            Width = 110
          end
          object cbContactTitle: TcxDBComboBox
            Left = 79
            Top = 112
            DataBinding.DataField = 'Title'
            DataBinding.DataSource = dsContact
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
            TabOrder = 4
            Width = 110
          end
          object edtBillingContact: TcxDBCheckBox
            Left = 79
            Top = 19
            DataBinding.DataField = 'BillingContact'
            DataBinding.DataSource = dsContact
            Properties.Alignment = taCenter
            Properties.NullStyle = nssUnchecked
            Style.TransparentBorder = False
            TabOrder = 0
            Width = 13
          end
        end
        object gbClosed: TGroupBox
          Left = 2
          Top = 346
          Width = 948
          Height = 42
          Align = alBottom
          Caption = 'Close Contact '
          Enabled = False
          TabOrder = 6
          ExplicitWidth = 944
          object lblDateClosed: TLabel
            Left = 17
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
          object lblClosedBy: TLabel
            Left = 776
            Top = 19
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
          object lblCloseNotes: TLabel
            Left = 243
            Top = 19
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
          object edCloseDate: TcxDBDateEdit
            Left = 82
            Top = 16
            TabStop = False
            DataBinding.DataField = 'CloseDate'
            DataBinding.DataSource = dsContact
            Properties.DateButtons = [btnClear, btnToday]
            TabOrder = 0
            Width = 115
          end
          object edCloseBy: TcxDBTextEdit
            Left = 829
            Top = 16
            DataBinding.DataField = 'CloseBy'
            DataBinding.DataSource = dsContact
            Enabled = False
            TabOrder = 1
            Width = 97
          end
          object edCloseNotes: TcxDBMemo
            Left = 306
            Top = 16
            TabStop = False
            DataBinding.DataField = 'CloseMemo'
            DataBinding.DataSource = dsContact
            Properties.ScrollBars = ssVertical
            TabOrder = 2
            Height = 21
            Width = 439
          end
        end
      end
    end
    object pnlBusiness: TJvCaptionPanel
      Left = 1
      Top = 128
      Width = 960
      Height = 129
      Align = alTop
      Buttons = []
      Caption = 'Business Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      ExplicitWidth = 956
      object Label7: TLabel
        Left = 20
        Top = 37
        Width = 27
        Height = 13
        Caption = 'Name'
        FocusControl = edtName
      end
      object Label8: TLabel
        Left = 15
        Top = 64
        Width = 32
        Height = 13
        Caption = 'Owner'
        FocusControl = edtOwner
      end
      object Label9: TLabel
        Left = 28
        Top = 91
        Width = 19
        Height = 13
        Caption = 'City'
        FocusControl = edtCity
      end
      object Label10: TLabel
        Left = 298
        Top = 37
        Width = 30
        Height = 13
        Caption = 'Phone'
        FocusControl = edtPhone
      end
      object Label12: TLabel
        Left = 252
        Top = 64
        Width = 73
        Height = 13
        Caption = 'Customer Type'
        FocusControl = edtCustomerType
      end
      object Label13: TLabel
        Left = 533
        Top = 37
        Width = 69
        Height = 13
        Caption = 'PCT Sales Rep'
        FocusControl = edtPCTRep
      end
      object Label14: TLabel
        Left = 534
        Top = 64
        Width = 69
        Height = 13
        Caption = 'PDS Sales Rep'
        FocusControl = edtPDSRep
      end
      object Label11: TLabel
        Left = 763
        Top = 37
        Width = 55
        Height = 13
        Caption = 'Acct Status'
        FocusControl = edtAcctStatus
      end
      object edtName: TcxDBTextEdit
        Left = 53
        Top = 34
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 180
      end
      object edtOwner: TcxDBTextEdit
        Left = 53
        Top = 61
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 180
      end
      object edtCity: TcxDBTextEdit
        Left = 53
        Top = 88
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 180
      end
      object edtPhone: TcxDBTextEdit
        Left = 334
        Top = 34
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 150
      end
      object edtCustomerType: TcxDBTextEdit
        Left = 334
        Top = 61
        DataBinding.DataField = 'Customer_Type'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 150
      end
      object edtPCTRep: TcxDBTextEdit
        Left = 609
        Top = 34
        DataBinding.DataField = 'Sales_Person'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 100
      end
      object edtPDSRep: TcxDBTextEdit
        Left = 609
        Top = 61
        DataBinding.DataField = 'PDSSalesRep'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 100
      end
      object edtAcctStatus: TcxDBTextEdit
        Left = 821
        Top = 34
        DataBinding.DataField = 'AcctStatus'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
    end
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 960
      Height = 127
      Align = alTop
      Buttons = []
      Caption = 'Job Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      ExplicitWidth = 956
      object Label2: TLabel
        Left = 108
        Top = 34
        Width = 25
        Height = 13
        Caption = 'Job#'
      end
      object Label3: TLabel
        Left = 197
        Top = 34
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object Label4: TLabel
        Left = 268
        Top = 34
        Width = 19
        Height = 13
        Caption = 'Rep'
      end
      object Label5: TLabel
        Left = 86
        Top = 61
        Width = 47
        Height = 13
        Caption = 'Job Name'
      end
      object edtJobNum: TcxDBTextEdit
        Left = 139
        Top = 31
        TabStop = False
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 45
      end
      object edtPart: TcxDBTextEdit
        Left = 223
        Top = 31
        TabStop = False
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 32
      end
      object edtSalesInitials: TcxDBTextEdit
        Left = 293
        Top = 31
        TabStop = False
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 26
      end
      object edtJobName: TcxDBTextEdit
        Left = 139
        Top = 58
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 180
      end
      object lblJobLocation: TcxLabel
        Left = 66
        Top = 86
        Caption = 'Job  Location'
        ParentColor = False
        Style.Color = clBtnFace
        Transparent = True
      end
      object edJobLocation: TcxDBTextEdit
        Left = 139
        Top = 85
        TabStop = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 180
      end
      object lblContractor: TcxLabel
        Left = 456
        Top = 32
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        Transparent = True
      end
      object edContractor: TcxDBTextEdit
        Left = 518
        Top = 31
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 180
      end
      object edtContractorOwner: TcxDBTextEdit
        Left = 704
        Top = 31
        TabStop = False
        DataBinding.DataField = 'ContractorOwner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 120
      end
      object cxLabel1: TcxLabel
        Left = 465
        Top = 59
        Caption = 'Architect'
        ParentColor = False
        Style.Color = clBtnFace
        Transparent = True
      end
      object edtArchitect: TcxDBTextEdit
        Left = 518
        Top = 58
        DataBinding.DataField = 'Architect'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 180
      end
      object edtArchitectOwner: TcxDBTextEdit
        Left = 704
        Top = 58
        TabStop = False
        DataBinding.DataField = 'ArchitectOwner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 120
      end
      object cxLabel2: TcxLabel
        Left = 466
        Top = 86
        Caption = 'Designer'
        ParentColor = False
        Style.Color = clBtnFace
        Transparent = True
      end
      object edtDesigner: TcxDBTextEdit
        Left = 518
        Top = 85
        TabStop = False
        DataBinding.DataField = 'Designer'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 180
      end
      object edtDesignerOwner: TcxDBTextEdit
        Left = 704
        Top = 85
        TabStop = False
        DataBinding.DataField = 'DesignerOwner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 120
      end
    end
    object pnlSelectBusiness: TJvCaptionPanel
      Left = 1
      Top = 257
      Width = 960
      Height = 130
      Align = alTop
      Buttons = []
      Caption = 'Business Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      ExplicitWidth = 956
      object Label15: TLabel
        Left = 20
        Top = 37
        Width = 27
        Height = 13
        Caption = 'Name'
      end
      object Label16: TLabel
        Left = 15
        Top = 64
        Width = 32
        Height = 13
        Caption = 'Owner'
        FocusControl = cxDBTextEdit2
      end
      object Label17: TLabel
        Left = 28
        Top = 91
        Width = 19
        Height = 13
        Caption = 'City'
        FocusControl = cxDBTextEdit3
      end
      object Label18: TLabel
        Left = 298
        Top = 37
        Width = 30
        Height = 13
        Caption = 'Phone'
        FocusControl = cxDBTextEdit4
      end
      object Label19: TLabel
        Left = 252
        Top = 64
        Width = 73
        Height = 13
        Caption = 'Customer Type'
        FocusControl = cxDBTextEdit5
      end
      object Label20: TLabel
        Left = 533
        Top = 37
        Width = 69
        Height = 13
        Caption = 'PCT Sales Rep'
        FocusControl = cxDBTextEdit6
      end
      object Label21: TLabel
        Left = 534
        Top = 64
        Width = 69
        Height = 13
        Caption = 'PDS Sales Rep'
        FocusControl = cxDBTextEdit7
      end
      object Label22: TLabel
        Left = 763
        Top = 37
        Width = 55
        Height = 13
        Caption = 'Acct Status'
        FocusControl = cxDBTextEdit8
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 53
        Top = 61
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 180
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 53
        Top = 88
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 180
      end
      object cxDBTextEdit4: TcxDBTextEdit
        Left = 334
        Top = 34
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 150
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 334
        Top = 61
        DataBinding.DataField = 'Customer_Type'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 150
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 609
        Top = 34
        DataBinding.DataField = 'Sales_Person'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 100
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Left = 609
        Top = 61
        DataBinding.DataField = 'PDSSalesRep'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 100
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 821
        Top = 34
        DataBinding.DataField = 'AcctStatus'
        DataBinding.DataSource = dsBusinessInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 121
      end
      object cbBusiness: TcxImageComboBox
        Left = 53
        Top = 34
        Properties.Items = <>
        Properties.OnCloseUp = cbBusinessPropertiesCloseUp
        TabOrder = 7
        Width = 180
      end
    end
  end
  object dsContact: TDataSource
    DataSet = datContact
    Left = 288
    Top = 608
  end
  object alDB: TActionList
    Images = dmContacts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 400
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsBusinessInfo: TDataSource
    DataSet = qryBusinessInfo
    Left = 837
    Top = 245
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 869
    Top = 127
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 585
    Top = 390
  end
  object qryJobInfo: TFDQuery
    Connection = dmContacts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT '
      #9' JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10)) +'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Sales_Initial'
      #9',JD.ContractorID'
      #9',JD.Construction_Type'
      #9',C.Name AS Contractor'
      #9',C.Owner AS ContractorOwner'
      #9',JD.ArchitectID'
      #9',A.Name AS Architect'
      #9',A.Owner AS ArchitectOwner'
      #9',JD.DesignerID'
      #9',D.Name AS Designer'
      #9',D.Owner AS DesignerOwner'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'
      #9'LEFT OUTER JOIN Contractor D ON D.ID = JD.DesignerID'
      'WHERE JD.ID = @JOBID'
      ''
      ''
      '')
    Left = 873
    Top = 78
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBusinessInfo: TFDQuery
    Connection = dmContacts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'ID'
      #9',Name'
      #9',Owner'
      #9',Street_Number'
      #9',Street_Name'
      #9',Address2'
      #9',City'
      #9',State'
      #9',Zip'
      #9',Phone'
      #9',Fax'
      #9',Email'
      #9',Sales_Person'
      #9',AcctStatus'
      #9',StatusDetail'
      #9',AcctStage'
      #9',Ranking'
      #9',LicenseNumber'
      #9',Customer_Type'
      #9',Trade'
      #9',PDSSalesRep'
      'FROM Contractor'
      'WHERE ID = :ID')
    Left = 841
    Top = 205
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryBusinessList: TFDQuery
    Connection = dmContacts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' ID'
      #9',Name '
      #9',AcctStatus'
      'FROM Contractor'
      'WHERE NOT(AcctStatus LIKE '#39'Closed%'#39')'
      'ORDER BY Name')
    Left = 849
    Top = 374
  end
  object qryCities: TFDQuery
    Connection = dmContacts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities'
      'ORDER BY City')
    Left = 553
    Top = 390
  end
  object datContact: TFDQuery
    BeforePost = datContactBeforePost
    AfterPost = datContactAfterPost
    OnNewRecord = datContactNewRecord
    Connection = dmContacts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Leads_Contacts'
      'WHERE ID = :ID'
      '')
    Left = 291
    Top = 568
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
