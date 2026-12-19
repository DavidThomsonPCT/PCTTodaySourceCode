object frmSubDepartmentErrorGoals: TfrmSubDepartmentErrorGoals
  Left = 0
  Top = 0
  Caption = 'Sub Department Error Goals'
  ClientHeight = 747
  ClientWidth = 684
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 684
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 78
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmErrorGoalReport.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton3: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
    end
  end
  object grdSubDepartment: TcxGrid
    Left = 0
    Top = 41
    Width = 684
    Height = 706
    Align = alClient
    TabOrder = 1
    object tvSubDepartment: TcxGridDBTableView
      DataController.DataSource = dsGoals
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'DepartmentID;SubDepartmentID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSubDepartmentYear
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSubDepartmentYear
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new Sub Department Goal'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmErrorGoalReport.styOddRow
      OnCustomDrawColumnHeader = tvSubDepartmentCustomDrawColumnHeader
      object tvSubDepartmentYear: TcxGridDBColumn
        DataBinding.FieldName = 'Year'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0000'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSubDepartmentDepartmentID: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'DepartmentID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'DepartmentID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDepartments
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSubDepartmentSubDepartmentID: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDepartmentID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'SubDeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSubDepartments
        OnGetPropertiesForEdit = tvSubDepartmentSubDepartmentIDGetPropertiesForEdit
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSubDepartmentGoal: TcxGridDBColumn
        DataBinding.FieldName = 'Goal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
    end
    object lvSubDepartment: TcxGridLevel
      GridView = tvSubDepartment
    end
  end
  object datGoals: TFDQuery
    BeforePost = datGoalsBeforePost
    Connection = dmErrorGoalReport.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorSubDepartmentGoals S'
      ''
      '')
    Left = 40
    Top = 184
  end
  object dsGoals: TDataSource
    DataSet = datGoals
    Left = 72
    Top = 184
  end
  object ActionList1: TActionList
    Images = dmErrorGoalReport.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 152
    Top = 136
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qrySubDepartments: TFDQuery
    Connection = dmErrorGoalReport.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorSubDepartments'
      'WHERE InactiveDate IS NULL'
      'ORDER BY Description')
    Left = 88
    Top = 320
  end
  object dsSubDepartments: TDataSource
    DataSet = qrySubDepartments
    Left = 120
    Top = 320
  end
  object qryDepartments: TFDQuery
    Connection = dmErrorGoalReport.conMPCS
    SQL.Strings = (
      'SELECT DeptID AS DepartmentID'
      #9',Description'
      'FROM ErrorDepartments'
      'WHERE InactiveDate IS NULL'
      'ORDER BY Description')
    Left = 72
    Top = 256
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 104
    Top = 256
  end
  object cxEditRepository1: TcxEditRepository
    Left = 288
    Top = 368
    PixelsPerInch = 96
    object cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.ListColumns = <>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
    end
  end
  object qryDeptSubDept: TFDQuery
    Filtered = True
    Connection = dmErrorGoalReport.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorSubDepartments'
      'WHERE InactiveDate IS NULL'
      'ORDER BY Description')
    Left = 80
    Top = 408
  end
  object dsDeptSubDept: TDataSource
    DataSet = qryDeptSubDept
    Left = 112
    Top = 408
  end
end
