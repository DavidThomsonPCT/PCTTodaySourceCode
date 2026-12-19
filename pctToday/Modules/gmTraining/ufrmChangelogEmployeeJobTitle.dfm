object frmChangelogEmployeeJobTitle: TfrmChangelogEmployeeJobTitle
  Left = 0
  Top = 0
  Caption = 'Employee Job Title History'
  ClientHeight = 493
  ClientWidth = 846
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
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
    TabOrder = 0
    ExplicitTop = 23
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
    Top = 73
    Width = 846
    Height = 420
    Align = alClient
    Buttons = []
    Caption = 'Job Title History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 96
    ExplicitHeight = 397
    object grdChangelog: TcxGrid
      Left = 1
      Top = 24
      Width = 838
      Height = 389
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -3
      object tvChangelog: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvChangelogEditing
        DataController.DataSource = dsChangelog
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvChangelogJobTitle
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Employee Job Title'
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
        Styles.ContentOdd = dmTrainingMain.styOddRow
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
        object tvChangelogJobTitle: TcxGridDBColumn
          Caption = 'Job Title'
          DataBinding.FieldName = 'JobTitle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvChangelogStartDate: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'StartDate'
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
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvChangelogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangelogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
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
  object dsChangelog: TDataSource
    DataSet = qryChangelog
    Left = 264
    Top = 136
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 264
    Top = 192
  end
  object qryChangelog: TADODataSet
    Active = True
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CL.ID'#13#10#9',JT.FriendlyName AS JobTitle'#13#10#9',CL.StartDate'#13#10 +
      #9',CL.Comments'#13#10#9',CL.LoggedBy'#13#10#9',CL.LoggedDate'#13#10'FROM HR.dbo.Emplo' +
      'yees E '#13#10#9'INNER JOIN HR.dbo.Changelog_EmployeeJobTitle CL ON CL.' +
      'EmployeeID = E.ID'#13#10#9'LEFT OUTER JOIN HR.dbo.JobTitles JT ON JT.ID' +
      ' = CL.JobTitleID'#13#10'WHERE E.BadgeNumber = :BadgeNumber'
    Parameters = <
      item
        Name = 'BadgeNumber'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1799
      end>
    Left = 176
    Top = 136
  end
  object qryEmployee: TADODataSet
    Active = True
    Connection = dmTrainingMain.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'E.ID'#13#10#9',E.FullName'#13#10#9',E.JobTitle'#13#10#9',E.Manager'#13#10#9',E.Mai' +
      'nDepartment'#13#10#9',E.Department'#13#10'FROM HR.dbo.vEmployeeList E'#13#10'WHERE ' +
      'E.BadgeNumber = :BadgeNumber'
    Parameters = <
      item
        Name = 'BadgeNumber'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1799
      end>
    Left = 176
    Top = 192
  end
end
