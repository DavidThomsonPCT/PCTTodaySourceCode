object frmPSJobContactDEF: TfrmPSJobContactDEF
  Left = 2153
  Top = 313
  Caption = 'Job Contact Data Entry Form'
  ClientHeight = 454
  ClientWidth = 802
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
    Width = 802
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitWidth = 798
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
  object pnlContactData: TJvCaptionPanel
    Left = 0
    Top = 47
    Width = 802
    Height = 407
    Align = alClient
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object gbCompanyData: TGroupBox
      Left = 1
      Top = 24
      Width = 794
      Height = 369
      Align = alTop
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentBackground = False
      ParentColor = False
      ParentFont = False
      TabOrder = 0
      object gbContactMailingAddress: TGroupBox
        Left = 398
        Top = 8
        Width = 375
        Height = 158
        Caption = 'Contact Mailing Address'
        Color = clBtnFace
        ParentColor = False
        TabOrder = 1
        object lblContactStreetNum: TLabel
          Left = 32
          Top = 22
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
          Left = 13
          Top = 49
          Width = 60
          Height = 13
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
          Left = 11
          Top = 76
          Width = 62
          Height = 13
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
          Left = 54
          Top = 103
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
          Left = 47
          Top = 130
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
          Left = 153
          Top = 130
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
          Left = 79
          Top = 19
          DataBinding.DataField = 'Street_Number'
          DataBinding.DataSource = dsContact
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 1
          Width = 50
        end
        object edContactStreet_Name: TcxDBTextEdit
          Left = 79
          Top = 46
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dsContact
          TabOrder = 2
          Width = 185
        end
        object edContactAddress2: TcxDBTextEdit
          Left = 79
          Top = 73
          DataBinding.DataField = 'Address2'
          DataBinding.DataSource = dsContact
          TabOrder = 3
          Width = 185
        end
        object cbContactState: TcxDBComboBox
          Left = 79
          Top = 127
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
          Left = 173
          Top = 127
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsContact
          TabOrder = 6
          Width = 91
        end
        object cbContactCity: TcxDBLookupComboBox
          Left = 79
          Top = 100
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dsContact
          Properties.KeyFieldNames = 'City'
          Properties.ListColumns = <
            item
              FieldName = 'City'
            end>
          Properties.ListSource = dsCities
          TabOrder = 4
          Width = 185
        end
        object cbContactPrimary: TcxDBCheckBox
          Left = 254
          Top = 17
          TabStop = False
          Caption = 'Primary Address'
          DataBinding.DataField = 'Contact_Primary_Address'
          DataBinding.DataSource = dsContact
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          TabOrder = 0
        end
      end
      object GroupBox3: TGroupBox
        Left = 398
        Top = 178
        Width = 375
        Height = 180
        Caption = 'E-Information'
        Color = clBtnFace
        ParentColor = False
        TabOrder = 3
        object lblEmail: TLabel
          Left = 32
          Top = 22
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
          Top = 49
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
          Top = 76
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
          Left = 57
          Top = 113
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
          Left = 48
          Top = 136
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
          Top = 19
          DataBinding.DataField = 'Email'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 1
          Width = 250
        end
        object edEmail2: TcxDBHyperLinkEdit
          Left = 101
          Top = 46
          DataBinding.DataField = 'Alternate_Email'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 2
          Width = 250
        end
        object edLinkedIn: TcxDBHyperLinkEdit
          Left = 101
          Top = 73
          DataBinding.DataField = 'LinkedIn'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          TabOrder = 3
          Width = 250
        end
        object cbUnsubscribePrimaryEmail: TcxDBDateEdit
          Left = 187
          Top = 109
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Primary'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 91
        end
        object cbUnsubscribeAlternateEmail: TcxDBDateEdit
          Left = 187
          Top = 133
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Alternate'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          Width = 91
        end
      end
      object gbPhoneInformation: TGroupBox
        Left = 9
        Top = 178
        Width = 375
        Height = 179
        Caption = 'Phone Information'
        Color = clBtnFace
        ParentColor = False
        TabOrder = 2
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
          Properties.ValidateOnEnter = False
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
        Width = 375
        Height = 158
        Caption = 'Contact Information'
        Color = clBtnFace
        ParentColor = False
        TabOrder = 0
        object lblContactSalutation: TLabel
          Left = 43
          Top = 22
          Width = 28
          Height = 13
          Alignment = taRightJustify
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
          Top = 49
          Width = 51
          Height = 13
          Alignment = taRightJustify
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
          Top = 76
          Width = 50
          Height = 13
          Alignment = taRightJustify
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
          Top = 105
          Width = 20
          Height = 13
          Alignment = taRightJustify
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
          Left = 78
          Top = 46
          DataBinding.DataField = 'First_Name'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 110
        end
        object edContactLastName: TcxDBTextEdit
          Left = 77
          Top = 73
          DataBinding.DataField = 'Last_Name'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 110
        end
        object memoComments: TcxDBMemo
          Left = 207
          Top = 60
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
          TabOrder = 4
          Height = 66
          Width = 154
        end
        object cbSalutation: TcxDBComboBox
          Left = 77
          Top = 19
          DataBinding.DataField = 'Salutation'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Mr.'
            'Ms.'
            'Mrs.')
          TabOrder = 0
          Width = 110
        end
        object cbContactTitle: TcxDBComboBox
          Left = 77
          Top = 100
          DataBinding.DataField = 'Title'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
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
            'Field Manager'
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
  object dsContact: TDataSource
    DataSet = datContact
    Left = 324
    Top = 98
  end
  object dsCities: TDataSource
    AutoEdit = False
    DataSet = qryCities
    Left = 350
    Top = 218
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 256
    Top = 8
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Chanes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datContact: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    BeforePost = datContactBeforePost
    OnNewRecord = datContactNewRecord
    CommandText = 'SELECT *'#13#10'FROM Leads_Contacts   '#13#10'WHERE ID = :ID'#13#10
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 96
  end
  object qryCities: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Cities'#13#10
    Parameters = <>
    Left = 320
    Top = 215
  end
end
