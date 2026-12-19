object frmPendingNewEmployees: TfrmPendingNewEmployees
  Left = 0
  Top = 0
  Caption = 'Pending New Employees'
  ClientHeight = 360
  ClientWidth = 1003
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1003
    Height = 80
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Search Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = -94
    ExplicitTop = 41
    ExplicitWidth = 1158
    object edtFirstName: TcxTextEdit
      Left = 6
      Top = 40
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtFirstNamePropertiesChange
      Style.Color = 11777023
      TabOrder = 0
      Width = 120
    end
    object edtMiddleName: TcxTextEdit
      Left = 134
      Top = 40
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtFirstNamePropertiesChange
      TabOrder = 1
      Width = 90
    end
    object edtLastName: TcxTextEdit
      Left = 235
      Top = 40
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtFirstNamePropertiesChange
      Style.Color = 11777023
      TabOrder = 2
      Width = 120
    end
    object cxLabel1: TcxLabel
      Left = 36
      Top = 21
      Caption = 'First Name'
      TabOrder = 3
    end
    object cxLabel2: TcxLabel
      Left = 159
      Top = 21
      Caption = 'Middle'
      TabOrder = 4
    end
    object cxLabel3: TcxLabel
      Left = 265
      Top = 21
      Caption = 'Last Name'
      TabOrder = 5
    end
    object cxLabel4: TcxLabel
      Left = 380
      Top = 21
      Caption = 'Badge #'
      TabOrder = 6
    end
    object btnClear: TButton
      Left = 464
      Top = 39
      Width = 75
      Height = 25
      Caption = 'Clear Search'
      TabOrder = 7
      OnClick = btnClearClick
    end
    object edtBadgeNumber: TcxTextEdit
      Left = 368
      Top = 40
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtFirstNamePropertiesChange
      TabOrder = 8
      Width = 67
    end
    object btnCreateEmployee: TButton
      Left = 760
      Top = 39
      Width = 153
      Height = 25
      Caption = 'Create Employee'
      TabOrder = 9
      OnClick = btnCreateEmployeeClick
    end
  end
  object grdSearch: TcxGrid
    Left = 0
    Top = 80
    Width = 1003
    Height = 280
    Align = alClient
    TabOrder = 1
    ExplicitLeft = -86
    ExplicitTop = 24
    ExplicitWidth = 1150
    ExplicitHeight = 375
    object tvSearch: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsSearch
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSearchBadgeNumber
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployees.styOdd
      object tvSearchEmployeeID: TcxGridDBColumn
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
      object tvSearchBadgeNumber: TcxGridDBColumn
        Caption = 'Badge #'
        DataBinding.FieldName = 'BadgeNumber'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSearchFirstName: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'FirstName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSearchMiddleName: TcxGridDBColumn
        Caption = 'Middle Name'
        DataBinding.FieldName = 'MiddleName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvSearchLastName: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'LastName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvSearchEmployeeStatus: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'EmployeeStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSearchJobTitle: TcxGridDBColumn
        Caption = 'Job Title'
        DataBinding.FieldName = 'JobTitle'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSearchMainDepartment: TcxGridDBColumn
        Caption = 'Main Dept.'
        DataBinding.FieldName = 'MainDepartment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSearchDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSearchManager: TcxGridDBColumn
        DataBinding.FieldName = 'Manager'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSearchHireDate: TcxGridDBColumn
        Caption = 'Hire Date'
        DataBinding.FieldName = 'HireDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSearchLink: TcxGridDBColumn
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Link'
            Default = True
            Hint = 'Link Pending to Employee'
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        Properties.OnButtonClick = tvSearchLinkPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvSearch: TcxGridLevel
      GridView = tvSearch
    end
  end
  object qrySearch: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @FIRSTNAME VARCHAR(50) = :FirstName'
      'DECLARE @MIDDLENAME VARCHAR(50) = :MiddleName'
      'DECLARE @LASTNAME VARCHAR(50) = :LastName'
      'DECLARE @BADGE VARCHAR(20) = :Badge'
      ''
      
        'SET @FIRSTNAME = CASE WHEN LEN(@FIRSTNAME) > 0 THEN @FIRSTNAME+'#39 +
        '%'#39' END'
      
        'SET @MIDDLENAME = CASE WHEN LEN(@MIDDLENAME) > 0 THEN @MIDDLENAM' +
        'E+'#39'%'#39' END'
      
        'SET @LASTNAME = CASE WHEN LEN(@LASTNAME) > 0 THEN @LASTNAME+'#39'%'#39' ' +
        'END'
      'SET @BADGE = CASE WHEN LEN(@BADGE) > 0 THEN @BADGE+'#39'%'#39' END'
      ''
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERETABLE TABLE (WhereRecord VARCHAR(MAX))'
      'DECLARE @WHERELIST VARCHAR(MAX)'
      ''
      'SET @SQL ='
      #9#39'SELECT ID AS EmployeeID '#39'+'
      #9#39#9',FirstName '#39'+'
      #9#39#9',MiddleName '#39'+'
      #9#39#9',LastName '#39'+'
      #9#39#9',BadgeNumber '#39'+'
      #9#39#9',EmployeeStatus '#39'+'
      #9#39#9',JobTitle '#39'+'
      #9#39#9',MainDepartment '#39'+'
      #9#39#9',Department '#39'+'
      #9#39#9',Manager '#39'+'
      #9#39#9',HireDate '#39'+'
      #9#39'FROM vEmployeeList '#39
      ''
      'IF LEN(@FIRSTNAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'FirstName LIKE '#39#39#39'+ISNULL(@FIR' +
        'STNAME,'#39#39#39#39')+'#39#39#39#39')'
      'END'
      ''
      'IF LEN(@MIDDLENAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'MiddleName LIKE '#39#39#39'+ISNULL(@MI' +
        'DDLENAME,'#39#39#39#39')+'#39#39#39#39')'
      'END'
      ''
      'IF LEN(@LASTNAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'LastName LIKE '#39#39#39'+ISNULL(@LAST' +
        'NAME,'#39#39#39#39')+'#39#39#39#39')'
      'END'
      ''
      'IF LEN(@BADGE) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'CAST(BadgeNumber AS VARCHAR(10' +
        ')) LIKE '#39#39#39'+ISNULL(@BADGE,'#39#39#39#39')+'#39#39#39#39')'
      'END'
      ''
      'SELECT @WHERELIST = '#39#39
      'SELECT @WHERELIST = CASE @WHERELIST'
      #9'WHEN '#39#39' THEN ISNULL(WhereRecord, '#39#39')'
      #9'ELSE @WHERELIST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')'
      #9'END'
      'FROM @WHERETABLE'
      ''
      'IF LEN(@WHERELIST) > 0'
      'BEGIN'
      #9'SET @SQL = @SQL +CHAR(13)+ '#39' WHERE '#39' + @WHERELIST ;'
      'END'
      ''
      'EXEC (@SQL)')
    Left = 568
    Top = 35
    ParamData = <
      item
        Name = 'FIRSTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'DAvid'
      end
      item
        Name = 'MIDDLENAME'
        DataType = ftString
        ParamType = ptInput
        Value = ''
      end
      item
        Name = 'LASTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = ''
      end
      item
        Name = 'BADGE'
        DataType = ftString
        ParamType = ptInput
        Value = ''
      end>
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 600
    Top = 35
  end
  object cmdLink: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID'
      'DECLARE @PENDINGID INT = :PendingID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'UPDATE ITAssetsV2.dbo.NewEmployeeRequests '
      #9'SET EmployeeID = @EMPLOYEEID'
      #9#9',AddedToEmployeesDate = GETDATE()'
      #9#9',AddedToEmployeesBy = @USERID'
      'WHERE ID = @PENDINGID')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PENDINGID'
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
    Left = 600
    Top = 144
  end
  object cmdNewEmployee: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @PENDINGID INT = :PendingID'
      'DECLARE @EMPLOYEEID INT'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      
        'INSERT INTO HR.dbo.Employees (ManagerID, JobTitleID, MainDepartm' +
        'entID, DepartmentID, LocationID, FirstName, LastName)'
      'SELECT '
      #9' NER.ManagerID'
      #9',NER.JobTitleID'
      #9',D.MainDepartmentID'
      #9',NER.DepartmentID'
      #9',NER.LocationID'
      #9',NER.FirstName'
      #9',NER.LastName'
      'FROM ITAssetsV2.dbo.NewEmployeeRequests NER'
      #9'INNER JOIN HR.dbo.Departments D ON D.ID = NER.DepartmentID'
      'WHERE NER.ID = @PENDINGID'
      ''
      'SET @EMPLOYEEID = @@IDENTITY'
      ''
      'UPDATE ITAssetsV2.dbo.NewEmployeeRequests '
      #9'SET EmployeeID = @EMPLOYEEID'
      #9#9',AddedToEmployeesDate = GETDATE()'
      #9#9',AddedToEmployeesBy = @USERID'
      'WHERE ID = @PENDINGID')
    ParamData = <
      item
        Name = 'PENDINGID'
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
    Left = 712
    Top = 144
  end
  object qryGetEmployeeID: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT EmployeeID'
      'FROM ITAssetsV2.dbo.NewEmployeeRequests'
      'WHERE ID = :PendingID')
    Left = 312
    Top = 144
    ParamData = <
      item
        Name = 'PENDINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
