object frmTPDataEntry: TfrmTPDataEntry
  Left = 1680
  Top = 98
  Caption = 'Trade Partners Data Entry'
  ClientHeight = 809
  ClientWidth = 1272
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1272
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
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
      Hint = 'Post Data to the Database'
      Enabled = False
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object tbSeparator2: TToolButton
      Left = 51
      Top = 0
      Width = 10
      Caption = 'tbSeparator2'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnCancel: TToolButton
      Left = 61
      Top = 0
      Hint = 'Cancel Changes'
      Enabled = False
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnCancelClick
    end
    object tbSeparator3: TToolButton
      Left = 102
      Top = 0
      Width = 15
      Caption = 'tbSeparator3'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnNewContact: TToolButton
      Left = 117
      Top = 0
      Hint = 'Add a new contact'
      Caption = 'New Contact'
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      OnClick = btnNewContactClick
    end
    object tbSeparator4: TToolButton
      Left = 158
      Top = 0
      Width = 15
      Caption = 'tbSeparator4'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 173
      Top = 0
      Hint = 'PrintContact Report'
      Caption = 'Print'
      ImageIndex = 3
      OnClick = btnPrintClick
    end
    object btnPreview: TToolButton
      Left = 214
      Top = 0
      Hint = 'Preview Contact Report'
      Caption = 'Preview'
      ImageIndex = 4
      OnClick = btnPreviewClick
    end
    object btnPageSetup: TToolButton
      Left = 255
      Top = 0
      Hint = 'Setup Printer Page'
      Caption = 'Page Setup'
      ImageIndex = 5
      OnClick = btnPageSetupClick
    end
    object tbSeparator5: TToolButton
      Left = 296
      Top = 0
      Width = 15
      Caption = 'tbSeparator5'
      ImageIndex = 11
      Style = tbsSeparator
    end
  end
  object gbCompanyData: TGroupBox
    Left = 0
    Top = 47
    Width = 1272
    Height = 170
    Align = alTop
    Caption = 'Contact Data'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object lblCompanyName: TLabel
      Left = 314
      Top = 19
      Width = 91
      Height = 13
      Caption = 'Assigned Company'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblTrade: TLabel
      Left = 739
      Top = 43
      Width = 28
      Height = 13
      Caption = 'Trade'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object lblStreetNumber: TLabel
      Left = 333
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
    object lblAddress2: TLabel
      Left = 336
      Top = 91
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
      Left = 384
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
      Left = 510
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
    object lblLogInDate: TLabel
      Left = 719
      Top = 91
      Width = 48
      Height = 13
      Caption = 'Logged In'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAssignedSalesPerson: TLabel
      Left = 659
      Top = 19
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
    object lblStreetName: TLabel
      Left = 343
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
    object lblContactName: TLabel
      Left = 15
      Top = 19
      Width = 68
      Height = 13
      Caption = 'Contact Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblTitle: TLabel
      Left = 63
      Top = 43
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
    object lblEmail: TLabel
      Left = 59
      Top = 139
      Width = 24
      Height = 13
      Caption = 'Email'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblOfficePhone: TLabel
      Left = 21
      Top = 67
      Width = 62
      Height = 13
      Caption = 'Office Phone'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblFax: TLabel
      Left = 65
      Top = 115
      Width = 18
      Height = 13
      Caption = 'Fax'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCellPhone: TLabel
      Left = 33
      Top = 91
      Width = 50
      Height = 13
      Caption = 'Cell Phone'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblState: TLabel
      Left = 379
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
    object lblAddReturnDT: TLabel
      Left = 666
      Top = 115
      Width = 101
      Height = 13
      Caption = 'Address Return Date'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAddFixDT: TLabel
      Left = 685
      Top = 139
      Width = 82
      Height = 13
      Caption = 'Address Fix Date'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblOfficePhoneExt: TLabel
      Left = 211
      Top = 67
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
    object lblDateClosed: TLabel
      Left = 983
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
      Left = 983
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
      Left = 994
      Top = 139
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
    object cbCity: TcxDBComboBox
      Left = 410
      Top = 112
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.ReadOnly = False
      Properties.Sorted = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 10
      OnExit = SetValidationExitStyle
      Width = 200
    end
    object cbAssignedSalesPerson: TcxDBComboBox
      Left = 772
      Top = 16
      DataBinding.DataField = 'Assigned_Sales_Person'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.DropDownListStyle = lsEditFixedList
      Properties.ReadOnly = False
      Properties.Sorted = True
      Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 13
      OnExit = SetValidationExitStyle
      Width = 121
    end
    object cbCompanyName: TcxDBComboBox
      Left = 409
      Top = 16
      TabStop = False
      DataBinding.DataField = 'Company_Name'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.ReadOnly = True
      Properties.Sorted = True
      Style.Color = clBtnFace
      Style.StyleController = cxEditStyleControllerNormal
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 6
      Width = 200
    end
    object edTitle: TcxDBTextEdit
      Left = 88
      Top = 40
      DataBinding.DataField = 'Title'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 1
      OnExit = SetValidationExitStyle
      Width = 200
    end
    object cbxMailingOther: TcxDBCheckBox
      Left = 711
      Top = 64
      Caption = 'Mailing List'
      DataBinding.DataField = 'Calendar_Mailing_List'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.LookAndFeel.Kind = lfUltraFlat
      Style.StyleController = cxEditStyleControllerLockDown
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 15
    end
    object cbLoggedIn: TcxDBDateEdit
      Left = 772
      Top = 88
      TabStop = False
      DataBinding.DataField = 'Login_Date'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Enabled = False
      Properties.ReadOnly = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 16
      Width = 121
    end
    object edContactName: TcxDBTextEdit
      Left = 88
      Top = 16
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.OnEditValueChanged = edContactNamePropertiesEditValueChanged
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 0
      OnExit = SetValidationExitStyle
      Width = 200
    end
    object edStreet_Name: TcxDBTextEdit
      Left = 410
      Top = 64
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 8
      OnExit = SetValidationExitStyle
      Width = 200
    end
    object edAddress2: TcxDBTextEdit
      Left = 410
      Top = 88
      DataBinding.DataField = 'Address2'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 9
      OnExit = SetValidationExitStyle
      Width = 200
    end
    object edZip: TcxDBTextEdit
      Left = 531
      Top = 136
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 12
      OnExit = SetValidationExitStyle
      Width = 79
    end
    object edTrade: TcxDBTextEdit
      Left = 772
      Top = 40
      DataBinding.DataField = 'Trade'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 14
      Visible = False
      Width = 121
    end
    object cbState: TcxDBComboBox
      Left = 410
      Top = 136
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.Alignment.Vert = taBottomJustify
      Properties.Items.Strings = (
        'CA')
      Properties.ReadOnly = False
      Properties.Sorted = True
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 11
      OnExit = SetValidationExitStyle
      Width = 83
    end
    object edAddressReturnDate: TcxDBDateEdit
      Left = 773
      Top = 112
      DataBinding.DataField = 'AddReturnDate'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.DateButtons = [btnClear, btnToday]
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 17
      Width = 121
    end
    object edAddressFixDate: TcxDBDateEdit
      Left = 772
      Top = 136
      DataBinding.DataField = 'AddFixDate'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.DateButtons = [btnClear, btnToday]
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 18
      Width = 121
    end
    object edFax: TcxDBMaskEdit
      Left = 89
      Top = 112
      DataBinding.DataField = 'Fax'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.EditMask = '!\(999\) 999-9999;1;_'
      Properties.MaxLength = 0
      Properties.OnChange = edOfficePhonePropertiesChange
      TabOrder = 5
      Width = 110
    end
    object edOfficePhone: TcxDBMaskEdit
      Left = 89
      Top = 64
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.EditMask = '!\(999\) 999-9999;1;_'
      Properties.MaxLength = 0
      Properties.ValidateOnEnter = False
      Properties.OnChange = edOfficePhonePropertiesChange
      TabOrder = 2
      Width = 112
    end
    object edCellPhone: TcxDBMaskEdit
      Left = 89
      Top = 88
      DataBinding.DataField = 'Cell'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.EditMask = '!\(999\) 999-9999;1;_'
      Properties.MaxLength = 0
      Properties.OnChange = edOfficePhonePropertiesChange
      TabOrder = 4
      Width = 110
    end
    object edStreet_Number: TcxDBTextEdit
      Left = 410
      Top = 40
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dmLeads.dsContactDetail
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 7
      OnExit = SetValidationExitStyle
      Width = 199
    end
    object edPhoneExt: TcxDBMaskEdit
      Left = 233
      Top = 64
      DataBinding.DataField = 'Phone_ext'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.EditMask = '!99999;1;_'
      Properties.MaxLength = 0
      TabOrder = 3
      Width = 55
    end
    object edCloseDate: TcxDBDateEdit
      Left = 1047
      Top = 16
      DataBinding.DataField = 'CloseDate'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnCloseUp = edCloseDateExit
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 19
      Width = 121
    end
    object edCloseNotes: TcxDBMemo
      Left = 1047
      Top = 43
      DataBinding.DataField = 'CloseMemo'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.ScrollBars = ssBoth
      TabOrder = 20
      Height = 88
      Width = 238
    end
    object edCloseBy: TcxDBTextEdit
      Left = 1047
      Top = 136
      DataBinding.DataField = 'CloseBy'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Style.StyleController = cxEditStyleControllerNormal
      TabOrder = 21
      OnExit = SetValidationExitStyle
      Width = 121
    end
    object edEmail: TcxDBHyperLinkEdit
      Left = 88
      Top = 136
      DataBinding.DataField = 'Email'
      DataBinding.DataSource = dmLeads.dsContactDetail
      Properties.UsePrefix = upOnlyOnExecute
      Properties.Prefix = 'MailTo:'
      TabOrder = 22
      Width = 200
    end
  end
  object gbGeneralComments: TGroupBox
    Left = 0
    Top = 217
    Width = 1272
    Height = 98
    Align = alTop
    Caption = 'General Comments'
    TabOrder = 2
    object memoComments: TcxDBMemo
      Left = 2
      Top = 15
      Align = alClient
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmLeads.dsContactDetail
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 81
      Width = 1268
    end
  end
  object gbFollowup: TGroupBox
    Left = 0
    Top = 315
    Width = 830
    Height = 494
    Align = alClient
    Caption = 'Followup Information'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object grdFollowUp: TcxGrid
      Left = 2
      Top = 15
      Width = 826
      Height = 477
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object grdFollowUpDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = grdFollowUpDBTableView1Editing
        DataController.DataSource = dmLeads.dsContactFollowUp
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
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Styles.ContentEven = cxStyle1
        object grdFollowUpDBTableView1EntryDate: TcxGridDBColumn
          Caption = 'Entry Date'
          DataBinding.FieldName = 'EntryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 122
        end
        object grdFollowUpDBTableView1UserName: TcxGridDBColumn
          Caption = 'User Name'
          DataBinding.FieldName = 'UserName'
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 107
        end
        object grdFollowUpDBTableView1Comments: TcxGridDBColumn
          Caption = 'Follow-up Comments'
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          BestFitMaxWidth = 724
          HeaderAlignmentHorz = taCenter
          Width = 509
        end
        object grdFollowUpDBTableView1NextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Alignment.Vert = taBottomJustify
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 144
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = grdFollowUpDBTableView1
      end
    end
  end
  object gbMarketingHistory: TGroupBox
    Left = 830
    Top = 315
    Width = 442
    Height = 494
    Align = alRight
    Caption = ' Marketing History '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object grdMktHistory: TcxGrid
      Left = 2
      Top = 15
      Width = 438
      Height = 477
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvMarketingHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmLeads.dsMarketingHistory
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
                Column = gvMarketingHistoryID
              end>
            SummaryItems = <
              item
                Kind = skCount
                FieldName = 'ID'
                Column = gvMarketingHistoryID
              end>
          end>
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.DataRowSizing = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = cxStyle1
        object gvMarketingHistoryExportDate: TcxGridDBColumn
          Caption = 'Export Date'
          DataBinding.FieldName = 'ExportDate'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaBottom
          Width = 69
        end
        object gvMarketingHistoryMarkTypeName: TcxGridDBColumn
          Caption = 'Category'
          DataBinding.FieldName = 'MarkTypeName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Alignment.Vert = taBottomJustify
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaBottom
          Width = 86
        end
        object gvMarketingHistoryMarkDetailName: TcxGridDBColumn
          Caption = 'Item'
          DataBinding.FieldName = 'MarkDetailName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Alignment.Vert = taBottomJustify
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaBottom
          Width = 100
        end
        object gvMarketingHistoryDeliveryMethod: TcxGridDBColumn
          Caption = 'Delivery Method'
          DataBinding.FieldName = 'DeliveryMethod'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaBottom
          Width = 69
        end
        object gvMarketingHistoryDeliveredBy: TcxGridDBColumn
          Caption = 'Delivered By'
          DataBinding.FieldName = 'DeliveredBy'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaBottom
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 58
        end
        object gvMarketingHistoryDeliveryDate: TcxGridDBColumn
          Caption = 'Delivery Date'
          DataBinding.FieldName = 'DeliveryDate'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaBottom
          HeaderGlyphAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaBottom
          Width = 54
        end
        object gvMarketingHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object gvMarketingHistoryContactID: TcxGridDBColumn
          DataBinding.FieldName = 'ContactID'
          Visible = False
        end
        object gvMarketingHistoryMarkTypeID: TcxGridDBColumn
          DataBinding.FieldName = 'MarkTypeID'
          Visible = False
        end
        object gvMarketingHistoryMarkDetailID: TcxGridDBColumn
          DataBinding.FieldName = 'MarkDetailID'
          Visible = False
        end
        object gvMarketingHistoryLast_Change_By: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Change_By'
          Visible = False
        end
        object gvMarketingHistoryLast_Change_Date: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Change_Date'
          Visible = False
        end
      end
      object grdMktHistoryLevel1: TcxGridLevel
        GridView = gvMarketingHistory
      end
    end
  end
  object cxEditStyleControllerRequired: TcxEditStyleController
    Style.Color = 8421631
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clInfoBk
    StyleHot.Color = clSkyBlue
    Left = 708
    Top = 5
    PixelsPerInch = 96
  end
  object cxEditStyleControllerNormal: TcxEditStyleController
    Style.Color = clCaptionText
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clInfoBk
    StyleHot.Color = clSkyBlue
    Left = 562
    Top = 7
    PixelsPerInch = 96
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 442
    Top = 2
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = 14876633
    end
  end
  object cxEditStyleControllerLockDown: TcxEditStyleController
    Style.Color = clBtnFace
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clInfoBk
    StyleHot.Color = clSkyBlue
    Left = 858
    Top = 3
    PixelsPerInch = 96
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 356
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.CenterOnPageH = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Customer Contact Report'
      ReportDocument.CreationDate = 44126.671716250000000000
      ReportTitle.Text = 'Contact Followup Report'
      ReportTitle.Transparent = False
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A62746E506F73740D0A62746E43616E63656C0D0A6274
        6E4E6577436F6E746163740D0A}
      AggregatedReportLinks = {}
    end
  end
  object qryAssignedSalesReps: TADOQuery
    Connection = dmLeads.ConnMPCS
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT SalesRep '
      'FROM SalesReps '
      'WHERE Active = 1 '
      'ORDER BY SalesRep')
    Left = 224
    Top = 451
  end
end
