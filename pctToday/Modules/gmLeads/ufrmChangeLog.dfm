object frmChangeLog: TfrmChangeLog
  Left = 122
  Top = 81
  Caption = 'Change Log: Contractor: TEST -- Job: TESTNAME'
  ClientHeight = 819
  ClientWidth = 841
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 841
    Height = 43
    ButtonHeight = 38
    ButtonWidth = 40
    Caption = #39
    Images = dmLeads.imgLstNavButtons
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 25
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PostBtn: TToolButton
      Left = 25
      Top = 0
      Hint = 'Post New Record'
      Caption = 'PostBtn'
      ImageIndex = 19
      OnClick = PostBtnClick
    end
    object ToolButton5: TToolButton
      Left = 65
      Top = 0
      Width = 25
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Hint = 'Abort Post'
      Caption = 'ToolButton4'
      ImageIndex = 18
      OnClick = ToolButton4Click
    end
    object ToolButton3: TToolButton
      Left = 130
      Top = 0
      Width = 25
      Caption = 'ToolButton3'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 43
    Width = 841
    Height = 470
    Align = alTop
    Caption = 'Site Ready Date'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object cxGrid1: TcxGrid
      Left = 2
      Top = 15
      Width = 837
      Height = 453
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        FilterBox.CustomizeDialog = False
        OnEditing = cxGrid1DBTableView1Editing
        DataController.DataSource = DataSource1
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        NewItemRow.Visible = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentEven = cxStyle1
        object cxGrid1DBTableView1datelogged: TcxGridDBColumn
          Caption = 'Date'
          DataBinding.FieldName = 'datelogged'
          Options.Editing = False
          Options.Sorting = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 118
        end
        object cxGrid1DBTableView1userlogged: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'userlogged'
          Options.Editing = False
          Options.Sorting = False
          Width = 46
        end
        object cxGrid1DBTableView1changeto: TcxGridDBColumn
          Caption = 'Changed To'
          DataBinding.FieldName = 'changeto'
          PropertiesClassName = 'TcxDateEditProperties'
          Options.Sorting = False
          Width = 82
        end
        object cxGrid1DBTableView1Contact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          Options.Sorting = False
          Width = 60
        end
        object cxGrid1DBTableView1why: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'why'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.ReadOnly = False
          Options.Sorting = False
          Width = 968
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 513
    Width = 841
    Height = 306
    Align = alClient
    Caption = 'Comitted Delivery Date'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object cxGrid2: TcxGrid
      Left = 2
      Top = 15
      Width = 837
      Height = 289
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object cxGridDBTableView1: TcxGridDBTableView
        FilterBox.CustomizeDialog = False
        OnEditing = cxGrid1DBTableView1Editing
        DataController.DataSource = DataSource2
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentEven = cxStyle2
        object cxGridDBDateLogged: TcxGridDBColumn
          Caption = 'Date'
          DataBinding.FieldName = 'datelogged'
          Options.Editing = False
          Width = 118
        end
        object cxGridDBUser: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'userlogged'
          Options.Editing = False
          Width = 41
        end
        object cxGridDBChangeTo: TcxGridDBColumn
          Caption = 'Changed To'
          DataBinding.FieldName = 'changeto'
          PropertiesClassName = 'TcxDateEditProperties'
          Width = 82
        end
        object cxGridDBContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          Width = 60
        end
        object cxGridDBWhy: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'why'
          PropertiesClassName = 'TcxMemoProperties'
          SortIndex = 0
          SortOrder = soAscending
          Width = 973
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 180
    Top = 184
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    AfterInsert = ADOQuery1AfterInsert
    BeforePost = ADOQuery1BeforePost
    AfterPost = ADOQuery1AfterPost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM ChangeLog')
    Left = 180
    Top = 250
    object ADOQuery1ID: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object ADOQuery1fielda: TWideStringField
      FieldName = 'fielda'
      Size = 50
    end
    object ADOQuery1JobID: TWideStringField
      FieldName = 'JobID'
      Size = 50
    end
    object ADOQuery1datelogged: TDateTimeField
      FieldName = 'datelogged'
    end
    object ADOQuery1userlogged: TWideStringField
      FieldName = 'userlogged'
      Size = 50
    end
    object ADOQuery1chagefrom: TWideStringField
      FieldName = 'chagefrom'
      Size = 50
    end
    object ADOQuery1Contact: TWideStringField
      FieldName = 'Contact'
      Size = 50
    end
    object ADOQuery1why: TWideStringField
      FieldName = 'why'
      Size = 350
    end
    object ADOQuery1changeto: TDateTimeField
      FieldName = 'changeto'
      DisplayFormat = 'M/D'
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 148
    Top = 250
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 222
    Top = 144
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientActiveCaption
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
  end
  object ADOQuery2: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    AfterInsert = ADOQuery1AfterInsert
    AfterPost = ADOQuery1AfterPost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM ChangeLog')
    Left = 181
    Top = 216
    object BCDField1: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object WideStringField1: TWideStringField
      FieldName = 'fielda'
      Size = 50
    end
    object WideStringField2: TWideStringField
      FieldName = 'JobID'
      Size = 50
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'datelogged'
    end
    object WideStringField3: TWideStringField
      FieldName = 'userlogged'
      Size = 50
    end
    object WideStringField4: TWideStringField
      FieldName = 'chagefrom'
      Size = 50
    end
    object WideStringField5: TWideStringField
      FieldName = 'Contact'
      Size = 50
    end
    object WideStringField6: TWideStringField
      FieldName = 'why'
      Size = 4000
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'changeto'
      DisplayFormat = 'M/D'
    end
  end
  object DataSource2: TDataSource
    DataSet = ADOQuery2
    Left = 148
    Top = 216
  end
  object JvComputerInfoEx1: TJvComputerInfoEx
    Left = 224
    Top = 187
  end
end
