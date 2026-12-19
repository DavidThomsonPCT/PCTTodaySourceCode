object frmManagerEmployeeDEF: TfrmManagerEmployeeDEF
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
    Height = 42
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
  object pnlPrint: TPanel
    Left = 0
    Top = 42
    Width = 1078
    Height = 920
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object pnlEvaluations: TJvCaptionPanel
      Left = 0
      Top = 379
      Width = 1078
      Height = 171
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
        Height = 140
        Hint = 'Double Click to add Evaluations'
        Align = alClient
        TabOrder = 0
        object tvEval: TcxGridDBTableView
          OnEditing = tvEvalEditing
          DataController.DataSource = dsEval
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          NewItemRow.InfoText = 'Double Click here to add a Evaluation'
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
          Styles.ContentOdd = dmManagerEmployees.styOddRow
          Styles.Header = dmManagerEmployees.styBold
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
            Properties.DropDownListStyle = lsFixedList
            Properties.GridMode = True
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmManagerEmployees.dsEvalTypes
            HeaderAlignmentHorz = taCenter
            Width = 245
          end
          object tvEvalNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            HeaderAlignmentHorz = taCenter
            Width = 492
          end
          object tvEvalEvalBy: TcxGridDBColumn
            Caption = 'Eval By'
            DataBinding.FieldName = 'EvalBy'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmManagerEmployees.dsManagersList
            Properties.ReadOnly = False
            HeaderAlignmentHorz = taCenter
            Width = 153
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
      Top = 721
      Width = 1078
      Height = 199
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
      TabOrder = 2
      object grdFollowUp: TcxGrid
        Left = 1
        Top = 24
        Width = 1070
        Height = 168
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
          Styles.ContentOdd = dmManagerEmployees.styOddRow
          Styles.Header = dmManagerEmployees.styBold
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
            Width = 164
          end
          object tvFollowUpNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            HeaderAlignmentHorz = taCenter
            Width = 873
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
      Height = 379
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
        Top = 26
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Badge #'
      end
      object Label2: TLabel
        Left = 58
        Top = 52
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'First Name'
      end
      object Label3: TLabel
        Left = 58
        Top = 78
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Last Name'
      end
      object Label5: TLabel
        Left = 80
        Top = 260
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Notes'
      end
      object Label6: TLabel
        Left = 451
        Top = 260
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Hired Date'
      end
      object Label8: TLabel
        Left = 238
        Top = 52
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
        Top = 130
        Width = 40
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Title'
      end
      object Label11: TLabel
        Left = 424
        Top = 78
        Width = 78
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sub Department'
      end
      object Label16: TLabel
        Left = 56
        Top = 156
        Width = 52
        Height = 13
        Alignment = taRightJustify
        Caption = 'Work Email'
      end
      object Label18: TLabel
        Left = 50
        Top = 182
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'Work Phone'
      end
      object Label20: TLabel
        Left = 73
        Top = 234
        Width = 35
        Height = 13
        Alignment = taRightJustify
        Caption = 'Gender'
      end
      object Label21: TLabel
        Left = 473
        Top = 182
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Office'
      end
      object Label13: TLabel
        Left = 427
        Top = 208
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'EEOC Job Class'
      end
      object Label14: TLabel
        Left = 478
        Top = 234
        Width = 24
        Height = 13
        Alignment = taRightJustify
        Caption = 'FLSA'
      end
      object Label22: TLabel
        Left = 447
        Top = 156
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = 'Work Cate.'
      end
      object Label12: TLabel
        Left = 473
        Top = 26
        Width = 29
        Height = 13
        Alignment = taRightJustify
        Caption = 'Group'
      end
      object Label26: TLabel
        Left = 9
        Top = 130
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
      object Label33: TLabel
        Left = 456
        Top = 312
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'On Leave'
      end
      object Label35: TLabel
        Left = 445
        Top = 52
        Width = 57
        Height = 13
        Alignment = taRightJustify
        Caption = 'Department'
      end
      object Label36: TLabel
        Left = 404
        Top = 286
        Width = 98
        Height = 13
        Alignment = taRightJustify
        Caption = 'Years with Company'
      end
      object Label37: TLabel
        Left = 565
        Top = 286
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Milestone'
      end
      object Label38: TLabel
        Left = 50
        Top = 349
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'Referred By'
      end
      object Label4: TLabel
        Left = 34
        Top = 208
        Width = 74
        Height = 13
        Alignment = taRightJustify
        Caption = 'Personal Phone'
      end
      object edtFirstName: TcxDBTextEdit
        Left = 115
        Top = 49
        DataBinding.DataField = 'FirstName'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 118
      end
      object edtMiddleName: TcxDBTextEdit
        Left = 274
        Top = 49
        DataBinding.DataField = 'MiddleName'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 90
      end
      object edtLastName: TcxDBTextEdit
        Left = 114
        Top = 75
        DataBinding.DataField = 'LastName'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 250
      end
      object edtHireDate: TcxDBDateEdit
        Left = 508
        Top = 257
        DataBinding.DataField = 'HireDate'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 18
        Width = 90
      end
      object mNotes: TcxDBMemo
        Left = 114
        Top = 257
        Hint = 'Double click to open larger Notes Editor'
        DataBinding.DataField = 'Notes'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Height = 84
        Width = 250
      end
      object cbManagerID: TcxDBLookupComboBox
        Left = 508
        Top = 101
        DataBinding.DataField = 'ManagerID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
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
        Properties.ListSource = dmManagerEmployees.dsManagersList
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 250
      end
      object cbJobTitleID: TcxDBLookupComboBox
        Left = 508
        Top = 127
        DataBinding.DataField = 'JobTitleID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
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
        Properties.ListSource = dmManagerEmployees.dsJobTitles
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 250
      end
      object edtBadgeNumber: TcxDBCurrencyEdit
        Left = 114
        Top = 23
        DataBinding.DataField = 'BadgeNumber'
        DataBinding.DataSource = dsEmployee
        Enabled = False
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
        TabOrder = 19
        OnDblClick = edtEmployeePhotoDblClick
        Height = 114
        Width = 137
      end
      object edtWorkEmail: TcxDBTextEdit
        Left = 114
        Top = 153
        DataBinding.DataField = 'WorkEmail'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 250
      end
      object edtWorkPhone: TcxDBTextEdit
        Left = 114
        Top = 179
        DataBinding.DataField = 'WorkPhone'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 250
      end
      object cbGender: TcxDBComboBox
        Left = 114
        Top = 231
        DataBinding.DataField = 'Gender'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Not Specified'
          'Male'
          'Female')
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 121
      end
      object cbLocationID: TcxDBLookupComboBox
        Left = 508
        Top = 179
        DataBinding.DataField = 'LocationID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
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
        Properties.ListSource = dmManagerEmployees.dsLocations
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 250
      end
      object cbEEOC: TcxDBLookupComboBox
        Left = 508
        Top = 205
        DataBinding.DataField = 'EEOCJobClassificationID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FriendlyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmManagerEmployees.dsEEOC
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 250
      end
      object cbFLSA: TcxDBComboBox
        Left = 508
        Top = 231
        DataBinding.DataField = 'FLSA'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          ''
          'E'
          'N')
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 121
      end
      object cbWorkerCategoryID: TcxDBLookupComboBox
        Left = 508
        Top = 153
        DataBinding.DataField = 'WorkerCategoryID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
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
        Properties.ListSource = dmManagerEmployees.dsWorkerCategories
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 250
      end
      object cbMainDepartmentID: TcxDBLookupComboBox
        Left = 508
        Top = 23
        DataBinding.DataField = 'MainDepartmentID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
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
        Properties.ListSource = dmManagerEmployees.dsMainDepartments
        Properties.OnChange = edtMainDepartmentIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 250
      end
      object btnPoints: TButton
        Left = 937
        Top = 87
        Width = 130
        Height = 25
        Caption = 'Points (0)'
        TabOrder = 22
        OnClick = btnPointsClick
      end
      object btnVerbals: TButton
        Left = 937
        Top = 56
        Width = 130
        Height = 25
        Caption = 'Progressive Discipline (0)'
        TabOrder = 21
        OnClick = btnVerbalsClick
      end
      object edtPreferredFirstName: TcxDBTextEdit
        Left = 114
        Top = 101
        DataBinding.DataField = 'PreferredFirstName'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 250
      end
      object btnNotices: TButton
        Left = 937
        Top = 117
        Width = 130
        Height = 25
        Caption = 'Notices (0)'
        TabOrder = 23
        OnClick = btnPointsClick
      end
      object edtPreferredLastName: TcxDBTextEdit
        Left = 114
        Top = 127
        DataBinding.DataField = 'PreferredLastName'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 250
      end
      object btnPremiumPay: TButton
        Left = 937
        Top = 26
        Width = 130
        Height = 25
        Caption = 'Premium Pay (0)'
        TabOrder = 20
        OnClick = btnPremiumPayClick
      end
      object edtOnLeaveDate: TcxDBDateEdit
        Left = 508
        Top = 309
        DataBinding.DataField = 'OnLeaveDate'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 24
        Width = 90
      end
      object edtYearsWithP: TcxDBCurrencyEdit
        Left = 508
        Top = 283
        DataBinding.DataField = 'YearsWithP'
        DataBinding.DataSource = dsMileStones
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.0;(,0.0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 25
        Width = 45
      end
      object edtMilestone: TcxDBTextEdit
        Left = 616
        Top = 283
        DataBinding.DataField = 'Milestone'
        DataBinding.DataSource = dsMileStones
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 26
        Width = 81
      end
      object edtDepartment: TcxDBTextEdit
        Left = 508
        Top = 49
        DataBinding.DataField = 'Department'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 27
        Width = 250
      end
      object edtSubDepartment: TcxDBTextEdit
        Left = 508
        Top = 75
        DataBinding.DataField = 'SubDepartment'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 28
        Width = 250
      end
      object cbRefferedByID: TcxDBLookupComboBox
        Left = 114
        Top = 346
        DataBinding.DataField = 'RefferedByID'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 250
      end
      object edtPersonalPhone: TcxDBTextEdit
        Left = 114
        Top = 205
        DataBinding.DataField = 'PersonalPhone'
        DataBinding.DataSource = dsEmployee
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 29
        Width = 250
      end
    end
    object pnlEmployeePerformance: TJvCaptionPanel
      Left = 0
      Top = 550
      Width = 1078
      Height = 171
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Employee Performance Tracking'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = False
      Resizable = False
      TabOrder = 3
      object grdPerformance: TcxGrid
        Left = 1
        Top = 26
        Width = 1070
        Height = 138
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvPerformance: TcxGridDBTableView
          DataController.DataSource = dsPerformance
          DataController.DetailKeyFieldNames = 'ID'
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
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
          Styles.ContentOdd = dmManagerEmployees.styOddRow
          object tvPerformanceID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvPerformanceEmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvPerformanceLogInDate: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'LogInDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 75
          end
          object tvPerformanceLoggedInBy: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedInBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvPerformanceDate: TcxGridDBColumn
            Caption = 'Date'
            DataBinding.FieldName = 'PerformanceDate'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvPerformanceMainCategory: TcxGridDBColumn
            Caption = 'Main Category'
            DataBinding.FieldName = 'MainCategory'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'Main_Category'
            Properties.ListColumns = <
              item
                FieldName = 'Main_Category'
              end>
            HeaderAlignmentHorz = taCenter
            Width = 145
          end
          object tvPerformanceSubCategory: TcxGridDBColumn
            Caption = 'Sub Category'
            DataBinding.FieldName = 'SubCategory'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'Sub_Category'
            Properties.ListColumns = <
              item
                FieldName = 'Sub_Category'
              end>
            HeaderAlignmentHorz = taCenter
            Width = 149
          end
          object tvPerformanceComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 518
          end
        end
        object lvPerformance: TcxGridLevel
          GridView = tvPerformance
        end
      end
    end
  end
  object dsEmployee: TDataSource
    DataSet = datEmployee
    Left = 888
    Top = 261
  end
  object dsEval: TDataSource
    DataSet = qryEval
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
    end
    object AssignPhoto1: TMenuItem
      Caption = 'Assign Photo'
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Photos|*.jpeg;*.jpg;*.png|All Files|*.*'
    Left = 336
    Top = 474
  end
  object qryEval: TFDQuery
    Connection = dmManagerEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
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
        Value = 679
      end>
  end
  object datFollowUp: TFDQuery
    OnNewRecord = datFollowUpNewRecord
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Value'
      'FROM mpcs.dbo.SystemValues'
      'WHERE Name = '#39'EmployeePhotos'#39)
    Left = 184
    Top = 552
  end
  object qryFutureEvals: TFDQuery
    Connection = dmManagerEmployees.conHR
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
    BeforePost = datEmployeeBeforePost
    AfterPost = datEmployeeAfterPost
    OnNewRecord = datEmployeeNewRecord
    Connection = dmManagerEmployees.conHR
    SQL.Strings = (
      'SELECT E.*'
      #9',SD.ID'
      #9',G.Description AS GroupName'
      #9',D.Description AS Department'
      #9',SD.FriendlyName AS SubDepartment'
      
        #9',(SELECT ID FROM mpcs.dbo.Training_Employees WHERE BadgeNumber ' +
        '= E.BadgeNumber) AS mfgEmployeeID '
      'FROM Employees E'
      #9'LEFT OUTER JOIN Departments SD ON SD.ID = E.DepartmentID'
      
        #9'LEFT OUTER JOIN IntermediateDepartments D ON D.ID = SD.Intermed' +
        'iateDepartmentID'
      #9'LEFT OUTER JOIN MainDepartments G ON G.ID = SD.MainDepartmentID'
      'WHERE E.ID = :EmployeeID')
    Left = 856
    Top = 260
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdRemoveFutureEvals: TFDCommand
    Connection = dmManagerEmployees.conHR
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
  object qryPoints: TFDQuery
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
    StoredProcName = 'HR.dbo.spHelpdeskNewUser'
    Left = 136
    Top = 523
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
  object qryNotices: TFDQuery
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
  object qryBadgeFound: TFDQuery
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
    Left = 856
    Top = 74
  end
  object spSendEmail: TFDStoredProc
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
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
    Connection = dmManagerEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT [Value] As PhotoPath'
      'FROM mpcs.dbo.SystemValues '
      'WHERE Name = '#39'SeatingChartEmployeePhotos'#39)
    Left = 842
    Top = 133
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 384
    Top = 144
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
      PrinterPage.Orientation = poLandscape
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
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acPrint
            Caption = '&Print'
            ImageIndex = 7
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmManagerEmployees.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 384
    Top = 16
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 0
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acPrint: TAction
      Caption = 'Print'
      Hint = 'Print Page'
      ImageIndex = 7
      OnExecute = acPrintExecute
    end
  end
  object dsPerformance: TDataSource
    DataSet = datPerformance
    Left = 226
    Top = 680
  end
  object datPerformance: TFDQuery
    OnNewRecord = datPerformanceNewRecord
    Connection = dmManagerEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM mpcs.dbo.ChangeLog_Performance'
      'WHERE EmployeeID = :EmployeeID'
      '')
    Left = 184
    Top = 682
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 679
      end>
  end
end
