inherited frmEmployees: TfrmEmployees
  Left = 2104
  Top = 53
  Caption = 'Employee List'
  ClientHeight = 338
  Menu = MainMenu1
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 319
    ExplicitTop = 783
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1476
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 496
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 40
      Caption = 'ToolBar1'
      Images = dmEmployees.pctImages
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEmployees
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 40
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEmployees
      end
      object ToolButton1: TToolButton
        Left = 80
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 88
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEmployees
      end
      object btnExpandAll: TPCTExpandAll
        Left = 128
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEmployees
      end
      object ToolButton2: TToolButton
        Left = 168
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnNewEmployee: TToolButton
        Left = 176
        Top = 0
        Hint = 'Enter a New Employee'
        Caption = 'New Employee'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewEmployeeClick
      end
      object ToolButton3: TToolButton
        Left = 216
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 224
        Top = 0
        Hint = 'Print'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 264
        Top = 0
        Hint = 'Print Preview'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPageSetup: TPCTPageSetup
        Left = 304
        Top = 0
        Hint = 'Page Setup'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 352
        Top = 0
        Caption = 'btnExportToExcel'
        ImageIndex = 7
        OnClick = btnExportToExcelClick
      end
    end
  end
  object pnlEmployees: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 658
    Height = 278
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Employees'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1476
    ExplicitHeight = 742
    object grdEmployees: TcxGrid
      Left = 1
      Top = 24
      Width = 650
      Height = 247
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdEmployeesActiveTabChanged
      ExplicitWidth = 1468
      ExplicitHeight = 711
      object tvActiveEmployees: TcxGridDBTableView
        OnMouseDown = tvActiveEmployeesMouseDown
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        OnCellDblClick = tvActiveEmployeesCellDblClick
        OnEditing = tvActiveEmployeesEditing
        DataController.DataSource = dsActive
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvActiveEmployeesFullName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvActiveEmployeesFullName
          end>
        DataController.OnCompare = tvActiveEmployeesDataControllerCompare
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        Styles.Header = dmEmployees.styBold
        OnCustomDrawColumnHeader = tvActiveEmployeesCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvActiveEmployeesCustomDrawGroupCell
        object tvActiveEmployeesID: TcxGridDBColumn
          Caption = 'Emp. ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesManagerID: TcxGridDBColumn
          Caption = 'Manager ID'
          DataBinding.FieldName = 'ManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesPositionID: TcxGridDBColumn
          Caption = 'Position ID'
          DataBinding.FieldName = 'PositionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesMainDepartmentID: TcxGridDBColumn
          Caption = 'Main DeptID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesDepartmentID: TcxGridDBColumn
          Caption = 'Depart. ID'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesStatusID: TcxGridDBColumn
          Caption = 'Status ID'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesBadgeNumber: TcxGridDBColumn
          Caption = 'Badge#'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '000000'
          HeaderAlignmentHorz = taCenter
        end
        object tvActiveEmployeesFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 120
        end
        object tvActiveEmployeesFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvActiveEmployeesMiddleName: TcxGridDBColumn
          DataBinding.FieldName = 'MiddleName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvActiveEmployeesLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvActiveEmployeesStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'EmployeeStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvEmployeesSTATUSStylesGetContentStyle
          Width = 67
        end
        object tvActiveEmployeesJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiveEmployeesMainDepartment: TcxGridDBColumn
          Caption = 'Groups'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveEmployeesIntermediateDepartment: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'IntermediateDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveEmployeesDepartment: TcxGridDBColumn
          Caption = 'Sub Department'
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvActiveEmployeesManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 111
        end
        object tvActiveEmployeesHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvActiveEmployeesTerminationDate: TcxGridDBColumn
          Caption = 'Term. Date'
          DataBinding.FieldName = 'TerminationDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvActiveEmployeesRehireable: TcxGridDBColumn
          Caption = 'Re hire'
          DataBinding.FieldName = 'Rehireable'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 36
        end
        object tvActiveEmployeesRehireDate: TcxGridDBColumn
          Caption = 'Rehire Date'
          DataBinding.FieldName = 'RehireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesBellSchedule: TcxGridDBColumn
          Caption = 'Bell Schedule'
          DataBinding.FieldName = 'BellSchedule'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveEmployeesNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvActiveEmployeesPhotoFileName: TcxGridDBColumn
          Caption = 'Photo File Name'
          DataBinding.FieldName = 'PhotoFileName'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = 'file://'
          OnGetDisplayText = tvActiveEmployeesPhotoFileNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvActiveEmployeesReffered: TcxGridDBColumn
          Caption = 'Referred'
          DataBinding.FieldName = 'Reffered'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveEmployeesPCTUserID: TcxGridDBColumn
          Caption = 'Link To PCT User'
          DataBinding.FieldName = 'PCTUserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvActiveEmployeesTrainingEmployeeID: TcxGridDBColumn
          Caption = 'Link To Employee Task Track.'
          DataBinding.FieldName = 'TrainingEMployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveEmployeesCreatedBy: TcxGridDBColumn
          Caption = 'Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveEmployeesCreatedDate: TcxGridDBColumn
          Caption = 'Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvActiveEmployeesAssetCount: TcxGridDBColumn
          Caption = '# of Assets'
          DataBinding.FieldName = 'AssetCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvActiveEmployeesVerbals: TcxGridDBColumn
          Caption = 'Progressive Discipline'
          DataBinding.FieldName = 'Verbals'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvActiveEmployeesPoints: TcxGridDBColumn
          DataBinding.FieldName = 'Points'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#'
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvActiveEmployeesGender: TcxGridDBColumn
          DataBinding.FieldName = 'Gender'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveEmployeesNotices: TcxGridDBColumn
          DataBinding.FieldName = 'Notices'
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvActiveEmployeesPremiumPayCount: TcxGridDBColumn
          Caption = '# of Premium Pay'
          DataBinding.FieldName = 'PremiumPayCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveEmployeesYearsEmployeed: TcxGridDBColumn
          Caption = 'Years of Service'
          DataBinding.FieldName = 'YearsWithP'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvActiveEmployeesMilestone: TcxGridDBColumn
          DataBinding.FieldName = 'Milestone'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0 Yrs'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvActiveEmployeesAutoInsuranceRequired: TcxGridDBColumn
          Caption = 'Auto Insurance Required'
          DataBinding.FieldName = 'AutoInsuranceRequired'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesAutoInsuranceExpireDate: TcxGridDBColumn
          Caption = 'Auto Insurance Expiration'
          DataBinding.FieldName = 'AutoInsuranceExpireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvActiveEmployeesAutoLicenseExpireDate: TcxGridDBColumn
          Caption = 'Auto License Expiration'
          DataBinding.FieldName = 'AutoLicenseExpireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object tvNewHires: TcxGridDBTableView
        OnMouseDown = tvActiveEmployeesMouseDown
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        OnCellDblClick = tvNewHiresCellDblClick
        OnEditing = tvActiveEmployeesEditing
        DataController.DataSource = dsNewHires
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = tvNewHiresFullName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvNewHiresFullName
          end>
        DataController.OnCompare = tvActiveEmployeesDataControllerCompare
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        Styles.Header = dmEmployees.styBold
        OnCustomDrawColumnHeader = tvActiveEmployeesCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvActiveEmployeesCustomDrawGroupCell
        object tvNewHiresID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNewHiresManagerID: TcxGridDBColumn
          Caption = 'Manager ID'
          DataBinding.FieldName = 'ManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNewHiresPositionID: TcxGridDBColumn
          Caption = 'Position ID'
          DataBinding.FieldName = 'PositionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNewHiresMainDepartmentID: TcxGridDBColumn
          Caption = 'Main Dept.ID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNewHiresDepartmentID: TcxGridDBColumn
          Caption = 'Depart. ID'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNewHiresStatusID: TcxGridDBColumn
          Caption = 'Status ID'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvNewHiresBadgeNumber: TcxGridDBColumn
          Caption = 'Badge#'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '000000'
          HeaderAlignmentHorz = taCenter
        end
        object tvNewHiresFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 125
        end
        object tvNewHiresFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvNewHiresMiddleName: TcxGridDBColumn
          DataBinding.FieldName = 'MiddleName'
          Visible = False
          Width = 88
        end
        object tvNewHiresLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvNewHiresEmployeeStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'EmployeeStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvEmployeesSTATUSStylesGetContentStyle
          Width = 75
        end
        object tvNewHiresJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvNewHiresMainDepartment: TcxGridDBColumn
          Caption = 'Group'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNewHiresDepartment: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'IntermediateDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvNewHiresManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvNewHiresHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvNewHiresTerminationDate: TcxGridDBColumn
          Caption = 'Term Date'
          DataBinding.FieldName = 'TerminationDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvNewHiresRehireable: TcxGridDBColumn
          Caption = 'Re hire'
          DataBinding.FieldName = 'Rehireable'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 36
        end
        object tvNewHiresNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          Width = 250
        end
        object tvNewHiresPhotoFileName: TcxGridDBColumn
          Caption = 'Photo File Name'
          DataBinding.FieldName = 'PhotoFileName'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = 'file://'
          OnGetDisplayText = tvActiveEmployeesPhotoFileNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvNewHiresPCTUserID: TcxGridDBColumn
          Caption = 'Link To PCT User'
          DataBinding.FieldName = 'PCTUserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvNewHiresTrainingEmployeeID: TcxGridDBColumn
          Caption = 'Link To Employee Task Track.'
          DataBinding.FieldName = 'TrainingEmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvNewHiresCreatedBy: TcxGridDBColumn
          Caption = 'Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvNewHiresCreatedDate: TcxGridDBColumn
          Caption = 'Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvNewHiresAssetCount: TcxGridDBColumn
          Caption = '# of Assets'
          DataBinding.FieldName = 'AssetCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvNewHiresPoints: TcxGridDBColumn
          DataBinding.FieldName = 'Points'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvNewHiresGender: TcxGridDBColumn
          DataBinding.FieldName = 'Gender'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object tvTerminations: TcxGridDBTableView
        OnMouseDown = tvActiveEmployeesMouseDown
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        OnCellDblClick = tvTerminationsCellDblClick
        OnEditing = tvActiveEmployeesEditing
        DataController.DataSource = dsTerminations
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvTerminationsFullName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTerminationsFullName
          end>
        DataController.OnCompare = tvActiveEmployeesDataControllerCompare
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        Styles.Header = dmEmployees.styBold
        OnCustomDrawColumnHeader = tvActiveEmployeesCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvActiveEmployeesCustomDrawGroupCell
        object tvTerminationsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTerminationsManagerID: TcxGridDBColumn
          Caption = 'Manager ID'
          DataBinding.FieldName = 'ManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTerminationsPositionID: TcxGridDBColumn
          Caption = 'Position ID'
          DataBinding.FieldName = 'PositionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTerminationsMainDepartmentID: TcxGridDBColumn
          Caption = 'Main Dept. ID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTerminationsDepartmentID: TcxGridDBColumn
          Caption = 'Depart. ID'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTerminationsStatusID: TcxGridDBColumn
          Caption = 'Status ID'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvTerminationsBadgeNumber: TcxGridDBColumn
          Caption = 'Badge#'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '000000'
          HeaderAlignmentHorz = taCenter
        end
        object tvTerminationsFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 125
        end
        object tvTerminationsFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvTerminationsMiddleName: TcxGridDBColumn
          DataBinding.FieldName = 'MiddleName'
          Visible = False
          Width = 88
        end
        object tvTerminationsLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvTerminationsEmployeeStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'EmployeeStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvEmployeesSTATUSStylesGetContentStyle
          Width = 75
        end
        object tvTerminationsJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTerminationsMainDepartment: TcxGridDBColumn
          Caption = 'Group'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 75
        end
        object tvTerminationsDepartment: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'IntermediateDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTerminationsManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTerminationsHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvTerminationsTerminationDate: TcxGridDBColumn
          Caption = 'Term Date'
          DataBinding.FieldName = 'TerminationDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvTerminationsTerminationReason: TcxGridDBColumn
          Caption = 'Termination Reason'
          DataBinding.FieldName = 'TerminationReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvTerminationsTerminationNotes: TcxGridDBColumn
          Caption = 'Termination Notes'
          DataBinding.FieldName = 'TerminationNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvTerminationsRehireable: TcxGridDBColumn
          Caption = 'Re hire'
          DataBinding.FieldName = 'Rehireable'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 36
        end
        object tvTerminationsNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          Visible = False
          Width = 250
        end
        object tvTerminationsPhotoFileName: TcxGridDBColumn
          Caption = 'Photo File Name'
          DataBinding.FieldName = 'PhotoFileName'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = 'file://'
          OnGetDisplayText = tvActiveEmployeesPhotoFileNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTerminationsPCTUserID: TcxGridDBColumn
          Caption = 'Link To PCT User'
          DataBinding.FieldName = 'PCTUserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTerminationsTrainingEmployeeID: TcxGridDBColumn
          Caption = 'Link To Employee Task Track.'
          DataBinding.FieldName = 'TrainingEmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTerminationsCreatedBy: TcxGridDBColumn
          Caption = 'Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTerminationsCreatedDate: TcxGridDBColumn
          Caption = 'Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvTerminationsAssetCount: TcxGridDBColumn
          Caption = '# of Assets'
          DataBinding.FieldName = 'AssetCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTerminationsPoints: TcxGridDBColumn
          DataBinding.FieldName = 'Points'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvTerminationsGender: TcxGridDBColumn
          DataBinding.FieldName = 'Gender'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvTerminationsPremiumPayCount: TcxGridDBColumn
          Caption = '# of Premium Pay'
          DataBinding.FieldName = 'PremiumPayCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTerminationsYearsWithP: TcxGridDBColumn
          Caption = 'Years of Service'
          DataBinding.FieldName = 'YearsWithP'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTerminationsMilestone: TcxGridDBColumn
          DataBinding.FieldName = 'Milestone'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
      end
      object tvOnLeave: TcxGridDBTableView
        OnMouseDown = tvActiveEmployeesMouseDown
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        OnCellDblClick = tvOnLeaveCellDblClick
        OnEditing = tvActiveEmployeesEditing
        DataController.DataSource = dsOnLeave
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvOnLeaveFullName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOnLeaveFullName
          end>
        DataController.OnCompare = tvActiveEmployeesDataControllerCompare
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        Styles.Header = dmEmployees.styBold
        OnCustomDrawColumnHeader = tvActiveEmployeesCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvActiveEmployeesCustomDrawGroupCell
        object tvOnLeaveID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOnLeaveManagerID: TcxGridDBColumn
          Caption = 'Manager ID'
          DataBinding.FieldName = 'ManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOnLeavePositionID: TcxGridDBColumn
          Caption = 'Position ID'
          DataBinding.FieldName = 'PositionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOnLeaveMainDepartmentID: TcxGridDBColumn
          Caption = 'Main Dept.ID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOnLeaveDepartmentID: TcxGridDBColumn
          Caption = 'Depart. ID'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOnLeaveStatusID: TcxGridDBColumn
          Caption = 'Status ID'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOnLeaveBadgeNumber: TcxGridDBColumn
          Caption = 'Badge#'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '000000'
          HeaderAlignmentHorz = taCenter
        end
        object tvOnLeaveFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 125
        end
        object tvOnLeaveFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvOnLeaveMiddleName: TcxGridDBColumn
          DataBinding.FieldName = 'MiddleName'
          Visible = False
          Width = 88
        end
        object tvOnLeaveLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvOnLeaveEmployeeStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'EmployeeStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvEmployeesSTATUSStylesGetContentStyle
          Width = 75
        end
        object tvOnLeaveJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOnLeaveMainDepartment: TcxGridDBColumn
          Caption = 'Group'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvOnLeaveDepartment: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'IntermediateDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOnLeaveManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvOnLeaveHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvOnLeaveTerminationDate: TcxGridDBColumn
          Caption = 'Term Date'
          DataBinding.FieldName = 'TerminationDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvOnLeaveRehireable: TcxGridDBColumn
          Caption = 'Re hire'
          DataBinding.FieldName = 'Rehireable'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 36
        end
        object tvOnLeaveNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          Width = 250
        end
        object tvOnLeavePhotoFileName: TcxGridDBColumn
          Caption = 'Photo File Name'
          DataBinding.FieldName = 'PhotoFileName'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = 'file://'
          OnGetDisplayText = tvActiveEmployeesPhotoFileNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOnLeavePCTUserID: TcxGridDBColumn
          Caption = 'Link To PCT User'
          DataBinding.FieldName = 'PCTUserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvOnLeaveTrainingEmployeeID: TcxGridDBColumn
          Caption = 'Link To Employee Task Track.'
          DataBinding.FieldName = 'TrainingEmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvOnLeaveCreatedBy: TcxGridDBColumn
          Caption = 'Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvOnLeaveCreatedDate: TcxGridDBColumn
          Caption = 'Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvOnLeaveAssetCount: TcxGridDBColumn
          Caption = '# of Assets'
          DataBinding.FieldName = 'AssetCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOnLeavePoints: TcxGridDBColumn
          DataBinding.FieldName = 'Points'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvOnLeaveGender: TcxGridDBColumn
          DataBinding.FieldName = 'Gender'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object tvAll: TcxGridDBTableView
        OnMouseDown = tvActiveEmployeesMouseDown
        FindPanel.Behavior = fcbSearch
        FindPanel.DisplayMode = fpdmAlways
        OnCellDblClick = tvAllCellDblClick
        OnEditing = tvActiveEmployeesEditing
        DataController.DataSource = dsAll
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvAllFullName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAllFullName
          end>
        DataController.OnCompare = tvActiveEmployeesDataControllerCompare
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        Styles.Header = dmEmployees.styBold
        OnCustomDrawColumnHeader = tvActiveEmployeesCustomDrawColumnHeader
        OnCustomDrawGroupCell = tvActiveEmployeesCustomDrawGroupCell
        object tvAllID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllManagerID: TcxGridDBColumn
          Caption = 'Manager ID'
          DataBinding.FieldName = 'ManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllPositionID: TcxGridDBColumn
          Caption = 'Position ID'
          DataBinding.FieldName = 'PositionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllMainDepartmentID: TcxGridDBColumn
          Caption = 'Main Dept.ID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllDepartmentID: TcxGridDBColumn
          Caption = 'Depart. ID'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllStatusID: TcxGridDBColumn
          Caption = 'Status ID'
          DataBinding.FieldName = 'StatusID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllBadgeNumber: TcxGridDBColumn
          Caption = 'Badge#'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '000000'
          HeaderAlignmentHorz = taCenter
        end
        object tvAllFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 125
        end
        object tvAllFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAllMiddleName: TcxGridDBColumn
          DataBinding.FieldName = 'MiddleName'
          Visible = False
          Width = 88
        end
        object tvAllLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvAllEmployeeStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'EmployeeStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvEmployeesSTATUSStylesGetContentStyle
          Width = 75
        end
        object tvAllJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAllMainDepartment: TcxGridDBColumn
          Caption = 'Group'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAllDepartment: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'IntermediateDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAllManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvAllTerminationDate: TcxGridDBColumn
          Caption = 'Term Date'
          DataBinding.FieldName = 'TerminationDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvAllRehireable: TcxGridDBColumn
          Caption = 'Re hire'
          DataBinding.FieldName = 'Rehireable'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 36
        end
        object tvAllNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          Width = 250
        end
        object tvAllPhotoFileName: TcxGridDBColumn
          Caption = 'Photo File Name'
          DataBinding.FieldName = 'PhotoFileName'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = 'file://'
          OnGetDisplayText = tvActiveEmployeesPhotoFileNameGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAllPCTUserID: TcxGridDBColumn
          Caption = 'Link To PCT User'
          DataBinding.FieldName = 'PCTUserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllTrainingEmployeeID: TcxGridDBColumn
          Caption = 'Link To Employee Task Track.'
          DataBinding.FieldName = 'TrainingEmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllCreatedBy: TcxGridDBColumn
          Caption = 'Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAllCreatedDate: TcxGridDBColumn
          Caption = 'Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvAllAssetCount: TcxGridDBColumn
          Caption = '# of Assets'
          DataBinding.FieldName = 'AssetCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAllPoints: TcxGridDBColumn
          DataBinding.FieldName = 'Points'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvAllGender: TcxGridDBColumn
          DataBinding.FieldName = 'Gender'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object tvPending: TcxGridDBTableView
        OnDblClick = tvPendingDblClick
        FindPanel.Behavior = fcbSearch
        OnEditing = tvActiveEmployeesEditing
        DataController.DataSource = dsPending
        DataController.KeyFieldNames = 'EmployeeID'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        Styles.Header = dmEmployees.styBold
        OnCustomDrawColumnHeader = tvActiveEmployeesCustomDrawColumnHeader
        object tvPendingStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPendingEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPendingManagerID: TcxGridDBColumn
          DataBinding.FieldName = 'ManagerID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPendingFirstName: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'FirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPendingLastName: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'LastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPendingFullName: TcxGridDBColumn
          Caption = 'Name'
          DataBinding.FieldName = 'FullName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPendingTargetStartDate: TcxGridDBColumn
          Caption = 'Target Start Date'
          DataBinding.FieldName = 'TargetStartDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPendingJobTitleID: TcxGridDBColumn
          DataBinding.FieldName = 'JobTitleID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPendingJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPendingDepartmentID: TcxGridDBColumn
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPendingDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPendingLocationID: TcxGridDBColumn
          DataBinding.FieldName = 'LocationID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPendingLocation: TcxGridDBColumn
          DataBinding.FieldName = 'Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPendingLoggedBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 65
        end
        object tvPendingNewEmpLoggedBy: TcxGridDBColumn
          Caption = 'New Emp. Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPendingLoggedDate: TcxGridDBColumn
          Caption = 'New Emp. Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPendingSubmittedtoHRBy: TcxGridDBColumn
          DataBinding.FieldName = 'SubmittedtoHRBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 65
        end
        object tvPendingNewEmpSubmittedBy: TcxGridDBColumn
          Caption = 'Submitted to Manager By'
          DataBinding.FieldName = 'SubmittedtoManagerBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPendingSubmittedtoHRDate: TcxGridDBColumn
          Caption = 'Submitted to Manager Date'
          DataBinding.FieldName = 'SubmittedtoManagerDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvActiveEmployees: TcxGridLevel
        Caption = 'Active Employees'
        GridView = tvActiveEmployees
      end
      object lvNewHires: TcxGridLevel
        Caption = 'New Hires'
        GridView = tvNewHires
        Visible = False
      end
      object lvOnLeave: TcxGridLevel
        Caption = 'On Leave'
        GridView = tvOnLeave
        Visible = False
      end
      object lvTerminations: TcxGridLevel
        Caption = 'Terminations'
        GridView = tvTerminations
      end
      object lvAll: TcxGridLevel
        Caption = 'All'
        GridView = tvAll
      end
      object lvPending: TcxGridLevel
        Caption = 'Pending New Employees'
        GridView = tvPending
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 656
    Top = 22
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 614
    Top = 22
  end
  inherited tmrCheckUpdate: TTimer
    Left = 698
    Top = 22
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 782
    Top = 22
  end
  object dsActive: TDataSource
    DataSet = qryActive
    Left = 48
    Top = 283
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 824
    Top = 23
  end
  object MainMenu1: TMainMenu
    Left = 340
    Top = 230
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ypes1: TMenuItem
        Caption = 'Types'
        OnClick = ypes1Click
      end
      object Points1: TMenuItem
        Caption = 'Points'
        OnClick = Points1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object AuxPhoneList1: TMenuItem
        Caption = 'Aux. Phone List'
        OnClick = AuxPhoneList1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object SeatingChart1: TMenuItem
        Caption = 'Seating Chart'
        OnClick = SeatingChart1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object N4: TMenuItem
        Caption = 'Call-Ins'
        OnClick = N4Click
      end
    end
  end
  object dsTerminations: TDataSource
    DataSet = qryTerminations
    Left = 104
    Top = 283
  end
  object dsNewHires: TDataSource
    DataSet = qryNewHires
    Left = 76
    Top = 283
  end
  object qryActive: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vEmployeeList'
      'WHERE EmployeeStatus IN ('#39'Active'#39', '#39'Leave'#39')')
    Left = 48
    Top = 254
  end
  object qryNewHires: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vEmployeeList'
      'WHERE HireDate >= (DATEADD(mm,-3,GETDATE()))'
      #9'AND StatusID = 1')
    Left = 77
    Top = 254
  end
  object qryTerminations: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT EL.*'
      #9',TR.Reason AS TerminationReason'
      #9',FL.TerminationNotes'
      'FROM vEmployeeList EL'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9',EmployeeID'
      #9#9#9',TerminationReasonID'
      #9#9#9',TerminationReason AS TerminationNotes'
      #9#9'FROM Changelog_EmployeeReHire AS LF1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM Changelog_EmployeeReHire AS LF2'
      #9#9#9#9#9'WHERE (LF2.EmployeeID = LF1.EmployeeID)'
      #9#9#9#9#9'GROUP BY EmployeeID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS FL ON FL.EmployeeID = EL.ID'
      
        #9'LEFT OUTER JOIN TerminationReason TR ON TR.ID = EL.TerminationR' +
        'easonID'
      'WHERE TerminationDate IS NOT NULL AND EmployeeStatus <> '#39'Active'#39)
    Left = 105
    Top = 254
  end
  object qryOnLeave: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vEmployeeList'
      'WHERE EmployeeStatus = '#39'Leave'#39)
    Left = 133
    Top = 254
  end
  object dsOnLeave: TDataSource
    DataSet = qryOnLeave
    Left = 132
    Top = 283
  end
  object qryAll: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vEmployeeList'
      '')
    Left = 161
    Top = 254
  end
  object dsAll: TDataSource
    DataSet = qryAll
    Left = 160
    Top = 283
  end
  object dxSpellChecker1: TdxSpellChecker
    AutoCorrectOptions.Active = True
    AutoLoadDictionaries = True
    CheckAsYouTypeOptions.Active = True
    DictionaryItems = <
      item
        DictionaryTypeClassName = 'TdxHunspellDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\en_US.dic'
        DictionaryType.GrammarPath = '..\Dictionary\en_US.aff'
        DictionaryType.Language = 1033
      end
      item
        DictionaryTypeClassName = 'TdxUserSpellCheckerDictionary'
        DictionaryType.DictionaryPath = '..\Dictionary\User.dic'
      end>
    UseThreadedLoad = True
    Left = 112
    Top = 363
  end
  object pmPeriod: TPopupMenu
    Left = 104
    Top = 418
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 27263112
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdEmployees
    PopupMenus = <>
    Left = 104
    Top = 473
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 536
    Top = 265
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdEmployees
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
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Employees')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45765.338971446760000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 792
    Top = 249
  end
  object qryPending: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.ID AS EmployeeID'
      #9',E.ManagerID'
      #9',E.FirstName'
      #9',E.LastName'
      #9',ISNULL(E.FirstName,'#39#39')+'#39' '#39'+ ISNULL(E.LastName,'#39#39') AS FullName'
      #9',E.TargetStartDate'
      #9',E.JobTitleID'
      #9',E.DepartmentID'
      #9',E.LocationID'
      #9',E.CreatedBy'
      #9',E.CreatedDate'
      #9',NER.SubmittedtoManagerBy'
      #9',NER.SubmittedtoManagerDate'
      #9',J.FriendlyName AS JobTitle'
      #9',D.FriendlyName AS Department'
      #9',L.FriendlyName AS Location'
      ' '#9',CASE '
      #9#9'WHEN NER.CompleteDate IS NOT NULL THEN '#39'Completed'#39
      #9#9'WHEN NER.SubmittedtoITDate IS NOT NULL THEN '#39'Submitted to IT'#39
      
        #9#9'WHEN NER.SubmittedtoManagerDate IS NOT NULL THEN '#39'Submitted to' +
        ' Manager'#39
      #9#9'WHEN NER.EmployeeID IS NULL THEN '#39'Pending...'#39
      #9' END AS Stage'
      'FROM HR.dbo.Employees E'
      
        #9'LEFT OUTER JOIN HR.dbo.NewEmployeeRequests NER ON E.ID = NER.Em' +
        'ployeeID'
      #9'LEFT OUTER JOIN HR.dbo.JobTitles J ON J.ID = E.JobTitleID'
      #9'LEFT OUTER JOIN HR.dbo.Departments D ON D.ID = E.DepartmentID'
      #9'LEFT OUTER JOIN HR.dbo.Locations L ON L.ID = E.LocationID'
      'WHERE E.StatusID = 5')
    Left = 200
    Top = 254
  end
  object dsPending: TDataSource
    DataSet = qryPending
    Left = 200
    Top = 283
  end
end
