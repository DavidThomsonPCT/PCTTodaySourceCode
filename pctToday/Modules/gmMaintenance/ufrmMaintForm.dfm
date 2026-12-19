object frmMaintForm: TfrmMaintForm
  Left = 1973
  Top = 209
  Caption = 'Request Form'
  ClientHeight = 674
  ClientWidth = 825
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
  object pnlEmployee: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 825
    Height = 178
    Align = alTop
    Buttons = []
    Caption = 'Request Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 821
    object Label3: TLabel
      Left = 32
      Top = 29
      Width = 63
      Height = 15
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object Label4: TLabel
      Left = 37
      Top = 58
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Equipment'
    end
    object Label2: TLabel
      Left = 534
      Top = 29
      Width = 71
      Height = 15
      Alignment = taRightJustify
      Caption = 'Requested By'
    end
    object Label5: TLabel
      Left = 523
      Top = 58
      Width = 82
      Height = 15
      Alignment = taRightJustify
      Caption = 'Requested Date'
    end
    object Label6: TLabel
      Left = 53
      Top = 85
      Width = 42
      Height = 15
      Alignment = taRightJustify
      Caption = 'Request'
    end
    object Label8: TLabel
      Left = 549
      Top = 116
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Stage Date'
    end
    object Label1: TLabel
      Left = 66
      Top = 145
      Width = 29
      Height = 15
      Alignment = taRightJustify
      Caption = 'Stage'
    end
    object Label7: TLabel
      Left = 495
      Top = 87
      Width = 110
      Height = 15
      Alignment = taRightJustify
      Caption = 'Next Follow-Up Date'
    end
    object Label9: TLabel
      Left = 567
      Top = 145
      Width = 38
      Height = 15
      Alignment = taRightJustify
      Caption = 'Priority'
    end
    object edRequestedBy: TcxDBTextEdit
      Left = 611
      Top = 26
      DataBinding.DataField = 'RequestedBy'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object cbRequestedDate: TcxDBDateEdit
      Left = 611
      Top = 55
      DataBinding.DataField = 'RequestedDate'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object memComments: TcxDBMemo
      Left = 101
      Top = 84
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsRequest
      Properties.ScrollBars = ssVertical
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Height = 52
      Width = 300
    end
    object cbStageDate: TcxDBDateEdit
      Left = 611
      Top = 113
      DataBinding.DataField = 'StageDate'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object cbStage: TcxDBComboBox
      Left = 101
      Top = 142
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1 - Review/Assess'
        '2 - Parts on Order'
        '3 - In Process'
        '4 - Scheduled to Repair'
        '5 - Request Complete')
      Properties.OnEditValueChanged = cbStagePropertiesEditValueChanged
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 300
    end
    object cbNextFollowup: TcxDBDateEdit
      Left = 611
      Top = 84
      DataBinding.DataField = 'NextFollowUp'
      DataBinding.DataSource = dsRequest
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object cbDept: TcxDBLookupComboBox
      Left = 101
      Top = 26
      DataBinding.DataField = 'Dept'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'Dept'
      Properties.ListColumns = <
        item
          FieldName = 'Dept'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDept
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 300
    end
    object cbEquipID: TcxDBLookupComboBox
      Left = 101
      Top = 55
      DataBinding.DataField = 'EquipID'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEquipmentList
      Properties.OnChange = cbEquipIDPropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 300
    end
    object cbPriority: TcxDBComboBox
      Left = 611
      Top = 142
      DataBinding.DataField = 'Priority'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'High'
        'Med'
        'Low')
      TabOrder = 8
      Width = 121
    end
  end
  object pnlFollowup: TJvCaptionPanel
    Left = 0
    Top = 217
    Width = 825
    Height = 457
    Align = alClient
    Buttons = []
    Caption = 'Task History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 821
    ExplicitHeight = 456
    object grdChangeLog: TcxGrid
      Left = 1
      Top = 24
      Width = 817
      Height = 426
      Align = alClient
      Enabled = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 813
      ExplicitHeight = 425
      object tvChangeLog: TcxGridDBTableView
        OnKeyDown = tvChangeLogKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvChangeLogCanFocusRecord
        OnCellClick = tvChangeLogCellClick
        OnEditing = tvChangeLogEditing
        OnEditKeyDown = tvChangeLogEditKeyDown
        DataController.DataSource = dsChangeLog
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = tvChangeLogTime
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Task'
        NewItemRow.Visible = True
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
        OnColumnHeaderClick = tvChangeLogColumnHeaderClick
        object tvChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvChangeLogRequestID: TcxGridDBColumn
          Caption = 'Request ID'
          DataBinding.FieldName = 'RequestID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvChangeLogLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 90
        end
        object tvChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 89
        end
        object tvChangeLogCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Maintenance'
            'Repair')
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvChangeLogAction: TcxGridDBColumn
          DataBinding.FieldName = 'Action'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Assess'
            'Research'
            'Troubleshoot'
            'Order Parts'
            'Repair')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvChangeLogComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 352
        end
        object tvChangeLogTaskDate: TcxGridDBColumn
          Caption = 'Task Date'
          DataBinding.FieldName = 'TaskDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvChangeLogTime: TcxGridDBColumn
          Caption = 'Time (hrs)'
          DataBinding.FieldName = 'Time'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00 Hrs;(,0.00) Hrs'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvChangeLogFollowUpDate: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'FollowUpDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
      end
      object lvChangeLog: TcxGridLevel
        GridView = tvChangeLog
      end
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 825
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmMaintenance.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 821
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
    object btnAdmin: TToolButton
      Left = 94
      Top = 0
      Hint = 'Admin'
      Caption = 'Admin'
      ImageIndex = 17
      Style = tbsCheck
      OnClick = btnAdminClick
    end
  end
  object datRequest: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    AfterPost = datRequestAfterPost
    OnNewRecord = datRequestNewRecord
    CommandText = 'SELECT * '#13#10'FROM Maintenance_Requests '#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 56
    Top = 387
  end
  object datChangeLog: TADODataSet
    Connection = dmMaintenance.conMPCS
    AfterOpen = datChangeLogAfterOpen
    BeforePost = datChangeLogBeforePost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Maintenance_ChangeLog '#13#10'WHERE RequestID = :Reque' +
      'stID'
    Parameters = <
      item
        Name = 'RequestID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 56
    Top = 443
  end
  object dsRequest: TDataSource
    DataSet = datRequest
    Left = 128
    Top = 387
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 128
    Top = 443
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
  object qryDept: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT Dept '#13#10'FROM Maintenance_Dept '#13#10'ORDER BY Dept'
    Parameters = <>
    Left = 442
    Top = 79
  end
  object dsDept: TDataSource
    DataSet = qryDept
    Left = 442
    Top = 135
  end
  object qryEquipmentList: TADODataSet
    Connection = dmMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name '#13#10'FROM Maintenance '#13#10'WHERE Dept = :Dept '#13#10'ORDER ' +
      'BY Name'
    DataSource = dsDept
    IndexFieldNames = 'Name'
    MasterFields = 'Dept'
    Parameters = <
      item
        Name = 'Dept'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 56
    Top = 496
  end
  object dsEquipmentList: TDataSource
    DataSet = qryEquipmentList
    Left = 128
    Top = 496
  end
end
