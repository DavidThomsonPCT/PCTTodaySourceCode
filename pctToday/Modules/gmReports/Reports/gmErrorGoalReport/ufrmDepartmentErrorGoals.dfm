object frmDepartmentErrorGoals: TfrmDepartmentErrorGoals
  Left = 0
  Top = 0
  Caption = 'Department Error Goals'
  ClientHeight = 672
  ClientWidth = 444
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
    Width = 444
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
  object grdDepartment: TcxGrid
    Left = 0
    Top = 41
    Width = 444
    Height = 631
    Align = alClient
    TabOrder = 1
    object tvDepartment: TcxGridDBTableView
      DataController.DataSource = dsGoals
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'DepartmentID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDepartmentYear
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDepartmentYear
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.InfoText = 'Click here to add a new Department Goal'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmErrorGoalReport.styOddRow
      OnCustomDrawColumnHeader = tvDepartmentCustomDrawColumnHeader
      object tvDepartmentYear: TcxGridDBColumn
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
      object tvDepartmentDepartmentID: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'DepartmentID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDepartments
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDepartmentGoal: TcxGridDBColumn
        DataBinding.FieldName = 'Goal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
    end
    object lvDepartment: TcxGridLevel
      GridView = tvDepartment
    end
  end
  object datGoals: TFDQuery
    Connection = dmErrorGoalReport.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorDepartmentGoals S'
      ''
      '')
    Left = 64
    Top = 208
  end
  object dsGoals: TDataSource
    DataSet = datGoals
    Left = 56
    Top = 264
  end
  object ActionList1: TActionList
    Images = dmErrorGoalReport.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 120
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
  object qryDepartments: TFDQuery
    Connection = dmErrorGoalReport.conMPCS
    SQL.Strings = (
      'SELECT DeptID'
      #9',Description'
      'FROM ErrorDepartments'
      'WHERE InactiveDate IS NULL'
      'ORDER BY Description')
    Left = 176
    Top = 208
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 176
    Top = 264
  end
end
