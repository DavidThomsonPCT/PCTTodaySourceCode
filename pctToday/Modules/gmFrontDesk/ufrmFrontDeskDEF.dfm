object frmFrontDeskDEF: TfrmFrontDeskDEF
  Left = 2104
  Top = 53
  Caption = 'Cabinet Job Sales'
  ClientHeight = 661
  ClientWidth = 1109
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1109
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmFrontDesk.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object cxLabel11: TcxLabel
      Left = 898
      Top = 12
      Caption = 'Lost Bid Date'
      FocusControl = edtBidResult
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 965
    end
    object edtBidResult: TcxDBDateEdit
      Left = 971
      Top = 11
      DataBinding.DataField = 'bidresultdate'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object pnlFrontDesk: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1109
    Height = 188
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object edtJobNum: TcxDBTextEdit
      Left = 113
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 80
    end
    object edtJobName: TcxDBTextEdit
      Left = 113
      Top = 75
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 250
    end
    object edtStreetNumber: TcxDBTextEdit
      Left = 113
      Top = 102
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 64
    end
    object edtPart: TcxDBTextEdit
      Left = 304
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 59
    end
    object edtNumberOfUnits: TcxDBTextEdit
      Left = 498
      Top = 78
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsCustomTeamLog
      TabOrder = 12
      Width = 39
    end
    object edtCustomerJobStatus: TcxDBTextEdit
      Left = 968
      Top = 23
      DataBinding.DataField = 'CustomerJobStatus'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 121
    end
    object edtJobFolderLink: TcxDBHyperLinkEdit
      Left = 498
      Top = 51
      DataBinding.DataField = 'JobFolderLink'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 11
      Width = 311
    end
    object edtBidSubmitted: TcxDBDateEdit
      Left = 968
      Top = 50
      DataBinding.DataField = 'bidsubmitted'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 121
    end
    object edtBidAmount: TcxDBCurrencyEdit
      Left = 968
      Top = 77
      DataBinding.DataField = 'bidamount'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 75
      Top = 25
      Caption = 'Job #'
      FocusControl = edtJobNum
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 107
    end
    object cxLabel2: TcxLabel
      Left = 51
      Top = 51
      Caption = 'Contractor'
      FocusControl = cbContractorID
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 107
    end
    object cxLabel3: TcxLabel
      Left = 56
      Top = 76
      Caption = 'Job Name'
      FocusControl = edtJobName
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 107
    end
    object cxLabel4: TcxLabel
      Left = 6
      Top = 103
      Caption = 'Street#/Name/Suite'
      FocusControl = edtStreetNumber
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 107
    end
    object cxLabel5: TcxLabel
      Left = 43
      Top = 130
      Caption = 'Job Location'
      FocusControl = cbJobLocation
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 107
    end
    object cxLabel6: TcxLabel
      Left = 77
      Top = 157
      Caption = 'State'
      FocusControl = cbState
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 107
    end
    object cxLabel7: TcxLabel
      Left = 274
      Top = 25
      Caption = 'Part'
      FocusControl = edtPart
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 298
    end
    object cxLabel9: TcxLabel
      Left = 417
      Top = 52
      Caption = 'Job Folder Link'
      FocusControl = edtJobFolderLink
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 24
      AnchorX = 492
    end
    object cxLabel10: TcxLabel
      Left = 440
      Top = 79
      Caption = '# of Units'
      FocusControl = edtNumberOfUnits
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 25
      AnchorX = 492
    end
    object cxLabel13: TcxLabel
      Left = 852
      Top = 24
      Caption = 'Contractor Job Status'
      FocusControl = edtCustomerJobStatus
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 962
    end
    object cxLabel14: TcxLabel
      Left = 918
      Top = 51
      Caption = 'Bid Date'
      FocusControl = edtBidSubmitted
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 27
      AnchorX = 962
    end
    object cxLabel15: TcxLabel
      Left = 904
      Top = 78
      Caption = 'Bid Amount'
      FocusControl = edtBidAmount
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 28
      AnchorX = 962
    end
    object cxLabel16: TcxLabel
      Left = 403
      Top = 25
      Caption = 'Sales Reps - Cab.'
      FocusControl = cbSalesInitial
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 29
      AnchorX = 492
    end
    object edtStreetName: TcxDBTextEdit
      Left = 183
      Top = 102
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 180
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 369
      Top = 102
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 64
    end
    object edtZip: TcxDBTextEdit
      Left = 183
      Top = 156
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 64
    end
    object cxLabel17: TcxLabel
      Left = 159
      Top = 157
      Caption = 'Zip'
      FocusControl = edtZip
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 30
      AnchorX = 177
    end
    object cbContractorID: TcxDBLookupComboBox
      Left = 113
      Top = 48
      DataBinding.DataField = 'ContractorID'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractors
      TabOrder = 2
      Width = 250
    end
    object cbJobLocation: TcxDBLookupComboBox
      Left = 113
      Top = 129
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      TabOrder = 7
      Width = 250
    end
    object cbState: TcxDBLookupComboBox
      Left = 113
      Top = 156
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'State'
      Properties.ListColumns = <
        item
          FieldName = 'State'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStates
      TabOrder = 8
      Width = 41
    end
    object cbSalesInitial: TcxDBLookupComboBox
      Left = 498
      Top = 24
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesReps
      Properties.ReadOnly = True
      TabOrder = 10
      OnEnter = cbSalesInitialEnter
      Width = 71
    end
    object cbBidType: TcxDBLookupComboBox
      Left = 664
      Top = 78
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjectTypes
      TabOrder = 13
      Width = 145
    end
    object cxLabel8: TcxLabel
      Left = 593
      Top = 79
      Caption = 'Project Type'
      FocusControl = cbBidType
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 31
      AnchorX = 658
    end
    object cxLabel20: TcxLabel
      Left = 585
      Top = 25
      Caption = 'App.'
      FocusControl = cbSSSalesRep
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 32
      AnchorX = 612
    end
    object cbSSSalesRep: TcxDBLookupComboBox
      Left = 738
      Top = 24
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsCounterTops
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSSSalesReps
      TabOrder = 33
      Width = 71
    end
    object cbAPSalesRep: TcxDBLookupComboBox
      Left = 618
      Top = 24
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsAppliances
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAppSalesReps
      TabOrder = 34
      Width = 71
    end
    object cxLabel22: TcxLabel
      Left = 712
      Top = 25
      Caption = 'SS.'
      FocusControl = cbSSSalesRep
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 35
      AnchorX = 732
    end
  end
  object pnlJobContacts: TJvCaptionPanel
    Left = 0
    Top = 229
    Width = 1109
    Height = 198
    Align = alTop
    Buttons = []
    Caption = 'Job Contacts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdJobContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 1101
      Height = 167
      Align = alClient
      TabOrder = 0
      object tvJobContacts: TcxGridDBTableView
        PopupMenu = pmClearContacts
        OnDblClick = tvJobContactsDblClick
        OnEditing = tvJobContactsEditing
        DataController.DataSource = dsJobContacts
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmFrontDesk.styOddRow
        object tvJobContactsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobContactsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobContactsRoleType: TcxGridDBColumn
          Caption = 'Role'
          DataBinding.FieldName = 'RoleType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvJobContactsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobContactsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJobContactsPhone: TcxGridDBColumn
          Caption = 'Office'
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvJobContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvJobContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvJobContactsName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvJobContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvJobContactsSort: TcxGridDBColumn
          DataBinding.FieldName = 'Sort'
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
  object pnlBilling: TJvCaptionPanel
    Left = 0
    Top = 427
    Width = 1109
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Billing Contact (Send Billing To)'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdBillContact: TcxGrid
      Left = 1
      Top = 24
      Width = 1101
      Height = 57
      Align = alClient
      TabOrder = 0
      object tvBillContact: TcxGridDBTableView
        PopupMenu = pmClearBillContact
        OnDblClick = tvBillContactDblClick
        OnEditing = tvBillContactEditing
        DataController.DataSource = dsBillingContacts
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = 'Billing Contact not Assigned'
        OptionsView.GroupByBox = False
        OptionsView.Header = False
        object tvBillContactID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvBillContactRoleType: TcxGridDBColumn
          Caption = 'Role'
          DataBinding.FieldName = 'RoleType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvBillContactFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBillContactLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBillContactPhone: TcxGridDBColumn
          Caption = 'Office'
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvBillContactCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvBillContactEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvBillContactName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvBillContactTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
      end
      object lvBillContact: TcxGridLevel
        GridView = tvBillContact
      end
    end
  end
  object pnlSalesInfo: TJvCaptionPanel
    Left = 0
    Top = 515
    Width = 1109
    Height = 146
    Align = alClient
    Buttons = []
    Caption = 'Sales Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object lblBuyer: TcxLabel
      Left = 133
      Top = 24
      Caption = 'Buyer'
      FocusControl = edtBuyer
      TabOrder = 0
    end
    object edtBuyer: TcxDBTextEdit
      Left = 171
      Top = 23
      BeepOnEnter = False
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 250
    end
    object lblOwner: TcxLabel
      Left = 129
      Top = 51
      Caption = 'Owner'
      FocusControl = edtOwner
      TabOrder = 2
    end
    object edtOwner: TcxDBTextEdit
      Left = 171
      Top = 50
      BeepOnEnter = False
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object lblWoodType: TcxLabel
      Left = 106
      Top = 79
      Caption = 'Wood Type'
      FocusControl = edtWoodType
      TabOrder = 4
    end
    object edtWoodType: TcxDBTextEdit
      Left = 171
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'Wood_Type'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object cxLabel12: TcxLabel
      Left = 25
      Top = 105
      Caption = 'Customer Expected Delivery'
      FocusControl = cbCustomerExpectedDelivery
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 6
      Width = 140
      AnchorX = 165
    end
    object cbCustomerExpectedDelivery: TcxDBDateEdit
      Left = 171
      Top = 104
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.SaveTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object lblSalesDate: TcxLabel
      Left = 495
      Top = 24
      Caption = 'Sales Date'
      FocusControl = edtApprovedSales
      TabOrder = 8
    end
    object edtApprovedSales: TcxDBDateEdit
      Left = 556
      Top = 23
      BeepOnEnter = False
      DataBinding.DataField = 'Approved_Sales'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
    object lblSalesAmount: TcxLabel
      Left = 486
      Top = 51
      Caption = 'Sold Amount'
      FocusControl = edtSalesAmount
      TabOrder = 10
    end
    object edtSalesAmount: TcxDBCurrencyEdit
      Left = 556
      Top = 50
      BeepOnEnter = False
      DataBinding.DataField = 'Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
    object lblSalesFootage: TcxLabel
      Left = 512
      Top = 78
      Caption = 'LF Sold'
      FocusControl = edtLFSIZE
      TabOrder = 12
    end
    object edtLFSIZE: TcxDBMaskEdit
      Left = 556
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'LF_SIZE'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 121
    end
    object lblInstall: TcxLabel
      Left = 803
      Top = 24
      Caption = 'Install'
      FocusControl = cbInstall
      TabOrder = 14
    end
    object cbInstall: TcxDBComboBox
      Left = 842
      Top = 23
      BeepOnEnter = False
      DataBinding.DataField = 'Install'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Y'
        'N'
        'WILL CALL')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 121
    end
    object cxLabel18: TcxLabel
      Left = 741
      Top = 44
      Caption = 'Design Agreement Recv'#39'd Date'
      FocusControl = edtDesignAgreementDate
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 16
      Width = 95
      AnchorX = 836
    end
    object edtDesignAgreementDate: TcxDBDateEdit
      Left = 842
      Top = 50
      BeepOnEnter = False
      DataBinding.DataField = 'DesignAgreementDate'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 121
    end
    object cxLabel19: TcxLabel
      Left = 741
      Top = 75
      Caption = 'Design Agreement Recv'#39'd Amt'
      FocusControl = edtDesignAgreementAmount
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 18
      Width = 95
      AnchorX = 836
    end
    object edtDesignAgreementAmount: TcxDBCurrencyEdit
      Left = 842
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'DesignAgreementAmount'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 121
    end
    object lblCompSalesDate: TcxLabel
      Left = 735
      Top = 105
      Caption = 'Target Green Folder'
      FocusControl = edtTargetGrnFldrComplete
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 20
      Width = 101
      AnchorX = 836
    end
    object edtTargetGrnFldrComplete: TcxDBDateEdit
      Left = 842
      Top = 104
      BeepOnEnter = False
      DataBinding.DataField = 'Target_GrnFldr_Complete_DT'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmFrontDesk.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 248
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
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 448
    Top = 376
  end
  object datJobInfo: TFDQuery
    AfterOpen = datJobInfoAfterOpen
    BeforePost = datJobInfoBeforePost
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.ContractorID'
      #9',JD.Sales_Initial'
      #9',JD.JobFolderLink'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END'#9'AS JobNumPa' +
        'rt'
      #9',JD.Sales_Amount'
      #9',JD.Approved_Sales'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.Wood_Type'
      #9',JD.Customer_Expected_Delivery'
      #9',JD.Approved_Sales'
      #9',JD.Sales_Amount'
      #9',JD.LF_SIZE'
      #9',JD.Install'
      #9',JD.DesignAgreementDate'
      #9',JD.DesignAgreementAmount'
      #9',JD.Target_GrnFldr_Complete_DT'
      #9',JD.BillingContactID'
      #9',JD.DesignAgreementDate'
      'FROM PCJobData JD'
      'WHERE JD.ID = :JobID')
    Left = 408
    Top = 377
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 413030
      end>
  end
  object datCustomTeamLog: TFDQuery
    AfterOpen = datCustomTeamLogAfterOpen
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT CTL.ID'
      #9',CTL.jobnum'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',CTL.Number_Of_Units'
      #9',CTL.bidtype'
      #9',CTL.bidamount'
      #9',CTL.bidsubmitted'
      #9',CTL.CustomerJobStatus'
      #9',CTL.bidresult'
      #9',CTL.bidresultdate'
      'FROM customteamlog CTL'
      'WHERE CTL.Jobnum = :JobID')
    Left = 896
    Top = 161
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 413030
      end>
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 928
    Top = 160
  end
  object qryContractors: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name'
      'FROM Contractor'
      'ORDER BY Name')
    Left = 248
    Top = 89
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 296
    Top = 89
  end
  object qryCities: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT City'
      'FROM Cities'
      'ORDER BY City')
    Left = 272
    Top = 169
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 320
    Top = 169
  end
  object qryStates: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT State '
      'FROM ZipCodes '
      'ORDER BY State')
    Left = 88
    Top = 201
  end
  object dsStates: TDataSource
    DataSet = qryStates
    Left = 120
    Top = 201
  end
  object qrySalesReps: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep'
      'FROM SalesReps'
      'ORDER BY SalesRep')
    Left = 288
    Top = 377
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 336
    Top = 377
  end
  object qryProjectTypes: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectType '
      'ORDER BY Description')
    Left = 592
    Top = 353
  end
  object dsProjectTypes: TDataSource
    DataSet = qryProjectTypes
    Left = 640
    Top = 353
  end
  object pmClearContacts: TPopupMenu
    Left = 752
    Top = 337
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TFDCommand
    Connection = dmFrontDesk.conMPCS
    Left = 752
    Top = 285
  end
  object pmClearBillContact: TPopupMenu
    Left = 728
    Top = 465
    object MenuItem1: TMenuItem
      Caption = 'Clear'
      OnClick = MenuItem1Click
    end
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 576
    Top = 284
  end
  object qryJobContacts: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      
        ';WITH JobContacts (JobID,ID,First_Name,Last_Name,Phone,Cell,Emai' +
        'l,Name,Title,RoleType,Sort,BillingContact) AS'
      #9'(SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Buyer'#39' AS RoleType'
      #9#9',2 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Contractor'#39' AS RoleType'
      #9#9',1 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Contracto' +
        'r'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'CustomerService'#39' AS RoleType'
      #9#9',7 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_CustomerS' +
        'ervice'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Designer'#39' AS RoleType'
      #9#9',5 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Designer'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'JobSuper'#39' AS RoleType'
      #9#9',6 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_JobSuper'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Other'#39' AS RoleType'
      #9#9',8 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Owner'#39' AS RoleType'
      #9#9',3 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner'
      #9'WHERE JD.ID = @JOBID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9' JD.ID'
      #9#9',LC.ID'
      #9#9',LC.First_Name'
      #9#9',LC.Last_Name'
      #9#9',LC.Phone'
      #9#9',LC.Cell'
      #9#9',LC.Email'
      #9#9',LC.Name'
      #9#9',LC.Title'
      #9#9','#39'Owner 2'#39' AS RoleType'
      #9#9',4 AS Sort'
      #9#9',LC.BillingContact'
      #9'FROM PCJobData JD'
      #9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner_2'
      #9'WHERE JD.ID = @JOBID'
      #9')'
      ''
      'SELECT * '
      'FROM JobContacts '
      'ORDER BY Sort')
    Left = 536
    Top = 285
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBillingContacts: TDataSource
    DataSet = qryBillingContacts
    Left = 504
    Top = 468
  end
  object qryBillingContacts: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT '
      #9'JD.ID AS JobID'
      #9',LC.ID'
      #9',LC.First_Name'
      #9',LC.Last_Name'
      #9',LC.Phone'
      #9',LC.Cell'
      #9',LC.Email'
      #9',LC.Name'
      #9',LC.Title'
      #9','#39'Cabinets'#39' AS ProductLine'
      #9','#39'Billing Contact'#39' AS RoleType'
      #9',JD.BillingContactID'
      'FROM PCJobData JD'
      #9'INNER JOIN Leads_Contacts LC ON LC.ID = JD.BillingContactID'
      'WHERE JD.ID = @JOBID'
      '')
    Left = 464
    Top = 469
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datCounterTops: TFDQuery
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT ID, JobID, SalesRep'
      'FROM CounterTop_Jobs'
      'WHERE JobID = :JobID')
    Left = 848
    Top = 121
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCounterTops: TDataSource
    DataSet = datCounterTops
    Left = 880
    Top = 121
  end
  object qrySSSalesReps: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep'
      'FROM SalesReps'
      'WHERE ISNULL(IsSS,0) = 1'
      'ORDER BY SalesRep')
    Left = 496
    Top = 361
  end
  object dsSSSalesReps: TDataSource
    DataSet = qrySSSalesReps
    Left = 536
    Top = 361
  end
  object datAppliances: TFDQuery
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT ID, JobID, SalesRep'
      'FROM Appliance_Jobs'
      'WHERE JobID = :JobID')
    Left = 200
    Top = 297
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsAppliances: TDataSource
    DataSet = datAppliances
    Left = 232
    Top = 297
  end
  object qryAppSalesReps: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep'
      'FROM SalesReps'
      'WHERE ISNULL(IsApp,0) = 1'
      'ORDER BY SalesRep')
    Left = 352
    Top = 289
  end
  object dsAppSalesReps: TDataSource
    DataSet = qryAppSalesReps
    Left = 392
    Top = 289
  end
end
