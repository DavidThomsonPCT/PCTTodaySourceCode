object frmGroupPerformance: TfrmGroupPerformance
  Left = 0
  Top = 0
  Caption = 'Group Performance Management'
  ClientHeight = 613
  ClientWidth = 574
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 574
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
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
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object pnlFollowUpInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 574
    Height = 215
    Align = alTop
    Buttons = []
    Caption = 'Follow-Up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 36
      Top = 28
      Width = 86
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sub Department'
    end
    object Label2: TLabel
      Left = 44
      Top = 57
      Width = 78
      Height = 15
      Alignment = taRightJustify
      Caption = 'Main Category'
    end
    object Label3: TLabel
      Left = 51
      Top = 83
      Width = 71
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sub Category'
    end
    object Label4: TLabel
      Left = 63
      Top = 115
      Width = 59
      Height = 15
      Alignment = taRightJustify
      Caption = 'Comments'
    end
    object Label5: TLabel
      Left = 338
      Top = 86
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object cbSubDept: TcxLookupComboBox
      Left = 128
      Top = 25
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SubDept'
      Properties.ListColumns = <
        item
          FieldName = 'SubDept'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSubDept
      Properties.OnCloseUp = cbSubDeptPropertiesInitPopup
      Properties.OnInitPopup = cbSubDeptPropertiesInitPopup
      TabOrder = 0
      OnExit = cbSubDeptPropertiesInitPopup
      Width = 145
    end
    object cbMainCate: TcxLookupComboBox
      Left = 128
      Top = 54
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Main_Category'
      Properties.ListColumns = <
        item
          FieldName = 'Main_Category'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMainCate
      Properties.OnCloseUp = cbMainCatePropertiesInitPopup
      Properties.OnInitPopup = cbMainCatePropertiesInitPopup
      TabOrder = 1
      OnExit = cbMainCatePropertiesInitPopup
      Width = 145
    end
    object cbSubCate: TcxLookupComboBox
      Left = 128
      Top = 83
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Sub_Category'
      Properties.ListColumns = <
        item
          FieldName = 'Sub_Category'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSubCate
      TabOrder = 2
      Width = 145
    end
    object mComments: TcxMemo
      Left = 128
      Top = 112
      TabOrder = 4
      Height = 89
      Width = 329
    end
    object edtDate: TcxDateEdit
      Left = 368
      Top = 83
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 89
    end
  end
  object pnlSelectEmployees: TJvCaptionPanel
    Left = 0
    Top = 256
    Width = 574
    Height = 357
    Align = alClient
    Buttons = []
    Caption = 'Select Employees'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdEmployees: TcxGrid
      Left = 1
      Top = 24
      Width = 566
      Height = 326
      Align = alClient
      TabOrder = 0
      object tvEmployees: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEmployeesEditing
        DataController.DataSource = dsEmployees
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvEmployeesLegalLastName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployeeTraining.styOddRow
        object tvEmployeesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEmployeesLegalLastName: TcxGridDBColumn
          Caption = 'Last Name (Legal)'
          DataBinding.FieldName = 'LegalLastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvEmployeesContactName: TcxGridDBColumn
          Caption = 'Name (Preferred)'
          DataBinding.FieldName = 'ContactName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvEmployeesLegalFirstName: TcxGridDBColumn
          Caption = 'First Name (Legal)'
          DataBinding.FieldName = 'LegalFirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvEmployeesPosition: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvEmployeesMainDept: TcxGridDBColumn
          Caption = 'Main Dept'
          DataBinding.FieldName = 'MainDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvEmployeesSubDept: TcxGridDBColumn
          Caption = 'Sub Dept'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvEmployeesAttendance: TcxGridDBColumn
          DataBinding.FieldName = 'Attendance'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
      end
      object lvEmployees: TcxGridLevel
        GridView = tvEmployees
      end
    end
  end
  object ActionList1: TActionList
    Images = dmTrainingMain.imgList
    OnUpdate = ActionList1Update
    Left = 256
    Top = 8
    object acSave: TAction
      Caption = 'Save'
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
    Connection = dmEmployeeTraining.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT T.ID'#13#10#9',T.LegalLastName'#13#10#9',T.LegalFirstName'#13#10#9',T.ContactN' +
      'ame'#13#10#9',T.MainDept'#13#10#9',T.SubDept'#13#10#9',E.JobTitle'#13#10'FROM Training_Empl' +
      'oyees T'#13#10#9'LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumbe' +
      'r = T.BadgeNumber'#13#10'WHERE T.TermDate IS NULL'#13#10
    Parameters = <>
    Left = 184
    Top = 329
  end
  object dsEmployees: TDataSource
    DataSet = cdsEmployees
    Left = 280
    Top = 329
  end
  object dspEmployees: TDataSetProvider
    DataSet = qryEmployees
    Left = 216
    Top = 329
  end
  object cdsEmployees: TClientDataSet
    Aggregates = <>
    Filter = 'SubDept = '#39'?'#39
    Filtered = True
    Params = <>
    ProviderName = 'dspEmployees'
    Left = 248
    Top = 329
    object cdsEmployeesID: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object cdsEmployeesLegalLastName: TWideStringField
      FieldName = 'LegalLastName'
      Size = 50
    end
    object cdsEmployeesLegalFirstName: TWideStringField
      FieldName = 'LegalFirstName'
      Size = 50
    end
    object cdsEmployeesContactName: TWideStringField
      FieldName = 'ContactName'
      Size = 50
    end
    object cdsEmployeesMainDept: TWideStringField
      FieldName = 'MainDept'
      Size = 50
    end
    object cdsEmployeesSubDept: TWideStringField
      FieldName = 'SubDept'
      Size = 50
    end
    object cdsEmployeesAttendance: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Attendance'
    end
    object cdsEmployeesJobTitle: TStringField
      FieldName = 'JobTitle'
      ReadOnly = True
      Size = 150
    end
  end
  object qrySubDept: TADODataSet
    Connection = dmEmployeeTraining.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT SubDept'#13#10'FROM Training_Employees'#13#10'WHERE TermDate' +
      ' IS NULL'#13#10'ORDER BY SubDept'
    Parameters = <>
    Left = 160
    Top = 65
  end
  object dsSubDept: TDataSource
    DataSet = qrySubDept
    Left = 192
    Top = 65
  end
  object qryMainCate: TADODataSet
    Connection = dmEmployeeTraining.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Main_Category '#13#10'FROM Training_Categories'#13#10'ORDER ' +
      'BY Main_Category'
    Parameters = <>
    Left = 160
    Top = 97
  end
  object qrySubCate: TADODataSet
    Connection = dmEmployeeTraining.dbMPCS
    CursorType = ctStatic
    Filter = 'Main_Category = '#39'?'#39
    Filtered = True
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Main_Category, Sub_Category'#13#10'FROM Training_Categ' +
      'ories'#13#10'ORDER BY Sub_Category'#13#10
    Parameters = <>
    Left = 160
    Top = 129
  end
  object dsMainCate: TDataSource
    DataSet = qryMainCate
    Left = 192
    Top = 97
  end
  object dsSubCate: TDataSource
    DataSet = qrySubCate
    Left = 192
    Top = 129
  end
  object datPerformance: TADODataSet
    Connection = dmEmployeeTraining.dbMPCS
    CommandText = 
      'SELECT '#13#10#9'EmployeeID'#13#10#9',LogInDate'#13#10#9',LoggedInBy'#13#10#9',PerformanceDa' +
      'te'#13#10#9',MainCategory'#13#10#9',SubCategory'#13#10#9',Comments '#13#10'FROM ChangeLog_P' +
      'erformance'#13#10'WHERE ID = -1'
    Parameters = <>
    Left = 48
    Top = 329
  end
end
