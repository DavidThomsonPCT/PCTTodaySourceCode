object frmVendorContactDEF: TfrmVendorContactDEF
  Left = 671
  Top = 49
  Caption = 'Vendor Contact Data Entry Form'
  ClientHeight = 853
  ClientWidth = 984
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 984
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmVendor.imgList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    ExplicitWidth = 980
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
    object PCTPrint1: TPCTPrint
      Left = 100
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 141
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 182
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 7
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
  object pnlContactData: TJvCaptionPanel
    Left = 0
    Top = 252
    Width = 984
    Height = 391
    Align = alTop
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 980
    object gbCompanyData: TGroupBox
      Left = 1
      Top = 24
      Width = 976
      Height = 361
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 972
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
          Left = 141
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
          Top = 58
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
          Top = 93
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
          Top = 120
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
          Left = 160
          Top = 120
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
        object edtVendorStreetNumber: TcxDBTextEdit
          Left = 77
          Top = 36
          DataBinding.DataField = 'StreetNumber'
          DataBinding.DataSource = dsVendorInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 0
          Width = 50
        end
        object edtVendorStreetName: TcxDBTextEdit
          Left = 177
          Top = 36
          DataBinding.DataField = 'StreetName'
          DataBinding.DataSource = dsVendorInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 95
        end
        object edtVendorSuitePOBox: TcxDBTextEdit
          Left = 77
          Top = 63
          DataBinding.DataField = 'SuitePOBox'
          DataBinding.DataSource = dsVendorInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 195
        end
        object edtVendorZip: TcxDBTextEdit
          Left = 181
          Top = 117
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsContact
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 91
        end
        object cbCompanyPrimary: TcxDBCheckBox
          Left = 188
          Top = 6
          TabStop = False
          Caption = 'Primary Address'
          DataBinding.DataField = 'Company_Primary_Address'
          DataBinding.DataSource = dsContact
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          TabOrder = 4
        end
        object edtVendorCity: TcxDBTextEdit
          Left = 77
          Top = 90
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dsVendorInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 195
        end
        object edtVendorState: TcxDBTextEdit
          Left = 77
          Top = 117
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dsContact
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 44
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
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 1
          Width = 50
        end
        object edContactStreet_Name: TcxDBTextEdit
          Left = 155
          Top = 36
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 91
        end
        object edContactAddress2: TcxDBTextEdit
          Left = 64
          Top = 59
          DataBinding.DataField = 'Address2'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 182
        end
        object cbContactState: TcxDBComboBox
          Left = 64
          Top = 105
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'CA')
          Properties.ReadOnly = False
          Properties.Sorted = True
          TabOrder = 5
          Width = 50
        end
        object edContactZip: TcxDBTextEdit
          Left = 155
          Top = 109
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 6
          Width = 91
        end
        object cbContactCity: TcxDBLookupComboBox
          Left = 64
          Top = 82
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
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
          Left = 169
          Top = 6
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
          DataBinding.DataSource = dsContact
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 1
          Width = 170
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
          Width = 170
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
          Width = 170
        end
        object cbUnsubscribePrimaryEmail: TcxDBDateEdit
          Left = 167
          Top = 104
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Primary'
          DataBinding.DataSource = dsContact
          TabOrder = 4
          Width = 104
        end
        object cbUnsubscribeAlternateEmail: TcxDBDateEdit
          Left = 167
          Top = 127
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Alternate'
          DataBinding.DataSource = dsContact
          TabOrder = 0
          Width = 104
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
          Left = 256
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
          Left = 244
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
          Hint = 'Please enter Phone Numbers as, 123-123-1234 including dashes "-"'
          DataBinding.DataField = 'Fax'
          DataBinding.DataSource = dsContact
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '(\+\d{1,2}\s)?\(?\d{3}\)?[\s.-]\d{3}[\s.-]\d{4}'
          Properties.MaxLength = 0
          TabOrder = 4
          Width = 100
        end
        object edOfficePhone: TcxDBMaskEdit
          Left = 128
          Top = 35
          Hint = 'Please enter Phone Numbers as, 123-123-1234 including dashes "-"'
          DataBinding.DataField = 'Phone'
          DataBinding.DataSource = dsContact
          ParentShowHint = False
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '(\+\d{1,2}\s)?\(?\d{3}\)?[\s.-]\d{3}[\s.-]\d{4}'
          Properties.MaxLength = 0
          Properties.ValidateOnEnter = False
          Properties.ValidationErrorIconAlignment = taRightJustify
          Properties.ValidationOptions = [evoShowErrorIcon]
          ShowHint = True
          TabOrder = 0
          Width = 100
        end
        object edCellPhone: TcxDBMaskEdit
          Left = 128
          Top = 58
          Hint = 'Please enter Phone Numbers as, 123-123-1234 including dashes "-"'
          DataBinding.DataField = 'Cell'
          DataBinding.DataSource = dsContact
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '(\+\d{1,2}\s)?\(?\d{3}\)?[\s.-]\d{3}[\s.-]\d{4}'
          Properties.MaxLength = 0
          TabOrder = 2
          Width = 100
        end
        object edPhoneExt: TcxDBMaskEdit
          Left = 280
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
          Hint = 'Please enter Phone Numbers as, 123-123-1234 including dashes "-"'
          DataBinding.DataField = 'HomePhone'
          DataBinding.DataSource = dsContact
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '(\+\d{1,2}\s)?\(?\d{3}\)?[\s.-]\d{3}[\s.-]\d{4}'
          Properties.MaxLength = 0
          TabOrder = 3
          Width = 100
        end
        object edOtherPhone: TcxDBMaskEdit
          Left = 128
          Top = 127
          Hint = 'Please enter Phone Numbers as, 123-123-1234 including dashes "-"'
          DataBinding.DataField = 'Other_Phone'
          DataBinding.DataSource = dsContact
          Properties.MaskKind = emkRegExpr
          Properties.EditMask = '(\+\d{1,2}\s)?\(?\d{3}\)?[\s.-]\d{3}[\s.-]\d{4}'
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
          Left = 274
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
        Height = 158
        Caption = 'Contact Information'
        TabOrder = 1
        object lblContactSalutation: TLabel
          Left = 49
          Top = 44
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
          Left = 26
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
          Left = 27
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
          Left = 57
          Top = 114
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
          Left = 214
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
        object Label4: TLabel
          Left = 10
          Top = 20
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
          Left = 83
          Top = 64
          DataBinding.DataField = 'First_Name'
          DataBinding.DataSource = dsContact
          TabOrder = 2
          Width = 110
        end
        object edContactLastName: TcxDBTextEdit
          Left = 83
          Top = 87
          DataBinding.DataField = 'Last_Name'
          DataBinding.DataSource = dsContact
          TabOrder = 3
          Width = 110
        end
        object memoComments: TcxDBMemo
          Left = 214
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
          Height = 66
          Width = 128
        end
        object cbSalutation: TcxDBComboBox
          Left = 83
          Top = 41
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
          Left = 83
          Top = 111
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
            'Interior Designer'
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
            'Sales Representative'
            'Secretary')
          TabOrder = 4
          Width = 110
        end
        object edtBillingContact: TcxDBCheckBox
          Left = 83
          Top = 19
          DataBinding.DataField = 'BillingContact'
          DataBinding.DataSource = dsContact
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          TabOrder = 0
        end
      end
    end
  end
  object pnlFollowup: TJvCaptionPanel
    Left = 0
    Top = 643
    Width = 468
    Height = 210
    Align = alLeft
    Buttons = []
    Caption = 'Contact History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 209
    object grdContactHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 460
      Height = 179
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
      ExplicitHeight = 178
      object tvContactHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvContactHistoryEditing
        DataController.DataSource = dsContactHistory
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
        Styles.ContentEven = dmVendor.styOddRow
        object tvContactHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 30
        end
        object tvContactHistoryContact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvContactHistoryCompany_Name: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'Company_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvContactHistoryTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvContactHistoryLinked_Date: TcxGridDBColumn
          Caption = 'Linked Date'
          DataBinding.FieldName = 'Linked_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvContactHistoryLinked_By: TcxGridDBColumn
          Caption = 'Linked By'
          DataBinding.FieldName = 'Linked_By'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvContactHistoryLinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 30
        end
      end
      object lvContactHistory: TcxGridLevel
        GridView = tvContactHistory
      end
    end
  end
  object pnlMarketing: TJvCaptionPanel
    Left = 468
    Top = 643
    Width = 516
    Height = 210
    Align = alClient
    Buttons = []
    Caption = 'Marketing History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitWidth = 512
    ExplicitHeight = 209
    object grdMarketing: TcxGrid
      Left = 1
      Top = 24
      Width = 508
      Height = 179
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = False
      ExplicitWidth = 504
      ExplicitHeight = 178
      object tvMarketing: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMarketingEditing
        DataController.DataSource = dsMarketing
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
        Styles.ContentOdd = dmVendor.styOddRow
        object tvMarketingID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 50
        end
        object tvMarketingIssue: TcxGridDBColumn
          DataBinding.FieldName = 'Issue'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvMarketingExportDate: TcxGridDBColumn
          Caption = 'Export Date'
          DataBinding.FieldName = 'ExportDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMarketingExportBy: TcxGridDBColumn
          Caption = 'Export By'
          DataBinding.FieldName = 'ExportBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvMarketing: TcxGridLevel
        GridView = tvMarketing
      end
    end
  end
  object pnlVendorInfo: TJvCaptionPanel
    Left = 0
    Top = 47
    Width = 984
    Height = 205
    Align = alTop
    Buttons = []
    Caption = 'Vendor Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 980
    object gbCompanyInformation: TGroupBox
      Left = 1
      Top = 24
      Width = 976
      Height = 174
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 972
      object lblCompany: TLabel
        Left = 46
        Top = 11
        Width = 64
        Height = 13
        Alignment = taRightJustify
        Caption = 'Vendor Name'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblMainPhone: TLabel
        Left = 32
        Top = 41
        Width = 78
        Height = 13
        Alignment = taRightJustify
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
        Top = 70
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Website'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblLoggedInDate: TLabel
        Left = 373
        Top = 121
        Width = 74
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged In Date'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblLogInDate: TLabel
        Left = 384
        Top = 150
        Width = 63
        Height = 13
        Alignment = taRightJustify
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
        Top = 12
        Width = 58
        Height = 13
        Alignment = taRightJustify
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
        Top = 41
        Width = 57
        Height = 13
        Alignment = taRightJustify
        Caption = 'Close Notes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblClosedBy: TLabel
        Left = 680
        Top = 92
        Width = 47
        Height = 13
        Alignment = taRightJustify
        Caption = 'Closed By'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 661
        Top = 120
        Width = 66
        Height = 15
        Alignment = taRightJustify
        Caption = 'Verified Date'
        Color = clBtnFace
        ParentColor = False
      end
      object Label3: TLabel
        Left = 672
        Top = 149
        Width = 55
        Height = 15
        Alignment = taRightJustify
        Caption = 'Verified By'
        Color = clBtnFace
        ParentColor = False
      end
      object edtCompanyName: TcxDBTextEdit
        Left = 116
        Top = 8
        DataBinding.DataField = 'CompanyName'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 210
      end
      object edtMainPhone: TcxDBMaskEdit
        Left = 116
        Top = 37
        DataBinding.DataField = 'MainPhone'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.EditMask = '!\(999\) 999-9999;1;_'
        Properties.MaxLength = 0
        Properties.ValidateOnEnter = False
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 210
      end
      object edWebsite: TcxDBHyperLinkEdit
        Left = 116
        Top = 66
        DataBinding.DataField = 'Web_Site'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.LinkColor = clGray
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.Prefix = ''
        Style.BorderColor = clBtnFace
        Style.Color = clBtnFace
        StyleDisabled.Color = clBtnFace
        TabOrder = 2
        Width = 210
      end
      object edLoggedInBy: TcxDBTextEdit
        Left = 453
        Top = 146
        DataBinding.DataField = 'LoggedInBy'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 126
      end
      object cbLoggedInDate: TcxDBDateEdit
        Left = 453
        Top = 117
        DataBinding.DataField = 'LogInDate'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 124
      end
      object edCloseDate: TcxDBDateEdit
        Left = 733
        Top = 8
        TabStop = False
        DataBinding.DataField = 'CloseDate'
        DataBinding.DataSource = dsContact
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.OnEditValueChanged = edCloseDatePropertiesEditValueChanged
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 182
      end
      object edCloseNotes: TcxDBMemo
        Left = 733
        Top = 37
        TabStop = False
        DataBinding.DataField = 'CloseMemo'
        DataBinding.DataSource = dsContact
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Height = 45
        Width = 182
      end
      object edCloseBy: TcxDBTextEdit
        Left = 733
        Top = 88
        DataBinding.DataField = 'CloseBy'
        DataBinding.DataSource = dsContact
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 182
      end
      object cbVerifiedDate: TcxDBDateEdit
        Left = 733
        Top = 117
        TabStop = False
        DataBinding.DataField = 'Verified_Date'
        DataBinding.DataSource = dsContact
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.OnEditValueChanged = cbVerifiedDatePropertiesEditValueChanged
        StyleDisabled.Color = clWindowText
        TabOrder = 8
        Width = 182
      end
      object edVerifiedBy: TcxDBTextEdit
        Left = 733
        Top = 146
        DataBinding.DataField = 'Verified_By'
        DataBinding.DataSource = dsContact
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 182
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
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
      ReportDocument.CreationDate = 45260.580484282410000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object ActionList1: TActionList
    Images = dmVendor.imgList
    OnUpdate = ActionList1Update
    Left = 368
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 12
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      OnExecute = acCancelExecute
    end
  end
  object datContact: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    AfterOpen = datContactAfterOpen
    BeforePost = datContactBeforePost
    OnNewRecord = datContactNewRecord
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE ID =  :ContactID'#13#10
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 884
      end>
    Left = 256
    Top = 296
  end
  object dsContact: TDataSource
    DataSet = datContact
    Left = 256
    Top = 344
  end
  object qryVendorInfo: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Vendor'#13#10'WHERE VendorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 884
      end>
    Left = 608
    Top = 8
  end
  object dsVendorInfo: TDataSource
    DataSet = qryVendorInfo
    Left = 640
    Top = 8
  end
  object qryContactHistory: TADODataSet
    Connection = dmVendor.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ContactsView'#13#10'WHERE LinkID = :LinkID'
    Parameters = <
      item
        Name = 'LinkID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 104
    Top = 700
  end
  object dsContactHistory: TDataSource
    DataSet = qryContactHistory
    Left = 152
    Top = 700
  end
  object qryCities: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Cities'
    Parameters = <>
    Left = 137
    Top = 191
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 177
    Top = 191
  end
  object qryMarketing: TADODataSet
    Connection = dmVendor.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTACTID INT = :ContactID'#13#10#13#10'SELECT ID, Issue, ExportD' +
      'ate, ExportBy'#13#10'FROM Marketing_EMarketing_History '#13#10'WHERE Contact' +
      'ID = @CONTACTID'#13#10'UNION ALL'#13#10'SELECT ID, Issue, ExportDate, Export' +
      'By'#13#10'FROM Marketing_Journal_History '#13#10'WHERE ContactID = @CONTACTI' +
      'D'#13#10'UNION ALL '#13#10'SELECT ID, Issue, ExportDate, ExportBy '#13#10'FROM Mar' +
      'keting_OldHistory '#13#10'WHERE ContactID = @CONTACTID'
    Parameters = <
      item
        Name = 'ContactID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 556
    Top = 716
  end
  object dsMarketing: TDataSource
    DataSet = qryMarketing
    Left = 620
    Top = 716
  end
  object qryUsers: TADODataSet
    Connection = dmVendor.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID, GroupID, SecurityLevel'#13#10'FROM gasBinder.dbo.Users'#13 +
      #10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 257
    Top = 175
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 257
    Top = 199
  end
end
