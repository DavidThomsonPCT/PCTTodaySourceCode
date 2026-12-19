object frmChangelogEmployeeHire: TfrmChangelogEmployeeHire
  Left = 0
  Top = 0
  Caption = 'Employee Term. / Rehire History'
  ClientHeight = 493
  ClientWidth = 846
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
    Width = 846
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
    Width = 846
    Height = 73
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
      Top = 46
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Title'
      FocusControl = edtJobTitle
    end
    object Label3: TLabel
      Left = 325
      Top = 24
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Dept.'
      FocusControl = edtMainDepartment
    end
    object Label4: TLabel
      Left = 304
      Top = 43
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sub Dept.'
      FocusControl = edtDepartment
    end
    object Label5: TLabel
      Left = 592
      Top = 24
      Width = 42
      Height = 13
      Caption = 'Manager'
      FocusControl = edtManager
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
      Top = 43
      DataBinding.DataField = 'JobTitle'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtMainDepartment: TcxDBTextEdit
      Left = 358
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
      Left = 358
      Top = 43
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
    object edtManager: TcxDBTextEdit
      Left = 640
      Top = 21
      DataBinding.DataField = 'Manager'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 175
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 99
    Width = 846
    Height = 394
    Align = alClient
    Buttons = []
    Caption = 'Employee Term. / Rehire'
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
      Width = 838
      Height = 363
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
        NewItemRow.InfoText = 'Click here to add a new Term/ Rehire Dates'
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
        object tvChangelogHireDate: TcxGridDBColumn
          Caption = 'Re-Hire Date'
          DataBinding.FieldName = 'HireDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChangelogTerminationDate: TcxGridDBColumn
          Caption = 'Termination Date'
          DataBinding.FieldName = 'TerminationDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChangelogTerminationReasonID: TcxGridDBColumn
          Caption = 'Termination Reason'
          DataBinding.FieldName = 'TerminationReasonID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsReasons
          HeaderAlignmentHorz = taCenter
          Width = 148
        end
        object tvChangelogTerminationReason: TcxGridDBColumn
          Caption = 'Notes'
          DataBinding.FieldName = 'TerminationReason'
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
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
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
    Left = 512
    Top = 49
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
    BeforePost = datChangelogBeforePost
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM Changelog_EmployeeReHire'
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
  object updHire: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EMPLOYEEID'
      'DECLARE @HIREDATE DATETIME = :HireDate'
      'DECLARE @TERMINATIONDATE DATETIME = :TerminationDate'
      'DECLARE @TERMINATIONREASONID INT = :TerminationReasonID'
      'DECLARE @TERMINATIONREASON VARCHAR(150) = :TerminationReason'
      ''
      'DECLARE @BADGENUMBER INT'
      ''
      
        'SET @BADGENUMBER = (SELECT BadgeNumber FROM Employees WHERE ID =' +
        ' @EMPLOYEEID)'
      ''
      'IF @TERMINATIONDATE IS NOT NULL'
      'BEGIN'
      #9'PRINT '#39'Has Termination'#39
      #9'UPDATE Employees'
      #9#9'SET TerminationDate = @TERMINATIONDATE'
      #9#9',TerminationReasonID = @TERMINATIONREASONID'
      #9#9',TerminationReason = @TERMINATIONREASON'
      #9'WHERE ID = @EMPLOYEEID'
      ''
      #9'UPDATE mpcs.dbo.Training_Employees '
      #9#9'SET TermDate = @TERMINATIONDATE '
      #9'WHERE BadgeNumber = @BADGENUMBER'
      'END'
      ''
      'IF @HIREDATE IS NOT NULL'
      'BEGIN'
      #9'PRINT '#39'Has Termination'#39
      #9'UPDATE Employees'
      #9#9'SET RehireDate = @HIREDATE'
      #9'WHERE ID = @EMPLOYEEID'
      ' '
      ' '#9'UPDATE mpcs.dbo.Training_Employees '
      #9#9'SET TermDate = NULL '
      #9'WHERE BadgeNumber = @BADGENUMBER'
      'END')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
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
        Name = 'TERMINATIONDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TERMINATIONREASONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TERMINATIONREASON'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 288
    Top = 227
  end
  object qryReasons: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TerminationReason'
      'ORDER BY Reason')
    Left = 152
    Top = 307
  end
  object dsReasons: TDataSource
    DataSet = qryReasons
    Left = 192
    Top = 307
  end
end
