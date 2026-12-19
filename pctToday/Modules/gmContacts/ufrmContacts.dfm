object frmContacts: TfrmContacts
  Left = 0
  Top = 0
  Caption = 'Contacts'
  ClientHeight = 368
  ClientWidth = 748
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 748
    Height = 368
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsJobs
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 368
    ClientRectRight = 748
    ClientRectTop = 24
    object tsJobs: TcxTabSheet
      Caption = 'Jobs'
      ImageIndex = 0
      object pnlJobInfo: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 748
        Height = 137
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
        TabOrder = 0
        object Label1: TLabel
          Left = 38
          Top = 60
          Width = 25
          Height = 13
          Caption = 'Job#'
          FocusControl = cxDBTextEdit1
        end
        object Label2: TLabel
          Left = 16
          Top = 87
          Width = 47
          Height = 13
          Caption = 'Job Name'
          FocusControl = cxDBTextEdit2
        end
        object Label3: TLabel
          Left = 216
          Top = 87
          Width = 60
          Height = 13
          Caption = 'Job Location'
          FocusControl = cxDBTextEdit3
        end
        object Label4: TLabel
          Left = 222
          Top = 60
          Width = 54
          Height = 13
          Caption = 'Sales Initial'
          FocusControl = cxDBTextEdit4
        end
        object Label5: TLabel
          Left = 35
          Top = 33
          Width = 28
          Height = 13
          Caption = 'JobID'
        end
        object cxDBTextEdit1: TcxDBTextEdit
          Left = 69
          Top = 57
          DataBinding.DataField = 'JobNumPart'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 121
        end
        object cxDBTextEdit2: TcxDBTextEdit
          Left = 69
          Top = 84
          DataBinding.DataField = 'Job_Name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 121
        end
        object cxDBTextEdit3: TcxDBTextEdit
          Left = 282
          Top = 84
          DataBinding.DataField = 'Job_Location'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 143
        end
        object cxDBTextEdit4: TcxDBTextEdit
          Left = 282
          Top = 57
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 143
        end
        object edtJobID: TcxCurrencyEdit
          Left = 69
          Top = 30
          EditValue = 397119.000000000000000000
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          TabOrder = 4
          Width = 84
        end
        object Button1: TButton
          Left = 159
          Top = 30
          Width = 63
          Height = 21
          Caption = 'Get Data'
          TabOrder = 5
          OnClick = Button1Click
        end
        object btnAdmin: TButton
          Left = 648
          Top = 28
          Width = 75
          Height = 25
          Caption = 'Admin Off'
          TabOrder = 6
          OnClick = btnAdminClick
        end
        object edtJobNum: TEdit
          Left = 282
          Top = 30
          Width = 63
          Height = 21
          TabOrder = 7
          OnEnter = edtJobNumEnter
          OnKeyDown = edtJobNumKeyDown
        end
        object cbPart: TcxComboBox
          Left = 351
          Top = 30
          Properties.OnCloseUp = cbPartPropertiesCloseUp
          TabOrder = 8
          OnExit = cbPartPropertiesCloseUp
          Width = 74
        end
      end
      object pnlJobContacts: TJvCaptionPanel
        Left = 0
        Top = 137
        Width = 748
        Height = 207
        Align = alClient
        Buttons = []
        Caption = 'Job Contacts'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object grdJobContacts: TcxGrid
          Left = 1
          Top = 24
          Width = 740
          Height = 176
          Align = alClient
          TabOrder = 0
          object tvJobContacts: TcxGridDBTableView
            PopupMenu = pmClearContacts
            OnDblClick = tvJobContactsDblClick
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvJobContactsEditing
            DataController.DataSource = dsJobContacts
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnSorting = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmJobContacts.styOdd
            object tvJobContactsJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 62
            end
            object tvJobContactsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvJobContactsRoleType: TcxGridDBColumn
              Caption = 'Role'
              DataBinding.FieldName = 'RoleType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 87
            end
            object tvJobContactsFirst_Name: TcxGridDBColumn
              Caption = 'First Name'
              DataBinding.FieldName = 'First_Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 77
            end
            object tvJobContactsLast_Name: TcxGridDBColumn
              Caption = 'Last Name'
              DataBinding.FieldName = 'Last_Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object tvJobContactsPhone: TcxGridDBColumn
              Caption = 'Office'
              DataBinding.FieldName = 'Phone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 91
            end
            object tvJobContactsCell: TcxGridDBColumn
              DataBinding.FieldName = 'Cell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 91
            end
            object tvJobContactsEmail: TcxGridDBColumn
              DataBinding.FieldName = 'Email'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.SingleClick = True
              Properties.Prefix = 'mailto:'
              HeaderAlignmentHorz = taCenter
              Width = 166
            end
            object tvJobContactsName: TcxGridDBColumn
              DataBinding.FieldName = 'Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 119
            end
            object tvJobContactsTitle: TcxGridDBColumn
              DataBinding.FieldName = 'Title'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 126
            end
            object tvJobContactsSort: TcxGridDBColumn
              DataBinding.FieldName = 'Sort'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 33
            end
          end
          object lvJobContacts: TcxGridLevel
            GridView = tvJobContacts
          end
        end
      end
    end
    object tsBusiness: TcxTabSheet
      Caption = 'Business'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlSelectBusiness: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 752
        Height = 130
        Align = alTop
        Buttons = []
        Caption = 'Business Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        TabOrder = 0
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
          FocusControl = cxDBTextEdit5
        end
        object Label17: TLabel
          Left = 28
          Top = 91
          Width = 19
          Height = 13
          Caption = 'City'
          FocusControl = cxDBTextEdit6
        end
        object Label18: TLabel
          Left = 298
          Top = 37
          Width = 30
          Height = 13
          Caption = 'Phone'
          FocusControl = cxDBTextEdit7
        end
        object Label19: TLabel
          Left = 252
          Top = 64
          Width = 73
          Height = 13
          Caption = 'Customer Type'
          FocusControl = cxDBTextEdit8
        end
        object Label20: TLabel
          Left = 533
          Top = 37
          Width = 69
          Height = 13
          Caption = 'PCT Sales Rep'
          FocusControl = cxDBTextEdit9
        end
        object Label21: TLabel
          Left = 534
          Top = 64
          Width = 69
          Height = 13
          Caption = 'PDS Sales Rep'
          FocusControl = cxDBTextEdit10
        end
        object Label22: TLabel
          Left = 763
          Top = 37
          Width = 55
          Height = 13
          Caption = 'Acct Status'
          FocusControl = cxDBTextEdit11
        end
        object cxDBTextEdit5: TcxDBTextEdit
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
        object cxDBTextEdit6: TcxDBTextEdit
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
        object cxDBTextEdit7: TcxDBTextEdit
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
        object cxDBTextEdit8: TcxDBTextEdit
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
        object cxDBTextEdit9: TcxDBTextEdit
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
        object cxDBTextEdit10: TcxDBTextEdit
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
        object cxDBTextEdit11: TcxDBTextEdit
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
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 0
        Top = 130
        Width = 752
        Height = 215
        Align = alClient
        Buttons = []
        Caption = 'Business Contacts'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = False
        TabOrder = 1
        object grdBusinessContacts: TcxGrid
          Left = 1
          Top = 26
          Width = 736
          Height = 174
          Align = alClient
          TabOrder = 0
          object tvBusinessContacts: TcxGridDBTableView
            PopupMenu = pmEditContact
            OnDblClick = tvBusinessContactsDblClick
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvBusinessContactsEditing
            DataController.DataSource = dsBusinessContacts
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvBusinessContactsName
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvBusinessContactsName
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            object tvBusinessContactsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvBusinessContactsContractorID: TcxGridDBColumn
              Caption = 'Contractor ID'
              DataBinding.FieldName = 'ContractorID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 59
            end
            object tvBusinessContactsVendorID: TcxGridDBColumn
              Caption = 'Vendor ID'
              DataBinding.FieldName = 'VendorID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvBusinessContactsJobNum: TcxGridDBColumn
              Caption = 'Job #'
              DataBinding.FieldName = 'JobNum'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              Width = 45
            end
            object tvBusinessContactsCustomer_Type: TcxGridDBColumn
              Caption = 'Business Type'
              DataBinding.FieldName = 'Customer_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tvBusinessContactsContact_Type: TcxGridDBColumn
              Caption = 'Contact Type'
              DataBinding.FieldName = 'Contact_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 92
            end
            object tvBusinessContactsTrade: TcxGridDBColumn
              DataBinding.FieldName = 'Trade'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 63
            end
            object tvBusinessContactsCompany_Name: TcxGridDBColumn
              Caption = 'Company Name'
              DataBinding.FieldName = 'Company_Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 122
            end
            object tvBusinessContactsSalutation: TcxGridDBColumn
              Caption = 'Sal.'
              DataBinding.FieldName = 'Salutation'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvBusinessContactsName: TcxGridDBColumn
              DataBinding.FieldName = 'Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 104
            end
            object tvBusinessContactsFirst_Name: TcxGridDBColumn
              Caption = 'First Name'
              DataBinding.FieldName = 'First_Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 71
            end
            object tvBusinessContactsLast_Name: TcxGridDBColumn
              Caption = 'Last Name'
              DataBinding.FieldName = 'Last_Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 79
            end
            object tvBusinessContactsTitle: TcxGridDBColumn
              DataBinding.FieldName = 'Title'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 125
            end
            object tvBusinessContactsPhone: TcxGridDBColumn
              DataBinding.FieldName = 'Phone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 85
            end
            object tvBusinessContactsPhone_ext: TcxGridDBColumn
              Caption = 'Ext.'
              DataBinding.FieldName = 'Phone_ext'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 44
            end
            object tvBusinessContactsCell: TcxGridDBColumn
              DataBinding.FieldName = 'Cell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 85
            end
            object tvBusinessContactsHomePhone: TcxGridDBColumn
              Caption = 'Home Phone'
              DataBinding.FieldName = 'HomePhone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 85
            end
            object tvBusinessContactsFax: TcxGridDBColumn
              DataBinding.FieldName = 'Fax'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 85
            end
            object tvBusinessContactsEmail: TcxGridDBColumn
              DataBinding.FieldName = 'Email'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.SingleClick = True
              Properties.Prefix = 'mailto:'
              HeaderAlignmentHorz = taCenter
              Width = 185
            end
            object tvBusinessContactsStreet_Number: TcxGridDBColumn
              Caption = 'Street #'
              DataBinding.FieldName = 'Street_Number'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 61
            end
            object tvBusinessContactsStreet_Name: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'Street_Name'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 101
            end
            object tvBusinessContactsAddress2: TcxGridDBColumn
              DataBinding.FieldName = 'Address2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 107
            end
            object tvBusinessContactsCity: TcxGridDBColumn
              DataBinding.FieldName = 'City'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 81
            end
            object tvBusinessContactsState: TcxGridDBColumn
              DataBinding.FieldName = 'State'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 43
            end
            object tvBusinessContactsZip: TcxGridDBColumn
              DataBinding.FieldName = 'Zip'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvBusinessContactsLogin_Date: TcxGridDBColumn
              Caption = 'Logged Date'
              DataBinding.FieldName = 'Login_Date'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 81
            end
            object tvBusinessContactsLogin_By: TcxGridDBColumn
              Caption = 'Logged By'
              DataBinding.FieldName = 'Login_By'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
            object tvBusinessContactsStage: TcxGridDBColumn
              DataBinding.FieldName = 'Stage'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 137
            end
            object tvBusinessContactsCloseBy: TcxGridDBColumn
              Caption = 'Close By'
              DataBinding.FieldName = 'CloseBy'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvBusinessContactsCloseDate: TcxGridDBColumn
              Caption = 'Close Date'
              DataBinding.FieldName = 'CloseDate'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.SaveTime = False
              Properties.ShowTime = False
              HeaderAlignmentHorz = taCenter
              Width = 78
            end
            object tvBusinessContactsCloseMemo: TcxGridDBColumn
              Caption = 'Close Comments'
              DataBinding.FieldName = 'CloseMemo'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxBlobEditProperties'
              Properties.BlobEditKind = bekMemo
              Properties.BlobPaintStyle = bpsText
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
          end
          object lvBusinessContacts: TcxGridLevel
            GridView = tvBusinessContacts
          end
        end
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryJobInfoAfterOpen
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'SELECT '#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9 +
      ',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE C' +
      'AST(JobNum AS VARCHAR(10)) +'#39'-'#39'+Part END AS JobNumPart'#13#10#9',Job_Na' +
      'me'#13#10#9',Job_Location'#13#10#9',Sales_Initial'#13#10#9',ContractorID'#13#10#9',Architect' +
      'ID'#13#10#9',DesignerID'#13#10'FROM PCJobData'#13#10'WHERE ID = @JOBID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 397767
      end>
    Left = 128
    Top = 56
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 200
    Top = 56
  end
  object qryJobContacts: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort) AS'#13#10#9 +
      '(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE J' +
      'D.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.F' +
      'irst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email' +
      #13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS ' +
      'Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON' +
      ' LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9'FROM PCJobData ' +
      'JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Custo' +
      'merService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Designer'#39' AS ' +
      'RoleType'#13#10#9#9',5 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Le' +
      'ads_Contacts LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9'FROM P' +
      'CJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.R' +
      'ole_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD' +
      '.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9 +
      #9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS R' +
      'oleType'#13#10#9#9',8 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Lea' +
      'ds_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS Sort'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Own' +
      'er'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC' +
      '.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13 +
      #10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13 +
      #10#9#9',4 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 378897
      end>
    Left = 56
    Top = 212
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 56
    Top = 252
  end
  object updJobRole: TADOCommand
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 56
    Top = 303
  end
  object pmClearContacts: TPopupMenu
    Left = 184
    Top = 257
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 456
    Top = 25
  end
  object qryBusinessInfo: TADODataSet
    Connection = dmJobContacts.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',Name'#13#10#9',Owner'#13#10#9',Street_Number'#13#10#9',Street_Name'#13#10#9',' +
      'Address2'#13#10#9',City'#13#10#9',State'#13#10#9',Zip'#13#10#9',Phone'#13#10#9',Fax'#13#10#9',Email'#13#10#9',Sal' +
      'es_Person'#13#10#9',AcctStatus'#13#10#9',StatusDetail'#13#10#9',AcctStage'#13#10#9',Ranking'#13 +
      #10#9',LicenseNumber'#13#10#9',Customer_Type'#13#10#9',Trade'#13#10#9',PDSSalesRep'#13#10'FROM ' +
      'Contractor'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 573
    Top = 93
  end
  object dsBusinessInfo: TDataSource
    DataSet = qryBusinessInfo
    Left = 653
    Top = 93
  end
  object qryBusinessList: TADODataSet
    Connection = dmJobContacts.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' ID'#13#10#9',Name '#13#10#9',AcctStatus'#13#10'FROM Contractor'#13#10'WHERE NOT' +
      '(AcctStatus LIKE '#39'Closed%'#39')'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 501
    Top = 76
  end
  object qryBusinessContacts: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10#13#10'SELECT '#13#10#9' LC.ID'#13#10#9 +
      ',LC.ContractorID'#13#10#9',LC.VendorID'#13#10#9',LC.JobNum'#13#10#9',LC.Contact_Type'#13 +
      #10#9',LC.Trade'#13#10#9',C.Name AS Company_Name'#13#10#9',LC.Name'#13#10#9',LC.Salutatio' +
      'n'#13#10#9',LC.First_Name'#13#10#9',LC.Last_Name'#13#10#9',LC.Title'#13#10#9',LC.Phone'#13#10#9',LC' +
      '.Phone_ext'#13#10#9',LC.Cell'#13#10#9',LC.HomePhone'#13#10#9',LC.Fax'#13#10#9',LC.Email'#13#10#9',L' +
      'C.Street_Number'#13#10#9',LC.Street_Name'#13#10#9',LC.Address2'#13#10#9',LC.City'#13#10#9',L' +
      'C.State'#13#10#9',LC.Zip'#13#10#9',LC.Login_Date'#13#10#9',LC.Login_By'#13#10#9',LC.Stage'#13#10#9 +
      ',C.Customer_Type'#13#10#9',LC.CloseBy'#13#10#9',LC.CloseDate'#13#10#9',LC.CloseMemo'#13#10 +
      'FROM Leads_Contacts LC'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = ' +
      'LC.ContractorID'#13#10'WHERE  (C.ID IN (@CONTRACTORID))'
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = 969
      end>
    Left = 512
    Top = 202
  end
  object dsBusinessContacts: TDataSource
    DataSet = qryBusinessContacts
    Left = 512
    Top = 258
  end
  object pmEditContact: TPopupMenu
    Left = 401
    Top = 258
    object EditContact1: TMenuItem
      Caption = 'Edit Contact'
      OnClick = EditContact1Click
    end
  end
  object jvExecuteApp: TJvCreateProcess
    Left = 552
    Top = 25
  end
  object qryJobNum: TADODataSet
    Connection = dmJobContacts.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobNum ,COUNT(ID) AS RecCount'#13#10'FROM PCJobData '#13#10'WHERE Job' +
      'Num = :JobNum'#13#10'GROUP BY JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 608
    Top = 241
  end
  object qryJobIDJobNumPart: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID FROM PCJobData '#13#10'WHERE JobNum = :JobNum and Part = :Pa' +
      'rt'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 608
    Top = 185
  end
  object qryParts: TADODataSet
    Connection = dmJobContacts.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Part FROM PCJobData WHERE JobNum = :JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 600
    Top = 305
  end
  object qryJobIDJobNum: TADODataSet
    Connection = dmJobContacts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID FROM PCJobData '#13#10'WHERE JobNum = :JobNum'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 504
    Top = 305
  end
end
