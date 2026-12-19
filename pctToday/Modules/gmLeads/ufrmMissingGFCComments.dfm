inherited frmMissingGFCComments: TfrmMissingGFCComments
  Left = 1925
  Top = 0
  Caption = 'Sold Stage Data Entry Form'
  ClientHeight = 835
  ClientWidth = 1191
  ExplicitWidth = 1209
  ExplicitHeight = 876
  PixelsPerInch = 96
  TextHeight = 13
  object Label25: TLabel [0]
    Left = 28
    Top = 26
    Width = 66
    Height = 13
    Alignment = taRightJustify
    Caption = 'Final Measure'
    WordWrap = True
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 816
    Width = 1191
    ExplicitTop = 816
    ExplicitWidth = 1191
  end
  object pnlContactFollowUp: TPanel [2]
    Left = 309
    Top = 126
    Width = 882
    Height = 690
    Align = alClient
    TabOrder = 1
    object pnlFollowUp: TJvCaptionPanel
      Left = 1
      Top = 205
      Width = 880
      Height = 484
      Align = alClient
      Buttons = []
      Caption = 'Follow-Up Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxGrid2: TcxGrid
        Left = 1
        Top = 24
        Width = 872
        Height = 453
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object gvFollowupForecast: TcxGridDBTableView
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
          OnCanFocusRecord = gvFollowupForecastCanFocusRecord
          OnEditing = gvFollowupForecastEditing
          OnEditKeyDown = gvFollowupForecastEditKeyDown
          DataController.DataSource = dsFollowup
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.ColumnFilteredItemsList = True
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.Selection = cxStyle1
          OnColumnHeaderClick = gvFollowupForecastColumnHeaderClick
          object gvFollowupForecastJobNum: TcxGridDBColumn
            DataBinding.FieldName = 'JobNum'
            Visible = False
          end
          object gvFollowupForecastPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            Visible = False
          end
          object gvFollowupForecastdatelogged: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'datelogged'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 70
          end
          object gvFollowupForecastuserlogged: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'userlogged'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object gvFollowupForecastFollowUpSource: TcxGridDBColumn
            Caption = 'Team'
            DataBinding.FieldName = 'FollowUpSource'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object gvFollowupForecastcontact: TcxGridDBColumn
            Caption = 'Contact'
            DataBinding.FieldName = 'contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object gvFollowupForecastwhy: TcxGridDBColumn
            Caption = 'Comments'
            DataBinding.FieldName = 'why'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 377
          end
          object gvFollowupForecastactiontaken: TcxGridDBColumn
            Caption = 'Action Taken'
            DataBinding.FieldName = 'actiontaken'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                SortOrder = soAscending
                FieldName = 'ActionTaken'
              end>
            Properties.ListSource = dsActionTaken
            HeaderAlignmentHorz = taCenter
            Width = 131
          end
          object gvFollowupForecastchangeto: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'changeto'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear]
            Properties.ImmediatePost = True
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object gvFollowupForecastProductType: TcxGridDBColumn
            Caption = 'Product Type'
            DataBinding.FieldName = 'ProductType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = gvFollowupForecast
        end
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 880
      Height = 204
      Align = alTop
      Buttons = []
      Caption = 'Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 872
        Height = 173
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
            Width = 95
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 190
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
            Width = 135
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
  end
  object pnlStages: TPanel [3]
    Left = 0
    Top = 126
    Width = 309
    Height = 690
    Align = alLeft
    TabOrder = 2
    object pnlPrelimDesign: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 307
      Height = 116
      Align = alTop
      Buttons = []
      Caption = 'Stage 1 - Preliminary Design'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label7: TLabel
        Left = 64
        Top = 55
        Width = 82
        Height = 13
        Alignment = taRightJustify
        Caption = 'Prelim Appliances'
        WordWrap = True
      end
      object Label6: TLabel
        Left = 71
        Top = 80
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'Prelim Drawings'
        WordWrap = True
      end
      object Label27: TLabel
        Left = 28
        Top = 29
        Width = 118
        Height = 13
        Alignment = taRightJustify
        Caption = 'Design Deposit Received'
        WordWrap = True
      end
      object dbPrelimAppliances: TcxDBDateEdit
        Left = 152
        Top = 52
        DataBinding.DataField = 'PrelimApp_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 0
        Width = 100
      end
      object dbPrelimDrawings: TcxDBDateEdit
        Left = 152
        Top = 77
        DataBinding.DataField = 'PrelimDraw_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 1
        Width = 100
      end
      object cbPrelimAppliances: TcxDBCheckBox
        Left = 258
        Top = 52
        Caption = 'N/A'
        DataBinding.DataField = 'PrelimApp_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 2
      end
      object dbDesignDeposit: TcxDBDateEdit
        Left = 152
        Top = 26
        DataBinding.DataField = 'design_Deposit_Received'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        TabOrder = 3
        Width = 100
      end
      object cbDesignDeposit: TcxDBCheckBox
        Left = 258
        Top = 26
        Caption = 'N/A'
        DataBinding.DataField = 'DesignDeposit_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 4
      end
    end
    object pnlFinalDesign: TJvCaptionPanel
      Left = 1
      Top = 117
      Width = 307
      Height = 259
      Align = alTop
      Buttons = []
      Caption = 'Stage 2 - Final Design'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label8: TLabel
        Left = 52
        Top = 28
        Width = 94
        Height = 13
        Alignment = taRightJustify
        Caption = 'Black Book Measure'
        WordWrap = True
      end
      object Label9: TLabel
        Left = 42
        Top = 53
        Width = 101
        Height = 13
        Alignment = taRightJustify
        Caption = 'Appliances Approved'
        WordWrap = True
      end
      object Label10: TLabel
        Left = 81
        Top = 103
        Width = 65
        Height = 26
        Alignment = taRightJustify
        Caption = 'Solid Surface Selections'
        WordWrap = True
      end
      object Label11: TLabel
        Left = 46
        Top = 78
        Width = 100
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sink Specs Approved'
        WordWrap = True
      end
      object Label12: TLabel
        Left = 35
        Top = 178
        Width = 111
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Material Pricing'
        WordWrap = True
      end
      object Label13: TLabel
        Left = 80
        Top = 203
        Width = 66
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Apps '
        WordWrap = True
      end
      object Label14: TLabel
        Left = 46
        Top = 153
        Width = 100
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Finish Pricing'
        WordWrap = True
      end
      object Label15: TLabel
        Left = 8
        Top = 128
        Width = 138
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinet Selections Approved'
        WordWrap = True
      end
      object Label24: TLabel
        Left = 42
        Top = 228
        Width = 104
        Height = 13
        Alignment = taRightJustify
        Caption = 'Submit Final Drawings'
        WordWrap = True
      end
      object dbBlackBook: TcxDBDateEdit
        Left = 152
        Top = 25
        DataBinding.DataField = 'sales_Field_Measure'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        TabOrder = 0
        Width = 100
      end
      object dbAppSpecs: TcxDBDateEdit
        Left = 152
        Top = 50
        DataBinding.DataField = 'AppSpec_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 1
        Width = 100
      end
      object dbCounters: TcxDBDateEdit
        Left = 152
        Top = 100
        DataBinding.DataField = 'Counter_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 3
        Width = 100
      end
      object dbSinkSpecs: TcxDBDateEdit
        Left = 152
        Top = 75
        DataBinding.DataField = 'SinkSpec_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 2
        Width = 100
      end
      object dbCustMatPrice: TcxDBDateEdit
        Left = 152
        Top = 175
        DataBinding.DataField = 'CustMatPrice_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 6
        Width = 100
      end
      object dbCustomApps: TcxDBDateEdit
        Left = 152
        Top = 200
        DataBinding.DataField = 'CustomApp_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 7
        Width = 100
      end
      object dbCustFinishPrice: TcxDBDateEdit
        Left = 152
        Top = 150
        DataBinding.DataField = 'CustFinishPrice_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 5
        Width = 100
      end
      object dbCabSelect: TcxDBDateEdit
        Left = 152
        Top = 125
        DataBinding.DataField = 'CabSelect_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 4
        Width = 100
      end
      object cbCustFinishPrice: TcxDBCheckBox
        Left = 258
        Top = 150
        Caption = 'N/A'
        DataBinding.DataField = 'CustFinishPrice_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 8
      end
      object cbCustMatPrice: TcxDBCheckBox
        Left = 258
        Top = 175
        Caption = 'N/A'
        DataBinding.DataField = 'CustMatPrice_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 9
      end
      object cbCustomApps: TcxDBCheckBox
        Left = 258
        Top = 200
        Caption = 'N/A'
        DataBinding.DataField = 'CustomApp_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 10
      end
      object cbCounters: TcxDBCheckBox
        Left = 258
        Top = 100
        Caption = 'N/A'
        DataBinding.DataField = 'Counter_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 11
      end
      object cbSinkSpecs: TcxDBCheckBox
        Left = 258
        Top = 75
        Caption = 'N/A'
        DataBinding.DataField = 'SinkSpec_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 12
      end
      object cbAppSpecs: TcxDBCheckBox
        Left = 258
        Top = 50
        Caption = 'N/A'
        DataBinding.DataField = 'AppSpec_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 13
      end
      object dbSubmitFinal: TcxDBDateEdit
        Left = 152
        Top = 225
        DataBinding.DataField = 'SubmitFinal_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 14
        Width = 100
      end
    end
    object pnlFinalApproved: TJvCaptionPanel
      Left = 1
      Top = 376
      Width = 307
      Height = 313
      Align = alClient
      Buttons = []
      Caption = 'Stage 3 - Final Approved'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object Label16: TLabel
        Left = 57
        Top = 30
        Width = 89
        Height = 13
        Alignment = taRightJustify
        Caption = 'Red Book Measure'
        WordWrap = True
      end
      object Label17: TLabel
        Left = 60
        Top = 56
        Width = 86
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Site Concerns'
        WordWrap = True
      end
      object Label18: TLabel
        Left = 58
        Top = 134
        Width = 88
        Height = 13
        Alignment = taRightJustify
        Caption = 'Finalized Drawings'
        WordWrap = True
      end
      object Label19: TLabel
        Left = 63
        Top = 108
        Width = 83
        Height = 13
        Alignment = taRightJustify
        Caption = 'Deposit Received'
        WordWrap = True
      end
      object Label20: TLabel
        Left = 60
        Top = 160
        Width = 86
        Height = 13
        Alignment = taRightJustify
        Caption = 'Finalized Contract'
        WordWrap = True
      end
      object Label21: TLabel
        Left = 11
        Top = 210
        Width = 135
        Height = 13
        Alignment = taRightJustify
        Caption = 'Customer Supplied Materials'
        WordWrap = True
      end
      object Label22: TLabel
        Left = 30
        Top = 185
        Width = 116
        Height = 13
        Alignment = taRightJustify
        Caption = 'Custom Finish Approved'
        WordWrap = True
      end
      object Label28: TLabel
        Left = 66
        Top = 82
        Width = 80
        Height = 13
        Alignment = taRightJustify
        Caption = 'Deposit Invoiced'
        WordWrap = True
      end
      object dbFinalMeasure: TcxDBDateEdit
        Left = 152
        Top = 27
        DataBinding.DataField = 'final_Field_Measure'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        TabOrder = 0
        Width = 100
      end
      object dbSiteConcerns: TcxDBDateEdit
        Left = 152
        Top = 53
        DataBinding.DataField = 'SiteConcerns_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 1
        Width = 100
      end
      object dbFinalDraw: TcxDBDateEdit
        Left = 152
        Top = 131
        DataBinding.DataField = 'FinalDraw_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 3
        Width = 100
      end
      object dbDeposits: TcxDBDateEdit
        Left = 152
        Top = 105
        DataBinding.DataField = 'deposit_received'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        TabOrder = 2
        Width = 100
      end
      object dbFinalContract: TcxDBDateEdit
        Left = 152
        Top = 157
        DataBinding.DataField = 'FinalContract_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 4
        Width = 100
      end
      object dbCustSuppliedMat: TcxDBDateEdit
        Left = 152
        Top = 207
        DataBinding.DataField = 'CustSuppliedMat_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 6
        Width = 100
      end
      object dbCustFinishApprove: TcxDBDateEdit
        Left = 152
        Top = 182
        DataBinding.DataField = 'CustFinishApprove_Date'
        DataBinding.DataSource = dsMissingGFC
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 5
        Width = 100
      end
      object cbSiteConcerns: TcxDBCheckBox
        Left = 258
        Top = 52
        Caption = 'N/A'
        DataBinding.DataField = 'SiteConcerns_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 7
      end
      object cbCustFinishApprove: TcxDBCheckBox
        Left = 258
        Top = 182
        Caption = 'N/A'
        DataBinding.DataField = 'CustFinishApprove_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 8
      end
      object cbCustSuppliedMat: TcxDBCheckBox
        Left = 258
        Top = 207
        Caption = 'N/A'
        DataBinding.DataField = 'CustSuppliedMat_NA'
        DataBinding.DataSource = dsMissingGFC
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = cbCustFinishPricePropertiesEditValueChanged
        TabOrder = 9
      end
      object dbDepositInvoiced: TcxDBDateEdit
        Left = 152
        Top = 79
        DataBinding.DataField = 'Deposit_Invoiced'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        TabOrder = 10
        Width = 100
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 41
    Width = 1191
    Height = 85
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label1: TLabel
      Left = 86
      Top = 27
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 62
      Top = 53
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label3: TLabel
      Left = 382
      Top = 27
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object Label4: TLabel
      Left = 369
      Top = 53
      Width = 60
      Height = 13
      Caption = 'Job Location'
    end
    object Label5: TLabel
      Left = 207
      Top = 28
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object lblTargetFinalizedAmount: TLabel
      Left = 959
      Top = 23
      Width = 79
      Height = 26
      Alignment = taRightJustify
      Caption = 'Target Finalized Amount'
      WordWrap = True
    end
    object lblTargetGreenFolderComplete: TLabel
      Left = 702
      Top = 21
      Width = 78
      Height = 26
      Alignment = taRightJustify
      Caption = 'Target Green Folder Complete'
      WordWrap = True
    end
    object Label26: TLabel
      Left = 680
      Top = 54
      Width = 100
      Height = 13
      Alignment = taRightJustify
      Caption = 'Target Delivery Date'
      WordWrap = True
    end
    object lblTargetFinalizedLF: TLabel
      Left = 967
      Top = 53
      Width = 71
      Height = 13
      Caption = 'Target Final LF'
    end
    object edJobNum: TcxDBTextEdit
      Left = 120
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      TabOrder = 0
      Width = 58
    end
    object edContractor: TcxDBTextEdit
      Left = 120
      Top = 50
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      TabOrder = 1
      Width = 150
    end
    object edJobName: TcxDBTextEdit
      Left = 435
      Top = 24
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      TabOrder = 2
      Width = 150
    end
    object edJobLocation: TcxDBTextEdit
      Left = 435
      Top = 50
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      TabOrder = 3
      Width = 150
    end
    object edPart: TcxDBTextEdit
      Left = 233
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      TabOrder = 4
      Width = 37
    end
    object edTargetFinalizedAmount: TcxDBCurrencyEdit
      Left = 1044
      Top = 24
      DataBinding.DataField = 'Target_Finalized_Amount'
      DataBinding.DataSource = dsJobInfo
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 5
      Width = 87
    end
    object edTargetGreenFolderComplete: TcxDBDateEdit
      Left = 786
      Top = 24
      DataBinding.DataField = 'Target_GrnFldr_Complete_DT'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ImmediatePost = True
      Properties.ShowTime = False
      Properties.WeekNumbers = True
      Properties.OnValidate = edTargetGreenFolderCompletePropertiesValidate
      TabOrder = 6
      Width = 87
    end
    object dbCustomerExpected: TcxDBDateEdit
      Left = 786
      Top = 51
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 7
      Width = 88
    end
    object edTargetFinalizedLF: TcxDBTextEdit
      Left = 1044
      Top = 50
      DataBinding.DataField = 'Target_Final_LF'
      DataBinding.DataSource = dsJobInfo
      TabOrder = 8
      Width = 87
    end
  end
  object pnlToolBar: TPanel [5]
    Left = 0
    Top = 0
    Width = 1191
    Height = 41
    Align = alTop
    Caption = 'Cabinet'
    Color = clSkyBlue
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 141
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clHotLight
      Images = dmLeads.imgLstNavButtons
      ParentColor = False
      TabOrder = 0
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
        ImageIndex = 19
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Caption = 'btnCancel'
        ImageIndex = 18
        OnClick = btnCancelClick
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object btnContractor: TToolButton
        Left = 94
        Top = 0
        Caption = 'btnContractor'
        ImageIndex = 25
        OnClick = btnContractorClick
      end
      object ToolButton3: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 26
        Style = tbsSeparator
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 220
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 252
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 188
    Top = 6
  end
  object qryMissingGFC: TADOQuery
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM pcjobdata_Custom_Process')
    Left = 403
    Top = 6
  end
  object dsMissingGFC: TDataSource
    DataSet = qryMissingGFC
    Left = 332
    Top = 6
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 508
    Top = 6
  end
  object qryJobInfo: TADOQuery
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    SQL.Strings = (
      'SELECT ID'
      #9',JobNum'
      #9',Part'
      #9',Contractor'
      #9',Job_Name'
      #9',Job_Location'
      #9',deposit_received'
      #9',sales_Field_Measure'
      #9',final_Field_Measure'
      #9',role_contractor'
      #9',role_Buyer'
      #9',role_Owner'
      #9',role_JobSuper'
      #9',Role_Designer'
      #9',ContractorID'
      #9',Sales_amount'
      #9',LF_Size'
      #9',Customer_Expected_Delivery'
      #9',Target_GrnFldr_Complete_DT'
      #9',Target_Finalized_Amount'
      #9',Target_Final_LF'
      #9',design_Deposit_Received'
      #9',Deposit_Invoiced'
      #9',Approved_Sales'
      'FROM pcjobdata'
      'WHERE ID = :JobID')
    Left = 579
    Top = 6
  end
  object qryContacts: TADOQuery
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT C.ID as JobID, Leads_Contacts.Name, Leads_Contacts.Title,' +
        ' Leads_Contacts.Phone, Leads_Contacts.Cell,Leads_Contacts.email,' +
        ' type'
      'FROM'
      ''
      
        '(SELECT ID, Contacts, Right(Contacttest, LEN(Contacttest)-5) as ' +
        'Type'
      'FROM'
      ''
      
        '(SELECT        ID, Role_Buyer, Role_Owner, Role_Contractor, Role' +
        '_Designer'
      'FROM            PCJobData) AS P'
      ''
      'UNPIVOT'
      '(Contacts for contacttest in'
      '(Role_Buyer, Role_Owner, Role_Contractor, Role_Designer))'
      'AS unpvto) AS C full JOIN'
      'Leads_Contacts ON C.Contacts = Leads_Contacts.ID'
      'WHERE C.ID = :JobID')
    Left = 487
    Top = 82
  end
  object dsContacts: TDataSource
    DataSet = qryContacts
    Left = 416
    Top = 82
  end
  object qryfollowup: TADOQuery
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    AfterInsert = qryfollowupAfterInsert
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT ChangeLog.*'
      'FROM PCJobData'
      'RIGHT OUTER JOIN ChangeLog ON PCJobData.ID = ChangeLog.JobID_New'
      'WHERE (ChangeLog.JobID_New = :JobID)'
      #9'AND (COALESCE(ChangeLog.ProductType, '#39#39') IN ('#39#39','#39'Cabinets'#39'))'
      #9'OR (ChangeLog.JobID_New = :JobID)'
      #9'AND (ChangeLog.ProductType LIKE '#39'General Bid'#39')'
      
        #9'AND (ChangeLog.datelogged < COALESCE(PCJobData.Approved_Sales, ' +
        #39'1/1/1900'#39'))')
    Left = 767
    Top = 6
  end
  object dsFollowup: TDataSource
    DataSet = qryfollowup
    Left = 696
    Top = 6
  end
  object qryCustomteamlog: TADOQuery
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    SQL.Strings = (
      'select jobnum, nextfollowupdate'
      'from customteamlog'
      'where jobnum = :jobID')
    Left = 671
    Top = 82
  end
  object dsCustomTeamlog: TDataSource
    DataSet = qryCustomteamlog
    Left = 600
    Top = 82
  end
  object cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clSilver
      TextColor = clBtnText
    end
  end
  object qryActionTaken: TADOQuery
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select *'
      'From FollowupActions')
    Left = 576
    Top = 474
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 505
    Top = 474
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
    Left = 408
    Top = 180
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 408
    Top = 228
  end
  object pmClearContacts: TPopupMenu
    Left = 528
    Top = 225
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmJobContacts.conMPCS
    Parameters = <>
    Left = 640
    Top = 223
  end
end
