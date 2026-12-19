inherited frmTrainingDEF: TfrmTrainingDEF
  Left = 2565
  Top = -20
  Caption = 'Employee Data Entry Form'
  ClientHeight = 1002
  ClientWidth = 952
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 970
  ExplicitHeight = 1043
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 0
    Top = 521
    Width = 952
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 619
    ExplicitWidth = 364
  end
  object Splitter2: TSplitter [1]
    Left = 0
    Top = 754
    Width = 952
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 785
    ExplicitWidth = 198
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 983
    Width = 952
    ExplicitTop = 983
    ExplicitWidth = 952
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 952
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmTrainingMain.imgList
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
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint2: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint2'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter2
    end
    object ToolButton9: TToolButton
      Left = 139
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnAdmin: TToolButton
      Left = 147
      Top = 0
      Caption = 'btnAdmin'
      Enabled = False
      ImageIndex = 15
      OnClick = btnAdminClick
    end
  end
  object pnlEmployee: TJvCaptionPanel [4]
    Left = 0
    Top = 39
    Width = 952
    Height = 258
    Align = alTop
    Buttons = []
    Caption = 'Employee Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    object gbCurrentPosition: TGroupBox
      Left = 475
      Top = 26
      Width = 453
      Height = 223
      Caption = 'Current Position'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object Label3: TLabel
        Left = 26
        Top = 44
        Width = 44
        Height = 13
        Caption = 'Sub Dept'
      end
      object Label5: TLabel
        Left = 22
        Top = 17
        Width = 48
        Height = 13
        Caption = 'Main Dept'
      end
      object Label7: TLabel
        Left = 39
        Top = 98
        Width = 31
        Height = 13
        Caption = 'Status'
      end
      object Label14: TLabel
        Left = 261
        Top = 52
        Width = 72
        Height = 13
        Caption = 'Months in Dept'
      end
      object Label22: TLabel
        Left = 273
        Top = 79
        Width = 60
        Height = 13
        Caption = 'Wage Group'
      end
      object Label12: TLabel
        Left = 11
        Top = 125
        Width = 59
        Height = 13
        Caption = 'Commitment'
      end
      object Label17: TLabel
        Left = 173
        Top = 179
        Width = 104
        Height = 13
        Caption = 'Current Training Dept'
      end
      object Label9: TLabel
        Left = 30
        Top = 71
        Width = 40
        Height = 13
        Caption = 'Job Title'
      end
      object Label8: TLabel
        Left = 22
        Top = 153
        Width = 48
        Height = 13
        Alignment = taRightJustify
        Caption = 'Day/Night'
        WordWrap = True
      end
      object cbStatus: TcxDBComboBox
        Left = 76
        Top = 95
        DataBinding.DataField = 'Status'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        Properties.OnInitPopup = cbStatusPropertiesInitPopup
        TabOrder = 5
        Width = 155
      end
      object cbMainDept: TcxDBComboBox
        Left = 76
        Top = 14
        DataBinding.DataField = 'MainDept'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.Items.Strings = (
          'Sales'
          'Manufacturing'
          'Outside Services'
          'Office')
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        TabOrder = 0
        Width = 155
      end
      object cbMonthsInDept: TcxDBCurrencyEdit
        Left = 339
        Top = 49
        DataBinding.DataField = 'Days_Dept'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        TabOrder = 3
        Width = 100
      end
      object cbSubDept: TcxDBComboBox
        Left = 76
        Top = 41
        DataBinding.DataField = 'SubDept'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Style.Color = 15915170
        TabOrder = 1
        OnEnter = cbSubDeptEnter
        Width = 155
      end
      object cbWageGroup: TcxDBComboBox
        Left = 339
        Top = 76
        DataBinding.DataField = 'Wage_Group'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.Items.Strings = (
          'A'
          'B'
          'C'
          'D'
          'E'
          'F'
          'G'
          'H'
          'I'
          'J'
          'K'
          'L'
          'M'
          'N'
          'O'
          'P'
          'Q'
          'R'
          'S'
          'T'
          'U'
          'V'
          'W'
          'X'
          'Y'
          'Z')
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        Style.Color = clWindow
        Style.TextColor = clWindowText
        TabOrder = 4
        Width = 100
      end
      object edCommitmentNotes: TcxDBTextEdit
        Left = 76
        Top = 122
        DataBinding.DataField = 'Commit_Notes'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        TabOrder = 6
        Width = 363
      end
      object cbSubDeptAddEmployee: TcxDBComboBox
        Left = 76
        Top = 41
        DataBinding.DataField = 'SubDept'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        Style.Color = clWindow
        TabOrder = 2
        OnEnter = cbSubDeptAddEmployeeEnter
        Width = 155
      end
      object cbTrainingDept: TcxDBComboBox
        Left = 283
        Top = 176
        DataBinding.DataField = 'Training_For_Dept'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        Properties.OnValidate = cbTrainingDeptPropertiesValidate
        Style.Color = clWindow
        TabOrder = 7
        OnEnter = cbTrainingDeptEnter
        Width = 155
      end
      object edtJobTitle: TcxDBTextEdit
        Left = 76
        Top = 68
        DataBinding.DataField = 'JobTitle'
        DataBinding.DataSource = dsHREmployee
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        OnEnter = edtJobTitleEnter
        Width = 155
      end
      object cbGroup: TcxDBImageComboBox
        Left = 76
        Top = 149
        DataBinding.DataField = 'Group'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Day'
            ImageIndex = 0
            Value = 'A'
          end
          item
            Description = 'Night'
            Value = 'C'
          end
          item
          end>
        Properties.OnEditValueChanged = cbGroupPropertiesEditValueChanged
        TabOrder = 9
        Width = 121
      end
    end
    object gbGeneralInfo: TGroupBox
      Left = 11
      Top = 26
      Width = 453
      Height = 223
      Caption = 'General Information'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      object Label1: TLabel
        Left = 57
        Top = 96
        Width = 50
        Height = 13
        Caption = 'Last Name'
      end
      object Label2: TLabel
        Left = 56
        Top = 69
        Width = 51
        Height = 13
        Caption = 'First Name'
      end
      object Label4: TLabel
        Left = 31
        Top = 43
        Width = 76
        Height = 13
        Caption = 'Preferred Name'
      end
      object Label6: TLabel
        Left = 62
        Top = 122
        Width = 45
        Height = 13
        Caption = 'Hire Date'
      end
      object Label13: TLabel
        Left = 227
        Top = 149
        Width = 72
        Height = 13
        Caption = 'Years with PCT'
      end
      object Label10: TLabel
        Left = 53
        Top = 149
        Width = 54
        Height = 13
        Caption = 'Terminated'
      end
      object Label26: TLabel
        Left = 83
        Top = 175
        Width = 24
        Height = 13
        Caption = 'Email'
      end
      object Label27: TLabel
        Left = 77
        Top = 202
        Width = 30
        Height = 13
        Caption = 'Phone'
      end
      object Label25: TLabel
        Left = 17
        Top = 17
        Width = 90
        Height = 13
        Caption = 'Employee Badge #'
      end
      object edYearswithpct: TcxDBCurrencyEdit
        Left = 304
        Top = 146
        DataBinding.DataField = 'Days_Company'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        TabOrder = 6
        Width = 36
      end
      object imgEmployee: TcxImage
        Left = 320
        Top = 14
        Properties.GraphicClassName = 'TdxSmartImage'
        Properties.ReadOnly = False
        TabOrder = 5
        Height = 126
        Width = 126
      end
      object edName: TcxDBTextEdit
        Left = 113
        Top = 40
        DataBinding.DataField = 'ContactName'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 100
      end
      object edLegalFirstName: TcxDBTextEdit
        Left = 113
        Top = 66
        DataBinding.DataField = 'LegalFirstName'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 100
      end
      object edLegalLastName: TcxDBTextEdit
        Left = 113
        Top = 93
        DataBinding.DataField = 'LegalLastName'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 100
      end
      object dbHireDate: TcxDBDateEdit
        Left = 113
        Top = 119
        DataBinding.DataField = 'HireDate'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 100
      end
      object dbTermDate: TcxDBDateEdit
        Left = 113
        Top = 146
        DataBinding.DataField = 'TermDate'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 100
      end
      object edEmail: TcxDBTextEdit
        Left = 113
        Top = 172
        DataBinding.DataField = 'Email'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        TabOrder = 7
        Width = 227
      end
      object edPhone: TcxDBTextEdit
        Left = 113
        Top = 199
        DataBinding.DataField = 'PhoneNumber'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Properties.OnEditValueChanged = edEmailPropertiesEditValueChanged
        TabOrder = 8
        Width = 227
      end
      object edBadgeNum: TcxDBTextEdit
        Left = 113
        Top = 14
        DataBinding.DataField = 'EmployeeBadgeNum'
        DataBinding.DataSource = dmTrainingMain.dsTrainingDEF
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 62
      end
    end
  end
  object pnlFollowup: TJvCaptionPanel [5]
    Left = 0
    Top = 757
    Width = 952
    Height = 226
    Align = alClient
    Buttons = []
    Caption = 'Employee Follow-up History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 3
    object cxGrid1: TcxGrid
      Left = 1
      Top = 67
      Width = 944
      Height = 152
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvEmployeeFollowup: TcxGridDBTableView
        OnKeyDown = gvEmployeeFollowupKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvEmployeeFollowupEditing
        OnEditKeyDown = gvEmployeeFollowupEditKeyDown
        DataController.DataSource = dmTrainingMain.dsFollowup
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new follow up comments'
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellEndEllipsis = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmTrainingMain.styOddRow
        OnColumnHeaderClick = gvEmployeeFollowupColumnHeaderClick
        object gvEmployeeFollowupID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeFollowupEmployeeID: TcxGridDBColumn
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEmployeeFollowupLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 70
        end
        object gvEmployeeFollowupLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvEmployeeFollowupContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvEmployeeFollowupComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.MaxLength = 0
          HeaderAlignmentHorz = taCenter
          Width = 590
        end
        object gvEmployeeFollowupFollowUpDate: TcxGridDBColumn
          Caption = 'Follow-up Date'
          DataBinding.FieldName = 'FollowUpDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvEmployeeFollowup
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 26
      Width = 944
      Height = 41
      Align = alTop
      Caption = 'Panel1'
      TabOrder = 1
      object cxDate: TcxDateEdit
        Left = 833
        Top = 8
        Properties.OnEditValueChanged = cxEditPropertiesEditValueChanged
        TabOrder = 0
        Width = 94
      end
      object cxMemo: TcxMemo
        Left = 237
        Top = 3
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = cxEditPropertiesEditValueChanged
        TabOrder = 1
        Height = 34
        Width = 583
      end
      object cxEdit: TcxTextEdit
        Left = 120
        Top = 10
        Properties.OnEditValueChanged = cxEditPropertiesEditValueChanged
        TabOrder = 2
        Width = 102
      end
      object ToolBar2: TToolBar
        Left = 1
        Top = 1
        Width = 98
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 41
        Caption = 'ToolBar1'
        Images = dmTrainingMain.imgList
        TabOrder = 3
        object ToolButton2: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          Style = tbsSeparator
        end
        object btnPost2: TToolButton
          Left = 8
          Top = 0
          Caption = 'btnPost'
          Enabled = False
          ImageIndex = 11
          OnClick = btnPost2Click
        end
        object btnCancel2: TToolButton
          Left = 49
          Top = 0
          Caption = 'btnCancel'
          Enabled = False
          ImageIndex = 12
          OnClick = btnCancel2Click
        end
      end
    end
  end
  object pnlEmployeePerformance: TJvCaptionPanel [6]
    Left = 0
    Top = 297
    Width = 952
    Height = 224
    Align = alTop
    Buttons = []
    Caption = 'Employee Performance Tracking'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 4
    object cxGrid2: TcxGrid
      Left = 1
      Top = 26
      Width = 944
      Height = 191
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvPerformance: TcxGridDBTableView
        OnKeyDown = gvPerformanceKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvPerformanceEditing
        OnEditKeyDown = gvEmployeeFollowupEditKeyDown
        DataController.DataSource = dmTrainingMain.dsPerformance
        DataController.DetailKeyFieldNames = 'ID'
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add performance notes'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellEndEllipsis = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmTrainingMain.styOddRow
        OnColumnHeaderClick = gvEmployeeFollowupColumnHeaderClick
        object gvPerformanceID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPerformanceEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPerformanceLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvPerformanceLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPerformanceDate: TcxGridDBColumn
          Caption = 'Date'
          DataBinding.FieldName = 'PerformanceDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPerformanceMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'MainCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'Main_Category'
          Properties.ListColumns = <
            item
              FieldName = 'Main_Category'
            end>
          Properties.ListSource = dmTrainingMain.dsMainCat
          Properties.OnInitPopup = gvPerformanceMainCategoryPropertiesInitPopup
          Properties.OnValidate = gvPerformanceMainCategoryPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPerformanceSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'SubCategory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'Sub_Category'
          Properties.ListColumns = <
            item
              FieldName = 'Sub_Category'
            end>
          Properties.ListSource = dmTrainingMain.dsSubCat
          Properties.OnInitPopup = gvPerformanceSubCategoryPropertiesInitPopup
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPerformanceComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 479
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvPerformance
      end
    end
  end
  object pnlEmployeeTask: TJvCaptionPanel [7]
    Left = 0
    Top = 524
    Width = 952
    Height = 230
    Align = alTop
    Buttons = []
    Caption = 'Employee Task Hours'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 5
    object cxGrid3: TcxGrid
      Left = 1
      Top = 65
      Width = 944
      Height = 158
      Align = alClient
      TabOrder = 0
      LookAndFeel.Kind = lfUltraFlat
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvEmpTaskHours: TcxGridDBTableView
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
        OnEditing = gvEmpTaskHoursEditing
        DataController.DataSource = dmTrainingMain.dsEmpTraining
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = gvEmpTaskHoursTrainee
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = gvEmpTaskHoursTaskName
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = gvEmpTaskHoursHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvEmpTaskHoursTrainee
          end
          item
            Format = ',0'
            Kind = skCount
            Column = gvEmpTaskHoursTaskName
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = gvEmpTaskHoursHours
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderHeight = 30
        OptionsView.Indicator = True
        Styles.ContentOdd = dmEmployeeTraining.styOddRow
        object gvEmpTaskHoursEmpDept: TcxGridDBColumn
          Caption = 'Employee Department'
          DataBinding.FieldName = 'EmpDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvEmpTaskHoursTrainee: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'Trainee'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 180
        end
        object gvEmpTaskHoursTaskDept: TcxGridDBColumn
          Caption = 'Task Department'
          DataBinding.FieldName = 'TaskDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvEmpTaskHoursTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 180
        end
        object gvEmpTaskHoursHours: TcxGridDBColumn
          Caption = 'Task Hours'
          DataBinding.FieldName = 'Hours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvEmpTaskHoursDate: TcxGridDBColumn
          Caption = 'Task Date'
          DataBinding.FieldName = 'TrainingDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridLevel2: TcxGridLevel
        GridView = gvEmpTaskHours
      end
    end
    object ToolBar3: TToolBar
      Left = 1
      Top = 26
      Width = 944
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBackground
      GradientEndColor = clBtnFace
      Images = dmTrainingMain.imgList
      ParentColor = False
      TabOrder = 1
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh2: TToolButton
        Left = 8
        Top = 0
        Caption = 'btnRefresh2'
        ImageIndex = 1
        OnClick = btnRefresh2Click
      end
      object btnReset2: TToolButton
        Left = 49
        Top = 0
        Caption = 'btnReset2'
        ImageIndex = 0
        OnClick = btnReset2Click
      end
      object ToolButton5: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint2'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview2'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup2'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton7: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid3
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid3
      end
      object ToolButton8: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnOvertime: TToolButton
        Left = 319
        Top = 0
        Caption = 'btnOvertime'
        ImageIndex = 18
        Visible = False
        OnClick = btnOvertimeClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 876
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 908
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 844
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 316
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 468
    Top = 687
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid3
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Employee Follow-up Log')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45531.519461006940000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dxComponentPrinter2: TdxComponentPrinter
    CurrentLink = dxComponentPrinter2Link1
    PrintTitle = 'Employee Report'
    Version = 0
    Left = 292
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter2Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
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
      ReportDocument.CreationDate = 45531.519461006940000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        637847726964330D0A546F6F6C426172330D0A546F6F6C427574746F6E330D0A
        62746E52656672657368320D0A62746E5265736574320D0A546F6F6C42757474
        6F6E350D0A5043545072696E74310D0A5043545072696E745072657669657731
        0D0A504354506167655365747570310D0A546F6F6C427574746F6E370D0A5043
        54436F6C6C61707365416C6C310D0A504354457870616E64416C6C310D0A546F
        6F6C427574746F6E380D0A62746E4F76657274696D650D0A706E6C466F6C6C6F
        7775700D0A637847726964310D0A}
      AggregatedReportLinks = {}
    end
  end
  object qryValidFieldandTable: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*)'#13#10'FROM INFORMATION_SCHEMA.COLUMNS'#13#10'WHERE TABLE_NA' +
      'ME = :TableName'#13#10#9'AND COLUMN_NAME = :FieldName'
    Parameters = <
      item
        Name = 'TableName'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 128
        Value = Null
      end
      item
        Name = 'FieldName'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 128
        Value = Null
      end>
    Left = 288
    Top = 536
  end
  object ActionList1: TActionList
    Images = dmTrainingMain.imgList
    Left = 456
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
    end
  end
  object qryHREmployee: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM HR.dbo.vEmployeeList'#13#10'WHERE BadgeNumber = :BadgeN' +
      'umber'
    Parameters = <
      item
        Name = 'BadgeNumber'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 144
      end>
    Left = 312
    Top = 401
  end
  object dsHREmployee: TDataSource
    AutoEdit = False
    DataSet = qryHREmployee
    Left = 360
    Top = 401
  end
end
