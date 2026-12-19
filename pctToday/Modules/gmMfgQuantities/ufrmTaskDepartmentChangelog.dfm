object frmTaskDepartmentChangelog: TfrmTaskDepartmentChangelog
  Left = 0
  Top = 0
  Caption = 'Task Department Changelog'
  ClientHeight = 518
  ClientWidth = 742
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
    Width = 742
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 162
      Top = 13
      Width = 88
      Height = 15
      Alignment = taRightJustify
      Caption = 'Task Department'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMfgQuantities.imgList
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
    end
    object edtDepartment: TcxTextEdit
      Left = 256
      Top = 10
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 257
    end
  end
  object grdCL: TcxGrid
    Left = 0
    Top = 41
    Width = 742
    Height = 477
    Align = alClient
    TabOrder = 1
    object tvCL: TcxGridDBTableView
      OnKeyDown = tvCLKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvCLCanFocusRecord
      OnEditing = tvCLEditing
      OnEditKeyDown = tvCLEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnColumnHeaderClick = tvCLColumnHeaderClick
      OnCustomDrawColumnHeader = tvCLCustomDrawColumnHeader
      object tvCLID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
      end
      object tvCLTaskDepartmentID: TcxGridDBColumn
        DataBinding.FieldName = 'TaskDepartmentID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCLProductivityPercent: TcxGridDBColumn
        Caption = 'Productivity %'
        DataBinding.FieldName = 'ProductivityPercent'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        OnGetDisplayText = tvCLProductivityPercentGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 116
      end
      object tvCLReason: TcxGridDBColumn
        DataBinding.FieldName = 'Reason'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 450
      end
      object tvCLLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvCLLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvCL: TcxGridLevel
      GridView = tvCL
    end
  end
  object alDB: TActionList
    Images = dmMfgQuantities.imgList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 6
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',TaskDepartmentID'#13#10#9',Reason'#13#10#9',ProductivityPercent'#13#10 +
      #9',LoggedDate'#13#10#9',LoggedBy'#13#10'FROM mpcs.dbo.Changelog_Manuf_Task_Dep' +
      'artment'#13#10'WHERE TaskDepartmentID = :TaskDepartmentID'
    Parameters = <
      item
        Name = 'TaskDepartmentID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 64
    Top = 168
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 96
    Top = 168
  end
  object updProductivity: TADOCommand
    CommandText = 
      'UPDATE Manuf_Task_Department '#13#10#9'SET ProductivityPercent = :Produ' +
      'ctivityPercent '#13#10'WHERE TaskDepartmentID = :TaskDepartmentID '
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'ProductivityPercent'
        Attributes = [paSigned, paNullable]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'TaskDepartmentID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 72
    Top = 232
  end
end
