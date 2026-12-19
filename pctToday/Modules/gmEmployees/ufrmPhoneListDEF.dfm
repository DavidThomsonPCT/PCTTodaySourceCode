object frmPhoneListDEF: TfrmPhoneListDEF
  Left = 0
  Top = 0
  Caption = 'Phone List Info'
  ClientHeight = 272
  ClientWidth = 678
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
    Width = 678
    Height = 40
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 146
      Top = 12
      Width = 52
      Height = 15
      Caption = 'Employee'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 38
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmEmployees.pctImages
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
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object edtFullName: TcxDBTextEdit
      Left = 204
      Top = 9
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployee
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 237
    end
  end
  object pnlPhoneListInfo: TJvCaptionPanel
    Left = 0
    Top = 40
    Width = 678
    Height = 232
    Align = alClient
    Buttons = []
    Caption = 'Phone List Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdPhoneList: TcxGrid
      Left = 1
      Top = 24
      Width = 670
      Height = 201
      Align = alClient
      TabOrder = 0
      object tvPhoneList: TcxGridDBTableView
        DataController.DataSource = dsPhoneList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'LocationID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        NewItemRow.InfoText = 'Click here to add a new Phone List'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployees.styOdd
        object tvPhoneListEmployeeID: TcxGridDBColumn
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
        object tvPhoneListLocationID: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'FriendlyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLocations
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPhoneListDeskPhone: TcxGridDBColumn
          Caption = 'Desk Phone (123)-123-1234'
          DataBinding.FieldName = 'DeskPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPhoneListCellPhone: TcxGridDBColumn
          Caption = 'Cell Phone (123)-123-1234'
          DataBinding.FieldName = 'CellPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPhoneListExtension: TcxGridDBColumn
          DataBinding.FieldName = 'Extension'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPhoneListDepartmentID: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepartments
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
      end
      object lvPhoneList: TcxGridLevel
        GridView = tvPhoneList
      end
    end
  end
  object alDB: TActionList
    Images = dmEmployees.pctImages
    OnUpdate = alDBUpdate
    Left = 152
    Top = 104
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 5
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 6
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 4
      OnExecute = acNewExecute
    end
  end
  object datPhoneList: TFDQuery
    BeforePost = datPhoneListBeforePost
    AfterPost = datPhoneListAfterPost
    AfterDelete = datPhoneListAfterDelete
    OnNewRecord = datPhoneListNewRecord
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT *'
      'FROM PhoneList P'
      'WHERE P.EmployeeID = :EmployeeID')
    Left = 200
    Top = 120
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 278
      end>
    object datPhoneListEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
      Origin = 'EmployeeID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datPhoneListLocationID: TIntegerField
      FieldName = 'LocationID'
      Origin = 'LocationID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datPhoneListSpeedDial: TStringField
      FieldName = 'SpeedDial'
      Origin = 'SpeedDial'
    end
    object datPhoneListDeskPhone: TStringField
      FieldName = 'DeskPhone'
      Origin = 'DeskPhone'
    end
    object datPhoneListExtension: TStringField
      FieldName = 'Extension'
      Origin = 'Extension'
    end
    object datPhoneListCellPhone: TStringField
      FieldName = 'CellPhone'
      Origin = 'CellPhone'
    end
    object datPhoneListDepartmentID: TIntegerField
      FieldName = 'DepartmentID'
      Origin = 'DepartmentID'
    end
  end
  object dsPhoneList: TDataSource
    DataSet = datPhoneList
    Left = 200
    Top = 168
  end
  object qryEmployee: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, FullName'#9
      'FROM Employees'
      'WHERE ID = :EmployeeID')
    Left = 312
    Top = 112
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 109
      end>
  end
  object dsEmployee: TDataSource
    DataSet = qryEmployee
    Left = 312
    Top = 144
  end
  object qryLocations: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Locations'
      'WHERE LEN(Description) > 0')
    Left = 88
    Top = 104
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 64
    Top = 168
  end
  object qryDepartments: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM PhoneListDepartments'
      'ORDER BY Description')
    Left = 432
    Top = 104
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 472
    Top = 104
  end
  object updPhones: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID'
      'DECLARE @MOVEID INT = :MoveID'
      'DECLARE @DESKPHONE VARCHAR(50) '
      'DECLARE @EXT VARCHAR(50) '
      'DECLARE @MOBILEPHONE VARCHAR(50) '
      ''
      'SELECT'
      #9'@DESKPHONE = P.DeskPhone'
      #9',@EXT = P.Extension'
      #9',@MOBILEPHONE = P.CellPhone'
      'FROM HR.dbo.PhoneList P'
      'WHERE P.EmployeeID = @EMPLOYEEID'
      ''
      'UPDATE [IT Assets].dbo.NewUserMove '
      #9'SET DeskPhoneNumber = @DESKPHONE,'
      #9#9'Ext = @EXT,'
      #9#9'MobileNum = @MOBILEPHONE'
      'WHERE ID = :MoveID')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOVEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 152
    Top = 180
  end
  object delPhones: TFDCommand
    Connection = dmEmployees.conHR
    CommandText.Strings = (
      'DECLARE @MOVEID INT = :MoveID'
      ''
      'UPDATE [IT Assets].dbo.NewUserMove '
      #9'SET DeskPhoneNumber = NULL,'
      #9#9'Ext = NULL,'
      #9#9'MobileNum = NULL'
      'WHERE ID = :MoveID')
    ParamData = <
      item
        Name = 'MOVEID'
        ParamType = ptInput
      end>
    Left = 280
    Top = 200
  end
end
