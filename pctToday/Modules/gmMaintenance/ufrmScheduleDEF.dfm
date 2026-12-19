object frmScheduleDEF: TfrmScheduleDEF
  Left = 1973
  Top = 209
  Caption = 'Maintenance Item'
  ClientHeight = 674
  ClientWidth = 999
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
  object pnlEquipment: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 999
    Height = 178
    Align = alTop
    Buttons = []
    Caption = 'Maintenance Item Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 995
    object Label3: TLabel
      Left = 37
      Top = 28
      Width = 63
      Height = 15
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object Label4: TLabel
      Left = 42
      Top = 57
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Equipment'
    end
    object Label2: TLabel
      Left = 556
      Top = 115
      Width = 49
      Height = 15
      Alignment = taRightJustify
      Caption = 'Log in By'
    end
    object Label5: TLabel
      Left = 545
      Top = 144
      Width = 60
      Height = 15
      Alignment = taRightJustify
      Caption = 'Log in Date'
    end
    object Label6: TLabel
      Left = 4
      Top = 86
      Width = 96
      Height = 15
      Alignment = taRightJustify
      Caption = 'Maintenance Item'
    end
    object Label1: TLabel
      Left = 566
      Top = 28
      Width = 39
      Height = 15
      Caption = 'Interval'
    end
    object Label7: TLabel
      Left = 554
      Top = 57
      Width = 51
      Height = 15
      Caption = 'Start Date'
    end
    object Label8: TLabel
      Left = 69
      Top = 115
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 611
      Top = 112
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsMaintenanceItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 611
      Top = 141
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsMaintenanceItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object mNotes: TcxDBMemo
      Left = 106
      Top = 112
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsMaintenanceItem
      Properties.ScrollBars = ssVertical
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Height = 55
      Width = 260
    end
    object edtDept: TcxDBTextEdit
      Left = 106
      Top = 25
      DataBinding.DataField = 'Dept'
      DataBinding.DataSource = dsEquipment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 260
    end
    object edtName: TcxDBTextEdit
      Left = 106
      Top = 54
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsEquipment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 260
    end
    object edtStartDate: TcxDBDateEdit
      Left = 611
      Top = 54
      DataBinding.DataField = 'StartDate'
      DataBinding.DataSource = dsMaintenanceItem
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 7
      Width = 121
    end
    object cbFrequency: TcxDBComboBox
      Left = 611
      Top = 25
      DataBinding.DataField = 'Frequency'
      DataBinding.DataSource = dsMaintenanceItem
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Weekly'
        'Bi-Weekly'
        'Monthly'
        'Bi-Monthly'
        'Quarterly'
        'Annually'
        'SemiAnnually')
      TabOrder = 6
      Width = 121
    end
    object edtMaintenanceItem: TcxDBTextEdit
      Left = 106
      Top = 83
      DataBinding.DataField = 'MaintenanceItem'
      DataBinding.DataSource = dsMaintenanceItem
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 260
    end
  end
  object pnlSchedule: TJvCaptionPanel
    Left = 0
    Top = 217
    Width = 999
    Height = 457
    Align = alClient
    Buttons = []
    Caption = 'Schedule History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 995
    ExplicitHeight = 456
    object grdTasks: TcxGrid
      Left = 1
      Top = 24
      Width = 991
      Height = 426
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 987
      ExplicitHeight = 425
      object tvTasks: TcxGridDBTableView
        PopupMenu = pmImage
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTasksEditing
        DataController.DataSource = dsMaintenanceTasks
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksScheduledDate
          end
          item
            Format = ',0 Hrs'
            Kind = skSum
            Column = tvTasksTimeTaken
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Task'
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellEndEllipsis = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMaintenance.styOddRow
        object tvTasksID: TcxGridDBColumn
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
        object tvTasksMaintenanceItemID: TcxGridDBColumn
          Caption = 'Item ID'
          DataBinding.FieldName = 'MaintenanceItemID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTasksScheduledDate: TcxGridDBColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'ScheduledDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTasksCompleteDate: TcxGridDBColumn
          Caption = 'Complete Date'
          DataBinding.FieldName = 'CompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnEditValueChanged = tvTasksCompleteDatePropertiesEditValueChanged
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTasksCompleteBy: TcxGridDBColumn
          Caption = 'Complete By'
          DataBinding.FieldName = 'CompleteBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksTimeTaken: TcxGridDBColumn
          Caption = 'Time Taken'
          DataBinding.FieldName = 'TimeTaken'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 426
        end
        object tvTasksLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvTasksImagePath: TcxGridDBColumn
          Caption = 'Image'
          DataBinding.FieldName = 'ImagePath'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvTasksImagePathGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 186
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 999
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmMaintenance.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 995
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
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object datMaintenanceItem: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    AfterPost = datMaintenanceItemAfterPost
    OnNewRecord = datMaintenanceItemNewRecord
    CommandText = 'SELECT *'#13#10'FROM Maintenance_Items'#13#10'WHERE ID = :ItemID'
    Parameters = <
      item
        Name = 'ItemID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 104
    Top = 379
  end
  object dsMaintenanceItem: TDataSource
    DataSet = datMaintenanceItem
    Left = 136
    Top = 395
  end
  object ActionList1: TActionList
    Images = dmMaintenance.imgList
    OnUpdate = ActionList1Update
    Left = 168
    Top = 3
    object acSave: TAction
      Caption = 'Save Changes'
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
  object qryEquipment: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Maintenance'#13#10'WHERE ID = :EquipmentID'
    Parameters = <
      item
        Name = 'EquipmentID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 408
    Top = 72
  end
  object dsEquipment: TDataSource
    DataSet = qryEquipment
    Left = 440
    Top = 72
  end
  object insNewSchedule: TADOCommand
    CommandText = 
      'DECLARE @ITEMID INT = :ItemID'#13#10'DECLARE @USERID VARCHAR(50) = :Us' +
      'erID'#13#10'DECLARE @FREQUENCY VARCHAR(20)'#13#10#13#10'SET @FREQUENCY =  (SELEC' +
      'T Frequency FROM Maintenance_Items WHERE ID = @ITEMID) '#13#10#13#10'INSER' +
      'T INTO Maintenance_Tasks (MaintenanceItemID, ScheduledDate, Logg' +
      'edBy, LoggedDate)'#13#10'SELECT TOP 1'#13#10#9' MaintenanceItemID'#13#10#9',CASE'#13#10#9#9 +
      'WHEN @FREQUENCY = '#39'Weekly'#39' THEN DATEADD(dd,7,ScheduledDate)'#13#10#9#9'W' +
      'HEN @FREQUENCY = '#39'Bi-Weekly'#39' THEN DATEADD(dd,14,ScheduledDate)'#13#10 +
      #9#9'WHEN @FREQUENCY = '#39'Monthly'#39' THEN DATEADD(MONTH,1,ScheduledDate' +
      ')'#13#10#9#9'WHEN @FREQUENCY = '#39'Bi-Monthly'#39' THEN DATEADD(MONTH,2,Schedul' +
      'edDate)'#13#10#9#9'WHEN @FREQUENCY = '#39'Quarterly'#39' THEN DATEADD(MONTH,4,Sc' +
      'heduledDate)'#13#10#9#9'WHEN @FREQUENCY = '#39'Annually'#39' THEN DATEADD(YEAR,1' +
      ',ScheduledDate)'#13#10#9#9'WHEN @FREQUENCY = '#39'Bi-Annually'#39' THEN DATEADD(' +
      'YEAR,2,ScheduledDate)'#13#10#9'END AS ScheduleDate'#13#10#9',@USERID'#13#10#9',GETDAT' +
      'E()'#13#10'FROM Maintenance_Tasks'#13#10'WHERE MaintenanceItemID = @ITEMID'#13#10 +
      'ORDER BY ID DESC'
    Connection = dmMaintenance.conMPCS
    Parameters = <
      item
        Name = 'ItemID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 88
    Top = 321
  end
  object datMaintenanceTasks: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    AfterPost = datMaintenanceTasksAfterPost
    OnNewRecord = datMaintenanceTasksNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Maintenance_Tasks'#13#10'WHERE MaintenanceItemID = :Mai' +
      'ntenanceItemID'
    Parameters = <
      item
        Name = 'MaintenanceItemID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 104
    Top = 457
  end
  object dsMaintenanceTasks: TDataSource
    DataSet = datMaintenanceTasks
    Left = 136
    Top = 473
  end
  object qryHasOpenTask: TADODataSet
    Connection = dmMaintenance.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 CASE WHEN CompleteDate IS NULL THEN 1 ELSE 0 END Ha' +
      'sOpenTask'#13#10'FROM Maintenance_Tasks '#13#10'WHERE MaintenanceItemID = :I' +
      'temID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'ItemID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 480
    Top = 369
  end
  object pmImage: TPopupMenu
    Left = 824
    Top = 409
    object AddImage1: TMenuItem
      Caption = 'Add Image'
      OnClick = AddImage1Click
    end
    object ClearImage1: TMenuItem
      Caption = 'Clear Image'
      OnClick = ClearImage1Click
    end
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Left = 824
    Top = 473
  end
  object updImagePath: TADOCommand
    CommandText = 
      'DECLARE @IMAGEPATH VARCHAR(250) = :ImagePath'#13#10'DECLARE @ID INT = ' +
      ':ID'#13#10#13#10'IF LEN(@IMAGEPATH) = 0'#13#10'BEGIN'#13#10#9'UPDATE Maintenance_Tasks ' +
      'SET ImagePath = NULL WHERE ID = @ID'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'UPDATE M' +
      'aintenance_Tasks SET ImagePath = @IMAGEPATH WHERE ID = @ID'#13#10'END'
    Connection = dmMaintenance.conMPCS
    Parameters = <
      item
        Name = 'ImagePath'
        DataType = ftWideString
        Size = -1
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 728
    Top = 369
  end
end
