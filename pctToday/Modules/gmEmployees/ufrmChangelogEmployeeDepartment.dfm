object frmChangelogEmployeeDepartment: TfrmChangelogEmployeeDepartment
  Left = 0
  Top = 0
  Caption = 'Employee Department History'
  ClientHeight = 493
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 26
    Width = 1078
    Height = 79
    Align = alTop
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
    TabOrder = 1
    object Label1: TLabel
      Left = 20
      Top = 24
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Name'
      FocusControl = edtFullName
    end
    object Label2: TLabel
      Left = 7
      Top = 51
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Title'
      FocusControl = edtJobTitle
    end
    object Label3: TLabel
      Left = 290
      Top = 24
      Width = 29
      Height = 13
      Alignment = taRightJustify
      Caption = 'Group'
      FocusControl = edtMainDepartment
    end
    object Label4: TLabel
      Left = 816
      Top = 24
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sub Dept.'
      FocusControl = edtDepartment
    end
    object Label5: TLabel
      Left = 277
      Top = 51
      Width = 42
      Height = 13
      Caption = 'Manager'
      FocusControl = edtManager
    end
    object Label6: TLabel
      Left = 564
      Top = 24
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Dept.'
      FocusControl = edtIntermediateDepartment
    end
    object edtFullName: TcxDBTextEdit
      Left = 53
      Top = 21
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtJobTitle: TcxDBTextEdit
      Left = 53
      Top = 48
      DataBinding.DataField = 'JobTitle'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtMainDepartment: TcxDBTextEdit
      Left = 325
      Top = 21
      DataBinding.DataField = 'MainDepartment'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 175
    end
    object edtDepartment: TcxDBTextEdit
      Left = 870
      Top = 21
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
    object edtManager: TcxDBTextEdit
      Left = 325
      Top = 48
      DataBinding.DataField = 'Manager'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 175
    end
    object edtIntermediateDepartment: TcxDBTextEdit
      Left = 597
      Top = 21
      DataBinding.DataField = 'IntermediateDepartment'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 175
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 105
    Width = 1078
    Height = 388
    Align = alClient
    Buttons = []
    Caption = 'Department History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdChangelog: TcxGrid
      Left = 1
      Top = 24
      Width = 1070
      Height = 357
      Align = alClient
      TabOrder = 0
      object tvChangelog: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvChangelogEditing
        DataController.DataSource = dsChangelog
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Employee Department'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        object tvChangelogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogEmployeeID: TcxGridDBColumn
          Caption = 'Emp. ID'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogDepartmentID: TcxGridDBColumn
          Caption = 'Departments'
          DataBinding.FieldName = 'DepartmentID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.DropDownWidth = 450
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Depts'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepts
          HeaderAlignmentHorz = taCenter
          Width = 442
        end
        object tvChangelogStartDate: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'StartDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object tvChangelogComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvChangelogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangelogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvChangelog: TcxGridLevel
        GridView = tvChangelog
      end
    end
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
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmEmployees.cxImages
    OnUpdate = ActionManager1Update
    Left = 544
    Top = 177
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
  end
  object datChangelog: TFDQuery
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM Changelog_EmployeeDepartment'
      'WHERE EmployeeID = :EmployeeID')
    Left = 152
    Top = 200
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 784
      end>
  end
  object qryEmployee: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.FullName'
      #9',E.JobTitle'
      #9',E.Manager'
      #9',E.MainDepartment'
      #9',E.IntermediateDepartment'
      #9',E.Department'
      'FROM vEmployeeList E'
      'WHERE E.ID = :EmployeeID')
    Left = 152
    Top = 248
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 784
      end>
  end
  object dsChangelog: TDataSource
    DataSet = datChangelog
    Left = 184
    Top = 200
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 184
    Top = 248
  end
  object updDepartmentID: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @MAINDEPTID INT'
      'DECLARE @DEPARTMENTID INT = :DepartmentID'
      'DECLARE @INTERDEPT INT'
      ''
      'SELECT '
      #9'@MAINDEPTID = MainDepartmentID'
      #9',@INTERDEPT  = IntermediateDepartmentID'
      'FROM Departments '
      'WHERE ID = @DEPARTMENTID'
      ''
      
        'UPDATE Employees SET DepartmentID = @DEPARTMENTID, MainDepartmen' +
        'tID = @MAINDEPTID, IntermediateDepartmentID = @INTERDEPT'
      'WHERE ID = :EmployeeID'
      '')
    ParamData = <
      item
        Name = 'DEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 288
    Top = 227
  end
  object qryDepts: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT D.*'
      #9',MD.Description AS MainDepartment'
      
        #9',ISNULL(FriendlyName,'#39#39')+'#39' - '#39'+ISNULL(ID.Description,'#39#39')+'#39' - '#39'+' +
        'ISNULL(MD.Description,'#39#39') AS Depts'
      'FROM Departments D'
      #9'INNER JOIN MainDepartments MD ON MD.ID = D.MainDepartmentID'
      
        #9'INNER JOIN IntermediateDepartments ID ON ID.ID = D.Intermediate' +
        'DepartmentID'
      'ORDER BY FriendlyName')
    Left = 464
    Top = 251
  end
  object dsDepts: TDataSource
    DataSet = qryDepts
    Left = 464
    Top = 307
  end
end
