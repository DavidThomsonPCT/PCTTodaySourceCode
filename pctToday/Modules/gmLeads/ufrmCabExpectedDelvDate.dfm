object frmCabExpectedDelvDate: TfrmCabExpectedDelvDate
  Left = 0
  Top = 0
  Caption = 'Customer Expected Delivery Date Changelog'
  ClientHeight = 310
  ClientWidth = 832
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
    Width = 832
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      832
      41)
    object Label1: TLabel
      Left = 180
      Top = 7
      Width = 62
      Height = 26
      Alignment = taRightJustify
      Caption = 'Special Lead Time (wks)'
      WordWrap = True
    end
    object Label2: TLabel
      Left = 313
      Top = 7
      Width = 50
      Height = 13
      Caption = 'Comments'
    end
    object Label3: TLabel
      Left = 697
      Top = 4
      Width = 25
      Height = 13
      Caption = 'Login'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
    object edtJobLeadime: TcxDBCurrencyEdit
      Left = 248
      Top = 10
      DataBinding.DataField = 'LeadTime'
      DataBinding.DataSource = dsJobLeadTime
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0;-,0'
      TabOrder = 1
      Width = 50
    end
    object edtJobComments: TcxDBMemo
      Left = 369
      Top = 4
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsJobLeadTime
      TabOrder = 2
      Height = 34
      Width = 195
    end
    object edtLoginBy: TcxDBTextEdit
      Left = 728
      Top = 1
      Anchors = [akTop, akRight]
      AutoSize = False
      DataBinding.DataField = 'LoginBy'
      DataBinding.DataSource = dsJobLeadTime
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 20
      Width = 93
    end
    object edtLoginDate: TcxDBDateEdit
      Left = 728
      Top = 20
      Anchors = [akTop, akRight]
      AutoSize = False
      DataBinding.DataField = 'LoginDate'
      DataBinding.DataSource = dsJobLeadTime
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Height = 20
      Width = 93
    end
  end
  object grdChangelog: TcxGrid
    Left = 0
    Top = 41
    Width = 832
    Height = 269
    Align = alClient
    TabOrder = 1
    object tvChangelog: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvChangelogCanFocusRecord
      OnEditing = tvChangelogEditing
      OnEditKeyDown = tvChangelogEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      EditForm.DefaultStretch = fsHorizontal
      NewItemRow.InfoText = 
        'Click here to add a new Job Status and Customer Expected Cabinet' +
        ' Delivery Date'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmLeads.styOddRowColor
      OnColumnHeaderClick = tvChangelogColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangelogCustomDrawColumnHeader
      object tvChangelogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Styles.Content = dmLeads.styReadOnly
        Width = 55
      end
      object tvChangelogJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmLeads.styReadOnly
        Width = 55
      end
      object tvChangelogLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmLeads.styReadOnly
        Width = 64
      end
      object tvChangelogLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmLeads.styReadOnly
        Width = 75
      end
      object tvChangelogContactPerson: TcxGridDBColumn
        Caption = 'Contact Person'
        DataBinding.FieldName = 'ContactPerson'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvChangelogJobStatus: TcxGridDBColumn
        Caption = 'Job Status'
        DataBinding.FieldName = 'JobStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'JobStatus'
        Properties.ListColumns = <
          item
            FieldName = 'JobStatus'
          end>
        Properties.ListSource = dsJobStatus
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvChangelogExpectedDeliveryDate: TcxGridDBColumn
        Caption = 'Customer Expected Cab. Delivery Date'
        DataBinding.FieldName = 'ExpectedDeliveryDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvChangelogCabLeadWeeks: TcxGridDBColumn
        Caption = 'Customer Expected Cab. Delv Wks.'
        DataBinding.FieldName = 'CustExpDelvWks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0.0;-,0.0 Wks'
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvChangelogComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        Width = 344
      end
      object tvChangelogWeeksFromDateEntered: TcxGridDBColumn
        Caption = 'Weeks From Date Entered'
        DataBinding.FieldName = 'WeeksFromDateEntered'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;-,0.0'
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmLeads.styReadOnly
        Width = 55
      end
    end
    object lvChangelog: TcxGridLevel
      GridView = tvChangelog
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT *'#13#10#9',ROUND(CAST(DATEDIFF(DD, GETDATE(),ExpectedDeliveryDa' +
      'te) AS FLOAT)/ 7,1,1) AS CustExpDelvWks '#13#10'FROM ChangeLog_Cabinet' +
      'CustExpectedDelvDate'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 396833
      end>
    Left = 64
    Top = 176
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 64
    Top = 224
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 152
    Top = 136
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updExpectedDeliveryDate: TADOCommand
    CommandText = 
      'UPDATE PCJobData SET Customer_Expected_Delivery = :ExpectedDate ' +
      #13#10'WHERE ID = :JobID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ExpectedDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 392
    Top = 136
  end
  object datJobLeadTime: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datJobLeadTimeBeforePost
    OnNewRecord = datJobLeadTimeNewRecord
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',JobID'#13#10#9',LoginBy'#13#10#9',LoginDate'#13#10#9',LeadTime'#13#10#9',Com' +
      'ments'#13#10'FROM Job_Lead_Time'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 396833
      end>
    Left = 224
    Top = 176
  end
  object dsJobLeadTime: TDataSource
    DataSet = datJobLeadTime
    Left = 224
    Top = 224
  end
  object qryJobStatus: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobStatus'#13#10'FROM JobStatus'#13#10'WHERE Active = 1'#13#10'ORDER BY Sor' +
      'tOrder'#13#10
    Parameters = <>
    Left = 384
    Top = 200
  end
  object dsJobStatus: TDataSource
    DataSet = qryJobStatus
    Left = 384
    Top = 248
  end
  object updJobStatus: TADOCommand
    CommandText = 'UPDATE PCJobData SET JobStatus= :JobStatus'#13#10'WHERE ID = :JobID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobStatus'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 528
    Top = 136
  end
end
