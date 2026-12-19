object frmTrainingQualified: TfrmTrainingQualified
  Left = 2104
  Top = 53
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Training Qualified'
  ClientHeight = 415
  ClientWidth = 388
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 388
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 384
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTrainingDepstTasks.imgList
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
        ImageIndex = 12
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        ImageIndex = 13
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlTasks: TJvCaptionPanel
    Left = 0
    Top = 124
    Width = 388
    Height = 291
    Align = alClient
    Buttons = []
    Caption = 'Qualifed to Train'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 384
    ExplicitHeight = 290
    object grdQualified: TcxGrid
      Left = 1
      Top = 24
      Width = 380
      Height = 260
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 376
      ExplicitHeight = 259
      object tvQualified: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsQualified
        DataController.KeyFieldNames = 'EmployeeID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvQualifiedEmployeeID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a Qualified Employee'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTrainingDepstTasks.styOddRow
        object tvQualifiedTaskID: TcxGridDBColumn
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvQualifiedEmployeeID: TcxGridDBColumn
          Caption = 'Qualified Employee'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsEmployees
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 338
        end
      end
      object lvQualified: TcxGridLevel
        GridView = tvQualified
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 388
    Height = 83
    Align = alTop
    Buttons = []
    Caption = 'Task'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 384
    object Label1: TLabel
      Left = 21
      Top = 27
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object Label2: TLabel
      Left = 56
      Top = 54
      Width = 22
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task'
    end
    object edtDepartment: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 229
    end
    object edtTask: TcxDBTextEdit
      Left = 84
      Top = 51
      DataBinding.DataField = 'Task'
      DataBinding.DataSource = dsTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 229
    end
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 24
    Top = 120
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datQualified: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    OnNewRecord = datQualifiedNewRecord
    CommandText = 'SELECT *'#13#10'FROM Training_Time_Qualified'#13#10'WHERE TaskID = :TaskID'
    Parameters = <
      item
        Name = 'TaskID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 56
    Top = 216
  end
  object dsQualified: TDataSource
    DataSet = datQualified
    Left = 56
    Top = 272
  end
  object qryTask: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' D.ID AS DepartmentID'#13#10#9',D.Department'#13#10#9',T.ID AS TaskI' +
      'D'#13#10#9',T.Task'#13#10'FROM Training_Time_Departments D'#13#10#9'LEFT OUTER JOIN ' +
      'Training_Time_Tasks T ON T.DepartmentID = D.ID'#13#10'WHERE T.ID = :Ta' +
      'skID'
    Parameters = <
      item
        Name = 'TaskID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 144
    Top = 216
  end
  object dsTask: TDataSource
    DataSet = qryTask
    Left = 144
    Top = 272
  end
  object qryEmployees: TADODataSet
    Connection = dmTrainingDepstTasks.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, FullName'#13#10'FROM Training_Employees'#13#10'WHERE TermDate IS ' +
      'NULL'#13#10'ORDER BY FullName'
    Parameters = <>
    Left = 240
    Top = 216
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 240
    Top = 272
  end
end
