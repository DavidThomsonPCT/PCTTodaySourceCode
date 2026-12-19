inherited frmMain: TfrmMain
  Left = 379
  Top = 33
  Caption = 'PCT Contact Manager'
  Color = clBtnFace
  WindowState = wsMaximized
  OnClose = nil
  TextHeight = 13
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 40
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmContactMgr.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
    Transparent = False
    ExplicitWidth = 975
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = grdContacts
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdContacts
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 98
      Top = 0
      Hint = 'Print Report'
      Caption = 'btnPrint'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintClick
    end
    object btnPreview: TToolButton
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'btnPreview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPreviewClick
    end
    object btnPageSetup: TToolButton
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'btnPageSetup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPageSetupClick
    end
    object ToolButton9: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object btnCollapseAll: TToolButton
      Left = 229
      Top = 0
      Hint = 'Collapse All'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCollapseAllClick
    end
    object btnExpandAll: TToolButton
      Left = 270
      Top = 0
      Hint = 'Expand All'
      Caption = 'btnExpandAll'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExpandAllClick
    end
    object ToolButton6: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object btnFindDups: TToolButton
      Left = 319
      Top = 0
      Hint = 'Find Duplicate Contacts'
      Caption = 'btnFindDups'
      ImageIndex = 17
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnFindDupsClick
    end
    object btnIncompleteAddress: TToolButton
      Left = 360
      Top = 0
      Hint = 'Display contacts with incomplete addresses'
      Caption = 'btnIncompleteAddress'
      ImageIndex = 20
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnIncompleteAddressClick
    end
    object btnMissingContacts: TToolButton
      Left = 401
      Top = 0
      Hint = 'Show Customers with no assigned Contacts'
      Caption = 'btnMissingContacts'
      ImageIndex = 22
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnMissingContactsClick
    end
    object btnVerify: TToolButton
      Left = 442
      Top = 0
      Caption = 'btnVerify'
      ImageIndex = 23
      OnClick = btnVerifyClick
    end
    object ToolButton3: TToolButton
      Left = 483
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 24
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 491
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 25
      OnClick = btnExportClick
    end
    object ToolButton5: TToolButton
      Left = 532
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 25
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 40
    Width = 658
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 1
    Properties.Tabs.Strings = (
      'Process View'
      'All Contacts'
      'Business Contacts'
      'Job Contacts'
      'Mailing List')
    OnChange = cxTabControl1Change
    ExplicitWidth = 975
    ClientRectBottom = 24
    ClientRectRight = 658
    ClientRectTop = 24
  end
  object grdContacts: TcxGrid [3]
    Left = 0
    Top = 64
    Width = 658
    Height = 275
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 975
    ExplicitHeight = 537
    object tvContacts: TcxGridDBTableView
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnCellDblClick = tvContactsCellDblClick
      OnEditing = tvContactsEditing
      DataController.DataSource = dmContactMgr.dsCustomers
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvContactsContact_type
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvContactsContact_type
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styOddRow
      OnCustomDrawColumnHeader = tvContactsCustomDrawColumnHeader
      object tvContactsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 42
      end
      object tvContactsContact_type: TcxGridDBColumn
        Caption = 'Contact Type'
        DataBinding.FieldName = 'Contact_type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContactsLead_Number: TcxGridDBColumn
        Caption = 'Lead ID'
        DataBinding.FieldName = 'Lead_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvContactsJob_Number: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'Job_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvContactsCompany_name: TcxGridDBColumn
        Caption = 'Company Name (Old)'
        DataBinding.FieldName = 'Company_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvContactsContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContactsContractor_Name: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Contractor_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvContactsAcctStatus: TcxGridDBColumn
        Caption = 'Account Status'
        DataBinding.FieldName = 'AcctStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 96
      end
      object tvContactsBusinessType: TcxGridDBColumn
        Caption = 'Company Type'
        DataBinding.FieldName = 'BusinessType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContactsContractorStatus: TcxGridDBColumn
        Caption = 'Contractor Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvContactsContractorStage: TcxGridDBColumn
        Caption = 'Contractor Stage'
        DataBinding.FieldName = 'ContractorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvContactsContractorOpenClosed: TcxGridDBColumn
        Caption = 'Contractor Open/Closed'
        DataBinding.FieldName = 'ContractorOpenClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvContactsStatusDetail: TcxGridDBColumn
        Caption = 'Status Detail'
        DataBinding.FieldName = 'StatusDetail'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmContactMgr.dsStatusDetail
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvContactsSales_Person: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvContactsTitle: TcxGridDBColumn
        DataBinding.FieldName = 'Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContactsFirst_Name: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'First_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvContactsLast_Name: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'Last_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvContactsCompanyAddress: TcxGridDBColumn
        Caption = 'Company Address'
        DataBinding.FieldName = 'CompanyAddress'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvContactsContactAddress: TcxGridDBColumn
        Caption = 'Contact Address'
        DataBinding.FieldName = 'ContactAddress'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvContactsStreet_Number: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'Alt_Street_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvContactsStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Alt_Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvContactsAddress2: TcxGridDBColumn
        Caption = 'Suite/PO Box'
        DataBinding.FieldName = 'Alt_Address2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvContactsCity: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Alt_City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvContactsState: TcxGridDBColumn
        Caption = 'State'
        DataBinding.FieldName = 'Alt_State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 34
      end
      object tvContactsZip: TcxGridDBColumn
        Caption = 'Zip'
        DataBinding.FieldName = 'Alt_Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvContactsPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContactsPhone_ext: TcxGridDBColumn
        Caption = 'Phone Ext'
        DataBinding.FieldName = 'Phone_ext'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvContactsCell: TcxGridDBColumn
        DataBinding.FieldName = 'Cell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContactsFax: TcxGridDBColumn
        DataBinding.FieldName = 'Fax'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContactsEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = 'MailTo:'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvContactsLogin_Date: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'Login_Date'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvContactsLogin_By: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'Login_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContactsLast_Update_On: TcxGridDBColumn
        Caption = 'Last Update On'
        DataBinding.FieldName = 'Last_Update_On'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvContactsLast_Update_By: TcxGridDBColumn
        Caption = 'Last Update By'
        DataBinding.FieldName = 'Last_Update_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContactsLinkID: TcxGridDBColumn
        DataBinding.FieldName = 'LinkID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 30
      end
      object tvContactsCloseDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'CloseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 75
      end
      object tvContactsCloseMemo: TcxGridDBColumn
        Caption = 'Closed Memo'
        DataBinding.FieldName = 'CloseMemo'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        Width = 100
      end
      object tvContactsCloseBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'CloseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 80
      end
      object tvContactsJobCount: TcxGridDBColumn
        Caption = 'No. of Linked Jobs'
        DataBinding.FieldName = 'JobCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContactsVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContactsVendorName: TcxGridDBColumn
        DataBinding.FieldName = 'VendorName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
    end
    object gvProcess: TcxGridDBTableView
      OnDblClick = gvProcessDblClick
      DataController.DataSource = dmContactMgr.dsProcess
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'First_Name'
          Column = gvProcessFirst_Name
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'First_Name'
          Column = gvProcessFirst_Name
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.Indicator = True
      Styles.ContentEven = dmContactMgr.styOddRow
      object gvProcessID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvProcessName: TcxGridDBColumn
        Caption = 'Contractor Name'
        DataBinding.FieldName = 'Contractor_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvProcessCompany_Name: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Company_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvProcessContact_Type: TcxGridDBColumn
        Caption = 'Contact Type'
        DataBinding.FieldName = 'Contact_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 108
      end
      object gvProcessFirst_Name: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'First_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvProcessLast_Name: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'Last_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvProcessPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvProcessPhoneStylesGetContentStyle
        Width = 100
      end
      object gvProcessCell: TcxGridDBColumn
        DataBinding.FieldName = 'Cell'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvProcessPhoneStylesGetContentStyle
        Width = 100
      end
      object gvProcessEmail: TcxGridDBColumn
        DataBinding.FieldName = 'Email'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvProcessPhoneStylesGetContentStyle
        Width = 200
      end
      object gvProcessLogin_Date: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'Login_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 75
      end
      object gvProcessLogin_By: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'Login_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessVerified_Date: TcxGridDBColumn
        Caption = 'Verified Date'
        DataBinding.FieldName = 'Verified_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessVerified_By: TcxGridDBColumn
        Caption = 'Verified By'
        DataBinding.FieldName = 'Verified_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'ContactStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object gvProcessBusinessType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'BusinessType'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvProcessContractorStage: TcxGridDBColumn
        Caption = 'Contractor Stage'
        DataBinding.FieldName = 'ContractorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvProcessContractorStatus: TcxGridDBColumn
        Caption = 'Contractor Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvProcessContractorOpenClosed: TcxGridDBColumn
        Caption = 'Contractor Open/Closed'
        DataBinding.FieldName = 'ContractorOpenClosed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvProcessLinkID: TcxGridDBColumn
        DataBinding.FieldName = 'LinkID'
        Visible = False
        Width = 50
      end
      object gvProcessCloseDate: TcxGridDBColumn
        Caption = 'Close Date'
        DataBinding.FieldName = 'CloseDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvProcessCloseMemo: TcxGridDBColumn
        Caption = 'Close Memo'
        DataBinding.FieldName = 'CloseMemo'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvProcessCloseBy: TcxGridDBColumn
        Caption = 'Close By'
        DataBinding.FieldName = 'CloseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessContractorID: TcxGridDBColumn
        DataBinding.FieldName = 'ContractorID'
        Visible = False
      end
      object gvProcessVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        Visible = False
      end
      object gvProcessVendorName: TcxGridDBColumn
        DataBinding.FieldName = 'VendorName'
        Visible = False
      end
    end
    object lvContacts: TcxGridLevel
      GridView = tvContacts
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 140
    Top = 334
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 140
    Top = 381
  end
  inherited tmrCheckUpdate: TTimer
    Left = 140
    Top = 286
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    PrintTitle = 'Printing Internal Errors Report'
    Version = 0
    Left = 140
    Top = 239
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = grdContacts
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        'PROPRIETARY AND CONFIDENTIAL')
      PrinterPage.PageFooter.LeftTitle.Strings = (
        'Precision Cabinets and Trim ')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45246.304649861110000000
      ReportTitle.Text = 'PCT Contact Manager Customer Records'
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdContacts
    PopupMenus = <>
    Left = 140
    Top = 192
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 140
    Top = 428
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 140
    Top = 476
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 496
    Top = 240
  end
end
