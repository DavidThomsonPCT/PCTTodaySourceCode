object frmVendorDEF: TfrmVendorDEF
  Left = 0
  Top = 0
  Caption = 'Vendors'
  ClientHeight = 829
  ClientWidth = 1025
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1025
    Height = 44
    Align = alTop
    TabOrder = 0
    object Label14: TLabel
      Left = 322
      Top = 16
      Width = 74
      Height = 13
      Caption = 'Business Folder'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 280
      Height = 42
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmVendor.imgList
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
      object btnPrint: TPCTPrint
        Left = 100
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 141
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 182
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 223
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnAdminMode: TToolButton
        Left = 231
        Top = 0
        Caption = 'Admin Mode'
        ImageIndex = 25
        Style = tbsCheck
        OnClick = btnAdminModeClick
      end
      object ToolButton2: TToolButton
        Left = 272
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 26
        Style = tbsSeparator
      end
    end
    object btnBusinessLinkDocs: TButton
      Left = 402
      Top = 11
      Width = 122
      Height = 25
      Caption = 'Docs Available (0)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btnBusinessLinkDocsClick
    end
  end
  object pnlVendor: TPanel
    Left = 0
    Top = 44
    Width = 1025
    Height = 405
    Align = alTop
    TabOrder = 1
    object pnlVendorInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1023
      Height = 403
      Align = alClient
      Buttons = []
      Caption = 'Vendor Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 29
        Top = 26
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'Company Name'
        FocusControl = edtVendorName
      end
      object Label9: TLabel
        Left = 519
        Top = 26
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Status'
      end
      object Label12: TLabel
        Left = 58
        Top = 53
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'License #'
        FocusControl = edtLisence
      end
      object Label13: TLabel
        Left = 41
        Top = 80
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = 'Main Contact'
      end
      object Label8: TLabel
        Left = 61
        Top = 107
        Width = 43
        Height = 13
        Alignment = taRightJustify
        Caption = 'Web Site'
      end
      object Label11: TLabel
        Left = 505
        Top = 48
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comment'
      end
      object Label16: TLabel
        Left = 200
        Top = 156
        Width = 23
        Height = 13
        Alignment = taRightJustify
        Caption = 'Date'
      end
      object Label15: TLabel
        Left = 54
        Top = 156
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object edtVendorName: TcxDBTextEdit
        Tag = 1
        Left = 110
        Top = 23
        DataBinding.DataField = 'CompanyName'
        DataBinding.DataSource = dsVendor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 355
      end
      object edtStatus: TcxTextEdit
        Left = 556
        Top = 23
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Text = 'Open / Closed'
        OnEnter = edtStatusEnter
        Width = 191
      end
      object cbVendorList: TcxImageComboBox
        Left = 110
        Top = 23
        Properties.Alignment.Horz = taCenter
        Properties.Items = <>
        Properties.ReadOnly = False
        Properties.OnCloseUp = cbVendorListPropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Visible = False
        Width = 107
      end
      object edtLisence: TcxDBTextEdit
        Tag = 1
        Left = 110
        Top = 50
        DataBinding.DataField = 'LicenseNumber'
        DataBinding.DataSource = dsVendor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object cbMainContactID: TcxDBLookupComboBox
        Left = 110
        Top = 77
        DataBinding.DataField = 'MainContactID'
        DataBinding.DataSource = dsVendor
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsMainContact
        TabOrder = 4
        Width = 230
      end
      object edtWebSite: TcxDBHyperLinkEdit
        Tag = 3
        Left = 110
        Top = 104
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsVendor
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Properties.UsePrefix = upNever
        TabOrder = 5
        Width = 355
      end
      object edtComments: TcxDBMemo
        Tag = 1
        Left = 556
        Top = 50
        DataBinding.DataField = 'Comment'
        DataBinding.DataSource = dsVendor
        Enabled = False
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Height = 124
        Width = 191
      end
      object edtLoggedDate: TcxDBDateEdit
        Left = 229
        Top = 153
        DataBinding.DataField = 'LoggedDate'
        DataBinding.DataSource = dsVendor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 75
      end
      object edtLoggedBy: TcxDBTextEdit
        Left = 110
        Top = 153
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsVendor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 75
      end
      object gbProductLines: TGroupBox
        Left = 764
        Top = 18
        Width = 246
        Height = 198
        Caption = 'Product Lines'
        TabOrder = 9
        object grdPL: TcxGrid
          Left = 4
          Top = 14
          Width = 239
          Height = 179
          TabOrder = 0
          object tvPL: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvPLEditing
            DataController.DataSource = dsProductLines
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmVendor.styOddRow
            object tvPLProductLineID: TcxGridDBColumn
              DataBinding.FieldName = 'ProductLineID'
              Visible = False
            end
            object tvPLProductLineName: TcxGridDBColumn
              Caption = 'Product Line'
              DataBinding.FieldName = 'ProductLineName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvPLProductLineNameStylesGetContentStyle
              Width = 100
            end
            object tvPLMaterial: TcxGridDBColumn
              Caption = 'Material/ Labor'
              DataBinding.FieldName = 'MaterialLabor'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  Description = 'Material'
                  ImageIndex = 0
                  Value = 1
                end
                item
                  Description = 'Labor'
                  Value = 0
                end
                item
                  Description = 'Both'
                  Value = 2
                end
                item
                end>
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvPLLabor: TcxGridDBColumn
              DataBinding.FieldName = 'Labor'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  Description = 'Yes'
                  ImageIndex = 0
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 55
            end
            object tvPLSortOrder: TcxGridDBColumn
              Caption = 'Sort Order'
              DataBinding.FieldName = 'SortOrder'
              Visible = False
              SortIndex = 0
              SortOrder = soAscending
              VisibleForCustomization = False
            end
            object tvPLShowroom: TcxGridDBColumn
              DataBinding.FieldName = 'Showroom'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  Description = 'Yes'
                  ImageIndex = 0
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
          end
          object lvPL: TcxGridLevel
            GridView = tvPL
          end
        end
      end
      object pnlVendorAddresses: TJvCaptionPanel
        Left = 1
        Top = 216
        Width = 1015
        Height = 180
        Align = alBottom
        Buttons = []
        Caption = 'Vendor Addresses'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 10
        object grdAddresses: TcxGrid
          Left = 1
          Top = 24
          Width = 1007
          Height = 149
          Align = alClient
          TabOrder = 0
          object tvAddresses: TcxGridDBTableView
            OnDblClick = tvAddressesDblClick
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvAddressesEditing
            DataController.DataSource = dsAddresses
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvAddressesLocationName
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsSelection.HideSelection = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmVendor.styOddRow
            object tvAddressesID: TcxGridDBColumn
              Caption = 'Address ID'
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvAddressesVendorID: TcxGridDBColumn
              Caption = 'Vendor ID'
              DataBinding.FieldName = 'VendorID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvAddressesLocationName: TcxGridDBColumn
              Caption = 'Location Name'
              DataBinding.FieldName = 'LocationName'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 250
            end
            object tvAddressesStreetNumber: TcxGridDBColumn
              Caption = 'Street #'
              DataBinding.FieldName = 'StreetNumber'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 71
            end
            object tvAddressesStreetName: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'StreetName'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvAddressesSuitePOBox: TcxGridDBColumn
              Caption = 'Suite PO Box'
              DataBinding.FieldName = 'SuitePOBox'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvAddressesCity: TcxGridDBColumn
              DataBinding.FieldName = 'City'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 123
            end
            object tvAddressesState: TcxGridDBColumn
              DataBinding.FieldName = 'State'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvAddressesZipCode: TcxGridDBColumn
              Caption = 'Zip'
              DataBinding.FieldName = 'ZipCode'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 66
            end
            object tvAddressesMainPhone: TcxGridDBColumn
              Caption = 'Phone'
              DataBinding.FieldName = 'MainPhone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvAddressesWebSite: TcxGridDBColumn
              Caption = 'Web Site'
              DataBinding.FieldName = 'WebSite'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvAddressesContact: TcxGridDBColumn
              DataBinding.FieldName = 'Contact'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 55
            end
            object tvAddressesComment: TcxGridDBColumn
              DataBinding.FieldName = 'Comment'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 55
            end
            object tvAddressesLoggedBy: TcxGridDBColumn
              DataBinding.FieldName = 'LoggedBy'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvAddressesLoggedDate: TcxGridDBColumn
              DataBinding.FieldName = 'LoggedDate'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 68
            end
          end
          object lvAddresses: TcxGridLevel
            GridView = tvAddresses
          end
        end
        object Button1: TButton
          Left = 136
          Top = 2
          Width = 131
          Height = 15
          Caption = 'Add / New Address'
          TabOrder = 1
          OnClick = Button1Click
        end
      end
    end
  end
  object pnlContact: TPanel
    Left = 0
    Top = 449
    Width = 1025
    Height = 169
    Align = alTop
    TabOrder = 2
    object pnlContactInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1023
      Height = 167
      Align = alClient
      Buttons = []
      Caption = 'Contact Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdContact: TcxGrid
        Left = 1
        Top = 24
        Width = 1015
        Height = 136
        Align = alClient
        TabOrder = 0
        OnEnter = grdContactEnter
        object tvContact: TcxGridDBTableView
          PopupMenu = pmContact
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCellClick = tvContactCellClick
          OnEditing = tvContactEditing
          DataController.DataSource = dsContact
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Contact'
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmVendor.styOddRow
          object tvContactID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 48
          end
          object tvContactVendorID: TcxGridDBColumn
            Caption = 'Vendor ID'
            DataBinding.FieldName = 'VendorID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 69
          end
          object tvContactFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvContactLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 115
          end
          object tvContactTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvContactPhone: TcxGridDBColumn
            DataBinding.FieldName = 'Phone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvContactCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvContactFax: TcxGridDBColumn
            DataBinding.FieldName = 'Fax'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 135
          end
          object tvContactEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 278
          end
          object tvContactClosedDate: TcxGridDBColumn
            Caption = 'Close Date'
            DataBinding.FieldName = 'CloseDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 68
          end
        end
        object lvContact: TcxGridLevel
          GridView = tvContact
        end
      end
      object btnNewContact: TButton
        Left = 147
        Top = 0
        Width = 100
        Height = 18
        Caption = 'View/Add Contact'
        TabOrder = 1
        OnClick = btnNewContactClick
      end
    end
  end
  object pnlFollowUp: TPanel
    Left = 0
    Top = 618
    Width = 1025
    Height = 211
    Align = alClient
    TabOrder = 3
    object pnlFollowUpInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1023
      Height = 209
      Align = alClient
      Buttons = []
      Caption = 'Follow-Up Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdFollowUp: TcxGrid
        Left = 1
        Top = 24
        Width = 1015
        Height = 178
        Align = alClient
        TabOrder = 0
        OnEnter = grdFollowUpEnter
        object tvFollowUp: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = tvFollowUpCanFocusRecord
          OnEditing = tvFollowUpEditing
          OnEditKeyDown = tvFollowUpEditKeyDown
          DataController.DataSource = dsFollowUp
          DataController.DetailKeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentOdd = dmVendor.styOddRow
          OnColumnHeaderClick = tvFollowUpColumnHeaderClick
          object tvFollowUpLogin_Date: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'LoggedIn_Date'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            SortIndex = 0
            SortOrder = soDescending
            Width = 90
          end
          object tvFollowUpUser_Name: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedIn_By'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 71
          end
          object tvFollowUpContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ValidateOnEnter = True
            HeaderAlignmentHorz = taCenter
            Width = 127
          end
          object tvFollowUpComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taLeftJustify
            Properties.ValidateOnEnter = True
            HeaderAlignmentHorz = taCenter
            Width = 483
          end
          object tvFollowUpActionTaken: TcxGridDBColumn
            Caption = 'Action Taken'
            DataBinding.FieldName = 'ActionTaken'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                SortOrder = soAscending
                FieldName = 'ActionTaken'
              end>
            Properties.ListSource = dsActionTaken
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvFollowUpFollowUp_Date: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'NextFollowUp'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ImmediatePost = True
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvFollowUp: TcxGridLevel
          GridView = tvFollowUp
        end
      end
    end
  end
  object datVendor: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    BeforePost = datVendorBeforePost
    AfterPost = datVendorAfterPost
    OnNewRecord = datVendorNewRecord
    CommandText = 'SELECT *'#13#10'FROM Vendor'#13#10'WHERE VendorID = :VendorID'#13#10
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 700
    Top = 527
  end
  object qryContact: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE VendorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 432
    Top = 511
  end
  object datFollowUp: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 'SELECT *'#13#10'FROM Vendor_FollowUp'#13#10'WHERE VendorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 568
    Top = 607
  end
  object dsVendor: TDataSource
    DataSet = datVendor
    Left = 700
    Top = 555
  end
  object dsContact: TDataSource
    DataSet = qryContact
    Left = 432
    Top = 543
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 568
    Top = 655
  end
  object alDB: TActionList
    Images = dmVendor.imgList
    OnUpdate = alDBUpdate
    Left = 568
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Enabled = False
      ImageIndex = 1
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    Version = 0
    Left = 656
    Top = 8
    PixelsPerInch = 96
  end
  object qryProjectType: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT bidtype '#13#10'FROM customteamlog '#13#10'WHERE LEN(bidtype' +
      ') > 0'#13#10'ORDER BY bidtype'
    Parameters = <>
    Left = 385
    Top = 514
  end
  object dsProjectType: TDataSource
    DataSet = qryProjectType
    Left = 385
    Top = 546
  end
  object qryActionTaken: TADOQuery
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM FollowupActions')
    Left = 856
    Top = 602
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 857
    Top = 658
  end
  object OpenDialog1: TOpenDialog
    Filter = 'PDF|*.PDF|Excel 97-2003|*.xls|Excel|*.xlsx'
    Left = 627
    Top = 8
  end
  object qryProductLines: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' PL.ID AS ProductLineID'#13#10#9',PL.ProductLine AS ProductLi' +
      'neName'#13#10#9',V.Material'#13#10#9',V.Labor'#13#10#9',V.Showroom'#13#10#9',PL.SortOrder'#13#10#9 +
      ',CASE '#13#10#9#9'WHEN V.Material = 1 AND V.Labor = 0 THEN 1'#13#10#9#9'WHEN V.L' +
      'abor = 1 AND V.Material = 0 THEN 0'#13#10#9#9'WHEN V.Labor = 1 AND V.Mat' +
      'erial = 1 THEN 2'#13#10#9'ELSE NULL'#13#10#9'END AS MaterialLabor'#13#10'FROM Produc' +
      'tLine PL'#13#10#9'LEFT OUTER JOIN '#13#10#9' ('#13#10#9#9'SELECT V.VendorID, VP.Produc' +
      'tLineID, VP.Material, VP.Labor, VP.Showroom'#13#10#9#9'FROM Vendor V '#13#10#9 +
      #9#9'INNER JOIN VendorProductLines VP ON VP.VendorID = V.VendorID '#13 +
      #10#9#9'WHERE V.VendorID = :VendorID'#13#10#9' ) V ON V.ProductLineID = PL.I' +
      'D'#13#10'WHERE PL.Active = 1 AND PL.ID NOT IN (4,9)'#13#10'ORDER BY '#13#10#9'PL.So' +
      'rtOrder '
    Parameters = <
      item
        Name = 'VendorID'
        DataType = ftInteger
        Size = -1
        Value = 20
      end>
    Left = 241
    Top = 624
  end
  object dsProductLines: TDataSource
    DataSet = datProductLines
    Left = 241
    Top = 728
  end
  object cmdProductLines: TADOCommand
    CommandText = 
      'DECLARE @VENDORID INT = :VendorID'#13#10'DECLARE @PRODUCTLINEID INT = ' +
      ':ProductLineID'#13#10'DECLARE @MATERIAL BIT = :Material'#13#10'DECLARE @LABO' +
      'R BIT = :Labor'#13#10'DECLARE @SHOWROOM BIT = :Showroom'#13#10#13#10'IF (@MATERI' +
      'AL = 0) AND (@LABOR = 0)'#13#10'BEGIN'#13#10#9'DELETE FROM VendorProductLines' +
      ' WHERE VendorID = @VENDORID AND ProductLineID = @PRODUCTLINEID'#13#10 +
      'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'IF NOT EXISTS (SELECT * FROM VendorProductLin' +
      'es WHERE VendorID = @VENDORID AND ProductLineID = @PRODUCTLINEID' +
      ')'#13#10#9'BEGIN'#9#9#13#10#9#9'INSERT INTO VendorProductLines VALUES (@VENDORID,' +
      ' @PRODUCTLINEID, @MATERIAL, @LABOR, @SHOWROOM)'#13#10#9'END'#13#10#9'ELSE'#13#10#9'BE' +
      'GIN'#13#10#9#9'UPDATE VendorProductLines SET Material = @MATERIAL, Labor' +
      ' = @LABOR, Showroom = @SHOWROOM WHERE VendorID = @VENDORID AND P' +
      'roductLineID = @PRODUCTLINEID'#13#10#9'END'#13#10'END'
    Connection = dmVendor.conMPCS
    Parameters = <
      item
        Name = 'VendorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Material'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'Labor'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'Showroom'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 361
    Top = 680
  end
  object datProductLines: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 241
    Top = 672
    object datProductLinesProductLineID: TIntegerField
      FieldName = 'ProductLineID'
    end
    object datProductLinesProductLineName: TStringField
      FieldName = 'ProductLineName'
      Size = 50
    end
    object datProductLinesMaterial: TBooleanField
      FieldName = 'Material'
    end
    object datProductLinesLabor: TBooleanField
      FieldName = 'Labor'
    end
    object datProductLinesSortOrder: TIntegerField
      FieldName = 'SortOrder'
    end
    object datProductLinesShowroom: TBooleanField
      FieldName = 'Showroom'
    end
    object datProductLinesMaterialLabor: TIntegerField
      FieldName = 'MaterialLabor'
    end
  end
  object pmContact: TPopupMenu
    Left = 145
    Top = 594
    object NewContact1: TMenuItem
      Caption = 'New Contact'
      OnClick = NewContact1Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 597
    Top = 8
  end
  object qryMainContact: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',VendorID'#13#10#9',ISNULL(First_Name,'#39#39')+'#39' '#39'+ISNULL(Last_N' +
      'ame,'#39#39') AS FullName'#13#10'FROM Leads_Contacts'#13#10'WHERE VendorID = :Vend' +
      'orID AND CLoseDate IS NULL'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 193
    Top = 498
  end
  object dsMainContact: TDataSource
    DataSet = qryMainContact
    Left = 193
    Top = 530
  end
  object spUpdateVendorBusinessLinks: TADOStoredProc
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=@tari2600;Persist Security Info=Tru' +
      'e;User ID=sa;Initial Catalog=mpcs;Data Source=PCT-SQLPROD;Use Pr' +
      'ocedure for Prepare=1;Auto Translate=True;Packet Size=4096;Works' +
      'tation ID=745-JBPMGC1;Use Encryption for Data=False;Tag with col' +
      'umn collation when possible=False'
    ProcedureName = 'spUpdateBusinessLinks;1'
    Parameters = <>
    Left = 632
    Top = 520
  end
  object qryGetStatus: TADODataSet
    Connection = dmVendor.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 Status'#13#10'FROM VendorStatusHistory'#13#10'WHERE VendorID = ' +
      ':VendorID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 113
    Top = 525
  end
  object qryAddresses: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10'      ,VendorID'#13#10'      ,LocationName'#13#10'      ,StreetNu' +
      'mber'#13#10'      ,StreetName'#13#10'      ,SuitePOBox'#13#10'      ,City'#13#10'      ,' +
      'State'#13#10'      ,ZipCode'#13#10'      ,MainPhone'#13#10'      ,WebSite'#13#10'      ,' +
      'Contact'#13#10'      ,Comment'#13#10'      ,LoggedBy'#13#10'      ,LoggedDate'#13#10'FRO' +
      'M VendorAddresses'#13#10'WHERE VendorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 737
    Top = 509
  end
  object dsAddresses: TDataSource
    DataSet = qryAddresses
    Left = 737
    Top = 541
  end
end
