inherited frmTrainingMain: TfrmTrainingMain
  Left = 2104
  Top = 53
  Caption = 'Employee Management'
  ClientHeight = 807
  ClientWidth = 1623
  Menu = JvMainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1641
  ExplicitHeight = 868
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 788
    Width = 1623
    ExplicitTop = 788
    ExplicitWidth = 1623
  end
  object grdTracking: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1623
    Height = 723
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    object gvEmployee: TcxGridDBTableView
      OnDblClick = gvEmployeeDblClick
      OnEditing = gvEmployeeEditing
      DataController.DataSource = dmTrainingMain.dsTraining
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvEmployeeLegalLastName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          FieldName = 'LegalLastName'
          Column = gvEmployeeLegalLastName
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new employee'
      OptionsBehavior.DragDropText = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      OnCustomDrawColumnHeader = gvEmployeeCustomDrawColumnHeader
      object gvEmployeeID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvEmployeeEmployeeBadgeNum: TcxGridDBColumn
        Caption = 'Badge #'
        DataBinding.FieldName = 'EmployeeBadgeNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeGroup: TcxGridDBColumn
        Caption = 'Day / Night'
        DataBinding.FieldName = 'Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        SortIndex = 1
        SortOrder = soAscending
        Width = 55
      end
      object gvEmployeeSort: TcxGridDBColumn
        DataBinding.FieldName = 'Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 40
      end
      object gvEmployeeLegalFirstName: TcxGridDBColumn
        Caption = 'First Name (Legal)'
        DataBinding.FieldName = 'LegalFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvEmployeeLegalLastName: TcxGridDBColumn
        Caption = 'Last Name (Legal)'
        DataBinding.FieldName = 'LegalLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvEmployeeContactName: TcxGridDBColumn
        Caption = 'Name (Preferred)'
        DataBinding.FieldName = 'ContactName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvEmployeeMainDept: TcxGridDBColumn
        Caption = 'Main Dept'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvEmployeeSubDept: TcxGridDBColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 230
      end
      object gvEmployeeJobTitle: TcxGridDBColumn
        Caption = 'Job Title'
        DataBinding.FieldName = 'JobTitle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvEmployeeHireDate: TcxGridDBColumn
        Caption = 'Hire Date'
        DataBinding.FieldName = 'HireDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvEmployeeNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow-up'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        OnGetDisplayText = gvEmployeeNextFollowUpGetDisplayText
        HeaderAlignmentHorz = taCenter
        SortIndex = 3
        SortOrder = soAscending
        Width = 75
      end
      object gvEmployeeEvalType: TcxGridDBColumn
        Caption = 'Evaluation Type'
        DataBinding.FieldName = 'EvalType'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvEmployeeStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvEmployeeEvalDate: TcxGridDBColumn
        Caption = 'Next Evaluation'
        DataBinding.FieldName = 'EvalDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvEmployeeEvalStage: TcxGridDBColumn
        Caption = 'Evaluation Stage'
        DataBinding.FieldName = 'EvalStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvEmployeeTermDate: TcxGridDBColumn
        Caption = 'Terminated'
        DataBinding.FieldName = 'TermDate'
        Visible = False
        Width = 65
      end
      object gvEmployeeCommit_Notes: TcxGridDBColumn
        Caption = 'Commitment Notes'
        DataBinding.FieldName = 'Commit_Notes'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        Width = 300
      end
      object gvEmployeePoints: TcxGridDBColumn
        DataBinding.FieldName = 'Points'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeMonthCallIns: TcxGridDBColumn
        Caption = 'Months Call-Ins'
        DataBinding.FieldName = 'MonthCallIns'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeQuarterCallIns: TcxGridDBColumn
        Caption = 'Quarters Call-Ins'
        DataBinding.FieldName = 'QuarterCallIns'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeYearCallIns: TcxGridDBColumn
        Caption = 'Years Call-Ins'
        DataBinding.FieldName = 'YearCallIns'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeMonthErrors: TcxGridDBColumn
        Caption = 'Months Errors'
        DataBinding.FieldName = 'MonthErrors'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeQuarterErrors: TcxGridDBColumn
        Caption = 'Quarters Errors'
        DataBinding.FieldName = 'QuarterErrors'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEmployeeYearErrors: TcxGridDBColumn
        Caption = 'Years Errors'
        DataBinding.FieldName = 'YearErrors'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object gvMilling: TcxGridDBTableView
      OnCellDblClick = gvMillingCellDblClick
      OnEditing = gvMillingEditing
      OnEditKeyDown = gvMillingEditKeyDown
      OnFocusedItemChanged = gvMillingFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsMilling
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting, dcoImmediatePost]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingBeamSaw_380
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingDoweling
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingEdgeBanding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingGreenBrown_BookCutting
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingPointToPoint
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0'
          Kind = skCount
          Column = gvMillingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingDrawerDowelDado
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingStacking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingBeamSawStockParts
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingEdgeBandStockParts
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMillingcTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingBeamSaw_380
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingDoweling
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingEdgeBanding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingGreenBrown_BookCutting
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingPointToPoint
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = '0'
          Kind = skCount
          Column = gvMillingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingDrawerDowelDado
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingStacking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingBeamSawStockParts
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingEdgeBandStockParts
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMillingcTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvMillingID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMillingEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMillingGroup: TcxGridDBColumn
        DataBinding.FieldName = 'Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMillingTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 110
      end
      object gvMillingTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMillingcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 64
      end
      object gvMillingcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvMillingBeamSaw_380: TcxGridDBColumn
        Caption = '01 - Beam Saw'
        DataBinding.FieldName = 'BeamSaw_380'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingBeamSawStockParts: TcxGridDBColumn
        Caption = '01 - Beam Saw Stock Parts'
        DataBinding.FieldName = 'BeamSawStockParts'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingEdgeBanding: TcxGridDBColumn
        Caption = '02 - Edgebander'
        DataBinding.FieldName = 'EdgeBanding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingEdgeBandStockParts: TcxGridDBColumn
        Caption = '02 - Edge Band Stock Parts'
        DataBinding.FieldName = 'EdgeBandStockParts'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingGreenBrown_BookCutting: TcxGridDBColumn
        Caption = '03 - Cut Off Saw'
        DataBinding.FieldName = 'GreenBrown_BookCutting'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingDrawerDowelDado: TcxGridDBColumn
        Caption = '04 - Drawer Dowel/Dado'
        DataBinding.FieldName = 'DrawerDowelDado'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingPointToPoint: TcxGridDBColumn
        Caption = '05 - CNC'
        DataBinding.FieldName = 'PointToPoint'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingDoweling: TcxGridDBColumn
        Caption = '06 - Cab Dowel/Dado'
        DataBinding.FieldName = 'Doweling'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingStacking: TcxGridDBColumn
        Caption = '07 - Stacking'
        DataBinding.FieldName = 'Stacking'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvMillingOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMillingNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMillingSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMillingEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvMillingOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvMillingComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvEng: TcxGridDBTableView
      OnCellDblClick = gvEngCellDblClick
      OnEditing = gvEngEditing
      OnEditKeyDown = gvEngEditKeyDown
      OnFocusedItemChanged = gvEngFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsEng
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvEngTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngDoorOrders
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngJobCheck
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngJobPrep
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngJobReview
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngCustomJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngFramelessJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngProdJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvEngcTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvEngTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngDoorOrders
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngJobCheck
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngJobPrep
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngJobReview
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngCustomJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngFramelessJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngProdJobEng
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvEngcTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvEngID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvEngEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvEngTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvEngTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvEngcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 64
      end
      object gvEngcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvEngDoorOrders: TcxGridDBColumn
        Caption = '01 - Door Ordering'
        DataBinding.FieldName = 'DoorOrders'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngJobPrep: TcxGridDBColumn
        Caption = '02 - Prep Engineering'
        DataBinding.FieldName = 'JobPrep'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngJobEng: TcxGridDBColumn
        Caption = 'Job Engineering'
        DataBinding.FieldName = 'JobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvEngProdJobEng: TcxGridDBColumn
        Caption = '03 - Cab Engineering'
        DataBinding.FieldName = 'ProdJobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngFramelessJobEng: TcxGridDBColumn
        Caption = '05 - Red Engineering'
        DataBinding.FieldName = 'FramelessJobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngCustomJobEng: TcxGridDBColumn
        Caption = '04 - BBG Engineering'
        DataBinding.FieldName = 'CustomJobEng'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngJobCheck: TcxGridDBColumn
        Caption = '06 - Optimization'
        DataBinding.FieldName = 'JobCheck'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngJobReview: TcxGridDBColumn
        Caption = '07 - Scheduling'
        DataBinding.FieldName = 'JobReview'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvEngOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvEngNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvEngSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvEngEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvEngOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvEngComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvTraining: TcxGridDBBandedTableView
      OnDblClick = gvTrainingDblClick
      OnEditing = gvEmployeeEditing
      DataController.DataSource = dmTrainingMain.dsTraining2
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvTrainingContactName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvTrainingContactName
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new employee'
      OptionsBehavior.DragDropText = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      OnCustomDrawColumnHeader = gvEmployeeCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Employee Information'
        end
        item
          Caption = '2013 Attendance'
        end
        item
          Caption = 'Current Department'
        end
        item
          Caption = 'Task in Training'
        end>
      object gvTrainingID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvTrainingContactName: TcxGridDBBandedColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'ContactName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvTrainingLegalLastName: TcxGridDBBandedColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'LegalLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvTrainingYears_Company: TcxGridDBBandedColumn
        Caption = 'Years w/ PCT'
        DataBinding.FieldName = 'Days_Company'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvTrainingWage_Group: TcxGridDBBandedColumn
        Caption = 'Wage Group'
        DataBinding.FieldName = 'Wage_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvTrainingAbsence: TcxGridDBBandedColumn
        Caption = 'Absences'
        DataBinding.FieldName = 'Absence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvTrainingTardies: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Tardies'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvTrainingMainDept: TcxGridDBBandedColumn
        Caption = 'Main Dept'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvTrainingSubDept: TcxGridDBBandedColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvTrainingMonths_Dept: TcxGridDBBandedColumn
        Caption = 'Months in'
        DataBinding.FieldName = 'Days_Dept'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        OnGetDisplayText = gvTrainingMonths_DeptGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvTrainingJobTitle: TcxGridDBBandedColumn
        Caption = 'Job Title'
        DataBinding.FieldName = 'JobTitle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvTrainingTraining_For_Dept: TcxGridDBBandedColumn
        Caption = 'Dept Training for'
        DataBinding.FieldName = 'Training_For_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvTrainingTraining_Task: TcxGridDBBandedColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'Training_Task'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvTrainingTraining_Start: TcxGridDBBandedColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'Training_Start'
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvTrainingTotal_ActualHrs: TcxGridDBBandedColumn
        Caption = 'Actual Hrs'
        DataBinding.FieldName = 'Total_ActualHrs'
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvTrainingTotal_InstrHrs: TcxGridDBBandedColumn
        Caption = 'Instruction Hrs'
        DataBinding.FieldName = 'Total_InstrHrs'
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvTrainingSkill_Level: TcxGridDBBandedColumn
        Caption = 'Current Task Level'
        DataBinding.FieldName = 'Task_Level'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvTrainingSkill_Status: TcxGridDBBandedColumn
        Caption = 'Training Status'
        DataBinding.FieldName = 'Skill_Status'
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
    end
    object gvFaceFrame: TcxGridDBTableView
      OnCellDblClick = gvFaceFrameCellDblClick
      OnEditing = gvFaceFrameEditing
      OnEditKeyDown = gvFaceFrameEditKeyDown
      OnFocusedItemChanged = gvFaceFrameFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsFaceFrame
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvFaceFrameTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameBeadedOpenings
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFramePanelFrames
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameRaisedPanels
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameShakerPanels
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFramecTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameFlutesCorbels
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFrameMiscTasks
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFaceFramecTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvFaceFrameTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameBeadedOpenings
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameFFAssembly
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameFlutesCorbels
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFramePanelFrames
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameRaisedPanels
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameShakerPanels
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFramecTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameCutAndKit
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFrameMiscTasks
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFaceFramecTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvFaceFrameID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFaceFrameEmpID: TcxGridDBColumn
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvFaceFrameTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxComboBoxProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvFaceFrameTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFaceFramecTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 95
      end
      object gvFaceFramecTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvFaceFrameCutAndKit: TcxGridDBColumn
        Caption = '01 - Cut & Kit'
        DataBinding.FieldName = 'CutAndKit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameFFAssembly: TcxGridDBColumn
        Caption = '02 - Assembly'
        DataBinding.FieldName = 'FFAssembly'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameMiscTasks: TcxGridDBColumn
        Caption = '03 - Misc Task'
        DataBinding.FieldName = 'MiscTasks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameShakerPanels: TcxGridDBColumn
        Caption = '03 - Misc Shaker Panels'
        DataBinding.FieldName = 'ShakerPanels'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object gvFaceFrameBeadedOpenings: TcxGridDBColumn
        Caption = '03 - Misc Beaded Openings'
        DataBinding.FieldName = 'BeadedOpenings'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object gvFaceFrameRaisedPanels: TcxGridDBColumn
        Caption = '03 - Misc  Raised Panels'
        DataBinding.FieldName = 'RaisedPanels'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object gvFaceFramePanelFrames: TcxGridDBColumn
        Caption = '03 - Misc  Panel Frames'
        DataBinding.FieldName = 'PanelFrames'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object gvFaceFrameFlutesCorbels: TcxGridDBColumn
        Caption = '03 - Misc Flutes, Corbels, Pullout Faces'
        DataBinding.FieldName = 'FlutesCorbels'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 95
      end
      object gvFaceFrameOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvFaceFrameOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvFaceFrameComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvNailing: TcxGridDBTableView
      OnCellDblClick = gvNailingCellDblClick
      OnEditing = gvNailingEditing
      OnEditKeyDown = gvNailingEditKeyDown
      OnFocusedItemChanged = gvNailingFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsNailing
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Position = spFooter
          Column = gvNailingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingNailingCabinet
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingNailingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingStacking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingNailingFrameless
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingStacking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingCustomItemsNailing
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingcTotalWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvNailingNailingIsland
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Column = gvNailingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingNailingCabinet
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingNailingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingStacking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingNailingFrameless
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingCustomItemsNailing
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingcTotalWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvNailingNailingIsland
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvNailingID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvNailingEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvNailingTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvNailingTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvNailingcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 80
      end
      object gvNailingcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvNailingStacking: TcxGridDBColumn
        Caption = '01 - Stacking'
        DataBinding.FieldName = 'Stacking'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingNailingCabinet: TcxGridDBColumn
        Caption = '02 - Cabinet Nailing'
        DataBinding.FieldName = 'NailingCabinet'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingCustomItemsNailing: TcxGridDBColumn
        Caption = '05 - Custom Items Nailing'
        DataBinding.FieldName = 'CustomItemsNailing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingNailingIsland: TcxGridDBColumn
        Caption = 'Island'
        DataBinding.FieldName = 'NailingIsland'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingNailingFrameless: TcxGridDBColumn
        Caption = 'Frameless Nailing'
        DataBinding.FieldName = 'NailingFrameless'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvNailingNailingOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvNailingOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvNailingComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvLineSanding: TcxGridDBTableView
      OnCellDblClick = gvLineSandingCellDblClick
      OnEditing = gvLineSandingEditing
      OnFocusedItemChanged = gvLineSandingFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsLineSanding
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Position = spFooter
          Column = gvLineSandingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingPanelInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingSanding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingSandingQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvLineSandingcTotalHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0'
          Kind = skCount
          Column = gvLineSandingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingPanelInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingSanding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingSandingQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvLineSandingcTotalHours
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.HeaderHeight = 32
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvLineSandingID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00 Hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLineSandingEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvLineSandingTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object gvLineSandingTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00 Hrs'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvLineSandingTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvLineSandingTotalHoursStylesGetContentStyle
        Width = 87
      end
      object gvLineSandingcTotalHours: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingSanding: TcxGridDBColumn
        Caption = '03 - Sanding'
        DataBinding.FieldName = 'Sanding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingPanelInstall: TcxGridDBColumn
        Caption = '04 - Panel Ends'
        DataBinding.FieldName = 'PanelInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingSandingQA: TcxGridDBColumn
        Caption = '06 - Base & QA Complete'
        DataBinding.FieldName = 'SandingQA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvLineSandingOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object gvLineSandingComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvCDR: TcxGridDBTableView
      OnCellDblClick = gvCDRCellDblClick
      OnEditing = gvCDREditing
      OnEditKeyDown = gvCDREditKeyDown
      OnFocusedItemChanged = gvCDRFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsCDR
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvCDRTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRCustomItems
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRSandingCustomItems
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDROther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDROvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRLevel2
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRLevel3
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvCDRcTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvCDRTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRCustomItems
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRSandingCustomItems
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDROther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDROvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRLevel2
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRLevel3
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvCDRcTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvCDRID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCDREmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvCDRTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 120
      end
      object gvCDRTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvCDRcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        Properties.ReadOnly = True
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 65
      end
      object gvCDRcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvCDRCustomItems: TcxGridDBColumn
        Caption = 'Level 1'
        DataBinding.FieldName = 'CustomItems'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvCDRLevel2: TcxGridDBColumn
        DataBinding.FieldName = 'Level2'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvCDRLevel3: TcxGridDBColumn
        DataBinding.FieldName = 'Level3'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvCDRSandingCustomItems: TcxGridDBColumn
        Caption = 'Sanding Custom Items'
        DataBinding.FieldName = 'SandingCustomItems'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvCDROther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvCDRNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvCDRSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvCDREmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvCDROvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvCDRComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvFinalAssembly: TcxGridDBTableView
      OnEditing = gvFinalAssemblyEditing
      OnFocusedItemChanged = gvFinalAssemblyFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsFinalAssembly
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvFinalAssemblyTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyDrawerBox
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyDrawerInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyDrawerFaceSlide
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyEuroBox
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyFinalInspection
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyShelfDoorInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblySpecialHardware
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyDovetailDrawer
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblySafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinalAssemblyOvertime
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvFinalAssemblyTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyDrawerBox
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyDrawerFaceSlide
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyDrawerInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyEuroBox
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyFinalInspection
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyShelfDoorInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblySpecialHardware
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyDovetailDrawer
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblySafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAssemblyOvertime
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvFinalAssemblyID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvFinalAssemblyTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'TotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyDovetailDrawer: TcxGridDBColumn
        Caption = '01 - Dovetail Drawer Receiving'
        DataBinding.FieldName = 'DovetailDrawer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyDrawerBox: TcxGridDBColumn
        Caption = '02 - Drawer Box Assembly'
        DataBinding.FieldName = 'DrawerBox'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyDrawerFaceSlide: TcxGridDBColumn
        Caption = '03 - Drawer Face & Slide Assembly'
        DataBinding.FieldName = 'DrawerFaceSlide'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyDrawerInstall: TcxGridDBColumn
        Caption = 'Drawer Install'
        DataBinding.FieldName = 'DrawerInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyShelfDoorInstall: TcxGridDBColumn
        Caption = 'Shelf & Door Install'
        DataBinding.FieldName = 'ShelfDoorInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblySpecialHardware: TcxGridDBColumn
        Caption = '06 - Special Hardware'
        DataBinding.FieldName = 'SpecialHardware'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyFinalInspection: TcxGridDBColumn
        Caption = '07 - Final Inspection'
        DataBinding.FieldName = 'FinalInspection'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyEuroBox: TcxGridDBColumn
        Caption = '04 - Euro Box Assembly'
        DataBinding.FieldName = 'EuroBox'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblySafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00;(0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyEmpDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvFinalAssemblyOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinalAssemblyComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvFinalAssemblyColumn1: TcxGridDBColumn
      end
    end
    object gvMolding: TcxGridDBTableView
      OnCellDblClick = gvMoldingCellDblClick
      OnEditing = gvMoldingEditing
      OnEditKeyDown = gvMoldingEditKeyDown
      OnFocusedItemChanged = gvMoldingFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsMolding
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvMoldingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingFeedGangRip
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingFeedMolding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingPullMolding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingSetupMolder
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingTailingGangRip
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingTooling
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvMoldingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingcTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvMoldingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingFeedGangRip
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingFeedMolding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingPullMolding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingSetupMolder
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingTailingGangRip
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingTooling
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvMoldingcTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvMoldingID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMoldingEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMoldingTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvMoldingTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMoldingcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 95
      end
      object gvMoldingcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvMoldingFeedGangRip: TcxGridDBColumn
        Caption = 'Feed Gang Rip'
        DataBinding.FieldName = 'FeedGangRip'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingTailingGangRip: TcxGridDBColumn
        Caption = 'Tailing Gang Rip'
        DataBinding.FieldName = 'TailingGangRip'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingFeedMolding: TcxGridDBColumn
        Caption = 'Feed Molding'
        DataBinding.FieldName = 'FeedMolding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingPullMolding: TcxGridDBColumn
        Caption = 'Pull Molding'
        DataBinding.FieldName = 'PullMolding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingTooling: TcxGridDBColumn
        DataBinding.FieldName = 'Tooling'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingSetupMolder: TcxGridDBColumn
        Caption = 'Setup Molder'
        DataBinding.FieldName = 'SetupMolder'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingEmpDepartment: TcxGridDBColumn
        Caption = ' Emp dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvMoldingOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMoldingComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvFinishing: TcxGridDBTableView
      OnCellDblClick = gvFinishingCellDblClick
      OnEditing = gvFinishingEditing
      OnEditKeyDown = gvFinishingEditKeyDown
      OnFocusedItemChanged = gvFinishingFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsFinishing
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvFinishingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingCabinetCleaning
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingCabinetMasking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingCabinetQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingClearTonerSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingDoorQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingFinishTouchup
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingGlazing
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingLoadingTowline
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingMoldingQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingPaintSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingSandingStainWiping
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingSealerPrimerSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingStainSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingUnloadingTowline
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvFinishingcTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvFinishingTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingCabinetCleaning
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingCabinetMasking
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingCabinetQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingClearTonerSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingDoorQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingFinishTouchup
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingGlazing
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingLoadingTowline
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingMoldingQA
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingPaintSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingSandingStainWiping
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingSealerPrimerSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingStainSpray
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingUnloadingTowline
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinishingcTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvFinishingID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishingGroup: TcxGridDBColumn
        DataBinding.FieldName = 'Group'
        Visible = False
        Width = 55
      end
      object gvFinishingEmpID: TcxGridDBColumn
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvFinishingTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 105
      end
      object gvFinishingTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvFinishingcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
      end
      object gvFinishingcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvFinishingCabinetMasking: TcxGridDBColumn
        Caption = 'Cabinets Masking'
        DataBinding.FieldName = 'CabinetMasking'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingLoadingTowline: TcxGridDBColumn
        Caption = 'Loading Towline'
        DataBinding.FieldName = 'LoadingTowline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingSandingStainWiping: TcxGridDBColumn
        Caption = 'Sanding & Stain Wiping'
        DataBinding.FieldName = 'SandingStainWiping'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingUnloadingTowline: TcxGridDBColumn
        Caption = 'Unloading Towline'
        DataBinding.FieldName = 'UnloadingTowline'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingCabinetCleaning: TcxGridDBColumn
        Caption = 'Cabinet Cleaning'
        DataBinding.FieldName = 'CabinetCleaning'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingDoorQA: TcxGridDBColumn
        Caption = 'DDP QA'
        DataBinding.FieldName = 'DoorQA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingMoldingQA: TcxGridDBColumn
        Caption = 'Moldings QA'
        DataBinding.FieldName = 'MoldingQA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingCabinetQA: TcxGridDBColumn
        Caption = 'Cabinets QA'
        DataBinding.FieldName = 'CabinetQA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingStainSpray: TcxGridDBColumn
        Caption = 'Stain Spraying'
        DataBinding.FieldName = 'StainSpray'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingSealerPrimerSpray: TcxGridDBColumn
        Caption = 'Sealer & Primer Spraying'
        DataBinding.FieldName = 'SealerPrimerSpray'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingClearTonerSpray: TcxGridDBColumn
        Caption = 'Clear & Toner Spraying'
        DataBinding.FieldName = 'ClearTonerSpray'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingPaintSpray: TcxGridDBColumn
        Caption = 'Paint Spraying'
        DataBinding.FieldName = 'PaintSpray'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingGlazing: TcxGridDBColumn
        DataBinding.FieldName = 'Glazing'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingFinishTouchup: TcxGridDBColumn
        Caption = 'Finish Touch-up'
        DataBinding.FieldName = 'FinishTouchup'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00;(0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvFinishingOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object gvFinishingComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvDoor: TcxGridDBTableView
      OnCellDblClick = gvDoorCellDblClick
      OnEditing = gvDoorEditing
      OnEditKeyDown = gvDoorEditKeyDown
      OnFocusedItemChanged = gvDoorFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsDoor
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvDoorTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorDoorBoring
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorDoorReceiving
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorDoorSanding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorcTotalWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDoorcTotalHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvDoorTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorDoorBoring
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorDoorReceiving
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorDoorSanding
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorcTotalWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDoorcTotalHours
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvDoorID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvDoorTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvDoorTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorcTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
      end
      object gvDoorcTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvDoorDoorReceiving: TcxGridDBColumn
        Caption = '01 - Door Receiving'
        DataBinding.FieldName = 'DoorReceiving'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorDoorBoring: TcxGridDBColumn
        Caption = '02 - Door Boring'
        DataBinding.FieldName = 'DoorBoring'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorDoorSanding: TcxGridDBColumn
        Caption = '03 - Door Sanding'
        DataBinding.FieldName = 'DoorSanding'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorEmpDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvDoorOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvStorage: TcxGridDBTableView
      OnCellDblClick = gvStorageCellDblClick
      OnEditing = gvStorageEditing
      OnEditKeyDown = gvStorageEditKeyDown
      OnFocusedItemChanged = gvStorageFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsStorage
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStoragecTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageStoringCabinets
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageLoadingTrucks
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageReceivingSupplies
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStorageOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvStoragecTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStoragecTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageStoringCabinets
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageLoadingTrucks
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageReceivingSupplies
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStorageOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvStoragecTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvStorageID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvStorageEmpID: TcxGridDBColumn
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvStorageGroup: TcxGridDBColumn
        DataBinding.FieldName = 'Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvStorageTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvStorageTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvStoragecTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
      end
      object gvStoragecTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvStorageStoringCabinets: TcxGridDBColumn
        Caption = 'Storing Cabinets'
        DataBinding.FieldName = 'StoringCabinets'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageLoadingTrucks: TcxGridDBColumn
        Caption = 'Loading Trucks'
        DataBinding.FieldName = 'LoadingTrucks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageReceivingSupplies: TcxGridDBColumn
        Caption = 'Receiving Supplies'
        DataBinding.FieldName = 'ReceivingSupplies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvStorageOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvStorageComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvDelivery: TcxGridDBTableView
      OnCellDblClick = gvDeliveryCellDblClick
      OnEditing = gvDeliveryEditing
      OnEditKeyDown = gvDeliveryEditKeyDown
      OnFocusedItemChanged = gvDeliveryFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsDelivery
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliverycTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliveryStoringCabinets
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliveryLoadingTrucks
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliveryReceivingSupplies
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliveryOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliveryNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliverySafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliveryOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvDeliverycTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliverycTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliveryStoringCabinets
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliveryLoadingTrucks
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliveryReceivingSupplies
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliveryOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliveryNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliverySafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliveryOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvDeliverycTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvDeliveryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDeliveryEmpID: TcxGridDBColumn
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvDeliveryTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvDeliveryTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDeliverycTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
      end
      object gvDeliverycTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvDeliveryStoringCabinets: TcxGridDBColumn
        Caption = 'Storing Cabinets'
        DataBinding.FieldName = 'StoringCabinets'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliveryLoadingTrucks: TcxGridDBColumn
        Caption = 'Loading Trucks'
        DataBinding.FieldName = 'LoadingTrucks'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliveryReceivingSupplies: TcxGridDBColumn
        Caption = 'Receiving Supplies'
        DataBinding.FieldName = 'ReceivingSupplies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliveryOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliveryNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliverySafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliveryEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvDeliveryOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDeliveryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvWorkOrder: TcxGridDBTableView
      OnCellDblClick = gvWorkOrderCellDblClick
      OnEditing = gvWorkOrderEditing
      OnEditKeyDown = gvWorkOrderEditKeyDown
      OnFocusedItemChanged = gvWorkOrderFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsWorkOrder
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvWorkOrderTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkOrderWorkOrderItems
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkOrdercTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkOrderOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkOrderNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkOrderSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvWorkOrderOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrdercTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvWorkOrderTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrderWorkOrderItems
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrdercTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrderOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrderNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrderSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrderOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvWorkOrdercTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvWorkOrderID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkOrderEmpID: TcxGridDBColumn
        Caption = 'Emp ID'
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvWorkOrderTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvWorkOrderTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvWorkOrdercTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
        Width = 95
      end
      object gvWorkOrdercTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvWorkOrderWorkOrderItems: TcxGridDBColumn
        Caption = 'Work Order Items'
        DataBinding.FieldName = 'WorkOrderItems'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkOrderOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkOrderNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkOrderSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkOrderEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkOrderOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvWorkOrderComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object gvFinal: TcxGridDBBandedTableView
      OnCellDblClick = gvFinalCellDblClick
      OnEditing = gvFinalEditing
      OnEditKeyDown = gvFinalEditKeyDown
      OnFocusedItemChanged = gvFinalFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsFinalAssembly
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalClosetTask
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalDrawerBox
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalDrawerFaceSlide
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalDrawerInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalEuroBox
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalFinalInspection
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalShelfDoorInstall
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalSpecialHardware
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalNonWorked
        end
        item
          Format = '0'
          Kind = skCount
          Column = gvFinalTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalDrillDrawersHinge
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalcTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalPrepFLDoors
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalAbsent
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvFinalcTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OptionsView.BandCaptionsInColumnAlternateCaption = True
      OptionsView.BandHeaderHeight = 45
      Styles.ContentOdd = dmEmployeeTraining.styOddRow
      OnCustomDrawColumnHeader = gvFinalCustomDrawColumnHeader
      Bands = <
        item
          Width = 230
        end
        item
          Caption = '1 - Drawers'
          Width = 240
        end
        item
          Caption = '2 - Euro Line'
          Width = 170
        end
        item
          Caption = '3 - Frame Main Line'
          Width = 170
        end
        item
          Caption = '4 - Hardware'
          Width = 90
        end
        item
          Caption = '5 - Closets'
          Width = 90
        end
        item
          Width = 452
        end>
      object gvFinalID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalEmpDepartment: TcxGridDBBandedColumn
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalEmpID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvFinalGroup: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvFinalTrainee: TcxGridDBBandedColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 98
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalTrainingDate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalcTotalHours: TcxGridDBBandedColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvFinalcTotalHoursStylesGetContentStyle
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinalcTotalWorked: TcxGridDBBandedColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 67
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvFinalDrawerBox: TcxGridDBBandedColumn
        Caption = 'Drawer Assembly'
        DataBinding.FieldName = 'DrawerBox'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalDrawerFaceSlide: TcxGridDBBandedColumn
        Caption = 'Drawer Slides'
        DataBinding.FieldName = 'DrawerFaceSlide'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalDrillDrawersHinge: TcxGridDBBandedColumn
        Caption = 'Drill Drawers Hardware'
        DataBinding.FieldName = 'DrillDrawersHinge'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalPrepFLDoors: TcxGridDBBandedColumn
        Caption = 'Prep FL Doors'
        DataBinding.FieldName = 'PrepFLDoors'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalEuroBox: TcxGridDBBandedColumn
        Caption = 'Front End Assembly'
        DataBinding.FieldName = 'EuroBox'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalFinalInspection: TcxGridDBBandedColumn
        Caption = 'Back End Assembly'
        DataBinding.FieldName = 'FinalInspection'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalDrawerInstall: TcxGridDBBandedColumn
        Caption = 'Install Drawer Box Frame'
        DataBinding.FieldName = 'DrawerInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalShelfDoorInstall: TcxGridDBBandedColumn
        Caption = 'Final Assembly & QA'
        DataBinding.FieldName = 'ShelfDoorInstall'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalSpecialHardware: TcxGridDBBandedColumn
        Caption = 'Special Hardware'
        DataBinding.FieldName = 'SpecialHardware'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalClosetTask: TcxGridDBBandedColumn
        Caption = 'Closet Tasks'
        DataBinding.FieldName = 'ClosetTask'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalOther: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvFinalAbsent: TcxGridDBBandedColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvFinalNonWorked: TcxGridDBBandedColumn
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvFinalSafety: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvFinalOvertime: TcxGridDBBandedColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 6
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvFinalComments: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 175
        Position.BandIndex = 6
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
    end
    object gvAdmin: TcxGridDBTableView
      OnCellDblClick = gvAdminCellDblClick
      OnEditing = gvAdminEditing
      OnEditKeyDown = gvAdminEditKeyDown
      OnFocusedItemChanged = gvAdminFocusedItemChanged
      DataController.DataSource = dmTrainingMain.dsAdmin
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvAdminTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdminAdminAndSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdmincTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdminOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdminNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdminSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdminOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = gvAdmincTotalWorked
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvAdminTrainee
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdminAdminAndSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdmincTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdminOther
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdminNonWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdminSafety
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdminOvertime
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = gvAdmincTotalWorked
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new trainee'
      OptionsBehavior.DragDropText = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.FooterMultiSummaries = True
      OptionsView.GroupFooterMultiSummaries = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmTrainingMain.styOddRow
      object gvAdminID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvAdminEmpID: TcxGridDBColumn
        DataBinding.FieldName = 'EmpID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvAdminTrainee: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'Trainee'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 130
      end
      object gvAdminTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvAdmincTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvMillingcTotalHoursStylesGetContentStyle
      end
      object gvAdmincTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
      end
      object gvAdminAdminAndSafety: TcxGridDBColumn
        Caption = 'Admin & Safety'
        DataBinding.FieldName = 'AdminAndSafety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvAdminOther: TcxGridDBColumn
        DataBinding.FieldName = 'Other'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvAdminNonWorked: TcxGridDBColumn
        Caption = 'Absent'
        DataBinding.FieldName = 'NonWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvAdminSafety: TcxGridDBColumn
        DataBinding.FieldName = 'Safety'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvAdminEmpDepartment: TcxGridDBColumn
        Caption = 'Emp Dept'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvAdminOvertime: TcxGridDBColumn
        Caption = 'Additional Shift Hrs'
        DataBinding.FieldName = 'Overtime'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = gvEngcTotalHoursGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvAdminComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object tvInstallers: TcxGridDBTableView
      OnDblClick = tvInstallersDblClick
      DataController.DataSource = dmTrainingMain.dsInstallers
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallersLegalFirstName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvInstallersLegalFirstName
        end>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      Styles.ContentOdd = dmEmployeeTraining.styOddRow
      Styles.OnGetContentStyle = tvInstallersStylesGetContentStyle
      Styles.Header = dmTrainingMain.cxBold
      OnCustomDrawColumnHeader = tvInstallersCustomDrawColumnHeader
      object tvInstallersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 61
      end
      object tvInstallersLegalFirstName: TcxGridDBColumn
        Caption = 'First Name (Legal)'
        DataBinding.FieldName = 'LegalFirstName'
        HeaderAlignmentHorz = taCenter
        Width = 131
      end
      object tvInstallersLegalLastName: TcxGridDBColumn
        Caption = 'Last Name (Legal)'
        DataBinding.FieldName = 'LegalLastName'
        HeaderAlignmentHorz = taCenter
        Width = 153
      end
      object tvInstallersContactName: TcxGridDBColumn
        Caption = 'Name (Preferred)'
        DataBinding.FieldName = 'ContactName'
        HeaderAlignmentHorz = taCenter
        Width = 131
      end
      object tvInstallersMainDept: TcxGridDBColumn
        Caption = 'Main Dept'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object tvInstallersSubDept: TcxGridDBColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 123
      end
      object tvInstallersPosition: TcxGridDBColumn
        DataBinding.FieldName = 'Position'
        Width = 150
      end
      object tvInstallersHireDate: TcxGridDBColumn
        Caption = 'Hire Date'
        DataBinding.FieldName = 'HireDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 97
      end
      object tvInstallersFullName: TcxGridDBColumn
        Caption = 'Full Name'
        DataBinding.FieldName = 'FullName'
        Width = 144
      end
      object tvInstallersEmployeeBadgeNum: TcxGridDBColumn
        Caption = 'Badge #'
        DataBinding.FieldName = 'EmployeeBadgeNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvInstallersStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvInstallersIsCrew: TcxGridDBColumn
        DataBinding.FieldName = 'IsCrew'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
      end
      object tvInstallersTermDate: TcxGridDBColumn
        Caption = 'Term Date'
        DataBinding.FieldName = 'TermDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowToday = False
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
    end
    object tvTrainingTime: TcxGridDBTableView
      PopupMenu = pmTraining
      OnCellDblClick = tvTrainingTimeCellDblClick
      OnEditing = tvTrainingTimeEditing
      DataController.DataSource = dmTrainingMain.dsTrainingTime
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvTrainingTimeFullName
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvTrainingTimecTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvTrainingTimecTotalWorked
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Position = spFooter
          Column = tvTrainingTimeHours
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTrainingTimeFullName
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = tvTrainingTimeHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = tvTrainingTimecTotalHours
        end
        item
          Format = ',0.00 Hrs'
          Kind = skSum
          Column = tvTrainingTimecTotalWorked
        end>
      DateTimeHandling.IgnoreTimeForFiltering = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployeeTraining.styOddRow
      object tvTrainingTimeID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeEmployeeID: TcxGridDBColumn
        DataBinding.FieldName = 'EmployeeID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeFullName: TcxGridDBColumn
        Caption = 'Employee Name'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTrainingTimeTotalHours: TcxGridDBColumn
        DataBinding.FieldName = 'TotalHours'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimecTotalHours: TcxGridDBColumn
        Caption = 'Total Hours'
        DataBinding.FieldName = 'cTotalHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvTrainingTimecTotalHoursStylesGetContentStyle
        Width = 65
      end
      object tvTrainingTimeTotalWorked: TcxGridDBColumn
        DataBinding.FieldName = 'TotalWorked'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimecTotalWorked: TcxGridDBColumn
        Caption = 'Total Worked'
        DataBinding.FieldName = 'cTotalWorked'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',#.##;(,#.##)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvTrainingTimeEmpDepartment: TcxGridDBColumn
        Caption = 'Emp. Department'
        DataBinding.FieldName = 'EmpDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvTrainingTimeTaskID: TcxGridDBColumn
        DataBinding.FieldName = 'TaskID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTrainerID: TcxGridDBColumn
        DataBinding.FieldName = 'TrainerID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTrainer: TcxGridDBColumn
        DataBinding.FieldName = 'Trainer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvTrainingTimeHours: TcxGridDBColumn
        DataBinding.FieldName = 'Hours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTrainingDate: TcxGridDBColumn
        Caption = 'Training Date'
        DataBinding.FieldName = 'TrainingDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTransferedBy: TcxGridDBColumn
        DataBinding.FieldName = 'TransferedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTrainerFeedback: TcxGridDBColumn
        Caption = 'Trainer Feedback'
        DataBinding.FieldName = 'TrainerFeedback'
        PropertiesClassName = 'TcxMemoProperties'
        Width = 250
      end
      object tvTrainingTimeEmployeeFeedback: TcxGridDBColumn
        Caption = 'Employee Feedback'
        DataBinding.FieldName = 'EmployeeFeedback'
        PropertiesClassName = 'TcxMemoProperties'
        Width = 250
      end
      object tvTrainingTimePosition: TcxGridDBColumn
        DataBinding.FieldName = 'Position'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeSubDept: TcxGridDBColumn
        DataBinding.FieldName = 'SubDept'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeTermDate: TcxGridDBColumn
        DataBinding.FieldName = 'TermDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTrainingTimeEmpID: TcxGridDBColumn
        DataBinding.FieldName = 'EmpID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvTracking: TcxGridLevel
      GridView = gvEmployee
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 1623
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 9
    Properties.Tabs.Strings = (
      'Employee Information'
      'Evaluation Process'
      'Training Information'
      'Engineering'
      'Milling'
      'Face Frame'
      'Line Sanding'
      'Nailing'
      'Doors'
      'Custom'
      'Finishing'
      'Final Assembly'
      'Molding'
      'Storage'
      'Work Order'
      'Delivery'
      'Admin'
      'Outside Services'
      'Training')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1623
    ClientRectTop = 24
  end
  object pnlTop: TPanel [3]
    Left = 0
    Top = 0
    Width = 1623
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 894
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clMenuBar
      GradientEndColor = clBtnFace
      Images = dmTrainingMain.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid '
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object ToolButton2: TToolButton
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
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Printer Page Setup'
        Caption = 'Printer Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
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
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTracking
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnReference: TToolButton
        Left = 319
        Top = 0
        Hint = 'Training Reference Grid'
        Caption = 'Training Reference Grid'
        ImageIndex = 17
        ParentShowHint = False
        ShowHint = True
        OnClick = btnReferenceClick
      end
      object btnGoldenKey: TToolButton
        Left = 360
        Top = 0
        Hint = 'Golden Key'
        Caption = 'Golden Key'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnGoldenKeyClick
      end
      object btnAddEmp: TToolButton
        Left = 401
        Top = 0
        Hint = 'Add Employee'
        Caption = 'Add New Employee'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnAddEmpClick
      end
      object ToolButton5: TToolButton
        Left = 442
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnCrews: TToolButton
        Left = 450
        Top = 0
        Hint = 'Crews'
        Caption = 'Crews'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCrewsClick
      end
      object gbDate: TGroupBox
        Left = 491
        Top = 0
        Width = 270
        Height = 38
        Align = alLeft
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 0
        object Label1: TLabel
          Left = 7
          Top = 12
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'Training Date'
          Color = clBtnFace
          ParentColor = False
          Layout = tlCenter
        end
        object lbEmpTaskHours: TLabel
          Left = 166
          Top = 12
          Width = 51
          Height = 13
          Caption = 'Hours: 0.0'
        end
        object cbTrainingDate: TcxDateEdit
          Left = 77
          Top = 9
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnEditValueChanged = cbTrainingDatePropertiesEditValueChanged
          TabOrder = 0
          Width = 82
        end
        object btnAddEmployee: TBitBtn
          Left = 227
          Top = 3
          Width = 35
          Height = 32
          Hint = 'Move Employee to Dept'
          Glyph.Data = {
            42080000424D4208000000000000420000002800000020000000200000000100
            1000030000000008000000000000000000000000000000000000007C0000E003
            00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDF735E5BDC467C323A22
            FA19DA11B90DB909D90DDA111A1A5B2A1D4F400240024002400240021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7CFF7B5F57BE32FC11BA0199013B165C1E7C22
            9D26BD2ABD2ADE2EFA093B169C1E5C161D4B4002262F262FC31A40021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7CFA15DA093C169D26FE32B901FE32DE2EDE2E
            DD2EDD2EBE2EFE32FB09FB0DBD2A9D223E474002AA4BA947052B40025E571F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7CFA159D26BD2ABD2ADE32B901DE36DE32DE32
            DE32DE36DE32FC01B141DD423E4F3E4B5E534002AA47894305274002FD4A1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1A1E7C22BD2ABD2EDE32DE36DE36DE36FE36
            FE3ABD2E9A019A01737A40024002400240024002AA4789430523400240024002
            400240021F7C1F7C1F7C1F7C1F7C7B2E5C1EDE2EDE2EDE32DE36DE3AFE3A1F43
            9D2A78015E16CC2CB57A40026837472F462F4733AA4389436737042305270527
            C31A40021F7C1F7C1F7C1F7C1F7CFC461B12DE32DE32DE36FE3AFE3E3F475C22
            78011F433E0A2060B57A4002EC53CB4BAA47AA47A94389438943894389438947
            262F40021F7C1F7C1F7C1F7C1F7C9E67D905FE36DE36FE36FE3E1F477C267801
            1F475F4BBC01A070B57A4002ED57EC4FCB4FCA47AA43A943AA43AA47AA47AA4B
            262F40021F7C1F7C1F7C1F7C1F7CFF7FFA11BD2EFE36FE3A1F3FDE3A58013F4B
            5F4FBE2E3D0E0379B57A40024002400240024002CB4BAA47472F400240024002
            400240021F7C1F7C1F7C1F7C1F7C1F7C1E4BFB0D1F3FFE3A1F437C22FB117F57
            5F53FB0D1E434579B57A1F7C1D575F535E534002EC4FCB4725274002FF7F1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CFF7BFB119D2A1F433F473F475801FE3E
            5F533801FF77877904751F7C5801DE325E5B4002EC4FCB4B262B40021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C9F67BA05BD3299017801DA093F4B
            DE36BA051F7CE46CED711F7C7901DD2E3E574002ED57EC53472F40021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C7F63DB099901FE3A5F4F3F4B
            FC09FF3EF67E006400541F7C9A01BE2A7F5B400240024002400240021F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDF739D2A79011C0EDF2A
            D229887E647E867E657E0D7FB8093D0EFD423E579F671F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CBF6B9C36286A
            647EA97ECB7ECC7ECB7E887E637E14363F57FF7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CFE7FC97EA77E
            EC7ECC7EEC7EEC7EEC7EEC7ECB7E657EDA7F1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C527F887EED7E
            ED7EED7EED7EED7EED7EED7EED7EAA7E0E7F1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CFF7F777B877EED7EED7E
            0E7F0E7F0E7F0E7F0E7F0E7FED7EED7E867EFE7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C78778049AA7E0E7F0E7F
            0F7F2F7F307F307F2F7F0F7F0E7FEE7E887EB87F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C126F6045EC7ECB7A307F
            307F307F517F517F307F307F0F7F0E7F897E757F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CCD6A8049476A203DCC76
            317F517F527F527F517F307F0F7F0E7FA97E747F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C8A66A05180496049686A
            527F527F737F737F527F317F2F7F0F7FA97E757F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C6862005AA051E055814D
            517F737F947F947F747F517F0F7F0F7FA97E987F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C6962005E20622062C051
            4045A14DC251A14D6045404560456045804DBA7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CAC66005A206220622062
            205E005AE059E059005AE059E055E055A04D34731F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C126FC055406640622062
            205E205E005E005A005AE059E055E055A04D78771F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDD7FC251406260664062
            2062205E005E005A005AE059E059C0552556FF7F1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C7877E451E0556066
            4062205E205E005E005E005AE055C151997B1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDD7FE455E055
            206240622062205EE055A0510556997B1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7CDE7FAF66
            E45180498049C3514A5A356FFF7F1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
            1F7C1F7C1F7C}
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = btnAddEmployeeClick
        end
      end
      object gbSwingShift: TGroupBox
        Left = 761
        Top = 0
        Width = 133
        Height = 38
        Align = alLeft
        Color = clBtnFace
        ParentBackground = False
        ParentColor = False
        TabOrder = 1
        object btnMoon: TBitBtn
          Left = 94
          Top = 4
          Width = 31
          Height = 29
          Hint = 'Night Shift'
          Glyph.Data = {
            360C0000424D360C000000000000360000002800000020000000200000000100
            180000000000000C0000120B0000120B00000000000000000000F36200F36200
            F36200F36200F36200F36100F36100F36100F36200F36200F36200F36100F361
            00F36200F36200F36200F36100F36200F36100F36100F36100F36200F36200F3
            6200F36200F36200F36200F36100F36200F36200F36200F36200E65C00E65C00
            E65C00E65C00E65C00E75D00E75D00E75D00E65C00E65C00E65C00E75D00E75D
            00E75C01E75C01E75C01E75C01E65B00E75C00E75D00E75D00E65C00E65C00E6
            5C00E65C00E65C00E75C01E85D02E75B01E65C00E65C00E75C00DA5801DA5801
            DA5801D95801D95801D95700D95700D95700D95701DA5801D95700D95700D856
            00D95200D95000D95000D95100D95200D95600D95700D95700DA5801D95801D9
            5801D95801D95801DA5701D95301DA5702DA5801DA5801D95701CC5300CC5300
            CC5300CD5301CD5301CC5406CC5404CF5300CD5301CB5101CC4B00CA4800CE53
            08CF6621CF7837D17B3ED27434CF641BCB5105CE4700CC4E00CC5300CF5202CD
            5301CD5301CD5200D0590BD76F2ACA5000CC5301CC5300CB5300C24F00C24F00
            C24F00C24F01C14E00C4550DC6540DC14E00C14600C24704C97947D6B89AD9E0
            D9E4F6F7DDFFFFDDFFFFDFFFFDDBF4EFD6DAD0D1A98CCB6A2FC24400BE4A01C2
            4D03C24F01C24F00C25105C25413C44F01BF4F00C34F00C14F00B84A01B84A01
            B84A01B84901B84901B84902B64901B13E00C16C3AD2CFC0E0FFFFDEFFFFE0FF
            FFDDFEFFDCFEFFDEFDFDDEFCFEDFFEFFDEFFFFE3FFFFDEFBFAD0BFA6C05B22B3
            3F00B74A00B84801B74A02B64A01B54A04B84A01B84A01B64902AE4500AE4500
            AE4500AE4500AF4500AC4500A83E00C69877DCFBF9E1FFFFDFFEFEE1FDFEDFFC
            FDD6F9F8DDFDFEDDFEFEDDFEFEDFFEFEE1FDFEDFFEFED4F9FAD1FBFFD7EFE6BF
            7952AE3800AE4502AE4402AE4500AF4501AF4500AE4500AE4600A44100A44100
            A44100A44100A34000A23B01C8AC93E3FFFFE2FFFFE1FFFFE0FFFFDEFFFFC6F1
            F0BDECEACCF3F2E1FFFFDFFEFFDFFEFFDFFEFFDDFDFDD5F9F9C5EEEFC9F2F5DD
            FFFFB983629F3800A44000A34100A44100A34100A44100A442009B3C029B3C02
            9B3C029B3B01993600B88561D1DED5CDC8BDCCCCC0CFD9D0DBF1EDE2FFFFE0FF
            FFDFFEFED6F8F7DEFDFEDFFEFFDFFEFFE0FEFFDFFEFEDFFFFFDBFAFBD2F6F6DF
            FEFFDEFAF6AC6B499934009C3C039C3D029D3D019B3C029A3D01923A01923A01
            923A01923A029139019747169137068D3500903500933703974819A56D48BFAF
            9ADDEFEBE2FFFFDEFEFCDFFEFFDFFEFFDFFEFFDFFEFFDFFEFFDEFDFEDFFEFFDE
            FEFEE4FFFFD6E0D89744158F38008F3703903600923B01923B018A38018A3801
            8938018A38018A39018A37008939008E37028E36028A37018B34008A2E00822C
            00924A1BBAAD97E5FCFCE2FFFFDFFEFFDFFEFFDFFEFFDFFEFFE0FFFFDFFFFFE0
            FEFFDEFEFBE5FFFFB59A838227009E5729975327893600873903833401833401
            8334018233008334008633028434018434018235008134008434007F35008434
            01822E007D28009C6C50D9EEECDFFFFFDDFCFDDFFEFFDFFEFFE0FEFFDFFEFFDF
            FEFFDEFDFCE2FFFFDAEAE68B4015883C0F863E0E8233008335017C31017C3101
            7C31017C31017C31017B31007C31007B31017C31017C31017B31017C31017B31
            007C31037E3005732700915537D7EBEAE4FFFFDFFEFFDFFEFFE0FEFFDFFEFFDF
            FEFFDFFEFFDEFFFFE5FFFF9E76567924007C30007C31017D3200732F00732F00
            742F00742F01733000742F00732F01742F01732F00732F00732F00732F00722F
            00702800A57A5D89532D6B1C0092624BE1FBFBE0FFFFDFFEFFDAFBFCDEFEFFE0
            FEFFDFFEFFDFFEFFE1FFFFB5A7996D2400722F00732F00742F00702E00702E00
            702E01702D03702C006924006D2902712E01702E00702E00702E00702E00702E
            006E2C0378391273330B6E2C01641E00AA9687E6FFFFDEFCFEC9F3F2CCF4F4E2
            FFFFDFFEFFDFFEFFE0FFFFC6C9C06C2800702D00702E00722E016A2B006A2B00
            672B02682A016E310EA27E6D8044256827006A2B006A2B006A2B006A2B006A2B
            00692C01662A00672A016A2A026B27006D3214D1E1DCE0FFFFD8F8F8CDF3F3DF
            FEFFDFFEFFDFFEFFE3FFFFCCD4CD6B2A056A29006A2B006A2B00652800652800
            6529016426006E3617CDB7AC82543C6121006528006528006528006528006528
            006529016528026428016529016328025C1A00A08D7DE6FFFFDCFCFCDDFEFEDF
            FEFFDDFEFEDFFDFEE4FFFFC5D2CD672807652600652800652900602600602600
            6027016229026226045C26045A26036126046026006026006026006026006026
            006026006127006026006027006026005D1F00714A31E0F9F8DFFFFFE0FEFFDF
            FEFFDDFEFED1F4F5DEFFFFC1C7BE5E1F006025006026006026005B24005B2400
            5B24005B25015C25015B24015A24035A25025B24005B24005B24005B24005B24
            005B24005B24005B24005B24005B24005A23005F2509CDD8D7E2FFFFDFFEFFE0
            FEFFDDFEFEC8F2F1DCFFFFAAA296541A005A24005B24005B2400592400592400
            5924005824005925005924015824005925005924005924005924005924005924
            005722005721025823035924005924005A2400531B00BBBBB5E4FFFFDFFEFFDF
            FEFFDEFDFEDBFCFDE6FFFF8268594E1800592400592400592300562201562201
            5622015522005522005522005522015522015622015622015622015622015520
            006032155F30135520015522015622015522004C1600AEA9A1E7FFFFDFFEFFDF
            FEFFDFFEFFE3FFFFD2E5E35F2D16521D00552201562201572101512101512101
            5121015121025020025121015221015121015121015121015121015121014B1A
            0078583F754E354E1900502101512101512300491600B0A9A3E6FFFFDEFEFEDE
            FEFFDEFDFFE7FFFF9C8E824714004E21035120015121015120014D20014D2001
            4C1F025021024D1D014B1C014F20014F20014D20014D20014D20014D20014D20
            014B1C014C1D004D20014D20014D20014E2000491800B9BAB6E5FFFFD6F7F7D4
            F8F7E4FFFFCEDCD9542A144B1C004D20014D20014D20014B20014C1E004C1E00
            4D1E034C1A006B47316E4832481A004C1F034C1E004C1E004C1E004C1E004C1E
            004D1F004D1F004C1F004C1E004C1E004B1C0052240ACBDDD7E4FFFFD6F8F8DA
            FCFDE2F9F77353454413004C1E004C1E004C1E004C1E004A1E004C1D014C1D01
            4B1E01451B0067412D6D442C461A004A1E024C1D014C1D014C1D014C1D014C1D
            014D1D014D1D014D1D014C1D014C1D01451500664635E0FCFAE1FEFFE3FFFFE1
            FCFD7A6B60471200491D024C1D014C1D014C1D014C1D014B1D02491D00491D00
            481E00481F014317014417004A1E00491D01491D00491D00491D00491D00491D
            00491D00491D00491D004A1E014A1E013F0E00988F87E8FFFFE6FFFFD6E9E474
            5A4C411100441E02491D02491D00491D00491D00491D00491D01451C00451C00
            461C01471D01461D00491E01491D01491D01451C00451C00441C00441A00451B
            00441C00451C00461C00481E0143180055331FDDEFEDE3FDFCA4A69D542E1E42
            12004A1C03471D03461C01451C00451C00451C00451C00461D01471D00471D00
            471D00471C01471C01471C01471C01471C01471C01471C01451B0055321D4B26
            0E461B00471C01471C01471C014014008875679F9B955F3E2E4110004317003F
            1700451B01471F03471D03471C01471C01441C02431C01441D01451901461900
            431700451A00461A00451A00451A00451A00451A00451A004215007656435631
            1E431700451A00451A00471B00471D05451C083F0F00421600461A0144190084
            695B542E1A451900441B01451A00431800532913481F07421B01461B01441905
            633E28471E03441B01441B00441B00441B00441B00441B00441C004116004319
            01441C00441B00441B00461C01431B00451B01431D00471B01471B02441B0058
            372348220A461C00441C00441B00431A00481E05461D03431B01461D01431C05
            4A250F441C02431B02431B00441C00441C00441C00441C00441C00441C00441C
            00441C00441C00441C00441C00441C00441C00441C00441C00441C00441C0041
            1800441B00441C00441C00441C00441C00431B00441C00441C01461C01441D02
            471B01431B01441C01441C01441C00441C00441C00441C00441C00441C00441C
            00441C00441C00441C00441C00441C00441C00441C00441C00441C00441C0044
            1C00441C00441C00441C00441C00441C00441C00441C00441C01}
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = btnMoonClick
        end
        object btnSun: TBitBtn
          Left = 50
          Top = 4
          Width = 31
          Height = 29
          Hint = 'Day Shift'
          Glyph.Data = {
            360C0000424D360C000000000000360000002800000020000000200000000100
            180000000000000C0000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF9CE3FFF4FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAAE8FFE8F6FFFFFF
            FFFFFFFFFFFFFFE9F9FF22D8FEDCF7FFFFFFFFFFFFFFFFFFFFFFFEFFD3F2FFFE
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF77E8FE4AE4FEFCFB
            FFFFFFFFFFFFFFA1EFFF00F3FCB0F2FFFFFFFFFFFFFFFFFFFF86E6FE6ADEFEFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF91F3FE00F8FC87EE
            FEFFFEFFFEFDFF56F2FD10FFFC74F1FEFFFFFFFFFFFFAFF0FE02EDFC8DEEFEFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFCFEFFA8E9FFD5F2FFFFFFFFFFFFFFFFFFFF9DF5FE1BFEFC26F9
            FCC4F8FEEBFBFF34FAFC2BFFFC49F8FDFFFCFFBFF7FE27F6FC14FBFCB0F2FFFF
            FFFFFFFFFFFFFFFFFFFFFFFCFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFA4E8FF12E0FD87EEFEEFF9FFFFFFFFABF9FE2AFDFC33FF
            FC4EFBFC84FBFE39FEFC3EFEFD3FFDFCA2FAFE44FBFC2EFFFC2AF9FCCBF7FFFF
            FFFFFFFFFFEEF8FF85E3FFA4E7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFBFBFF40F1FD0EFCFC45F4FDB9F8FEAFFBFE37FEFD44FE
            FD44FEFD43FEFD4CFFFD4CFFFD4AFEFD42FEFD41FEFD3EFEFD40FCFCEBFAFFE6
            FAFF92F1FE2DEFFD1BE1FDE4F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFA2F2FE21FCFC31FFFC38FDFC50FDFD4BFEFD52FF
            FD58FFFD59FFFD57FEFD58FEFD5AFFFD57FFFD51FFFD49FEFD50FDFD86FBFE42
            FAFC22FDFC14FAFCA6F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFF9FCFF4EF8FD3BFFFD47FEFD4DFFFD5AFFFD51F5
            FD36DAFE21C7FE17BFFE18C0FE25CAFE3DDFFE56F9FD5AFFFD4EFFFD3EFEFD3D
            FFFD30FFFC54F4FDFBFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDF5FF
            63DAFF7AEBFE9FF0FEBBF6FED8FAFF94FAFE3FFEFD53FFFD59FDFD31D5FE0AB2
            FF00AAFF00AEFF00B1FF00B1FF00AEFF00ACFF10B8FF3EE0FE5CFFFD52FFFD48
            FEFD3CFCFDCBFAFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFF
            9EE9FF0AEBFC15FBFC28FAFC3CFBFD4FFDFD51FEFD5BFDFD26CBFE00A8FF00B1
            FF00B9FF00BDFF00BFFF00BFFF00BDFF00B9FF00B1FF00ACFF36D9FE5EFFFD4D
            FEFD59FDFDABFAFE9AF6FE8CF1FE7BEEFE60E1FEA2E6FFFEFFFFFFFFFFFFFFFF
            FFFFFFC2F2FF37F5FC30FFFC42FEFD4BFEFD5BFFFD30D3FE00A9FF00B5FF00BD
            FF00C3FF00C7FF00CAFF00CAFF00C7FF00C3FF00BEFF00B5FF02AEFF42E3FD5C
            FFFD4DFEFD39FEFD2DFDFC1DFEFC08F4FC65E7FEEAF8FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFD5F8FF52F9FD44FEFD58FFFD4EEEFD04ACFF00B1FF00BDFF00C5
            FF00CCFF00D1FF00D4FF00D4FF00D1FF00CCFF00C5FF00BEFF00B1FF0FB8FF58
            F8FD54FFFD49FEFD35FFFC30F7FCA4F0FEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFEFFF6FCFFA9FAFE4DFDFD64FFFD32D2FE00A9FF00B8FF00C2FF00CB
            FF00D4FF00DBFF00DFFF00DFFF00DBFF00D5FF00CDFF00C3FF00B9FF00ACFF40
            E1FE5CFFFD48FEFD60FBFDCFF9FEFFFFFFFFFFFFFFFFFFFFFFFFF6FDFFDBF6FF
            A4EFFE6CF0FD49F7FC4BFDFD5BFFFD66FDFD1BBEFF00AEFF00BCFF00C6FF00D1
            FF00DAFF00E3FF00E9FF00EAFF00E4FF00DCFF00D2FF00C8FF00BEFF00AEFF2A
            CEFE5FFFFD4AFEFD89FBFEDEFAFFFFFDFFFFFFFFFFFFFFFFFFFFA7E6FF2BD6FE
            07F1FC15FEFC3CFFFC58FEFD62FFFD65F9FD10B6FF00B1FF13C4FF27D2FF24DA
            FF1DE2FF16EBFF0FF3FF08F3FF02EAFF00E0FF00D5FF00CBFF00C1FF00B2FF1F
            C5FE5FFFFD51FEFD3CFEFD37FAFC5AF1FD9FEFFEE2F8FFFBFEFFFFFFFFEAF9FF
            B4F2FF6CF1FE44F8FC4EFDFD66FFFD68F8FD0CB5FF19BAFF5ED8FF57DCFF4FE2
            FF47E9FF40F0FF38F8FF31F8FF28EFFF1FE5FF12D9FF00CCFF00C1FF00B2FF1E
            C5FE5DFFFD50FEFD43FEFD32FFFC17FEFC07F0FC30D8FEA4E5FFFFFFFFFFFFFF
            FFFFFFFFFEFFECFBFF91FAFE5AFEFD71FCFD12BAFF49C6FF87E1FF76E1FF70E6
            FF68EBFF61F0FF5AF4FF53F4FF4BEFFF45E7FF40DFFF24D1FF00BFFF00B0FF30
            CDFE6CFFFD4FFEFD46FDFD52F7FD7CF0FEB5F0FFE8F8FFFCFEFFFFFFFFFFFFFF
            FFFFFFFFFFFFC3F8FE63FBFD65FEFD79FFFD2CCBFE47C2FFADEAFF9AE8FF93EA
            FF8BEDFF85F0FF7DF1FF76F0FF6FEDFF68E9FF62E1FF56D9FF07BEFF00ADFF4C
            DEFE7BFFFD57FDFDA5F9FEFFFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFEFF97EFFE2CF8FC56FFFD6EFEFD79FFFD59E8FD19B3FFBDEBFFC1F0FFB5EF
            FFAEF0FFA7F0FF9FF1FF99F0FF91EDFF8AEAFF88E6FF6FDCFF03B5FF0BB5FF70
            F5FD76FFFD68FEFD53FBFDC0F6FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3F6FF
            57E3FE04F3FC1DFDFC3FFDFC58FEFD6CFEFD7EFEFD28C8FE61CAFFF1FCFFDCF6
            FFD1F5FFCAF4FFC2F3FFBBF2FFB4F0FFB1EEFFAEECFF39C9FF00ADFF4CDCFE81
            FFFD73FEFD6EFEFD4BFFFC2BF6FCAFF0FFFFFFFFFFFFFFFFFFFFFEFFFFACE8FF
            75E4FE8FEEFE9DF2FEAAF6FEB7FAFE65FCFD79FFFD7AFAFD20C1FE79D2FFFAFD
            FFFFFFFFF6FDFFEDFBFFE8FAFFE8FAFFD2F4FF4ECCFF00ABFF3AD1FE85FFFD74
            FEFD65FDFD56FBFD32F9FC17FAFC03ECFC86E5FEFBFDFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFC4F9FE59FDFD79FEFE83FFFE7BF8FE29C8FF44C3
            FFA6E1FFD4F1FFE0F5FFD0F0FF97DEFF2CBDFF05B2FF46D7FF84FDFE81FFFE67
            FEFE90FBFEE4FBFFCBF6FFB3F2FF92EDFE72DEFFDAF4FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFAFCFF4EF4FD52FFFC75FFFE68FEFE7CFFFE89FFFE62EA
            FE32CDFF24C1FF1EBDFF18BCFF17BFFF3DD3FF76F3FE8BFFFE7FFFFE7DFEFE76
            FFFE51F8FDECFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFA2F0FE10FAFC24FCFC55F9FC93FAFE6AFDFE82FEFE89FF
            FE8EFFFE84FCFE7CF7FE7EF8FE8BFEFE8EFFFE89FFFE7BFEFE67FDFD60FCFD55
            FFFC23FCFC92F2FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFE0F5FF19DFFD38EEFDA0F2FEEBFBFFEAFBFF5DFBFD84FEFE7DFE
            FE61FEFD7FFFFE89FFFE89FFFE6BFFFD7BFEFE87FEFE6BFEFDADFBFEC8F9FF53
            F3FD10F9FC32F1FDF5FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFACE9FF96E5FFF7FAFFFFFFFFFFFFFFCDF7FF32F9FC55FFFC5BFB
            FDA9FAFE65FDFD8BFEFE72FEFD8CFBFE69FAFD6EFEFD49FDFCA2F8FEFFFFFFF9
            FBFF9EEFFE1DE0FD92E5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB5F2FF11FAFC25F5FCC3F7
            FFFFFDFF57F7FD4EFFFC43FAFCE8FBFFD2F9FF2CF8FC16FFFC96F4FEFFFFFFFF
            FFFFFFFFFFE5F6FFB0EAFFFCFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF91EEFE04EBFDB8F0FFFFFF
            FFFFFFFF7EF1FE09FEFC52F1FDFEFCFFFFFFFF9AEFFE00F5FC8AF3FEFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF73DFFF8FE7FFFFFFFFFFFF
            FFFFFFFFBBF3FF01F2FCA0EFFFFFFFFFFFFFFFFFFDFF5FE5FE6EE5FEFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEF5FFFFFFFFFFFFFFFFFF
            FFFFFFFFE3F8FF28D6FEE8F8FFFFFFFFFFFFFFFFFFFFF2FAFFB2EAFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFF8FDFFA7E5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = btnSunClick
        end
        object btnAll: TBitBtn
          Left = 6
          Top = 4
          Width = 31
          Height = 29
          Hint = 'All Finishing Employees'
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FFD1
            8CFFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFFD18CFFFF00FF00FF00FF00FF99
            00FF2E5EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3867FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3C6BFFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2052FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2E5EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3867FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3C6BFFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2052FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2E5EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3867FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3C6BFFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2052FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2E5EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3867FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3C6BFFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2052FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFF1446FFFF2052FFFF2052FFFF1C4E
            FFFF1446FFFF2052FFFF2052FFFF1C4EFFFFFF9900FFFF00FF00FF00FF00FF99
            00FF2E5EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3
            FFFF1C4EFFFF79B1FFFF79B1FFFF6EA3FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3867FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFF2052FFFF8BC6FFFF85BFFFFF79B1
            FFFF2052FFFF8BC6FFFF85BFFFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3C6BFFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFF2052FFFF9DDBFFFF8BC6FFFF79B1
            FFFF2052FFFF9DDBFFFF8BC6FFFF79B1FFFFFF9900FFFF00FF00FF00FF00FF99
            00FF3867FFFF3C6BFFFF3867FFFF2E5EFFFF2052FFFF3C6BFFFF3867FFFF2E5E
            FFFF2052FFFF3C6BFFFF3867FFFF2E5EFFFF2052FFFF3C6BFFFF3867FFFF2E5E
            FFFF2052FFFF3C6BFFFF3867FFFF2E5EFFFF2052FFFF3C6BFFFF3867FFFF2E5E
            FFFF2052FFFF3C6BFFFF3867FFFF2E5EFFFFFF9900FFFF00FF00FF00FF00FF99
            00FFFF9C0AFFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF00FF00FF00FF00FF99
            00FFFFB553FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E
            00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E
            00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E00FFF48E
            00FFF48E00FFF48E00FFF48E00FFFB9500FFFF9900FFFF00FF00FF00FF00FF99
            00FFFFC074FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB85
            00FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB85
            00FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB8500FFEB85
            00FFEB8500FFEB8500FFEB8500FFF79100FFFF9900FFFF00FF00FF00FF00FFB1
            3EFFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC
            99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC
            99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC99FFFFCC
            99FFFFCC99FFFFCC99FFFFC074FFFFAD3DFFFFB13EFFFF00FF00FF00FF00FF00
            FF00FFB13EFFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF9900FFFF99
            00FFFF9900FFFF9900FFFF9900FFFFB13EFFFF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
            FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = btnAllClick
        end
      end
    end
    object btnAddTrainingHours: TBitBtn
      Left = 912
      Top = 6
      Width = 110
      Height = 29
      Hint = 'Add Training Hours'
      Caption = 'Add Training Hours'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnAddTrainingHoursClick
    end
    object Button1: TButton
      Left = 1033
      Top = 6
      Width = 110
      Height = 30
      Caption = 'Add Group Notes'
      TabOrder = 2
      OnClick = Button1Click
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 496
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 374
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 252
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 180
    Top = 176
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = grdTracking
    PopupMenus = <>
    Left = 65
    Top = 436
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 62
    Top = 196
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = grdTracking
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = []
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45602.507168564810000000
      ReportTitle.TextAlignX = taLeft
      OptionsFormatting.UseNativeStyles = True
      OptionsOnEveryPage.FilterBar = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      StyleRepository = cxStyleRepository1
      Styles.BandHeader = cxStyle1
      Styles.Caption = cxStyle2
      Styles.CardCaptionRow = cxStyle3
      Styles.CardRowCaption = cxStyle4
      Styles.Content = cxStyle5
      Styles.ContentEven = cxStyle6
      Styles.ContentOdd = cxStyle7
      Styles.FilterBar = cxStyle8
      Styles.Footer = cxStyle9
      Styles.Group = cxStyle10
      Styles.Header = cxStyle11
      Styles.Preview = cxStyle12
      Styles.Selection = cxStyle13
      OnGetCellHeight = dxComponentPrinter1Link2GetCellHeight
      OnInitializeHeaderCell = dxComponentPrinter1Link2InitializeHeaderCell
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object JvMainMenu1: TJvMainMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 62
    Top = 140
    object mitmReports: TMenuItem
      Caption = '&Reports'
      object menuEmployee: TMenuItem
        Caption = 'Employee Follow-up'
        OnClick = menuEmployeeClick
      end
      object EmployeeTraining1: TMenuItem
        Caption = 'Employee Task Hours'
        OnClick = EmployeeTraining1Click
      end
      object SkillsMatrix1: TMenuItem
        Caption = 'Skills Matrix'
        OnClick = SkillsMatrix1Click
      end
      object EmployeePerformance1: TMenuItem
        Caption = 'Employee Performance'
        OnClick = EmployeePerformance1Click
      end
      object SuggestionsReport1: TMenuItem
        Caption = 'Suggestions Report'
        OnClick = SuggestionsReport1Click
      end
      object EmployeeOvertime1: TMenuItem
        Caption = 'Employee Overtime'
        OnClick = EmployeeOvertime1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object EmployeePTO1: TMenuItem
        Caption = 'Employee PTO'
        OnClick = EmployeePTO1Click
      end
      object ShopStaffing1: TMenuItem
        Caption = 'Shop Staffing'
        OnClick = ShopStaffing1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object rainingDeptsTasks1: TMenuItem
        Caption = 'Training Depts && Tasks'
        OnClick = rainingDeptsTasks1Click
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 56
    Top = 312
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBtnShadow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle11: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle12: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle13: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      TextColor = clBlack
    end
  end
  object qryBlankRecords: TADODataSet
    Connection = dmTrainingMain.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @COLCOUNT'#9'INT'#13#10'DECLARE @SQL'#9#9'VARCHAR(MAX) = '#39#39#13#10'DECLARE ' +
      '@TABLENAME'#9'VARCHAR(50) = :Tablename'#13#10#13#10'SET @COLCOUNT = '#13#10#9'(SELEC' +
      'T COUNT(ColumnInfo.COLUMN_NAME) AS ColCount'#13#10#9' FROM INFORMATION_' +
      'SCHEMA.COLUMNS ColumnInfo '#13#10#9' WHERE ColumnInfo.TABLE_NAME = @TAB' +
      'LENAME)'#13#10#13#10'WHILE @COLCOUNT > 1'#13#10'BEGIN'#13#10#9'SET @SQL = @SQL + '#39'NULL,' +
      ' '#39#9#13#10#9'SET @COLCOUNT = @COLCOUNT - 1'#13#10'END'#13#10#13#10'SET @SQL = '#39' UNION A' +
      'LL SELECT TOP 5 '#39' + @SQL +'#39' NULL FROM '#39' +@TABLENAME'#13#10#13#10'SELECT @S' +
      'QL '
    Parameters = <
      item
        Name = 'Tablename'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 328
    Top = 160
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 336
    Top = 288
  end
  object pmTraining: TPopupMenu
    Left = 824
    Top = 440
    object Delete1: TMenuItem
      Caption = 'Delete'
      OnClick = Delete1Click
    end
  end
  object delTrainingTime: TADOCommand
    CommandText = 'DELETE FROM Training_Time WHERE ID = :ID'
    Connection = dmEmployeeTraining.dbMPCS
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1104
    Top = 208
  end
end
