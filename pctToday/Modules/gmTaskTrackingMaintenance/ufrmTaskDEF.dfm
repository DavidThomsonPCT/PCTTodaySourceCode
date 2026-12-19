object frmTaskDEF: TfrmTaskDEF
  Left = 2104
  Top = 53
  Caption = 'Task'
  ClientHeight = 431
  ClientWidth = 793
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
    Width = 793
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmTaskTrackingMaintenance.ButtonImageList
      ParentShowHint = False
      ShowHint = False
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
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object btnDepartments: TToolButton
        Left = 141
        Top = 0
        Hint = 'Departments'
        Caption = 'Departments'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDepartmentsClick
      end
    end
  end
  object pnlTask: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 515
    Height = 390
    Align = alClient
    Buttons = []
    Caption = 'Task Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 79
      Top = 30
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task ID'
    end
    object Label2: TLabel
      Left = 82
      Top = 165
      Width = 33
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task #'
    end
    object Label3: TLabel
      Left = 58
      Top = 84
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object Label4: TLabel
      Left = 63
      Top = 57
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Task Name'
      FocusControl = edtName
    end
    object Label5: TLabel
      Left = 62
      Top = 219
      Width = 53
      Height = 13
      Caption = 'Description'
    end
    object Label6: TLabel
      Left = 81
      Top = 192
      Width = 34
      Height = 13
      Caption = 'Priority'
    end
    object Label7: TLabel
      Left = 25
      Top = 111
      Width = 90
      Height = 13
      Alignment = taRightJustify
      Caption = 'Avg. Time On Task'
    end
    object Label8: TLabel
      Left = 46
      Top = 138
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Document Link'
    end
    object Label9: TLabel
      Left = 252
      Top = 31
      Width = 55
      Height = 13
      Caption = 'Task Active'
    end
    object btnClearPDF: TSpeedButton
      Left = 392
      Top = 134
      Width = 21
      Height = 23
      Hint = 'Clear PDF'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF404040606060808080808080808080606060404040FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20202020206020209F0000BF00
        00BF0000BF20209F404080808080606060202020FFFFFFFFFFFFFFFFFFFFFFFF
        00002020209F0000FF0000FF0000FF0000FF0000FF0000FF0000FF20209F6060
        80808080202020FFFFFFFFFFFF0000200000DF0000FF0000FF0000FF0000FF00
        00FF0000FF0000FF0000FF0000FF0000DF606080606060FFFFFFFFFFFF00007F
        0000FF0000FF3F3FFF0000FF0000FF0000FF0000FF0000FF3F3FFF0000FF0000
        FF20209F8080804040400000400000FF0000FF3F3FFFFFFFFFBFBFFF0000FF00
        00FF0000FFBFBFFFFFFFFF3F3FFF0000FF0000FF40408060606000007F0000FF
        0000FF0000FFBFBFFFFFFFFFBFBFFF0000FFBFBFFFFFFFFFBFBFFF0000FF0000
        FF0000FF20209F8080800000BF0000FF0000FF0000FF0000FFBFBFFFFFFFFFFF
        FFFFFFFFFFBFBFFF0000FF0000FF0000FF0000FF0000BF8080800000BF0000FF
        0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
        FF0000FF0000BF8080800000BF0000FF0000FF0000FF0000FFBFBFFFFFFFFFFF
        FFFFFFFFFFBFBFFF0000FF0000FF0000FF0000FF0000BF60606000007F0000FF
        0000FF0000FFBFBFFFFFFFFFBFBFFF0000FFBFBFFFFFFFFFBFBFFF0000FF0000
        FF0000FF20209F4040400000400000FF0000FF3F3FFFFFFFFFBFBFFF0000FF00
        00FF0000FFBFBFFFFFFFFF3F3FFF0000FF0000FF202060FFFFFFFFFFFF00007F
        0000FF0000FF3F3FFF0000FF0000FF0000FF0000FF0000FF3F3FFF0000FF0000
        FF20209F202020FFFFFFFFFFFF0000200000DF0000FF0000FF0000FF0000FF00
        00FF0000FF0000FF0000FF0000FF0000DF000020FFFFFFFFFFFFFFFFFFFFFFFF
        00002000007F0000FF0000FF0000FF0000FF0000FF0000FF0000FF00007F0000
        20FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00004000007F0000BF00
        00BF0000BF00007F000040FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      OnClick = btnClearPDFClick
    end
    object edtName: TcxDBTextEdit
      Left = 121
      Top = 54
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 273
    end
    object edtTaskID: TcxDBCurrencyEdit
      Left = 121
      Top = 27
      DataBinding.DataField = 'TaskID'
      DataBinding.DataSource = dsTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 65
    end
    object edtTaskNum: TcxDBCurrencyEdit
      Left = 121
      Top = 162
      DataBinding.DataField = 'TaskNum'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 7
      Width = 65
    end
    object edtPriority: TcxDBCurrencyEdit
      Left = 121
      Top = 189
      DataBinding.DataField = 'Priority'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 8
      Width = 65
    end
    object edtDepartmentID: TcxDBLookupComboBox
      Left = 121
      Top = 81
      DataBinding.DataField = 'DepartmentID'
      DataBinding.DataSource = dsTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Department'
        end>
      Properties.ListSource = dsDepts
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 273
    end
    object edtDescription: TcxDBMemo
      Left = 121
      Top = 216
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsTask
      TabOrder = 9
      Height = 156
      Width = 313
    end
    object edtAvgTimeOnTask: TcxDBCurrencyEdit
      Left = 121
      Top = 108
      DataBinding.DataField = 'Avg_TimeOnTask'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 4
      Width = 65
    end
    object edtDocumentLink: TcxDBHyperLinkEdit
      Left = 121
      Top = 135
      DataBinding.DataField = 'DocumentLink'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 273
    end
    object edtTaskActive: TcxDBImageComboBox
      Left = 313
      Top = 27
      DataBinding.DataField = 'TaskActive'
      DataBinding.DataSource = dsTask
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 1
      Width = 81
    end
    object btnPDF: TButton
      Left = 419
      Top = 135
      Width = 73
      Height = 21
      Caption = 'Link to PDF'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = btnPDFClick
    end
  end
  object pnlRates: TJvCaptionPanel
    Left = 515
    Top = 41
    Width = 278
    Height = 390
    Align = alRight
    Buttons = []
    Caption = 'Task Rates'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdRates: TcxGrid
      Left = 1
      Top = 24
      Width = 270
      Height = 359
      Align = alClient
      TabOrder = 0
      object tvRates: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvRatesCanFocusRecord
        OnEditing = tvRatesEditing
        OnEditKeyDown = tvRatesEditKeyDown
        DataController.DataSource = dsRates
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        NewItemRow.InfoText = 'Click here to add a new Rate'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTaskTrackingMaintenance.styOddRow
        OnColumnHeaderClick = tvRatesColumnHeaderClick
        object tvRatesID: TcxGridDBColumn
          Caption = 'Rate ID'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvRatesTaskNameID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'TaskNameID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRatesTaskRate: TcxGridDBColumn
          Caption = 'Task Rate'
          DataBinding.FieldName = 'TaskRate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvRatesLoggedIn: TcxGridDBColumn
          Caption = 'Rate Logged In'
          DataBinding.FieldName = 'LoggedIn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 80
        end
        object tvRatesLoggedInBy: TcxGridDBColumn
          Caption = 'Rate Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvRates: TcxGridLevel
        GridView = tvRates
      end
    end
  end
  object alDB: TActionList
    Images = dmTaskTrackingMaintenance.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 144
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 18
      OnExecute = acNewExecute
    end
  end
  object datTask: TADODataSet
    Connection = dmTaskTrackingMaintenance.conMPCS
    CursorType = ctStatic
    BeforePost = datTaskBeforePost
    AfterPost = datTaskAfterPost
    CommandText = 
      'SELECT '#13#10#9'TaskID'#13#10#9',TaskNum'#13#10#9',DepartmentID'#13#10#9',Name'#13#10#9',Descripti' +
      'on'#13#10#9',Priority'#13#10#9',Avg_TimeOnTask'#13#10#9',TaskActive'#13#10#9',DocumentLink'#13#10 +
      'FROM [DesEngTasks]'#13#10'WHERE TASkID = :TaskID'
    Parameters = <
      item
        Name = 'TaskID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 5
      end>
    Left = 424
    Top = 80
  end
  object dsTask: TDataSource
    DataSet = datTask
    Left = 424
    Top = 128
  end
  object qryDepts: TADODataSet
    Connection = dmTaskTrackingMaintenance.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Department'#13#10'FROM DesEngDepartments'#13#10'ORDER BY Departme' +
      'nt'
    Parameters = <>
    Left = 224
    Top = 223
  end
  object dsDepts: TDataSource
    DataSet = qryDepts
    Left = 280
    Top = 223
  end
  object datRates: TADODataSet
    Connection = dmTaskTrackingMaintenance.conMPCS
    CursorType = ctStatic
    OnNewRecord = datRatesNewRecord
    CommandText = 
      'SELECT'#9#13#10#9'ID'#13#10#9',TaskNameID'#13#10#9',TaskRate'#13#10#9',LoggedIn'#13#10#9',LoggedInBy' +
      #13#10'FROM DesEngTaskRates'#13#10'WHERE TaskNameID = :TaskID'
    DataSource = dsTask
    IndexFieldNames = 'TaskNameID'
    MasterFields = 'TaskID'
    Parameters = <
      item
        Name = 'TaskID'
        Attributes = [paNullable]
        DataType = ftInteger
        NumericScale = 255
        Precision = 255
        Value = 5
      end>
    Left = 552
    Top = 192
  end
  object dsRates: TDataSource
    DataSet = datRates
    Left = 552
    Top = 240
  end
  object OpenDialog1: TOpenDialog
    Filter = 'PDF|*.PDF|All Files|*.*'
    Left = 459
    Top = 217
  end
  object qryDocLinkPath: TADODataSet
    Connection = dmTaskTrackingMaintenance.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT Value '#13#10'FROM SystemValues'#13#10'WHERE Name = '#39'TaskRequirements' +
      #39#13#10
    Parameters = <>
    Left = 208
    Top = 345
  end
end
