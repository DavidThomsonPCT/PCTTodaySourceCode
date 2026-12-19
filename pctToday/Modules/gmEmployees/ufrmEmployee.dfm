object frmEmployee: TfrmEmployee
  Left = 0
  Top = 0
  Caption = 'Employee Details'
  ClientHeight = 962
  ClientWidth = 1078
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1078
    Height = 26
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object edtStatus: TcxDBLookupComboBox
    Left = 925
    Top = 4
    DataBinding.DataField = 'StatusID'
    DataBinding.DataSource = dsEmployee
    Properties.Alignment.Horz = taCenter
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Description'
      end>
    Properties.ListOptions.GridLines = glNone
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dmEmployees.dsStatus
    StyleDisabled.Color = clBtnFace
    StyleDisabled.TextColor = clWindowText
    TabOrder = 1
    Width = 137
  end
  object pnlPrint: TPanel
    Left = 0
    Top = 26
    Width = 1078
    Height = 936
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object pnlEvaluations: TJvCaptionPanel
      Left = 0
      Top = 425
      Width = 1078
      Height = 181
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Evaluations'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdEval: TcxGrid
        Left = 1
        Top = 24
        Width = 1070
        Height = 150
        Hint = 'Double Click to add Evaluations'
        Align = alClient
        TabOrder = 0
        object tvEval: TcxGridDBTableView
          OnDblClick = tvEvalDblClick
          OnEditing = tvEvalEditing
          DataController.DataSource = dsEval
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          NewItemRow.InfoText = 'Double Click here to add a Evaluation'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmEmployees.styOdd
          Styles.Header = dmEmployees.styBold
          object tvEvalID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 57
          end
          object tvEvalEmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvEvalEvalTypeID: TcxGridDBColumn
            Caption = 'Eval. Type'
            DataBinding.FieldName = 'EvalTypeID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.GridMode = True
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmEmployees.dsEvalTypes
            HeaderAlignmentHorz = taCenter
            Width = 225
          end
          object tvEvalNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            HeaderAlignmentHorz = taCenter
            Width = 450
          end
          object tvEvalEvalBy: TcxGridDBColumn
            Caption = 'Eval By'
            DataBinding.FieldName = 'EvalBy'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmEmployees.dsEmployees
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvEvalEvalDate: TcxGridDBColumn
            Caption = 'Eval. Date'
            DataBinding.FieldName = 'EvalDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvEvalNextEvalDate: TcxGridDBColumn
            Caption = 'Next Eval. Date'
            DataBinding.FieldName = 'NextEvalDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvEvalLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvEvalLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 64
          end
        end
        object lvEval: TcxGridLevel
          GridView = tvEval
        end
      end
    end
    object pnlFollowUps: TJvCaptionPanel
      Left = 0
      Top = 751
      Width = 1078
      Height = 185
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Follow Ups'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object grdFollowUp: TcxGrid
        Left = 1
        Top = 24
        Width = 1070
        Height = 154
        Align = alClient
        TabOrder = 0
        object tvFollowUp: TcxGridDBTableView
          DataController.DataSource = dsFollowUp
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          NewItemRow.InfoText = 'Click here to add a Follow Up'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmEmployees.styOdd
          Styles.Header = dmEmployees.styBold
          object tvFollowUpID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFollowUpEmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvFollowUpFollowUpDate: TcxGridDBColumn
            Caption = 'FollowUp Date'
            DataBinding.FieldName = 'FollowUpDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvFollowUpNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            HeaderAlignmentHorz = taCenter
            Width = 810
          end
          object tvFollowUpLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvFollowUpLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
        end
        object lvFollowUp: TcxGridLevel
          GridView = tvFollowUp
        end
      end
    end
    object pnlEmployeeInfo: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 1078
      Height = 425
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Employee Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 67
        Top = 29
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Badge #'
      end
      object Label2: TLabel
        Left = 57
        Top = 54
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'First Name'
      end
      object Label3: TLabel
        Left = 58
        Top = 79
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Last Name'
      end
      object Label5: TLabel
        Left = 80
        Top = 279
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Notes'
      end
      object Label6: TLabel
        Left = 451
        Top = 279
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Hired Date'
      end
      object Label7: TLabel
        Left = 447
        Top = 327
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = 'Re-hireable'
      end
      object Label8: TLabel
        Left = 238
        Top = 54
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Middle'
      end
      object Label9: TLabel
        Left = 460
        Top = 104
        Width = 42
        Height = 13
        Alignment = taRightJustify
        Caption = 'Manager'
      end
      object Label10: TLabel
        Left = 462
        Top = 129
        Width = 40
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Title'
      end
      object Label11: TLabel
        Left = 424
        Top = 79
        Width = 78
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sub Department'
      end
      object Label15: TLabel
        Left = 40
        Top = 204
        Width = 68
        Height = 13
        Alignment = taRightJustify
        Caption = 'Personal Email'
      end
      object Label16: TLabel
        Left = 56
        Top = 154
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Work Email'
      end
      object Label17: TLabel
        Left = 34
        Top = 229
        Width = 74
        Height = 13
        Alignment = taRightJustify
        Caption = 'Personal Phone'
      end
      object Label18: TLabel
        Left = 50
        Top = 179
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'Work Phone'
      end
      object Label19: TLabel
        Left = 439
        Top = 350
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = 'Rehired Date'
      end
      object Label20: TLabel
        Left = 73
        Top = 254
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Gender'
      end
      object Label21: TLabel
        Left = 473
        Top = 179
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Office'
      end
      object Label13: TLabel
        Left = 427
        Top = 204
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'EEOC Job Class'
      end
      object Label14: TLabel
        Left = 478
        Top = 229
        Width = 24
        Height = 13
        Alignment = taRightJustify
        Caption = 'FLSA'
      end
      object Label22: TLabel
        Left = 447
        Top = 154
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = 'Work Cate.'
      end
      object Label12: TLabel
        Left = 473
        Top = 29
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Group'
      end
      object Label25: TLabel
        Left = 414
        Top = 304
        Width = 88
        Height = 13
        Alignment = taRightJustify
        Caption = 'Adjust. Start Date'
      end
      object Label26: TLabel
        Left = 9
        Top = 129
        Width = 99
        Height = 13
        Alignment = taRightJustify
        Caption = 'Preferred Last Name'
        WordWrap = True
      end
      object Label27: TLabel
        Left = 8
        Top = 104
        Width = 100
        Height = 13
        Alignment = taRightJustify
        Caption = 'Preferred First Name'
        WordWrap = True
      end
      object Label28: TLabel
        Left = 440
        Top = 374
        Width = 62
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bell Schedule'
      end
      object Label29: TLabel
        Left = 696
        Top = 226
        Width = 120
        Height = 13
        Alignment = taRightJustify
        Caption = 'Auto Insurance Required'
      end
      object Label30: TLabel
        Left = 848
        Top = 226
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Expires'
      end
      object Label31: TLabel
        Left = 754
        Top = 251
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Auto License'
      end
      object Label32: TLabel
        Left = 848
        Top = 251
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Expires'
      end
      object Label33: TLabel
        Left = 756
        Top = 281
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'On Leave'
      end
      object Label34: TLabel
        Left = 417
        Top = 254
        Width = 85
        Height = 13
        Alignment = taRightJustify
        Caption = 'Target Start Date'
      end
      object Label35: TLabel
        Left = 445
        Top = 54
        Width = 57
        Height = 13
        Alignment = taRightJustify
        Caption = 'Department'
      end
      object Label36: TLabel
        Left = 404
        Top = 395
        Width = 98
        Height = 13
        Alignment = taRightJustify
        Caption = 'Years with Company'
      end
      object Label37: TLabel
        Left = 565
        Top = 395
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Milestone'
      end
      object Label38: TLabel
        Left = 50
        Top = 376
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'Referred By'
      end
      object btnAssignPhoto: TButton
        Left = 786
        Top = 148
        Width = 55
        Height = 25
        Hint = 'Find Photo'
        ImageAlignment = iaCenter
        ImageIndex = 3
        Images = dmEmployees.cxImages
        ParentShowHint = False
        ShowHint = True
        TabOrder = 30
        OnClick = btnAssignPhotoClick
      end
      object btnClearPhoto: TButton
        Left = 868
        Top = 148
        Width = 55
        Height = 25
        Hint = 'Clear Photo'
        ImageAlignment = iaCenter
        ImageIndex = 2
        Images = dmEmployees.cxImages
        ParentShowHint = False
        ShowHint = True
        TabOrder = 31
        OnClick = btnClearPhotoClick
      end
      object edtFirstName: TcxDBTextEdit
        Left = 114
        Top = 51
        DataBinding.DataField = 'FirstName'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 118
      end
      object edtMiddleName: TcxDBTextEdit
        Left = 274
        Top = 51
        DataBinding.DataField = 'MiddleName'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 90
      end
      object edtLastName: TcxDBTextEdit
        Left = 114
        Top = 76
        DataBinding.DataField = 'LastName'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 250
      end
      object edtHireDate: TcxDBDateEdit
        Left = 508
        Top = 276
        DataBinding.DataField = 'HireDate'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 21
        Width = 90
      end
      object edtRehireable: TcxDBCheckBox
        Left = 508
        Top = 326
        DataBinding.DataField = 'Rehireable'
        DataBinding.DataSource = dsEmployee
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 23
      end
      object mNotes: TcxDBMemo
        Left = 114
        Top = 276
        Hint = 'Double click to open larger Notes Editor'
        DataBinding.DataField = 'Notes'
        DataBinding.DataSource = dsEmployee
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = True
        TabOrder = 11
        OnDblClick = mNotesDblClick
        Height = 91
        Width = 250
      end
      object cbManagerID: TcxDBLookupComboBox
        Left = 508
        Top = 101
        DataBinding.DataField = 'ManagerID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsDeptEmployees
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        TabOrder = 14
        Width = 250
      end
      object cbJobTitleID: TcxDBLookupComboBox
        Left = 508
        Top = 126
        DataBinding.DataField = 'JobTitleID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FriendlyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsJobTitles
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        TabOrder = 15
        OnEnter = cbJobTitleIDEnter
        Width = 250
      end
      object edtBadgeNumber: TcxDBCurrencyEdit
        Left = 114
        Top = 26
        DataBinding.DataField = 'BadgeNumber'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '000000'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = edtBadgeNumberExit
        Width = 118
      end
      object edtEmployeePhoto: TcxImage
        Left = 786
        Top = 26
        TabOrder = 29
        OnDblClick = edtEmployeePhotoDblClick
        Height = 114
        Width = 137
      end
      object edtPersonalEmail: TcxDBTextEdit
        Left = 114
        Top = 201
        DataBinding.DataField = 'PersonalEmail'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 8
        Width = 250
      end
      object edtWorkEmail: TcxDBTextEdit
        Left = 114
        Top = 151
        DataBinding.DataField = 'WorkEmail'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 6
        Width = 250
      end
      object edtPersonalPhone: TcxDBTextEdit
        Left = 114
        Top = 226
        DataBinding.DataField = 'PersonalPhone'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 9
        Width = 250
      end
      object edtWorkPhone: TcxDBTextEdit
        Left = 114
        Top = 176
        DataBinding.DataField = 'WorkPhone'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 7
        Width = 250
      end
      object edtRehireDate: TcxDBDateEdit
        Left = 508
        Top = 347
        DataBinding.DataField = 'RehireDate'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 24
        OnEnter = edtHireDateEnter
        Width = 90
      end
      object cbGender: TcxDBComboBox
        Left = 114
        Top = 251
        DataBinding.DataField = 'Gender'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Not Specified'
          'Male'
          'Female')
        TabOrder = 10
        Width = 121
      end
      object cbLocationID: TcxDBLookupComboBox
        Left = 508
        Top = 176
        DataBinding.DataField = 'LocationID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FriendlyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsLocations
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        TabOrder = 17
        Width = 250
      end
      object cbEEOC: TcxDBLookupComboBox
        Left = 508
        Top = 201
        DataBinding.DataField = 'EEOCJobClassificationID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FriendlyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsEEOC
        TabOrder = 18
        Width = 250
      end
      object cbFLSA: TcxDBComboBox
        Left = 508
        Top = 226
        DataBinding.DataField = 'FLSA'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          ''
          'E'
          'N')
        TabOrder = 19
        Width = 121
      end
      object cbWorkerCategoryID: TcxDBLookupComboBox
        Left = 508
        Top = 151
        DataBinding.DataField = 'WorkerCategoryID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FriendlyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsWorkerCategories
        TabOrder = 16
        Width = 250
      end
      object cbMainDepartmentID: TcxDBLookupComboBox
        Left = 508
        Top = 26
        DataBinding.DataField = 'MainDepartmentID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsMainDepartments
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        TabOrder = 13
        OnEnter = cbDepartmentIDEnter
        Width = 250
      end
      object edtAdjustedStartDate: TcxDBDateEdit
        Left = 508
        Top = 301
        DataBinding.DataField = 'AdjustedStartDate'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 22
        Width = 90
      end
      object gbTermination: TGroupBox
        Left = 739
        Top = 303
        Width = 313
        Height = 111
        Caption = 'Termination '
        TabOrder = 32
        object Label4: TLabel
          Left = 42
          Top = 16
          Width = 23
          Height = 13
          Alignment = taRightJustify
          Caption = 'Date'
        end
        object Label24: TLabel
          Left = 30
          Top = 41
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label23: TLabel
          Left = 15
          Top = 66
          Width = 50
          Height = 13
          Alignment = taRightJustify
          Caption = 'Comments'
          WordWrap = True
        end
        object edtTerminationDate: TcxDBDateEdit
          Left = 71
          Top = 13
          DataBinding.DataField = 'TerminationDate'
          DataBinding.DataSource = dsEmployee
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          TabOrder = 0
          OnEnter = edtHireDateEnter
          Width = 90
        end
        object cbTermReason: TcxDBLookupComboBox
          Left = 71
          Top = 38
          DataBinding.DataField = 'TerminationReasonID'
          DataBinding.DataSource = dsEmployee
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmEmployees.dsTermReason
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 130
        end
        object mTerminationReason: TcxDBMemo
          Left = 71
          Top = 63
          DataBinding.DataField = 'TerminationReason'
          DataBinding.DataSource = dsEmployee
          Enabled = False
          Properties.ScrollBars = ssVertical
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Height = 42
          Width = 226
        end
        object Button1: TButton
          Left = 175
          Top = 13
          Width = 122
          Height = 21
          Caption = 'Helpdesk Term. Ticket'
          TabOrder = 3
          OnClick = Button1Click
        end
      end
      object btnPoints: TButton
        Left = 937
        Top = 87
        Width = 130
        Height = 25
        Caption = 'Points (0)'
        TabOrder = 35
        OnClick = btnPointsClick
      end
      object btnVerbals: TButton
        Left = 937
        Top = 56
        Width = 130
        Height = 25
        Caption = 'Progressive Discipline (0)'
        TabOrder = 34
        OnClick = btnVerbalsClick
      end
      object edtPreferredFirstName: TcxDBTextEdit
        Left = 114
        Top = 101
        DataBinding.DataField = 'PreferredFirstName'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 250
      end
      object btnNotices: TButton
        Left = 937
        Top = 117
        Width = 130
        Height = 25
        Caption = 'Notices (0)'
        TabOrder = 36
        OnClick = btnPointsClick
      end
      object edtPreferredLastName: TcxDBTextEdit
        Left = 114
        Top = 126
        DataBinding.DataField = 'PreferredLastName'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 250
      end
      object edtBellSchedule: TcxDBCheckBox
        Left = 508
        Top = 372
        DataBinding.DataField = 'BellSchedule'
        DataBinding.DataSource = dsEmployee
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 25
      end
      object btnPremiumPay: TButton
        Left = 937
        Top = 26
        Width = 130
        Height = 25
        Caption = 'Premium Pay (0)'
        TabOrder = 33
        OnClick = btnPremiumPayClick
      end
      object edtAutoInsuranceRequired: TcxDBCheckBox
        Left = 822
        Top = 224
        DataBinding.DataField = 'AutoInsuranceRequired'
        DataBinding.DataSource = dsEmployee
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 26
      end
      object edtAutoInsuranceExpireDate: TcxDBDateEdit
        Left = 889
        Top = 223
        DataBinding.DataField = 'AutoInsuranceExpireDate'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 27
        OnEnter = edtAutoInsuranceExpireDateEnter
        Width = 90
      end
      object btnPhoneList: TButton
        Left = 937
        Top = 148
        Width = 130
        Height = 25
        Caption = 'Add to Phone List (0)'
        TabOrder = 37
        OnClick = btnPhoneListClick
      end
      object edtAutoLicenseExpireDate: TcxDBDateEdit
        Left = 889
        Top = 248
        DataBinding.DataField = 'AutoLicenseExpireDate'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 28
        OnEnter = edtAutoLicenseExpireDateEnter
        Width = 90
      end
      object Button2: TButton
        Left = 910
        Top = 276
        Width = 89
        Height = 25
        Caption = 'On Leave Dates'
        TabOrder = 38
        OnClick = Button2Click
      end
      object edtOnLeaveDate: TcxDBDateEdit
        Left = 808
        Top = 278
        DataBinding.DataField = 'OnLeaveDate'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 39
        Width = 90
      end
      object edtTargetStartDate: TcxDBDateEdit
        Left = 508
        Top = 251
        DataBinding.DataField = 'TargetStartDate'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 20
        Width = 90
      end
      object edtYearsWithP: TcxDBCurrencyEdit
        Left = 508
        Top = 392
        DataBinding.DataField = 'YearsWithP'
        DataBinding.DataSource = dsMileStones
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.0;(,0.0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 40
        Width = 45
      end
      object edtMilestone: TcxDBTextEdit
        Left = 616
        Top = 392
        DataBinding.DataField = 'Milestone'
        DataBinding.DataSource = dsMileStones
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 41
        Width = 81
      end
      object edtDepartment: TcxDBTextEdit
        Left = 508
        Top = 51
        DataBinding.DataField = 'Department'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 42
        Width = 250
      end
      object edtSubDepartment: TcxDBTextEdit
        Left = 508
        Top = 76
        DataBinding.DataField = 'SubDepartment'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 43
        Width = 250
      end
      object cbRefferedByID: TcxDBLookupComboBox
        Left = 114
        Top = 373
        DataBinding.DataField = 'RefferedByID'
        DataBinding.DataSource = dsEmployee
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmEmployees.dsRefferedBy
        TabOrder = 12
        Width = 250
      end
    end
    object pnlVerbals: TJvCaptionPanel
      Left = 0
      Top = 606
      Width = 1078
      Height = 145
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Progressive Discipline'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdVerbals: TcxGrid
        Left = 1
        Top = 24
        Width = 1070
        Height = 114
        Hint = 'Double Click to add Warnings'
        Align = alClient
        TabOrder = 0
        object tvVerbals: TcxGridDBTableView
          OnDblClick = tvVerbalsDblClick
          OnEditing = tvEvalEditing
          DataController.DataSource = dsVerbals
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          NewItemRow.InfoText = 'Double Click here to add a Warning'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmEmployees.styOdd
          Styles.Header = dmEmployees.styBold
          object tvVerbalsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvVerbalsEmployeeID: TcxGridDBColumn
            Caption = 'Emp. ID'
            DataBinding.FieldName = 'EmployeeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvVerbalsNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            HeaderAlignmentHorz = taCenter
            Width = 475
          end
          object tvVerbalsIssuedBy: TcxGridDBColumn
            Caption = 'Issued By'
            DataBinding.FieldName = 'IssuedBy'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmEmployees.dsEmployees
            HeaderAlignmentHorz = taCenter
            Width = 115
          end
          object tvVerbalsIssuedDate: TcxGridDBColumn
            Caption = 'Issued Date'
            DataBinding.FieldName = 'IssuedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object tvVerbalsExpireDate: TcxGridDBColumn
            Caption = 'Expire Date'
            DataBinding.FieldName = 'ExpireDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object tvVerbalsLoggedBy: TcxGridDBColumn
            Caption = 'Logged By'
            DataBinding.FieldName = 'LoggedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvVerbalsLoggedDate: TcxGridDBColumn
            Caption = 'Logged Date'
            DataBinding.FieldName = 'LoggedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
        end
        object lvVerbals: TcxGridLevel
          GridView = tvVerbals
        end
      end
    end
  end
  object dsEmployee: TDataSource
    DataSet = datEmployee
    Left = 400
    Top = 21
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acPrint
            Caption = '&Print'
            ImageIndex = 5
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmEmployees.cxImages
    OnUpdate = ActionManager1Update
    Left = 288
    Top = 24
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 0
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
    object acPrint: TAction
      Caption = 'Print'
      Hint = 'Print Page'
      ImageIndex = 5
      OnExecute = acPrintExecute
    end
  end
  object dsEval: TDataSource
    DataSet = datEval
    Left = 56
    Top = 560
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 144
    Top = 888
  end
  object pmEmployeePhoto: TPopupMenu
    Left = 336
    Top = 538
    object ClearPhoto1: TMenuItem
      Caption = 'Clear Photo'
      OnClick = ClearPhoto1Click
    end
    object AssignPhoto1: TMenuItem
      Caption = 'Assign Photo'
      OnClick = AssignPhoto1Click
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Photos|*.jpeg;*.jpg;*.png|All Files|*.*'
    Left = 336
    Top = 474
  end
  object datEval: TFDQuery
    OnNewRecord = datEvalNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM Evaluations'
      'WHERE EmployeeID = :EmployeeID')
    Left = 56
    Top = 514
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datFollowUp: TFDQuery
    OnNewRecord = datFollowUpNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeeFollowUps'
      'WHERE EmployeeID = :EmployeeID')
    Left = 80
    Top = 884
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPhotosPath: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Value'
      'FROM mpcs.dbo.SystemValues'
      'WHERE Name = '#39'EmployeePhotos'#39)
    Left = 184
    Top = 592
  end
  object qryFutureEvals: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS HasFurureEvals '
      'FROM Evaluations '
      'WHERE EmployeeID = :EmployeeID '
      '  AND NextEvalDate >= :TerminationDate')
    Left = 376
    Top = 756
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TERMINATIONDATE'
        ParamType = ptInput
      end>
  end
  object datEmployee: TFDQuery
    AfterOpen = datEmployeeAfterOpen
    AfterInsert = datEmployeeAfterInsert
    BeforePost = datEmployeeBeforePost
    AfterPost = datEmployeeAfterPost
    OnNewRecord = datEmployeeNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT E.*'
      #9',SD.ID'
      #9',G.Description AS GroupName'
      #9',D.Description AS Department'
      #9',SD.FriendlyName AS SubDepartment'
      'FROM Employees E'
      #9'LEFT OUTER JOIN Departments SD ON SD.ID = E.DepartmentID'
      
        #9'LEFT OUTER JOIN IntermediateDepartments D ON D.ID = SD.Intermed' +
        'iateDepartmentID'
      #9'LEFT OUTER JOIN MainDepartments G ON G.ID = SD.MainDepartmentID'
      'WHERE E.ID = :EmployeeID')
    Left = 368
    Top = 20
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdRemoveFutureEvals: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID'
      'DECLARE @TERMDATE DATETIME = :TerminationDate'
      'DECLARE @HASEVALS INT'
      ''
      'SET @HASEVALS = '
      #9'(SELECT COUNT(*) '
      #9' FROM Evaluations '
      #9' WHERE EmployeeID = @EMPLOYEEID '
      #9'  AND NextEvalDate >= @TERMDATE)'
      ''
      'IF @HASEVALS > 0'
      'BEGIN'
      #9'DELETE '
      #9'FROM Evaluations '
      #9'WHERE EmployeeID = @EMPLOYEEID AND NextEvalDate >= @TERMDATE'
      'END')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TERMINATIONDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    Left = 400
    Top = 556
  end
  object cmdCreateEvals: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID'
      'DECLARE @MANAGERID INT = :ManagerID'
      'DECLARE @HIREDATE DATETIME = :HireDate'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @NEXTEVALDATE DATETIME'
      'DECLARE @NOTES VARCHAR(150)'
      'DECLARE @HASEVALS INT'
      ''
      
        'SET @HASEVALS = (SELECT COUNT(*) FROM Evaluations WHERE Employee' +
        'ID = @EMPLOYEEID)'
      ''
      'IF @HASEVALS = 0'
      'BEGIN'
      #9'SELECT '
      #9#9'@NEXTEVALDATE = '
      #9#9#9'(SELECT TOP 1 CalendarDays'
      #9#9#9' FROM mpcs.dbo.Calendar '
      #9#9#9' WHERE CalendarDays <= DATEADD(MM,TimePeriod,@HIREDATE) '
      #9#9#9#9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39
      #9#9#9#9#9#9#9'AND WeekDays = '#39'Friday'#39
      #9#9#9' ORDER BY CalendarDays DESC) '
      #9#9',@NOTES = Description '
      #9'FROM EvaluationTypes WHERE ID = 1'
      ''
      #9'INSERT INTO Evaluations VALUES'
      #9#9'(@EMPLOYEEID'
      #9#9'  ,1'
      #9#9'  ,@NOTES'
      #9#9'  ,@MANAGERID'
      #9#9'  ,GETDATE()'
      #9#9'  ,@NEXTEVALDATE'
      #9#9'  ,@USERID'
      #9#9'  ,GETDATE())'
      ''
      #9'SELECT '
      #9#9'@NEXTEVALDATE = '
      #9#9#9'(SELECT TOP 1 CalendarDays'
      #9#9#9' FROM mpcs.dbo.Calendar '
      #9#9#9' WHERE CalendarDays <= DATEADD(MM,TimePeriod,@HIREDATE) '
      #9#9#9#9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39
      #9#9#9#9#9#9#9'AND WeekDays = '#39'Friday'#39
      #9#9#9' ORDER BY CalendarDays DESC) '
      #9#9',@NOTES = Description '
      #9'FROM EvaluationTypes WHERE ID = 2'
      ''
      #9'INSERT INTO Evaluations VALUES'
      #9#9'(@EMPLOYEEID'
      #9#9'  ,2'
      #9#9'  ,@NOTES'
      #9#9'  ,@MANAGERID'
      #9#9'  ,GETDATE()'
      #9#9'  ,@NEXTEVALDATE'
      #9#9'  ,@USERID'
      #9#9'  ,GETDATE())'
      ''
      #9'SELECT '
      #9#9'@NEXTEVALDATE = '
      #9#9#9'(SELECT TOP 1 CalendarDays'
      #9#9#9' FROM mpcs.dbo.Calendar '
      #9#9#9' WHERE CalendarDays <= DATEADD(MM,TimePeriod,@HIREDATE) '
      #9#9#9#9#9#9#9'AND OfficeWorkdays = '#39'WorkDay'#39
      #9#9#9#9#9#9#9'AND WeekDays = '#39'Friday'#39
      #9#9#9' ORDER BY CalendarDays DESC) '
      #9#9',@NOTES = Description '
      #9'FROM EvaluationTypes WHERE ID = 3'
      ''
      #9'INSERT INTO Evaluations VALUES'
      #9#9'(@EMPLOYEEID'
      #9#9'  ,3'
      #9#9'  ,@NOTES'
      #9#9'  ,@MANAGERID'
      #9#9'  ,GETDATE()'
      #9#9'  ,@NEXTEVALDATE'
      #9#9'  ,@USERID'
      #9#9'  ,GETDATE())'
      'END')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MANAGERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HIREDATE'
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
    Left = 232
    Top = 300
  end
  object qryPoints: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SUM(P.PointValue) AS Points'
      'FROM dbo.EmployeePoints AS EP'
      #9'INNER JOIN dbo.Points AS P ON P.ID = EP.PointID'
      'WHERE (EP.EmployeeID = :EmployeeID)'
      #9'AND (EP.ExpireDate >= GETDATE())')
    Left = 600
    Top = 507
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 12
      end>
  end
  object qryVerbals: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Verbals'
      'FROM dbo.EmployeeVerbals AS EP'
      'WHERE (EmployeeID = :EmployeeID)')
    Left = 680
    Top = 507
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 12
      end>
  end
  object spHelpdeskNewUser: TFDStoredProc
    Connection = dmEmployees.conHR
    StoredProcName = 'HR.dbo.spHelpdeskNewUser'
    Left = 136
    Top = 483
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 3
        Name = '@MANAGER'
        DataType = ftString
        ParamType = ptInput
        Size = 100
      end
      item
        Position = 4
        Name = '@JOBTITLE'
        DataType = ftString
        ParamType = ptInput
        Size = 100
      end
      item
        Position = 5
        Name = '@HIREDATE'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end
      item
        Position = 6
        Name = '@FIRSTNAME'
        DataType = ftString
        ParamType = ptInput
        Size = 100
      end
      item
        Position = 7
        Name = '@LASTNAME'
        DataType = ftString
        ParamType = ptInput
        Size = 100
      end
      item
        Position = 8
        Name = '@DEPT'
        DataType = ftString
        ParamType = ptInput
        Size = 100
      end>
  end
  object datVerbals: TFDQuery
    OnNewRecord = datVerbalsNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeeVerbals'
      'WHERE EmployeeID = :EmployeeID')
    Left = 280
    Top = 674
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsVerbals: TDataSource
    DataSet = datVerbals
    Left = 280
    Top = 720
  end
  object qryNotices: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS Notices'
      'FROM dbo.EmployeeNotices AS EP'
      'WHERE (EmployeeID = :EmployeeID)')
    Left = 528
    Top = 507
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 12
      end>
  end
  object spHelpdeskTermUser: TFDStoredProc
    Connection = dmEmployees.conHR
    StoredProcName = 'HR.dbo.spHelpdeskTerminateUser'
    Left = 264
    Top = 475
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object qryPhoneListCount: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS PhoneListCount'
      'FROM PhoneList'
      'WHERE EmployeeID = :EmployeeID')
    Left = 160
    Top = 322
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 109
      end>
  end
  object qryBadgeFound: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @BADGENUMBER INT = :BadgeNumber'
      ''
      'SELECT FullName AS BadgeFound'
      'FROM Employees'
      'WHERE BadgeNumber = @BADGENUMBER')
    Left = 296
    Top = 330
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1478
      end>
  end
  object qryPremiumPays: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS PremiumPays'
      'FROM dbo.EmployeePremiumPay AS EP'
      'WHERE (EmployeeID = :EmployeeID)')
    Left = 744
    Top = 507
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 12
      end>
  end
  object qryNewEmployeeRequest: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.ID'
      
        #9',CAST(CASE WHEN NER.SubmittedtoManagerDate IS NULL THEN 1 ELSE ' +
        '0 END AS BIT)AS SendToManager'
      'FROM HR.dbo.Employees E'
      
        #9'LEFT OUTER JOIN HR.dbo.NewEmployeeRequests NER ON NER.EmployeeI' +
        'D = E.ID'
      'WHERE E.ID = :EmployeeID AND StatusID = 5')
    Left = 824
    Top = 74
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object cmdNewEmployeeRequest: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'BEGIN TRY'
      
        #9'INSERT INTO HR.dbo.NewEmployeeRequests (EmployeeID, Submittedto' +
        'ManagerDate, SubmittedtoManagerBy)'
      #9'VALUES (@EMPLOYEEID, GETDATE(), @USERID)'
      'END TRY'
      'BEGIN CATCH'
      #9'UPDATE HR.dbo.NewEmployeeRequests'
      
        #9#9'SET SubmittedtoManagerDate = GETDATE(), SubmittedtoManagerBy =' +
        ' @USERID'
      #9'WHERE EmployeeID = @EMPLOYEEID'
      'END CATCH')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 864
    Top = 74
  end
  object spSendEmail: TFDStoredProc
    Connection = dmEmployees.conHR
    StoredProcName = '[IT Assets].dbo.spSendSQLEmail'
    Left = 384
    Top = 80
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
  object spMangerNewHireRequest: TFDStoredProc
    Connection = dmEmployees.conHR
    StoredProcName = 'HR.dbo.spMangerNewHireRequest'
    Left = 824
    Top = 558
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object qryMileStones: TFDQuery
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT EmployeeID'
      #9',YearswithP'
      #9',Milestone'
      'FROM vYearsWithCompany'
      'WHERE EmployeeID = :EmployeeID')
    Left = 656
    Top = 346
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 886
      end>
  end
  object dsMileStones: TDataSource
    DataSet = qryMileStones
    Left = 688
    Top = 346
  end
  object qryPhotoPath: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT [Value] As PhotoPath'
      'FROM mpcs.dbo.SystemValues '
      'WHERE Name = '#39'SeatingChartEmployeePhotos'#39)
    Left = 1010
    Top = 221
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 400
    Top = 184
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Component = pnlPrint
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 300
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 300
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
