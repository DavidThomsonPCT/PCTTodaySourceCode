object frmAssignedEmployee: TfrmAssignedEmployee
  Left = 0
  Top = 0
  Caption = 'Assigned Employee'
  ClientHeight = 682
  ClientWidth = 441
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
    Width = 441
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 350
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
    end
  end
  object pnlDepartment: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 441
    Height = 641
    Align = alClient
    Buttons = []
    Caption = 'Department'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 350
    ExplicitHeight = 401
    object grdEmployee: TcxGrid
      Left = 1
      Top = 24
      Width = 433
      Height = 610
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 342
      ExplicitHeight = 370
      object tvEmployee: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsDeptEmployees
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to assign an Employee'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.GridLines = glNone
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        object tvEmployeeDepartmentID: TcxGridDBColumn
          Caption = 'Dept ID'
          DataBinding.FieldName = 'DepartmentID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvEmployeeEmployeeID: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'EmployeeID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsEmployees
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvEmployeeStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvEmployee: TcxGridLevel
        GridView = tvEmployee
      end
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 176
    Top = 152
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object qryEmployees: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID AS EmployeeID'#13#10#9',FullName'#13#10#9',EmployeeStatus '#13#10'FROM ' +
      'HR.dbo.vEmployeeList'#13#10'--WHERE EmployeeStatus = '#39'Active'#39#13#10'ORDER B' +
      'Y FullName'
    Parameters = <>
    Left = 193
    Top = 215
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 193
    Top = 271
  end
  object datDeptEmployees: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT DepartmentID'#13#10#9',EmployeeID'#13#10'FROM DesEngDeptEmployees'#13#10'WHE' +
      'RE DepartmentID = :DepartmentID'
    Parameters = <
      item
        Name = 'DepartmentID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 81
    Top = 167
  end
  object dsDeptEmployees: TDataSource
    DataSet = cdsDeptEmployees
    Left = 81
    Top = 287
  end
  object cdsDeptEmployees: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDeptEmployees'
    OnNewRecord = cdsDeptEmployeesNewRecord
    Left = 81
    Top = 247
    object cdsDeptEmployeesDepartmentID: TIntegerField
      FieldName = 'DepartmentID'
    end
    object cdsDeptEmployeesEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
    end
    object cdsDeptEmployeesStatus: TStringField
      FieldKind = fkLookup
      FieldName = 'Status'
      LookupDataSet = qryEmployees
      LookupKeyFields = 'EmployeeID'
      LookupResultField = 'EmployeeStatus'
      KeyFields = 'EmployeeID'
      ProviderFlags = []
      Lookup = True
    end
  end
  object dspDeptEmployees: TDataSetProvider
    DataSet = datDeptEmployees
    Left = 81
    Top = 207
  end
  object qryDepartment: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',Department'#13#10'FROM DesEngDepartments'#13#10'WHERE ID = :D' +
      'epartmentID'
    Parameters = <
      item
        Name = 'DepartmentID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 257
    Top = 159
  end
end
