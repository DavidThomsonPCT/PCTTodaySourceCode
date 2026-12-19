inherited frmJobContactDEF: TfrmJobContactDEF
  Left = 2108
  Top = 264
  Caption = 'Job Contact Data Entry Form'
  ClientHeight = 460
  ClientWidth = 660
  ExplicitWidth = 678
  ExplicitHeight = 501
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 441
    Width = 660
    ExplicitTop = 441
    ExplicitWidth = 660
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 660
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmcontacts.imgList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitTop = -6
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
    Top = 47
    Width = 660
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
      Top = 24
      Width = 644
      Height = 361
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
        Left = 365
        Top = 8
        Width = 282
        Height = 158
        Caption = 'Contact Mailing Address'
        TabOrder = 1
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
          Top = 105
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
      object GroupBox3: TGroupBox
        Left = 365
        Top = 172
        Width = 282
        Height = 180
        Caption = 'E-Information'
        TabOrder = 3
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
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 1
          Width = 157
        end
        object edEmail2: TcxDBHyperLinkEdit
          Left = 101
          Top = 58
          DataBinding.DataField = 'Alternate_Email'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 2
          Width = 157
        end
        object edLinkedIn: TcxDBHyperLinkEdit
          Left = 101
          Top = 81
          DataBinding.DataField = 'LinkedIn'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          TabOrder = 3
          Width = 157
        end
        object cbUnsubscribePrimaryEmail: TcxDBDateEdit
          Left = 167
          Top = 104
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Primary'
          DataBinding.DataSource = dsContact
          TabOrder = 4
          Width = 91
        end
        object cbUnsubscribeAlternateEmail: TcxDBDateEdit
          Left = 167
          Top = 127
          TabStop = False
          DataBinding.DataField = 'Unsubscribe_Alternate'
          DataBinding.DataSource = dsContact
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
          Properties.Alignment.Horz = taCenter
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
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 0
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
          DataBinding.DataSource = dsContact
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 110
        end
        object edContactLastName: TcxDBTextEdit
          Left = 77
          Top = 82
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
          Width = 128
        end
        object cbSalutation: TcxDBComboBox
          Left = 77
          Top = 37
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
          Top = 106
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
  inherited mnuSystem: TJvSystemPopup
    Left = 260
    Top = 2
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 326
    Top = 2
  end
  inherited tmrCheckUpdate: TTimer
    Left = 293
    Top = 2
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 359
    Top = 2
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 392
    Top = 2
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Job Contacts & Roles')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44533.430753206020000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object datContact: TADODataSet
    Connection = dmcontacts.dbMPCS
    AfterInsert = datContactAfterInsert
    BeforePost = datContactBeforePost
    OnNewRecord = datContactNewRecord
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts'#13#10'WHERE ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 199
    Top = 67
  end
  object qryCities: TADODataSet
    Connection = dmcontacts.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM Cities'
    Parameters = <>
    Left = 303
    Top = 67
  end
  object dsContact: TDataSource
    DataSet = datContact
    Left = 231
    Top = 67
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 335
    Top = 67
  end
  object ActionList1: TActionList
    Images = dmcontacts.imgList
    OnUpdate = ActionList1Update
    Left = 426
    Top = 2
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object updJob: TADOCommand
    Connection = dmcontacts.dbMPCS
    Parameters = <>
    Left = 263
    Top = 67
  end
end
