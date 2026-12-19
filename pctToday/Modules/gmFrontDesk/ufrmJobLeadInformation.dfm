object frmJobLeadInformation: TfrmJobLeadInformation
  Left = 0
  Top = 0
  Caption = 'Job Lead Information'
  ClientHeight = 618
  ClientWidth = 989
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
    Width = 989
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 136
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = imgLstButtonGlyphs
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 86
        Top = 0
        Caption = 'Admin'
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnAssignJobNumber: TButton
      Left = 842
      Top = 8
      Width = 97
      Height = 25
      Caption = 'Assign Job #'
      Enabled = False
      TabOrder = 1
      OnClick = btnAssignJobNumberClick
    end
  end
  object pnlJobData: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 989
    Height = 280
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Site Information'
    CaptionColor = clSkyBlue
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 53
      Top = 32
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label4: TLabel
      Left = 29
      Top = 140
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label6: TLabel
      Left = 34
      Top = 59
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label7: TLabel
      Left = 20
      Top = 86
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Type'
    end
    object Label8: TLabel
      Left = 33
      Top = 113
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Caption = '# of Units'
    end
    object Label9: TLabel
      Left = 393
      Top = 86
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label10: TLabel
      Left = 516
      Top = 140
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object Label11: TLabel
      Left = 504
      Top = 86
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Suite/PO Box #'
    end
    object Label12: TLabel
      Left = 374
      Top = 59
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label13: TLabel
      Left = 408
      Top = 140
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
    end
    object Label14: TLabel
      Left = 374
      Top = 113
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label16: TLabel
      Left = 343
      Top = 179
      Width = 3
      Height = 13
      Alignment = taRightJustify
    end
    object Label15: TLabel
      Left = 699
      Top = 101
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Provider'
    end
    object Label17: TLabel
      Left = 715
      Top = 124
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Type'
    end
    object Label18: TLabel
      Left = 694
      Top = 151
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Category'
    end
    object Label19: TLabel
      Left = 706
      Top = 178
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Source'
    end
    object Label20: TLabel
      Left = 676
      Top = 23
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Login Date'
    end
    object Label21: TLabel
      Left = 854
      Top = 23
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label2: TLabel
      Left = 321
      Top = 167
      Width = 113
      Height = 13
      Alignment = taRightJustify
      Caption = 'Expected Delivery Date'
    end
    object Label5: TLabel
      Left = 363
      Top = 230
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Folder Link'
    end
    object Label3: TLabel
      Left = 668
      Top = 45
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Compl. Date'
    end
    object Label22: TLabel
      Left = 854
      Top = 45
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label23: TLabel
      Left = 682
      Top = 67
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Login Date'
    end
    object Label24: TLabel
      Left = 854
      Top = 67
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label29: TLabel
      Left = 689
      Top = 205
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Comments'
    end
    object edtJobName: TcxDBTextEdit
      Left = 87
      Top = 56
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtJobNamePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object cbContractor: TcxDBLookupComboBox
      Left = 87
      Top = 137
      DataBinding.DataField = 'ContractorID'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ContractorID'
      Properties.ListColumns = <
        item
          FieldName = 'ContractorName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractors
      Properties.OnChange = cbContractorPropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtStreetNumber: TcxDBTextEdit
      Left = 440
      Top = 83
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtStreetNumberPropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 57
    end
    object edtStreetName: TcxDBTextEdit
      Left = 440
      Top = 110
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtStreetNamePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 200
    end
    object edtZip: TcxDBTextEdit
      Left = 536
      Top = 137
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 69
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 583
      Top = 83
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 57
    end
    object cbJobLocation: TcxDBLookupComboBox
      Left = 440
      Top = 56
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      Properties.OnChange = cbBidTypePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object cbBidType: TcxDBLookupComboBox
      Left = 87
      Top = 83
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjectType
      Properties.OnChange = cbBidTypePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object cbState: TcxDBComboBox
      Left = 440
      Top = 137
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'CA'
        'NV')
      Properties.Sorted = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 57
    end
    object edtNumberOfUnits: TcxDBCurrencyEdit
      Left = 87
      Top = 110
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 47
    end
    object cbLeadType: TcxDBLookupComboBox
      Left = 771
      Top = 123
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'TypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLeadTypes
      Properties.OnChange = cbLeadTypePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 165
    end
    object cbLeadCategory: TcxDBLookupComboBox
      Left = 771
      Top = 148
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'CategoryID'
      Properties.ListColumns = <
        item
          FieldName = 'Category'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLeadCategories
      Properties.OnChange = cbLeadCategoryPropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      OnExit = cbLeadCategoryExit
      Width = 165
    end
    object cbLeadSource: TcxDBLookupComboBox
      Left = 771
      Top = 175
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'LeadSource'
      Properties.ListColumns = <
        item
          FieldName = 'LeadSource'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.RowSelect = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLeadSources
      Properties.OnChange = cbLeadSourcePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 165
    end
    object edtLeadProvider: TcxDBTextEdit
      Left = 771
      Top = 96
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtLeadProviderPropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 165
    end
    object edtLeadLoginDate: TcxDBDateEdit
      Left = 759
      Top = 20
      DataBinding.DataField = 'LeadLoginDate'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 89
    end
    object edtLeadLoginBy: TcxDBTextEdit
      Left = 871
      Top = 20
      DataBinding.DataField = 'LeadLoginBy'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 97
    end
    object edtCustomerExpectedDelivery: TcxDBDateEdit
      Left = 440
      Top = 164
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 90
    end
    object gbContractor: TGroupBox
      Left = 20
      Top = 163
      Width = 284
      Height = 45
      Caption = 'Contractor'
      TabOrder = 4
      object Label25: TLabel
        Left = 18
        Top = 17
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Acct. Mgr'
      end
      object Label26: TLabel
        Left = 167
        Top = 17
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cab. Rep'
      end
      object edtContAcctManager: TcxTextEdit
        Left = 70
        Top = 14
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 77
      end
      object edtContSalesRep: TcxTextEdit
        Left = 218
        Top = 14
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 53
      end
    end
    object gbJob: TGroupBox
      Left = 20
      Top = 209
      Width = 284
      Height = 48
      Caption = 'Job'
      TabOrder = 5
      object Label27: TLabel
        Left = 16
        Top = 17
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Acct. Mgr'
      end
      object Label28: TLabel
        Left = 167
        Top = 17
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cab. Rep'
      end
      object cbSalesReps: TcxDBLookupComboBox
        Left = 218
        Top = 14
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSalesReps
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 53
      end
      object cbJobAcctManager: TcxDBLookupComboBox
        Left = 70
        Top = 14
        DataBinding.DataField = 'AccountManagerID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAccountManager
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 77
      end
    end
    object edtJobFolderLink: TcxDBHyperLinkEdit
      Left = 440
      Top = 227
      DataBinding.DataField = 'JobFolderLink'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Properties.Prefix = ''
      TabOrder = 19
      Width = 496
    end
    object edtLeadCompleteDate: TcxDBDateEdit
      Left = 759
      Top = 42
      DataBinding.DataField = 'LeadCompleteDate'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 89
    end
    object edtLeadCompleteBy: TcxDBTextEdit
      Left = 871
      Top = 42
      DataBinding.DataField = 'LeadCompleteBy'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 97
    end
    object edtLoggedIn: TcxDBDateEdit
      Left = 759
      Top = 64
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 89
    end
    object edtLoggedInBy: TcxDBTextEdit
      Left = 871
      Top = 64
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 97
    end
    object edtJobNum: TcxDBTextEdit
      Left = 87
      Top = 29
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Width = 97
    end
    object mLeadComments: TcxDBMemo
      Left = 771
      Top = 202
      DataBinding.DataField = 'Lead_Comments'
      DataBinding.DataSource = dsCustomTeamLog
      TabOrder = 25
      Height = 19
      Width = 165
    end
  end
  object pnlFollowUps: TJvCaptionPanel
    Left = 0
    Top = 321
    Width = 989
    Height = 297
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Follow-Ups'
    CaptionColor = clSkyBlue
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 26
      Width = 981
      Height = 264
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFollowUps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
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
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsFollowUps
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFollowUpsdatelogged
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsSelection.HideFocusRectOnExit = False
        OptionsSelection.HideSelection = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmFrontDesk.styOddRow
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsAppID: TcxGridDBColumn
          DataBinding.FieldName = 'AppID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          VisibleForCustomization = False
        end
        object tvFollowUpsdatelogged: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'datelogged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ReadOnly = True
          Properties.ShowTime = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 70
        end
        object tvFollowUpsuserlogged: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'userlogged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvFollowUpsTeamCombo: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'AM'
            'Cab'
            'APP'
            'CF'
            'SS'
            'FL'
            'DS'
            'WC')
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvFollowUpsTeamText: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvFollowUpscontact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFollowUpswhy: TcxGridDBColumn
          Caption = 'Why'
          DataBinding.FieldName = 'why'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 399
        end
        object tvFollowUpsactiontaken: TcxGridDBColumn
          Caption = 'Contact Method'
          DataBinding.FieldName = 'ActionTaken'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'MethodOfContact'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMethodOfContactJobs
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvFollowUpschangeto: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'changeto'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ImmediatePost = True
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFollowUpsProductType: TcxGridDBColumn
          Caption = 'Product Type'
          DataBinding.FieldName = 'ProductType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object ActionList1: TActionList
    Images = imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 272
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 0
      OnExecute = acCancelExecute
    end
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 64
    Top = 168
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 96
    Top = 168
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 192
    Top = 168
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 128
    Top = 168
  end
  object dsProjectType: TDataSource
    DataSet = qryProjectType
    Left = 224
    Top = 168
  end
  object imgLstButtonGlyphs: TImageList
    BkColor = 13160660
    Height = 32
    Width = 32
    Left = 238
    Bitmap = {
      494C010103002800040020002000D4D0C800FF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000002000000001002000000000000040
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000000
      FF00006B8C00006B9C00006BAD00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D4007B7BCE001010AD001010AD005A5AC600C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4009494DE009494D600C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      0000007B00000073000000730000007300000073000000730000007300000073
      000000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000428C000073
      9400009CCE000094CE00006BA500007BBD00C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D4008484DE000008AD000010AD001010A5008C8CD600C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      520000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000ADFF000073A50000A5
      DE0000BDEF0000B5EF000073A5000073AD00C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B500C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B500C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A0000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000073AD00009C
      CE0000BDF70000C6F700009CCE000073A500007BB500C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D4009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A0000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4000094CE000084BD00007BB5000073A5000063
      9C0000C6F70000C6F70000C6F700007BAD000073A50000009400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D4003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD600C8D0D400C8D0D400C8D0D4007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4000094D600008CC60000B5EF000073A500006BA50000AD
      E70000CEFF0000CEFF0000D6FF0000A5D6000073A5000073A5000073AD00007B
      BD00C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D4009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600C8D0D4006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400009CDE000084BD0000CEFF0000CEFF00009CD60000BDEF0000CE
      FF0000CEFF0000CEFF0008D6FF0010D6FF00007BAD000073AD000094C6000073
      A500007BBD00C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400008CC60000B5E70000CEFF0000CEFF0000CEFF0008CE
      FF0010D6FF0010D6FF0018D6FF0029E7FF0010ADD6000094CE0000A5D600007B
      AD00006BA500006BAD00C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400009CDE00008CBD0000DEFF0008D6FF0010D6FF0018D6
      FF0021D6FF0029DEFF0031DEFF0042E7FF0018BDE70000A5DE0000BDF70000A5
      DE000073AD00006B9C00C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400008CC60010BDE70021DEFF0029DEFF0029DE
      FF0031DEFF0042E7FF0042DEFF0008ADDE0000ADE70000C6F70010D6FF0052F7
      FF0018A5CE00006BA500C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400009CE700008CBD0039E7FF0039E7FF0042E7
      FF0052EFFF0031CEEF0000A5DE0000BDF70000CEFF0031DEFF0084FFFF00B5FF
      FF0052BDD600006BA500C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D40000948C0000B5EF0000C6F700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400008CC60029C6E7005AEFFF005AEF
      FF0010B5E70000B5EF0000C6FF0021DEFF006BF7FF00ADFFFF007BE7EF00007B
      B500007BB500007BA500C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B500C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000C6
      FF0000ADE70000B5E70000B5E70000A5E70000ADEF0000D6CE00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D40000ADEF00008CBD000094C6004ADEF70000AD
      E70000BDF70008D6FF004AE7FF0094FFFF00A5FFFF0029A5CE00007BBD00008C
      CE00C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B500C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD520000730000C8D0D400C8D0D400C8D0D400C8D0D40000B5EF0000AD
      DE0000ADE70000B5EF0000D6FF0008E7FF0008B5DE000094D60000B5F700C8D0
      D400C8D0D4000094EF0000A5DE000094C600009CD60000ADE70000BDEF0000CE
      FF0031DEFF007BFFFF00B5FFFF005AC6DE00007BB5000094D600C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD520000730000C8D0D400C8D0D400C8D0D400C8D0D40000A5D60008B5
      E70000B5E70000ADDE00009CD60000BDEF0008DEFF0018C6EF00009CCE0000A5
      EF0000ADEF00009CCE000094CE0000ADDE0000B5EF0000C6FF0018D6FF0063EF
      FF00A5FFFF0084EFF7000894C6000084C60000ADF700C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD520000730000C8D0D400C8D0D400C8D0D400C8D0D40000ADDE0018D6
      FF0008D6FF0010D6FF0000C6F700009CD60000B5EF0008DEFF0010BDE7000094
      CE000094CE0000A5D60000B5E70000C6F70008D6FF004AE7FF0094FFFF00A5FF
      FF0031B5DE00008CCE0000A5E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B500C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A0000730000C8D0D400C8D0D400C8D0D400C8D0D40000B5E70021DE
      FF0039E7FF0063EFFF005AEFFF0021D6FF00009CD60000BDF70000DEFF0000AD
      DE0000ADE70000BDF70000CEFF0031DEFF007BF7FF00B5FFFF0063D6EF000094
      C60000A5E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE00C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A0000730000C8D0D400C8D0D400C8D0D400C8D0D40008B5E70029DE
      FF0029DEFF0042E7FF0042E7FF0052FFFF0021D6FF00009CD60000C6F70000B5
      E70000C6FF0018D6FF0063EFFF00A5FFFF0094FFFF0010ADD600009CDE0000B5
      FF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B0000730000C8D0D400C8D0D400C8D0D400C8D0D40000B5E70039E7
      FF0029DEFF0018C6EF0000529400C8D0D4004AFFFF0010B5E70000BDF70008D6
      FF004AE7FF0094FFFF00ADFFFF0039CEE70000A5CE0000B5EF00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      00000073000000730000C8D0D400C8D0D400C8D0D400C8D0D40000ADE70039E7
      FF0031DEFF0021B5DE0010ADDE00C8D0D40042F7FF0031EFFF0031DEFF0084FF
      FF00B5FFFF006BE7F70000A5DE0000B5DE000000FF00C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C600C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000B5E70031DE
      FF0039DEFF0021B5DE0029E7FF00C8D0D400C8D0D40039FFFF0021CEF70039C6
      EF0029DEFF0000A5DE0000ADEF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00C8D0D4008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000BDFF0018CE
      FF004AE7FF0029B5DE0039DEFF00C8D0D400C8D0D40000F7FF0031EFFF0010AD
      DE0021DEFF0010C6F70000BDF700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE00C8D0D400C8D0D4008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000CE
      FF005AEFFF0031BDDE0031BDE70052FFFF00C8D0D400C8D0D40031FFFF0029CE
      F70021CEF70021D6FF0000BDF700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600C8D0D400C8D0D400C8D0D400C8D0D4007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000E7
      FF0029DEFF004AD6EF0031BDDE0042D6F7005AFFFF00C8D0D40039FFFF0039E7
      FF0029C6EF0031E7FF0000BDF700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D4005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D40000D6FF0063EFFF0039BDDE0039BDDE0042D6F70039D6FF0042DEFF0042E7
      FF0031CEEF0042E7FF0000B5E70000A5FF00C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      730000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D40000D6FF0018D6FF0063E7F70042BDDE0039BDDE0031BDDE0042D6F7004AE7
      FF0042DEFF0042E7FF0000BDFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4004242D6002129D6005A7BF700739CFF005284
      FF000808C600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D40000E7FF0042E7FF006BEFFF004ACEE7004ACEEF005AEFFF0052EF
      FF0052EFFF0042DEFF0000C6FF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400A5A5EF004A4ADE000810CE001821
      D6008484E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4001818C6001839E7000810CE002121BD008484
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D40000E7FF004AEFFF007BFFFF006BF7FF0063EFFF005AEF
      FF005AEFFF0029CEF70000CEFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4007B7B
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4003131C600ADADE700C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      000000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D40000E7FF0031DEFF0084FFFF0084FFFF0084FF
      FF0063EFFF0000BDEF0000DEFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D40000D6FF0000BDF70021CEF70018CE
      F70000B5EF0000CEFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000200000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFE1FF00000000F0FFF9FFFFE007FFFFFFC0FF00000000
      E03FF07FFFE007FFFFFF80FF00000000E01FE01FFFE007FFFFFFC07F00000000
      C007C00FFFE007FFFFFE003F00000000C0038007FFE007FFFFFC000F00000000
      C0010007FFE007FFFFF8000700000000E0000003FFE007FFFFFC000300000000
      E0000003FFE007FFFFFC000300000000E0000007FFE007FFFFFE000300000000
      E000000FC0000003FFFE000300000000F800003FC0000003F1FF000300000000
      FC00007FC0000003E03E000F00000000FF0000FFC0000003C018003F00000000
      FF8001FFC0000003C000007F00000000FFC001FFC0000003C00001FF00000000
      FF8000FFC0000003C00007FF00000000FF80007FC0000003C0000FFF00000000
      FF00003FC0000003C1003FFF00000000FF00003FC0000003C1007FFF00000000
      FE00001FFFE007FFC181FFFF00000000FE00800FFFE007FFC181FFFF00000000
      FE00C00FFFE007FFE0C1FFFF00000000FC01E007FFE007FFE041FFFF00000000
      FC03F003FFE007FFF000FFFF00000000FC03F803FFE007FFF001FFFF00000000
      FE07FC03FFE007FFF801FFFF00000000FF07FE0FFFE007FFFC01FFFF00000000
      FFEFFF3FFFE007FFFE01FFFF00000000FFFFFFFFFFFFFFFFFF03FFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object dsAccountManager: TDataSource
    DataSet = qryAccountManagers
    Left = 256
    Top = 168
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 312
    PixelsPerInch = 96
    object styRequired: TcxStyle
      AssignedValues = [svColor]
      Color = 11777023
    end
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 288
    Top = 168
  end
  object dsLeadTypes: TDataSource
    DataSet = qryLeadTypes
    Left = 424
    Top = 137
  end
  object dsLeadCategories: TDataSource
    DataSet = qryLeadCategories
    Left = 456
    Top = 137
  end
  object dsLeadSources: TDataSource
    DataSet = qryLeadSources
    Left = 488
    Top = 137
  end
  object qryContractorData: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'C.ID'
      #9',C.Sales_Person'
      #9',C.AccountManagerID '
      #9',AM.UserID'
      'FROM Contractor C'
      
        #9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = C.AccountManagerI' +
        'D'
      'WHERE C.Name = :ContractorName')
    Left = 648
    Top = 233
    ParamData = <
      item
        Name = 'CONTRACTORNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAccountManager: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID'
      'FROM AccountManagers'
      'WHERE ID = :AccountManagerID')
    Left = 616
    Top = 233
    ParamData = <
      item
        Name = 'ACCOUNTMANAGERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContactName: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Name '
      'FROM Leads_Contacts'
      'WHERE ID = :ContactID')
    Left = 584
    Top = 233
    ParamData = <
      item
        Name = 'CONTACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContactInfo: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Leads_Contacts '
      'WHERE ID = :ContactID')
    Left = 552
    Top = 233
    ParamData = <
      item
        Name = 'CONTACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContractorInfo: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Contractor'
      'WHERE ID = :ContractorID')
    Left = 520
    Top = 233
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRecipients: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT eMail'
      'FROM gasBinder.dbo.Users '
      'WHERE Status = '#39'ENABLED'#39' AND eMail IS NOT NULL '
      #9'AND ((UserInitials = :UserID) OR (NotifyNewJob = 1 )) ')
    Left = 488
    Top = 233
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryNextJobNumber: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      'DECLARE @DONTCARE BIT = :DontCare'
      'DECLARE @LASTJOBNUMBER INT'
      'DECLARE @NEXTJOBNUMBER INT'
      'DECLARE @RECORDCOUNT INT'
      ''
      'DECLARE @SLASTJOB VARCHAR(10)'
      'DECLARE @LASTJOBTEST INT'
      'DECLARE @SNEXTJOB VARCHAR(10)'
      'DECLARE @NEXTJOBTEST INT'
      ''
      
        'SET @LASTJOBNUMBER = (SELECT LastJob AS LastJobNum FROM SalesRep' +
        's WHERE SalesRep = @SALESREP)'
      
        'SET @NEXTJOBNUMBER = (SELECT (LastJob + 1) AS NextJobNum FROM Sa' +
        'lesReps WHERE SalesRep = @SALESREP)'
      ''
      'IF @DONTCARE = 0'
      'BEGIN'
      #9'-- JobNumber already used'
      
        #9'SET @RECORDCOUNT = (SELECT COUNT(*) FROM PCJobData WHERE JobNum' +
        ' = @NEXTJOBNUMBER)'
      #9'IF @RECORDCOUNT <> 0'
      #9'BEGIN'
      #9#9'SET @NEXTJOBNUMBER = -1'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      #9#9'-- Range Check'
      #9#9'SET @SLASTJOB = CAST(@LASTJOBNUMBER AS VARCHAR(10))'
      #9#9'SET @LASTJOBTEST = CAST(LEFT(@SLASTJOB,2) AS INT)'
      ''
      #9#9'SET @SNEXTJOB = CAST(@NEXTJOBNUMBER AS VARCHAR(10))'
      #9#9'SET @NEXTJOBTEST = CAST(LEFt(@SNEXTJOB,2) AS INT)'
      ''
      #9#9'IF @LASTJOBTEST <> @NEXTJOBTEST'
      #9#9'BEGIN'
      #9#9#9'SET @NEXTJOBNUMBER = -2'
      #9#9'END'
      #9#9'ELSE'
      #9#9'BEGIN'
      
        #9#9#9'SET @NEXTJOBNUMBER = (SELECT (LastJob + 1) AS NextJobNum FROM' +
        ' SalesReps WHERE SalesRep = @SALESREP)'
      #9#9'END'
      #9'END'
      'END'
      'SELECT @NEXTJOBNUMBER AS NextJobNum')
    Left = 448
    Top = 233
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DONTCARE'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
  end
  object updExpected: TFDCommand
    Connection = dmFrontDesk.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @EXPECTED DATETIME = :Expected'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'DECLARE @SALES DATETIME'
      'DECLARE @GREEN DATETIME'
      'DECLARE @FINAL DATETIME'
      ''
      'SELECT @FINAL = MIN(CalendarDays)'
      'FROM'
      #9'(SELECT TOP (25) CalendarDays '
      #9'FROM Calendar '
      #9'WHERE (CalendarDays < @EXPECTED) '
      #9#9'AND (OfficeWorkdays LIKE '#39'Workday'#39') '
      #9'ORDER BY CalendarDays DESC) AS Cal'
      ''
      'SELECT @GREEN = MIN(CalendarDays)'
      'FROM'
      #9'(SELECT TOP (30) CalendarDays '
      #9' FROM Calendar '
      #9' WHERE (CalendarDays < @EXPECTED) '
      #9#9'AND (OfficeWorkdays LIKE '#39'Workday'#39') '
      #9'ORDER BY CalendarDays DESC) AS Cal'
      ''
      'SELECT @SALES = MIN(CalendarDays)'
      'FROM'
      #9'(SELECT TOP (35) CalendarDays '
      #9' FROM Calendar '
      #9' WHERE (CalendarDays < @EXPECTED) '
      #9#9'AND (OfficeWorkdays LIKE '#39'Workday'#39') '
      #9' ORDER BY CalendarDays DESC) AS Cal'
      ''
      'UPDATE PCJobData '
      #9'SET Target_Sales_DT = @SALES,'
      #9#9'Target_GrnFldr_Complete_DT = @GREEN,'
      #9#9'Target_Finalized_DT = @FINAL'
      'WHERE ID = @JOBID'
      ''
      
        'INSERT INTO ChangeLog_CabinetCustExpectedDelvDate (JobID, LoginD' +
        'ate, LoginBy, ContactPerson, Comments, ExpectedDeliveryDate) '
      
        #9'VALUES (@JOBID, GETDATE(), @USERID, '#39'SYSTEM'#39','#39'Initial Entry fro' +
        'm Job Request Form'#39',@EXPECTED) '
      ''
      ''
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EXPECTED'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 328
    Top = 232
  end
  object updLeadContact: TFDCommand
    Connection = dmFrontDesk.conMPCS
    CommandText.Strings = (
      'UPDATE Leads_Contacts '
      #9'SET JobNumber = :JobNum '
      'WHERE Job_Number = :JobID')
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 360
    Top = 232
  end
  object qryLeadTypes: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Lead_Types'
      'ORDER BY Name')
    Left = 424
    Top = 105
  end
  object qryLeadCategories: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT LC.TypeID'
      #9',LT.Name AS TypeName'
      #9',LC.CatID AS CategoryID'
      #9',LC.Name AS Category'
      'FROM Lead_Categories LC'
      #9'INNER JOIN Lead_Types LT ON LT.TypeID = LC.TypeID'
      'WHERE LT.Name = :TypeName'
      'ORDER BY LC.Name')
    Left = 456
    Top = 105
    ParamData = <
      item
        Name = 'TYPENAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLeadSources: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vLeadSources'
      'WHERE Category = :Category'
      'ORDER BY LeadSource')
    Left = 488
    Top = 105
    ParamData = <
      item
        Name = 'CATEGORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datJobInfo: TFDQuery
    BeforePost = datJobInfoBeforePost
    AfterPost = datJobInfoAfterPost
    OnNewRecord = datJobInfoNewRecord
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.ContractorID'
      #9',JD.ContContact'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Customer_Expected_Delivery'
      #9',JD.AccountManagerID'
      #9',JD.Role_Contractor'
      #9',JD.PriceScheduleID'
      #9',JD.JobFolderLink'
      'FROM PCJobData JD'
      'WHERE JD.ID = :JobID'
      '')
    Left = 64
    Top = 129
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datCustomTeamLog: TFDQuery
    BeforePost = datCustomTeamLogBeforePost
    OnNewRecord = datCustomTeamLogNewRecord
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'CTL.jobnum'
      #9',CTL.LeadLoginDate'
      #9',CTL.LeadLoginBy'
      #9',CTL.bidtype'
      #9',CTL.Number_Of_Units'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',CTL.nextfollowupdate'
      #9',CTL.Lead_Provider'
      #9',CTL.Lead_Type'
      #9',CTL.Lead_Category'
      #9',CTL.Lead_Source'
      #9',CTL.Lead_Comments'
      #9',CTL.loggedin'
      #9',CTL.LoggedInBy'
      #9',CTL.LeadCompleteDate'
      #9',CTL.LeadCompleteBy'
      #9',CTL.BidResultDate'
      'FROM customteamlog CTL'
      'WHERE jobnum = :JobID')
    Left = 96
    Top = 129
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContractors: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'C.ID AS ContractorID'
      #9',C.Name AS ContractorName'
      #9',C.Sales_Person'
      #9',C.AccountManagerID'
      #9',AM.UserID AS AccountManager'
      'FROM Contractor C'
      
        #9'LEFT OUTER JOIN AccountManagers AM On AM.ID = C.AccountManagerI' +
        'D'
      'ORDER BY C.Name')
    Left = 128
    Top = 129
  end
  object qryCities: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Cities'
      'ORDER BY City')
    Left = 192
    Top = 137
  end
  object qryProjectType: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectType'
      'ORDER BY Description')
    Left = 224
    Top = 137
  end
  object qryAccountManagers: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM AccountManagers'
      'ORDER BY UserID')
    Left = 256
    Top = 137
  end
  object qrySalesReps: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SalesReps'
      'WHERE ISNULL(LastJob,0) > 0'
      #9'AND ISNULL(Active,0) = 1'
      'ORDER BY SalesRep')
    Left = 288
    Top = 137
  end
  object datFollowUps: TFDQuery
    BeforePost = datFollowUpsBeforePost
    AfterPost = datFollowUpsAfterPost
    OnNewRecord = datFollowUpsNewRecord
    Connection = dmFrontDesk.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' ID'
      #9',fielda'
      #9',JobID'
      #9',datelogged'
      #9',userlogged'
      #9',chagefrom'
      #9',Contact'
      #9',why'
      #9',changeto'
      #9',wonum'
      #9',StatusID'
      #9',Blank'
      #9',JobID_New'
      #9',ActionTaken'
      #9',FollowUpSource'
      #9',ProductType'
      'FROM ChangeLog'
      'WHERE JobID_New = :JobID'
      'ORDER BY datelogged DESC'
      '')
    Left = 48
    Top = 416
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 80
    Top = 416
  end
  object updCustomTeamLog: TFDCommand
    Connection = dmFrontDesk.conMPCS
    CommandText.Strings = (
      'UPDATE CustomTeamLog '
      #9'SET NextFollowupDate = :Date '
      'WHERE JobNum = :JobID')
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 112
    Top = 416
  end
  object qryMethodOfContactJobs: TFDQuery
    Connection = dmFrontDesk.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM MethodOfContactJobs'
      '')
    Left = 688
    Top = 437
  end
  object dsMethodOfContactJobs: TDataSource
    DataSet = qryMethodOfContactJobs
    Left = 688
    Top = 465
  end
end
