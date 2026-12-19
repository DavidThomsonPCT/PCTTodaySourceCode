object frmSubDepartmentErrorGoals: TfrmSubDepartmentErrorGoals
  Left = 0
  Top = 0
  Caption = 'Sub Department Error Goals'
  ClientHeight = 747
  ClientWidth = 621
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
    Width = 621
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
      Images = dmDeptErrorByRevenueReport.ButtonImageList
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
    Width = 621
    Height = 706
    Align = alClient
    TabOrder = 1
    object tvSubDepartment: TcxGridDBTableView
      OnEditing = tvSubDepartmentEditing
      DataController.DataSource = dsSubDepartment
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'SubDeptID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSubDepartmentDepartment
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSubDepartmentDepartment
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmDeptErrorByRevenueReport.styOddRow
      OnCustomDrawColumnHeader = tvSubDepartmentCustomDrawColumnHeader
      object tvSubDepartmentSubDeptID: TcxGridDBColumn
        Caption = 'Sub Dept  ID'
        DataBinding.FieldName = 'SubDeptID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSubDepartmentDeptID: TcxGridDBColumn
        Caption = 'Dept ID'
        DataBinding.FieldName = 'DeptID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSubDepartmentDepartment: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSubDepartmentDescription: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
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
  object datSubDepartment: TFDQuery
    Connection = dmDeptErrorByRevenueReport.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'S.*'
      #9',D.Description AS Department'
      'FROM ErrorSubDepartments S'
      #9'LEFT OUTER JOIN ErrorDepartments D ON D.DeptID = S.DeptID'
      '')
    Left = 368
    Top = 256
  end
  object dsSubDepartment: TDataSource
    DataSet = datSubDepartment
    Left = 368
    Top = 320
  end
  object ActionList1: TActionList
    Images = dmDeptErrorByRevenueReport.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 328
    Top = 152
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
end
