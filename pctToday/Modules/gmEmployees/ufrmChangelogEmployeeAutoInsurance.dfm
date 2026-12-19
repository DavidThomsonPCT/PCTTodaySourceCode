object frmChangelogEmployeeAutoInsurance: TfrmChangelogEmployeeAutoInsurance
  Left = 0
  Top = 0
  Caption = 'Employee Auto Insurance History'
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
  OnCreate = FormCreate
  OnDestroy = FormDestroy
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
      Left = 293
      Top = 24
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Dept.'
      FocusControl = edtMainDepartment
    end
    object Label4: TLabel
      Left = 272
      Top = 43
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sub Dept.'
      FocusControl = edtDepartment
    end
    object Label5: TLabel
      Left = 520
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
      Left = 326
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
      Left = 326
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
      Left = 568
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
    Caption = 'Auto Insurance History'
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
        NewItemRow.InfoText = 'Click here to add a new Auto Insurance'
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
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogExpireDate: TcxGridDBColumn
          Caption = 'Expire Date'
          DataBinding.FieldName = 'ExpireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 110
        end
        object tvChangelogPolicyNumber: TcxGridDBColumn
          Caption = 'Policy #'
          DataBinding.FieldName = 'PolicyNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvChangelogLinkToPolicy: TcxGridDBColumn
          Caption = 'Link To Policy'
          DataBinding.FieldName = 'LinkToPolicy'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 341
        end
        object tvChangelogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvChangelogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 104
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
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM Changelog_EmployeeAutoInsurance'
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
  object updAutoInsuranceExpires: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      
        'UPDATE Employees SET AutoInsuranceExpireDate = :AutoInsuranceExp' +
        'ireDate '
      'WHERE ID = :EmployeeID')
    ParamData = <
      item
        Name = 'AUTOINSURANCEEXPIREDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 312
    Top = 235
  end
  object qryGetInsurancePath: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT [Value] AS InsurancePolicyPath '
      'FROM SystemValues '
      'WHERE Name = '#39'InsurancePolicyPath'#39)
    Left = 488
    Top = 219
  end
end
