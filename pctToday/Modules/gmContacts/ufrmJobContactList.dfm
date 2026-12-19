object frmJobContactList: TfrmJobContactList
  Left = 0
  Top = 0
  Caption = 'List Contacts'
  ClientHeight = 789
  ClientWidth = 1202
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
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1202
    Height = 789
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 1176
    object pnlContacts: TJvCaptionPanel
      Left = 1
      Top = 191
      Width = 1200
      Height = 597
      Align = alClient
      Buttons = []
      Caption = 'Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      ExplicitWidth = 1174
      object grdContacts: TcxGrid
        Left = 1
        Top = 49
        Width = 1192
        Height = 541
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 1166
        object tvContacts: TcxGridDBTableView
          PopupMenu = pmEditContact
          OnDblClick = tvContactsDblClick
          OnEditing = tvContactsEditing
          DataController.DataSource = dsContacts
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvContactsName
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvContactsName
            end>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmJobContacts.styOdd
          OnCustomDrawColumnHeader = tvContactsCustomDrawColumnHeader
          object tvContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvContactsContractorID: TcxGridDBColumn
            Caption = 'Contractor ID'
            DataBinding.FieldName = 'ContractorID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 59
          end
          object tvContactsVendorID: TcxGridDBColumn
            Caption = 'Vendor ID'
            DataBinding.FieldName = 'VendorID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvContactsJobNum: TcxGridDBColumn
            Caption = 'Job #'
            DataBinding.FieldName = 'JobNum'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            Width = 45
          end
          object tvContactsCustomer_Type: TcxGridDBColumn
            Caption = 'Contact Type'
            DataBinding.FieldName = 'Contact_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            GroupIndex = 0
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 72
          end
          object tvContactsContact_Type: TcxGridDBColumn
            Caption = 'Contact Type'
            DataBinding.FieldName = 'Contact_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 92
          end
          object tvContactsTrade: TcxGridDBColumn
            DataBinding.FieldName = 'Trade'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 63
          end
          object tvContactsCompany_Name: TcxGridDBColumn
            Caption = 'Company Name'
            DataBinding.FieldName = 'Company_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvContactsCompany_NameStylesGetContentStyle
            Width = 138
          end
          object tvContactsSalutation: TcxGridDBColumn
            Caption = 'Sal.'
            DataBinding.FieldName = 'Salutation'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 1
            SortOrder = soAscending
            Width = 104
          end
          object tvContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 71
          end
          object tvContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object tvContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvContactsPhone: TcxGridDBColumn
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvContactsPhone_ext: TcxGridDBColumn
            Caption = 'Ext.'
            DataBinding.FieldName = 'Phone_ext'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 44
          end
          object tvContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvContactsHomePhone: TcxGridDBColumn
            Caption = 'Home Phone'
            DataBinding.FieldName = 'HomePhone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvContactsFax: TcxGridDBColumn
            DataBinding.FieldName = 'Fax'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.SingleClick = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 210
          end
          object tvContactsStreet_Number: TcxGridDBColumn
            Caption = 'Street #'
            DataBinding.FieldName = 'Street_Number'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 61
          end
          object tvContactsStreet_Name: TcxGridDBColumn
            Caption = 'Street Name'
            DataBinding.FieldName = 'Street_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 101
          end
          object tvContactsAddress2: TcxGridDBColumn
            DataBinding.FieldName = 'Address2'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 107
          end
          object tvContactsCity: TcxGridDBColumn
            DataBinding.FieldName = 'City'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 81
          end
          object tvContactsState: TcxGridDBColumn
            DataBinding.FieldName = 'State'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 43
          end
          object tvContactsZip: TcxGridDBColumn
            DataBinding.FieldName = 'Zip'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvContactsLogin_Date: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'Login_Date'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 81
          end
          object tvContactsLogin_By: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'Login_By'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 68
          end
          object tvContactsStage: TcxGridDBColumn
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 137
          end
          object tvContactsCloseBy: TcxGridDBColumn
            Caption = 'Close By'
            DataBinding.FieldName = 'CloseBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvContactsCloseDate: TcxGridDBColumn
            Caption = 'Close Date'
            DataBinding.FieldName = 'CloseDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.SaveTime = False
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 78
            OnCustomDrawHeader = tvContactsCloseDateCustomDrawHeader
          end
          object tvContactsCloseMemo: TcxGridDBColumn
            Caption = 'Close Comments'
            DataBinding.FieldName = 'CloseMemo'
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvContactsJobNumber: TcxGridDBColumn
            DataBinding.FieldName = 'JobNumber'
            Visible = False
          end
          object tvContactsBillingContact: TcxGridDBColumn
            Caption = 'Billing Contact'
            DataBinding.FieldName = 'BillingContact'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taCenter
            Properties.NullStyle = nssUnchecked
            HeaderAlignmentHorz = taCenter
            Width = 43
          end
        end
        object lvContacts: TcxGridLevel
          GridView = tvContacts
        end
      end
      object Panel1: TPanel
        Left = 1
        Top = 24
        Width = 1192
        Height = 25
        Align = alTop
        Color = clYellow
        ParentBackground = False
        TabOrder = 1
        ExplicitWidth = 1166
        object Label5: TLabel
          Left = 1
          Top = 1
          Width = 154
          Height = 23
          ParentCustomHint = False
          Align = alLeft
          Caption = 'Add a contact for the '
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          ExplicitHeight = 19
        end
        object lbContact: TLabel
          Left = 155
          Top = 1
          Width = 100
          Height = 23
          Align = alLeft
          Caption = '"<contact>"'
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          ExplicitHeight = 19
        end
        object Label12: TLabel
          Left = 271
          Top = 1
          Width = 139
          Height = 23
          Align = alLeft
          Caption = 'Pick from list below'
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsUnderline]
          ParentColor = False
          ParentFont = False
          ExplicitHeight = 19
        end
        object Label6: TLabel
          Left = 410
          Top = 1
          Width = 35
          Height = 23
          ParentCustomHint = False
          Align = alLeft
          Caption = '  or  '
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          ExplicitHeight = 19
        end
        object Label13: TLabel
          Left = 445
          Top = 1
          Width = 432
          Height = 23
          ParentCustomHint = False
          Align = alLeft
          Caption = 'Add contact using the appropriate color coded buttons above'
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsUnderline]
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          ExplicitHeight = 19
        end
        object Label15: TLabel
          Left = 928
          Top = 1
          Width = 139
          Height = 23
          Align = alLeft
          Caption = 'Pick from list below'
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsUnderline]
          ParentColor = False
          ParentFont = False
          ExplicitHeight = 19
        end
        object Label16: TLabel
          Left = 255
          Top = 1
          Width = 16
          Height = 23
          ParentCustomHint = False
          Align = alLeft
          Caption = ' - '
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          ExplicitHeight = 19
        end
        object Label17: TLabel
          Left = 877
          Top = 1
          Width = 51
          Height = 23
          ParentCustomHint = False
          Align = alLeft
          Caption = '  then  '
          Color = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          ExplicitHeight = 19
        end
      end
    end
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1200
      Height = 127
      Align = alTop
      Buttons = []
      Caption = 'Job Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      ExplicitWidth = 1174
      object Label2: TLabel
        Left = 83
        Top = 34
        Width = 25
        Height = 13
        Caption = 'Job#'
      end
      object Label3: TLabel
        Left = 61
        Top = 61
        Width = 47
        Height = 13
        Caption = 'Job Name'
      end
      object Label4: TLabel
        Left = 243
        Top = 34
        Width = 19
        Height = 13
        Caption = 'Rep'
      end
      object Label1: TLabel
        Left = 172
        Top = 34
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object lblContractor: TcxLabel
        Left = 510
        Top = 32
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 0
        Transparent = True
      end
      object edContractor: TcxDBTextEdit
        Left = 572
        Top = 31
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clWindow
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 180
      end
      object lblJobLocation: TcxLabel
        Left = 41
        Top = 86
        Caption = 'Job  Location'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 2
        Transparent = True
      end
      object edJobLocation: TcxDBTextEdit
        Left = 114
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
        TabOrder = 3
        Width = 180
      end
      object cxLabel1: TcxLabel
        Left = 519
        Top = 59
        Caption = 'Architect'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 4
        Transparent = True
      end
      object cxLabel2: TcxLabel
        Left = 520
        Top = 86
        Caption = 'Designer'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 5
        Transparent = True
      end
      object edtDesigner: TcxDBTextEdit
        Left = 572
        Top = 85
        Hint = 'Right Click to Edit'
        TabStop = False
        DataBinding.DataField = 'Designer'
        DataBinding.DataSource = dsJobInfo
        ParentShowHint = False
        PopupMenu = pmEditArchitectDesigner
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        ShowHint = True
        Style.BorderColor = clBtnShadow
        Style.Color = clBtnFace
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 180
      end
      object edtContractorOwner: TcxDBTextEdit
        Left = 758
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
        TabOrder = 7
        Width = 120
      end
      object edtArchitectOwner: TcxDBTextEdit
        Left = 758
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
        TabOrder = 8
        Width = 120
      end
      object edtDesignerOwner: TcxDBTextEdit
        Left = 758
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
        TabOrder = 9
        Width = 120
      end
      object edtSalesInitials: TcxDBTextEdit
        Left = 268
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
        TabOrder = 10
        Width = 26
      end
      object edtJobName: TcxDBTextEdit
        Left = 114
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
        TabOrder = 11
        Width = 180
      end
      object edtPart: TcxDBTextEdit
        Left = 198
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
        TabOrder = 12
        Width = 32
      end
      object edtJobNum: TcxDBTextEdit
        Left = 114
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
        TabOrder = 13
        Width = 45
      end
      object edtArchitect: TcxDBTextEdit
        Left = 572
        Top = 58
        Hint = 'Right Click to Edit'
        DataBinding.DataField = 'Architect'
        DataBinding.DataSource = dsJobInfo
        ParentShowHint = False
        PopupMenu = pmEditArchitectDesigner
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        ShowHint = True
        Style.BorderColor = clBtnShadow
        Style.Color = clBtnFace
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 180
      end
      object btnBusiness: TButton
        Left = 315
        Top = 85
        Width = 142
        Height = 21
        Caption = 'New Business Contact'
        TabOrder = 15
        Visible = False
        OnClick = btnBusinessClick
      end
      object cbArchitects: TcxDBLookupComboBox
        Left = 572
        Top = 58
        DataBinding.DataField = 'ArchitectID'
        DataBinding.DataSource = dsJobInfo
        ParentShowHint = False
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBusiness
        Properties.OnCloseUp = cbArchitectsPropertiesCloseUp
        ShowHint = False
        TabOrder = 16
        OnExit = cbArchitectsPropertiesCloseUp
        Width = 180
      end
      object cbDesigners: TcxDBLookupComboBox
        Left = 572
        Top = 85
        Hint = 'Right Click to Edit'
        DataBinding.DataField = 'DesignerID'
        DataBinding.DataSource = dsJobInfo
        ParentShowHint = False
        PopupMenu = pmEditArchitectDesigner
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBusiness
        Properties.OnCloseUp = cbDesignersPropertiesCloseUp
        ShowHint = False
        TabOrder = 17
        OnExit = cbDesignersPropertiesCloseUp
        Width = 180
      end
      object btnNewJobContact: TcxButton
        Left = 315
        Top = 31
        Width = 142
        Height = 21
        Caption = 'Add New Job Contact'
        Colors.Default = 13751023
        TabOrder = 18
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnNewJobContactClick
      end
      object btnContractor: TcxButton
        Left = 915
        Top = 32
        Width = 142
        Height = 20
        Caption = 'New Contractor Contact'
        Colors.Default = 14928307
        TabOrder = 19
        OnClick = btnContractorClick
      end
      object btnArchitech: TcxButton
        Left = 915
        Top = 59
        Width = 142
        Height = 20
        Caption = 'New Architect Contact'
        Colors.Default = 11856848
        TabOrder = 20
        OnClick = btnArchitechClick
      end
      object btnDesigner: TcxButton
        Left = 915
        Top = 86
        Width = 142
        Height = 20
        Caption = 'New Designer Contact'
        Colors.Default = 9561343
        TabOrder = 21
        OnClick = btnDesignerClick
      end
    end
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 128
      Width = 1200
      Height = 63
      Align = alTop
      Buttons = []
      Caption = 'Selected Contact'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clBlack
      CaptionFont.Height = -16
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      ExplicitWidth = 1174
      object Label7: TLabel
        Left = 210
        Top = 31
        Width = 29
        Height = 13
        Caption = 'Office'
      end
      object Label8: TLabel
        Left = 354
        Top = 31
        Width = 17
        Height = 13
        Caption = 'Cell'
      end
      object Label9: TLabel
        Left = 485
        Top = 31
        Width = 24
        Height = 13
        Caption = 'Email'
      end
      object Label10: TLabel
        Left = 15
        Top = 31
        Width = 27
        Height = 13
        Caption = 'Name'
      end
      object Label11: TLabel
        Left = 854
        Top = 31
        Width = 20
        Height = 13
        Caption = 'Title'
      end
      object edtPhone: TcxDBTextEdit
        Left = 243
        Top = 28
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dsSelectedContact
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 95
      end
      object edtCell: TcxDBTextEdit
        Left = 375
        Top = 28
        DataBinding.DataField = 'Cell'
        DataBinding.DataSource = dsSelectedContact
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 95
      end
      object edtEmail: TcxDBTextEdit
        Left = 513
        Top = 28
        DataBinding.DataField = 'Email'
        DataBinding.DataSource = dsSelectedContact
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 300
      end
      object edtName: TcxDBTextEdit
        Left = 46
        Top = 28
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dsSelectedContact
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 150
      end
      object edtTitle: TcxDBTextEdit
        Left = 878
        Top = 28
        DataBinding.DataField = 'Title'
        DataBinding.DataSource = dsSelectedContact
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 200
      end
    end
  end
  object qryContacts: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @ARCHITECTID ' +
      'INT = :ArchitectID'#13#10'DECLARE @DESIGNERID INT = :DesignerID'#13#10'DECLA' +
      'RE @JOBNUMBER INT = :JobNumber'#13#10#13#10'SELECT '#13#10#9' LC.ID'#13#10#9',LC.Contrac' +
      'torID'#13#10#9',LC.VendorID'#13#10#9',LC.JobNumber'#13#10#9','#39'1. Job Contact'#39' AS Cont' +
      'act_Type'#13#10#9',LC.Trade'#13#10#9','#39'Job Contact'#39' AS Company_Name'#13#10#9',LC.Name' +
      #13#10#9',LC.Salutation'#13#10#9',LC.First_Name'#13#10#9',LC.Last_Name'#13#10#9',LC.Title'#13#10 +
      #9',LC.Phone'#13#10#9',LC.Phone_ext'#13#10#9',LC.Cell'#13#10#9',LC.HomePhone'#13#10#9',LC.Fax'#13 +
      #10#9',LC.Email'#13#10#9',LC.Street_Number'#13#10#9',LC.Street_Name'#13#10#9',LC.Address2' +
      #13#10#9',LC.City'#13#10#9',LC.State'#13#10#9',LC.Zip'#13#10#9',LC.Login_Date'#13#10#9',LC.Login_B' +
      'y'#13#10#9',LC.Stage'#13#10#9',LC.CloseBy'#13#10#9',LC.CloseDate'#13#10#9',LC.CloseMemo'#13#10#9',L' +
      'C.BillingContact'#13#10'FROM Leads_Contacts LC'#13#10#9'LEFT OUTER JOIN Contr' +
      'actor C ON C.ID = LC.ContractorID'#13#10'WHERE  (LC.JobNumber = @JOBNU' +
      'MBER)'#13#10'UNION ALL'#13#10'SELECT '#13#10#9' LC.ID'#13#10#9',LC.ContractorID'#13#10#9',LC.Vend' +
      'orID'#13#10#9',LC.JobNumber'#13#10#9','#39'2. Contractor'#39' AS Contact_Type'#13#10#9',LC.Tr' +
      'ade'#13#10#9',C.Name AS Company_Name'#13#10#9',LC.Name'#13#10#9',LC.Salutation'#13#10#9',LC.' +
      'First_Name'#13#10#9',LC.Last_Name'#13#10#9',LC.Title'#13#10#9',LC.Phone'#13#10#9',LC.Phone_e' +
      'xt'#13#10#9',LC.Cell'#13#10#9',LC.HomePhone'#13#10#9',LC.Fax'#13#10#9',LC.Email'#13#10#9',LC.Street' +
      '_Number'#13#10#9',LC.Street_Name'#13#10#9',LC.Address2'#13#10#9',LC.City'#13#10#9',LC.State'#13 +
      #10#9',LC.Zip'#13#10#9',LC.Login_Date'#13#10#9',LC.Login_By'#13#10#9',LC.Stage'#13#10#9',LC.Clos' +
      'eBy'#13#10#9',LC.CloseDate'#13#10#9',LC.CloseMemo'#13#10#9',LC.BillingContact'#13#10'FROM L' +
      'eads_Contacts LC'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.Con' +
      'tractorID'#13#10'WHERE  (C.ID = @CONTRACTORID)'#13#10'UNION ALL'#13#10'SELECT '#13#10#9' ' +
      'LC.ID'#13#10#9',LC.ContractorID'#13#10#9',LC.VendorID'#13#10#9',LC.JobNumber'#13#10#9','#39'3. A' +
      'rchitect'#39' AS Contact_Type'#13#10#9',LC.Trade'#13#10#9',C.Name AS Company_Name'#13 +
      #10#9',LC.Name'#13#10#9',LC.Salutation'#13#10#9',LC.First_Name'#13#10#9',LC.Last_Name'#13#10#9',' +
      'LC.Title'#13#10#9',LC.Phone'#13#10#9',LC.Phone_ext'#13#10#9',LC.Cell'#13#10#9',LC.HomePhone'#13 +
      #10#9',LC.Fax'#13#10#9',LC.Email'#13#10#9',LC.Street_Number'#13#10#9',LC.Street_Name'#13#10#9',L' +
      'C.Address2'#13#10#9',LC.City'#13#10#9',LC.State'#13#10#9',LC.Zip'#13#10#9',LC.Login_Date'#13#10#9',' +
      'LC.Login_By'#13#10#9',LC.Stage'#13#10#9',LC.CloseBy'#13#10#9',LC.CloseDate'#13#10#9',LC.Clos' +
      'eMemo'#13#10#9',LC.BillingContact'#13#10'FROM Leads_Contacts LC'#13#10#9'LEFT OUTER ' +
      'JOIN Contractor C ON C.ID = LC.ContractorID'#13#10'WHERE  (C.ID = @ARC' +
      'HITECTID)'#13#10'UNION ALL'#13#10'SELECT '#13#10#9' LC.ID'#13#10#9',LC.ContractorID'#13#10#9',LC.' +
      'VendorID'#13#10#9',LC.JobNumber'#13#10#9','#39'4. Designer'#39' AS Contact_Type'#13#10#9',LC.' +
      'Trade'#13#10#9',C.Name AS Company_Name'#13#10#9',LC.Name'#13#10#9',LC.Salutation'#13#10#9',L' +
      'C.First_Name'#13#10#9',LC.Last_Name'#13#10#9',LC.Title'#13#10#9',LC.Phone'#13#10#9',LC.Phone' +
      '_ext'#13#10#9',LC.Cell'#13#10#9',LC.HomePhone'#13#10#9',LC.Fax'#13#10#9',LC.Email'#13#10#9',LC.Stre' +
      'et_Number'#13#10#9',LC.Street_Name'#13#10#9',LC.Address2'#13#10#9',LC.City'#13#10#9',LC.Stat' +
      'e'#13#10#9',LC.Zip'#13#10#9',LC.Login_Date'#13#10#9',LC.Login_By'#13#10#9',LC.Stage'#13#10#9',LC.Cl' +
      'oseBy'#13#10#9',LC.CloseDate'#13#10#9',LC.CloseMemo'#13#10#9',LC.BillingContact'#13#10'FROM' +
      ' Leads_Contacts LC'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = LC.C' +
      'ontractorID'#13#10'WHERE  (C.ID = @DESIGNERID)'#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = 969
      end
      item
        Name = 'ArchitectID'
        DataType = ftInteger
        Size = -1
        Value = 3366
      end
      item
        Name = 'DesignerID'
        DataType = ftInteger
        Size = -1
        Value = 7837
      end
      item
        Name = 'JobNumber'
        DataType = ftInteger
        Size = -1
        Value = 378897
      end>
    Left = 208
    Top = 383
  end
  object dsContacts: TDataSource
    DataSet = qryContacts
    Left = 208
    Top = 431
  end
  object datJobInfo: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    AfterPost = datJobInfoAfterPost
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',' +
      'JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VAR' +
      'CHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10)) +'#39'-'#39'+JD.Part END A' +
      'S JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_Initi' +
      'al'#13#10#9',JD.ContractorID'#13#10#9',JD.Construction_Type'#13#10#9',C.Name AS Contr' +
      'actor'#13#10#9',C.Owner AS ContractorOwner'#13#10#9',JD.ArchitectID'#13#10#9',A.Name ' +
      'AS Architect'#13#10#9',A.Owner AS ArchitectOwner'#13#10#9',JD.DesignerID'#13#10#9',D.' +
      'Name AS Designer'#13#10#9',D.Owner AS DesignerOwner'#13#10'FROM PCJobData JD'#13 +
      #10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT ' +
      'OUTER JOIN Contractor A ON A.ID = JD.ArchitectID'#13#10#9'LEFT OUTER JO' +
      'IN Contractor D ON D.ID = JD.DesignerID'#13#10'WHERE JD.ID = @JOBID'#13#10#13 +
      #10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 397119
      end>
    Left = 493
    Top = 335
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 557
    Top = 335
  end
  object pmEditContact: TPopupMenu
    Left = 657
    Top = 416
    object EditContact1: TMenuItem
      Caption = 'Edit Contact'
      OnClick = EditContact1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 208
    Top = 487
  end
  object qryBusiness: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, Name '#13#10'FROM Contractor '#13#10'ORDER BY Name'#13#10
    Parameters = <>
    Left = 736
    Top = 356
  end
  object dsBusiness: TDataSource
    DataSet = qryBusiness
    Left = 736
    Top = 412
  end
  object pmEditArchitectDesigner: TPopupMenu
    Left = 297
    Top = 336
    object Edit1: TMenuItem
      Caption = 'Edit'
      OnClick = Edit1Click
    end
  end
  object qrySelectedContact: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ID INT = :ContactID'#13#10#13#10'SELECT '#13#10#9' LC.ID'#13#10#9',LC.First_Nam' +
      'e'#13#10#9',LC.Last_Name'#13#10#9',LC.Phone'#13#10#9',LC.Cell'#13#10#9',LC.Email'#13#10#9',LC.Name'#13 +
      #10#9',LC.Title'#13#10'FROM Leads_Contacts LC'#13#10'WHERE LC.ID = @ID'
    Parameters = <
      item
        Name = 'ContactID'
        DataType = ftInteger
        Size = -1
        Value = 12
      end>
    Left = 393
    Top = 392
  end
  object dsSelectedContact: TDataSource
    DataSet = qrySelectedContact
    Left = 393
    Top = 448
  end
end
