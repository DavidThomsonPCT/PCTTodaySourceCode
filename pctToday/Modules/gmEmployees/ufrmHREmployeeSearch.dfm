object frmHREmployeeSearch: TfrmHREmployeeSearch
  Left = 0
  Top = 0
  Caption = 'Employee Search'
  ClientHeight = 527
  ClientWidth = 1158
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1158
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
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 121
    Width = 1158
    Height = 406
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Possible Matches'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdSearch: TcxGrid
      Left = 1
      Top = 24
      Width = 1150
      Height = 375
      Align = alClient
      TabOrder = 0
      object tvSearch: TcxGridDBTableView
        OnDblClick = tvSearchDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvSearchEditing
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
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        OnCustomDrawColumnHeader = tvSearchCustomDrawColumnHeader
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
          Styles.OnGetContentStyle = tvSearchEmployeeStatusStylesGetContentStyle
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
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvSearch: TcxGridLevel
        GridView = tvSearch
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1158
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 216
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 40
      Caption = 'ToolBar1'
      Images = dmEmployees.pctImages
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 40
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton1: TToolButton
        Left = 80
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 88
        Top = 0
        Hint = 'Print'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 128
        Top = 0
        Hint = 'Print Preview'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintPageSetup: TPCTPageSetup
        Left = 168
        Top = 0
        Hint = 'Page Setup'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton4: TToolButton
        Left = 208
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 8
        Style = tbsSeparator
      end
    end
    object btnNewEmployee: TButton
      Left = 384
      Top = 8
      Width = 158
      Height = 25
      Action = acNew
      TabOrder = 1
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
    Top = 235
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
    Left = 568
    Top = 288
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 728
    Top = 241
    object acNew: TAction
      Caption = 'Create New Employee'
      Hint = 'Create a New Employee'
      OnExecute = acNewExecute
    end
  end
end
