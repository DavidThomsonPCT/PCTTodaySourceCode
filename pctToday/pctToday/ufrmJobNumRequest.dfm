inherited frmJobNumRequest: TfrmJobNumRequest
  Left = 2366
  Top = 281
  BorderStyle = bsNone
  Caption = 'Job # Request Form'
  ClientHeight = 576
  ClientWidth = 665
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 667
  ExplicitHeight = 578
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 557
    Width = 665
    ExplicitTop = 557
    ExplicitWidth = 665
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 665
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmPctToday.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 10
      OnClick = btnCancelClick
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object pnlBasicJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 665
    Height = 212
    Align = alTop
    Buttons = []
    Caption = 'Job Site Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    ParentShowHint = False
    Resizable = False
    ShowHint = True
    TabOrder = 2
    object lblLeadType: TLabel
      Left = 467
      Top = 106
      Width = 50
      Height = 13
      Caption = 'Lead Type'
    end
    object Label2: TLabel
      Left = 265
      Top = 106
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
    object Label3: TLabel
      Left = 347
      Top = 106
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
    object Label24: TLabel
      Left = 21
      Top = 183
      Width = 44
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Type'
    end
    object lblJobNum: TcxLabel
      Left = 33
      Top = 28
      Caption = 'Job #'
      FocusControl = edJobNum
      TabOrder = 26
    end
    object lblPart: TcxLabel
      Left = 132
      Top = 28
      Caption = 'Part'
      TabOrder = 27
    end
    object lblContractor: TcxLabel
      Left = 9
      Top = 78
      Caption = 'Contractor'
      TabOrder = 28
    end
    object lblJobName: TcxLabel
      Left = 14
      Top = 130
      Caption = 'Job Name'
      TabOrder = 29
    end
    object lblProjectType: TcxLabel
      Left = 0
      Top = 156
      Caption = 'Project Type'
      TabOrder = 30
    end
    object cbProjectType: TcxDBComboBox
      Left = 71
      Top = 155
      BeepOnEnter = False
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Additional'
        'Commercial'
        'Custom'
        'Infill'
        'Multi-Family'
        'Production'
        'Rebuild'
        'Remodel'
        'Samples')
      Style.Color = 11777023
      TabOrder = 6
      Visible = False
      Width = 121
    end
    object edJobName: TcxDBTextEdit
      Left = 71
      Top = 129
      BeepOnEnter = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPCJobData
      ParentFont = False
      Style.Color = 11777023
      TabOrder = 5
      Width = 121
    end
    object cbPartNumber: TcxComboBox
      Tag = -2
      Left = 157
      Top = 27
      BeepOnEnter = False
      Enabled = False
      ParentFont = False
      Properties.CaseInsensitive = False
      Properties.IncrementalSearch = False
      Properties.Sorted = True
      TabOrder = 1
      Width = 35
    end
    object edJobNum: TcxMaskEdit
      Tag = -2
      Left = 71
      Top = 27
      BeepOnEnter = False
      Enabled = False
      ParentFont = False
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      TabOrder = 0
      Width = 57
    end
    object lblStreetAddress: TcxLabel
      Left = 246
      Top = 28
      Caption = 'Street #'
      TabOrder = 31
    end
    object lblJobLocation: TcxLabel
      Left = 227
      Top = 78
      Caption = 'Job Location'
      TabOrder = 32
    end
    object lblLead_Provider: TcxLabel
      Left = 447
      Top = 78
      Caption = 'Lead Provider'
      TabOrder = 33
    end
    object lblLead_Category: TcxLabel
      Left = 442
      Top = 130
      Caption = 'Lead Category'
      TabOrder = 34
    end
    object lblLead_Source: TcxLabel
      Left = 454
      Top = 156
      Caption = 'Lead Source'
      TabOrder = 35
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 523
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Style.Color = 11777023
      TabOrder = 20
      Width = 121
    end
    object cbJobLocation: TcxDBComboBox
      Left = 297
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsPCJobData
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Style.Color = 11777023
      TabOrder = 11
      Width = 121
    end
    object edStreetNum: TcxDBTextEdit
      Left = 297
      Top = 27
      BeepOnEnter = False
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Style.Color = clWhite
      TabOrder = 9
      Width = 121
    end
    object lblSalesInitial: TcxLabel
      Left = 14
      Top = 53
      Caption = 'Sales Rep'
      TabOrder = 36
    end
    object lblCustomerExpectedDelivery: TcxLabel
      Left = 192
      Top = 124
      Caption = 'Customer Expected Delivery Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 37
      Width = 98
      AnchorX = 290
    end
    object edFollowUpDate: TcxDBDateEdit
      Left = 297
      Top = 155
      BeepOnEnter = False
      DataBinding.DataField = 'nextfollowupdate'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Properties.DateButtons = [btnClear, btnToday]
      Style.Color = 11777023
      TabOrder = 15
      Width = 121
    end
    object lblFollowUpDate: TcxLabel
      Left = 215
      Top = 156
      Caption = 'Follow Up Date'
      TabOrder = 38
    end
    object cbLeadType: TcxDBLookupComboBox
      Left = 523
      Top = 103
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Properties.KeyFieldNames = 'TypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dsLeadTypes
      Properties.OnChange = cbLeadTypePropertiesChange
      Style.Color = 11777023
      TabOrder = 21
      Width = 121
    end
    object cbLeadCategory: TcxDBLookupComboBox
      Left = 523
      Top = 129
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Properties.KeyFieldNames = 'CatID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dsLeadCategories
      Properties.OnEditValueChanged = cbLeadCategoryPropertiesEditValueChanged
      Style.Color = 11777023
      TabOrder = 22
      OnEnter = cbLeadCategoryEnter
      Width = 121
    end
    object cbLeadSource: TcxDBComboBox
      Left = 523
      Top = 155
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dsCustomTeamLog
      Style.Color = 11777023
      TabOrder = 23
      OnEnter = cbLeadSourceEnter
      Width = 121
    end
    object cxLabel4: TcxLabel
      Left = 227
      Top = 53
      Caption = 'Street Name'
      TabOrder = 39
    end
    object edStreetName: TcxDBTextEdit
      Left = 297
      Top = 52
      BeepOnEnter = False
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Style.Color = clWhite
      TabOrder = 10
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 553
      Top = 36
      Caption = 'Apt/ Lot/ Suite/ PO Box#'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 40
      Width = 50
      AnchorX = 603
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 609
      Top = 46
      BeepOnEnter = False
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Style.Color = clWhite
      TabOrder = 19
      Width = 35
    end
    object edCustExpected: TcxDBDateEdit
      Left = 297
      Top = 129
      BeepOnEnter = False
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsPCJobData
      ParentFont = False
      Properties.DateButtons = [btnClear, btnToday]
      Style.Color = clWindow
      TabOrder = 14
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 448
      Top = 47
      Hint = 'Click to link Lead...'
      Caption = 'Lead #'
      FocusControl = edLeadNum
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsUnderline]
      Style.IsFontAssigned = True
      TabOrder = 41
      OnClick = cxLabel1Click
      OnMouseEnter = cxLabel1MouseEnter
      OnMouseLeave = cxLabel1MouseLeave
    end
    object edLeadNum: TcxMaskEdit
      Tag = -2
      Left = 492
      Top = 46
      BeepOnEnter = False
      Enabled = False
      ParentFont = False
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      TabOrder = 18
      Width = 55
    end
    object edSalesInitial: TcxTextEdit
      Left = 71
      Top = 52
      Enabled = False
      TabOrder = 3
      Text = 'edSalesInitial'
      Width = 121
    end
    object cbState: TcxDBComboBox
      Left = 297
      Top = 103
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Vert = taBottomJustify
      Properties.Items.Strings = (
        'CA'
        'NV')
      Properties.Sorted = True
      TabOrder = 12
      Width = 44
    end
    object edZip: TcxDBTextEdit
      Left = 365
      Top = 103
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taLeftJustify
      TabOrder = 13
      Width = 53
    end
    object cxLabel3: TcxLabel
      Left = 5
      Top = 98
      Caption = 'Contractor Contact'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 42
      Width = 59
      AnchorX = 64
    end
    object cbContContact: TcxDBComboBox
      Left = 71
      Top = 103
      BeepOnEnter = False
      DataBinding.DataField = 'ContContact'
      DataBinding.DataSource = dsPCJobData
      ParentFont = False
      ParentShowHint = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      ShowHint = True
      Style.Color = clWhite
      TabOrder = 4
      OnEnter = cbContContactEnter
      Width = 121
    end
    object cbNoManila: TcxCheckBox
      Left = 498
      Top = 19
      Caption = 'No Manila Folder Needed'
      Properties.Alignment = taRightJustify
      TabOrder = 43
      OnClick = cxCheckBox1Click
    end
    object cxLabel6: TcxLabel
      Left = 207
      Top = 182
      Caption = '# of Units'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 44
      Width = 52
      AnchorX = 259
    end
    object edNumOfUnits: TcxDBTextEdit
      Left = 264
      Top = 180
      BeepOnEnter = False
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsCustomTeamLog
      ParentFont = False
      Style.Color = clWhite
      TabOrder = 16
      Width = 42
    end
    object cbClosetBid: TcxDBComboBox
      Left = 369
      Top = 180
      DataBinding.DataField = 'Closet_Bid'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Yes'
        'No')
      Style.Color = 11777023
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 17
      Width = 49
    end
    object lblClosetBid: TcxLabel
      Left = 312
      Top = 181
      Caption = 'Closet Bid'
      TabOrder = 45
    end
    object edClosetBidAmount: TcxDBCurrencyEdit
      Left = 523
      Top = 180
      DataBinding.DataField = 'Closet_Bid_Amount'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 25
      Width = 121
    end
    object cxLabel8: TcxLabel
      Left = 426
      Top = 181
      Caption = 'Closet Bid Amount'
      TabOrder = 46
    end
    object cbContractorLookup: TcxDBLookupComboBox
      Left = 72
      Top = 77
      DataBinding.DataField = 'ContractorID'
      DataBinding.DataSource = dsPCJobData
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractors
      Style.Color = 11777023
      TabOrder = 2
      OnExit = cbContractorLookupExit
      Width = 120
    end
    object lcbProjectType: TcxDBLookupComboBox
      Left = 72
      Top = 154
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjectType
      Style.Color = 11777023
      TabOrder = 7
      Width = 120
    end
    object cbLeadSourceContractor: TcxDBLookupComboBox
      Left = 523
      Top = 155
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.KeyFieldNames = 'Name'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dsContractors
      Style.Color = 11777023
      TabOrder = 24
      Visible = False
      Width = 121
    end
    object cbPCProjectTypeID: TcxDBLookupComboBox
      Left = 72
      Top = 180
      DataBinding.DataField = 'PCProjectTypeID'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPCProjectType
      Style.Color = 11777023
      TabOrder = 8
      Width = 120
    end
  end
  object pnlMain: TPanel [3]
    Left = 0
    Top = 251
    Width = 665
    Height = 306
    Align = alClient
    TabOrder = 3
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 326
      Top = 228
      Width = 320
      Height = 269
      Buttons = []
      Caption = 'Buyer Information (DO NOT USE AT THIS TIME)'
      CaptionColor = clInactiveCaption
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Enabled = False
      OutlookLook = True
      TabOrder = 0
      Visible = False
      object GroupBox1: TGroupBox
        Left = 8
        Top = 20
        Width = 308
        Height = 127
        Caption = 'Owner'
        TabOrder = 0
        object Label4: TLabel
          Left = 35
          Top = 28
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
        object Label5: TLabel
          Left = 13
          Top = 51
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
        object Label6: TLabel
          Left = 13
          Top = 75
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
        object Label7: TLabel
          Left = 43
          Top = 97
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
        object Label8: TLabel
          Left = 192
          Top = 33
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
        object edContactFirstName2: TcxDBTextEdit
          Left = 69
          Top = 48
          DataBinding.DataField = 'First_Name'
          DataBinding.DataSource = dsBuyerContact
          TabOrder = 1
          Width = 110
        end
        object edContactLastName2: TcxDBTextEdit
          Left = 69
          Top = 72
          DataBinding.DataField = 'Last_Name'
          DataBinding.DataSource = dsBuyerContact
          TabOrder = 2
          Width = 110
        end
        object memoComments2: TcxDBMemo
          Left = 192
          Top = 48
          DataBinding.DataField = 'Comments'
          DataBinding.DataSource = dsBuyerContact
          ParentFont = False
          Properties.ScrollBars = ssVertical
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 4
          Height = 67
          Width = 110
        end
        object cbSalutation2: TcxDBComboBox
          Left = 69
          Top = 25
          DataBinding.DataField = 'Salutation'
          DataBinding.DataSource = dsBuyerContact
          Properties.Items.Strings = (
            'Mr.'
            'Ms.'
            'Mrs.')
          TabOrder = 0
          Width = 110
        end
        object cbContactTitle2: TcxDBComboBox
          Left = 69
          Top = 94
          DataBinding.DataField = 'Title'
          DataBinding.DataSource = dsBuyerContact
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
      object GroupBox2: TGroupBox
        Left = 8
        Top = 153
        Width = 308
        Height = 127
        Caption = 'Mailing Address'
        TabOrder = 1
        object Label9: TLabel
          Left = 54
          Top = 48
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
        object Label10: TLabel
          Left = 153
          Top = 41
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
        object Label11: TLabel
          Left = 164
          Top = 71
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
        object Label12: TLabel
          Left = 69
          Top = 94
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
        object Label13: TLabel
          Left = 172
          Top = 94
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
        object edContactStreet_Number2: TcxDBTextEdit
          Left = 101
          Top = 45
          DataBinding.DataField = 'Street_Number'
          DataBinding.DataSource = dsBuyerContact
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 0
          Width = 45
        end
        object edContactStreet_Name2: TcxDBTextEdit
          Left = 192
          Top = 45
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dsBuyerContact
          TabOrder = 1
          Width = 101
        end
        object edContactAddress22: TcxDBTextEdit
          Left = 101
          Top = 68
          DataBinding.DataField = 'Address2'
          DataBinding.DataSource = dsBuyerContact
          TabOrder = 2
          Width = 46
        end
        object cbContactState2: TcxDBComboBox
          Left = 101
          Top = 91
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dsBuyerContact
          Properties.Alignment.Vert = taBottomJustify
          Properties.Items.Strings = (
            'CA')
          Properties.Sorted = True
          TabOrder = 4
          Width = 45
        end
        object edContactZip2: TcxDBTextEdit
          Left = 192
          Top = 91
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsBuyerContact
          TabOrder = 5
          Width = 101
        end
        object cxCheckBox2: TcxCheckBox
          Left = 165
          Top = 13
          Caption = 'Same as Site Address'
          Properties.Alignment = taRightJustify
          Style.TransparentBorder = False
          TabOrder = 6
          OnClick = cxCheckBox2Click
        end
        object cxLabel7: TcxLabel
          Left = 18
          Top = 63
          Caption = 'Apt/Lot/Suite/ PO Box#'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 7
          Width = 75
          AnchorX = 93
        end
        object cbContactCity2: TcxDBComboBox
          Left = 192
          Top = 68
          BeepOnEnter = False
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dsBuyerContact
          ParentFont = False
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Sorted = True
          Style.Color = clWhite
          TabOrder = 3
          Width = 101
        end
      end
      object GroupBox3: TGroupBox
        Left = 8
        Top = 286
        Width = 308
        Height = 195
        Caption = 'Contact'
        TabOrder = 2
        object Label14: TLabel
          Left = 210
          Top = 34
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
        object Label15: TLabel
          Left = 202
          Top = 126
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
        object Label16: TLabel
          Left = 45
          Top = 149
          Width = 46
          Height = 13
          Caption = 'Best Time'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label17: TLabel
          Left = 168
          Top = 64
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
        object Label18: TLabel
          Left = 61
          Top = 175
          Width = 24
          Height = 13
          Caption = 'eMail'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object rgPrimaryContact2: TcxDBRadioGroup
          Left = 35
          Top = 14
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
          Height = 133
          Width = 166
        end
        object edFaxPhone2: TcxDBMaskEdit
          Left = 97
          Top = 100
          DataBinding.DataField = 'Fax'
          DataBinding.DataSource = dsBuyerContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 4
          Width = 100
        end
        object edOfficePhone2: TcxDBMaskEdit
          Left = 97
          Top = 31
          DataBinding.DataField = 'Phone'
          DataBinding.DataSource = dsBuyerContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.ValidateOnEnter = False
          TabOrder = 0
          Width = 100
        end
        object edCellPhone2: TcxDBMaskEdit
          Left = 97
          Top = 54
          DataBinding.DataField = 'Cell'
          DataBinding.DataSource = dsBuyerContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 2
          Width = 100
        end
        object edPhoneExt2: TcxDBMaskEdit
          Left = 232
          Top = 31
          DataBinding.DataField = 'Phone_ext'
          DataBinding.DataSource = dsBuyerContact
          Properties.EditMask = '!99999;1;_'
          Properties.MaxLength = 0
          TabOrder = 1
          Width = 40
        end
        object edHomePhone2: TcxDBMaskEdit
          Left = 97
          Top = 77
          DataBinding.DataField = 'HomePhone'
          DataBinding.DataSource = dsBuyerContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 3
          Width = 100
        end
        object edOtherPhone2: TcxDBMaskEdit
          Left = 97
          Top = 123
          DataBinding.DataField = 'Other_Phone'
          DataBinding.DataSource = dsBuyerContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 5
          Width = 100
        end
        object cbBestContactTime2: TcxDBComboBox
          Left = 97
          Top = 146
          DataBinding.DataField = 'Best_Contact_Time'
          DataBinding.DataSource = dsBuyerContact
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
        object cbOtherType2: TcxDBComboBox
          Left = 232
          Top = 121
          DataBinding.DataField = 'Other_Phone_Type'
          DataBinding.DataSource = dsBuyerContact
          Properties.Items.Strings = (
            'Office 2'
            'Cell 2')
          TabOrder = 6
          Width = 70
        end
        object edEmail2: TcxDBHyperLinkEdit
          Left = 97
          Top = 169
          DataBinding.DataField = 'Email'
          DataBinding.DataSource = dsBuyerContact
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 9
          Width = 205
        end
      end
    end
    object pnlContactData: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 663
      Height = 304
      Align = alClient
      Buttons = []
      Caption = 'Owner Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object gbContactInformation: TGroupBox
        Left = 26
        Top = 20
        Width = 308
        Height = 127
        Caption = 'Owner'
        TabOrder = 0
        object lblContactSalutation: TLabel
          Left = 35
          Top = 28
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
          Left = 13
          Top = 51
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
          Left = 13
          Top = 75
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
          Left = 43
          Top = 97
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
          Left = 192
          Top = 33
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
          Left = 69
          Top = 48
          DataBinding.DataField = 'First_Name'
          DataBinding.DataSource = dsContact
          TabOrder = 1
          Width = 110
        end
        object edContactLastName: TcxDBTextEdit
          Left = 69
          Top = 72
          DataBinding.DataField = 'Last_Name'
          DataBinding.DataSource = dsContact
          TabOrder = 2
          Width = 110
        end
        object memoComments: TcxDBMemo
          Left = 192
          Top = 48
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
          Height = 67
          Width = 110
        end
        object cbSalutation: TcxDBComboBox
          Left = 69
          Top = 25
          DataBinding.DataField = 'Salutation'
          DataBinding.DataSource = dsContact
          Properties.Items.Strings = (
            'Mr.'
            'Ms.'
            'Mrs.')
          TabOrder = 0
          Width = 110
        end
        object cbContactTitle: TcxDBComboBox
          Left = 69
          Top = 94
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
          TabOrder = 3
          Width = 110
        end
      end
      object gbContactMailingAddress: TGroupBox
        Left = 8
        Top = 153
        Width = 308
        Height = 127
        Caption = 'Mailing Address'
        TabOrder = 1
        object lblContactStreetNum: TLabel
          Left = 54
          Top = 48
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
          Left = 153
          Top = 41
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
        object lblContactCity: TLabel
          Left = 164
          Top = 71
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
          Left = 69
          Top = 94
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
          Left = 172
          Top = 94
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
          Left = 101
          Top = 45
          DataBinding.DataField = 'Street_Number'
          DataBinding.DataSource = dsContact
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 0
          Width = 45
        end
        object edContactStreet_Name: TcxDBTextEdit
          Left = 192
          Top = 45
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dsContact
          TabOrder = 1
          Width = 101
        end
        object edContactAddress2: TcxDBTextEdit
          Left = 101
          Top = 68
          DataBinding.DataField = 'Address2'
          DataBinding.DataSource = dsContact
          TabOrder = 2
          Width = 46
        end
        object cbContactState: TcxDBComboBox
          Left = 101
          Top = 91
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dsContact
          Properties.Alignment.Vert = taBottomJustify
          Properties.Items.Strings = (
            'CA')
          Properties.Sorted = True
          TabOrder = 4
          Width = 45
        end
        object edContactZip: TcxDBTextEdit
          Left = 192
          Top = 91
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsContact
          TabOrder = 5
          Width = 101
        end
        object cxCheckBox1: TcxCheckBox
          Left = 165
          Top = 13
          Caption = 'Same as Site Address'
          Properties.Alignment = taRightJustify
          Style.TransparentBorder = False
          TabOrder = 6
          OnClick = cxCheckBox1Click
        end
        object cxLabel2: TcxLabel
          Left = 18
          Top = 63
          Caption = 'Apt/Lot/Suite/ PO Box#'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 7
          Width = 75
          AnchorX = 93
        end
        object cbContactCity: TcxDBComboBox
          Left = 192
          Top = 68
          BeepOnEnter = False
          DataBinding.DataField = 'City'
          DataBinding.DataSource = dsContact
          ParentFont = False
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Sorted = True
          Style.Color = clWhite
          TabOrder = 3
          Width = 101
        end
      end
      object gbPhoneInformation: TGroupBox
        Left = 322
        Top = 20
        Width = 308
        Height = 195
        Caption = 'Contact'
        TabOrder = 2
        object lblOfficePhoneExt: TLabel
          Left = 210
          Top = 34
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
          Left = 202
          Top = 126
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
          Left = 45
          Top = 149
          Width = 46
          Height = 13
          Caption = 'Best Time'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label19: TLabel
          Left = 168
          Top = 64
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
        object Label20: TLabel
          Left = 61
          Top = 175
          Width = 24
          Height = 13
          Caption = 'eMail'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object rgPrimaryContact: TcxDBRadioGroup
          Left = 30
          Top = 10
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
          Height = 133
          Width = 166
        end
        object edFaxPhone: TcxDBMaskEdit
          Left = 97
          Top = 100
          DataBinding.DataField = 'Fax'
          DataBinding.DataSource = dsContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 4
          Width = 100
        end
        object edOfficePhone: TcxDBMaskEdit
          Left = 97
          Top = 31
          DataBinding.DataField = 'Phone'
          DataBinding.DataSource = dsContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          Properties.ValidateOnEnter = False
          TabOrder = 0
          Width = 100
        end
        object edCellPhone: TcxDBMaskEdit
          Left = 97
          Top = 54
          DataBinding.DataField = 'Cell'
          DataBinding.DataSource = dsContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 2
          Width = 100
        end
        object edPhoneExt: TcxDBMaskEdit
          Left = 232
          Top = 31
          DataBinding.DataField = 'Phone_ext'
          DataBinding.DataSource = dsContact
          Properties.EditMask = '!99999;1;_'
          Properties.MaxLength = 0
          TabOrder = 1
          Width = 40
        end
        object edHomePhone: TcxDBMaskEdit
          Left = 97
          Top = 77
          DataBinding.DataField = 'HomePhone'
          DataBinding.DataSource = dsContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 3
          Width = 100
        end
        object edOtherPhone: TcxDBMaskEdit
          Left = 97
          Top = 123
          DataBinding.DataField = 'Other_Phone'
          DataBinding.DataSource = dsContact
          Properties.EditMask = '!\(999\) 999-9999;1;_'
          Properties.MaxLength = 0
          TabOrder = 5
          Width = 100
        end
        object cbBestContactTime: TcxDBComboBox
          Left = 97
          Top = 146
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
          Left = 232
          Top = 121
          DataBinding.DataField = 'Other_Phone_Type'
          DataBinding.DataSource = dsContact
          Properties.Items.Strings = (
            'Office 2'
            'Cell 2')
          TabOrder = 6
          Width = 70
        end
        object edEmail: TcxDBHyperLinkEdit
          Left = 97
          Top = 169
          DataBinding.DataField = 'Email'
          DataBinding.DataSource = dsContact
          Properties.SingleClick = True
          Properties.UsePrefix = upOnlyOnExecute
          Properties.Prefix = 'MailTo:'
          TabOrder = 9
          Width = 205
        end
      end
      object btnOtherBids: TButton
        Left = 340
        Top = 232
        Width = 266
        Height = 25
        Caption = 'Product Line Bid Request'
        TabOrder = 3
        Visible = False
        OnClick = btnOtherBidsClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 236
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 356
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 316
    Top = 12
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 276
    Top = 8
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 170
    Top = 289
  end
  object dsContractor: TDataSource
    DataSet = qryContractor
    Left = 106
    Top = 392
  end
  object qryContractor: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Contractor'
      'ORDER BY Name'
      '')
    Left = 64
    Top = 392
  end
  object qryCities: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Cities'
      'ORDER BY City'
      '')
    Left = 64
    Top = 440
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 106
    Top = 440
  end
  object qrySalesReps: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SalesReps'
      'WHERE SalesRep = :SalesRep')
    Left = 64
    Top = 496
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 106
    Top = 496
  end
  object dsProjectType: TDataSource
    DataSet = qryProjectType
    Left = 318
    Top = 288
  end
  object qryProjectType: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectType '
      'ORDER BY Description')
    Left = 286
    Top = 288
  end
  object dsBuyerContact: TDataSource
    DataSet = datBuyerContact
    Left = 314
    Top = 348
  end
  object datBuyerContact: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Leads_Contacts '
      'WHERE ID = 0')
    Left = 280
    Top = 344
  end
  object datContact: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Leads_Contacts '
      'WHERE ID = :ContactID')
    Left = 280
    Top = 400
    ParamData = <
      item
        Name = 'CONTACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsContact: TDataSource
    DataSet = datContact
    Left = 314
    Top = 404
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 563
    Top = 336
  end
  object datCustomTeamLog: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM customteamlog '
      'WHERE jobnum =  :JobID')
    Left = 531
    Top = 336
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLeadSources: TDataSource
    DataSet = qryLeadSources
    Left = 602
    Top = 169
  end
  object qryLeadSources: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM lead_sources '
      'WHERE CatID = :CategoryID')
    Left = 600
    Top = 136
    ParamData = <
      item
        Name = 'CATEGORYID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLeadCategories: TDataSource
    DataSet = qryLeadCategories
    Left = 554
    Top = 163
  end
  object qryLeadCategories: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Lead_Categories'
      'WHERE TypeID = :TypeID')
    Left = 552
    Top = 136
    ParamData = <
      item
        Name = 'TYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLeadTypes: TDataSource
    DataSet = qryLeadTypes
    Left = 578
    Top = 165
  end
  object qryLeadTypes: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Lead_Types'
      '')
    Left = 576
    Top = 136
  end
  object dsPCJobData: TDataSource
    DataSet = datPCJobData
    Left = 138
    Top = 151
  end
  object datPCJobData: TFDQuery
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM PCJobData '
      'WHERE ID = :JobID'
      '')
    Left = 136
    Top = 112
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updCommand: TFDCommand
    Connection = dmPctToday.conMPCS
    Left = 488
    Top = 288
  end
  object qrySearch: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    Left = 25
    Top = 292
  end
  object updChangelogExpectedDate: TFDCommand
    Connection = dmPctToday.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @LOGINDATE DATETIME = :LoginDate'
      'DECLARE @LOGINBY VARCHAR(20) = :LoginBy'
      'DECLARE @EXPECTDATE DATETIME = :ExpectedDate'
      ''
      
        'INSERT INTO ChangeLog_CabinetCustExpectedDelvDate  (JobID, Login' +
        'Date, LoginBy, ExpectedDeliveryDate, Comments)'
      
        'VALUES (@JOBID,@LOGINDATE,@LOGINBY,@EXPECTDATE,'#39'Initial Entry Da' +
        'te'#39')')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGINDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGINBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EXPECTEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 457
    Top = 284
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmPctToday.conMPCS
    StoredProcName = 'spSendSQLEmailJobRequest'
    Left = 448
    Top = 16
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object qryContractors: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name'
      'FROM Contractor'
      'ORDER BY NAME'
      '')
    Left = 152
    Top = 295
  end
  object qryPriceScheduleID: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT MAX(ID) AS PriceScheduleID '
      'FROM Job_Price_Schedule')
    Left = 339
    Top = 456
  end
  object qryContractorAcctManager: TFDQuery
    Connection = dmPctToday.conGasBinder
    SQL.Strings = (
      'SELECT ID, AccountManagerID '
      'FROM Contractor'
      'WHERE ID = :ContractorID')
    Left = 419
    Top = 456
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdCopyLeadsFollowUp: TFDCommand
    Connection = dmPctToday.conMPCS
    CommandText.Strings = (
      'INSERT INTO ChangeLog '
      #9'(fielda'
      #9' ,FollowUpSource'
      #9' ,JobID'
      #9' ,JobID_New'
      #9' ,datelogged'
      #9' ,userlogged'
      #9' ,Contact'
      #9' ,why'
      #9' ,changeto) '
      'VALUES '
      #9'('#39'Followup'#39
      #9' ,'#39'Cab'#39
      #9' ,:JobNumFull'
      #9' ,:JobID'
      #9' ,:LogInDate'
      #9' ,:LoginBy'
      #9' ,:Contact'
      #9' ,:Comments'
      #9' ,:FollowupDate) ')
    ParamData = <
      item
        Name = 'JOBNUMFULL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGINDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOGINBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTACT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FOLLOWUPDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 539
    Top = 424
  end
  object qryPCProjectType: TFDQuery
    CachedUpdates = True
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCProjectType'
      'ORDER BY Description ')
    Left = 501
    Top = 417
  end
  object dsPCProjectType: TDataSource
    DataSet = qryPCProjectType
    Left = 501
    Top = 449
  end
end
