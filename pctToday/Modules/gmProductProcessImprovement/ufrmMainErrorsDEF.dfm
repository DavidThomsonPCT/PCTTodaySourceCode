object frmMainErrorsDEF: TfrmMainErrorsDEF
  Left = 0
  Top = 0
  Caption = 'PDS Main Errors'
  ClientHeight = 644
  ClientWidth = 759
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 759
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 649
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductReworks.ButtonImageList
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
      object ToolButton2: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 759
    Height = 603
    Align = alClient
    Buttons = []
    Caption = 'Main Error'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 649
    object grdLookups: TcxGrid
      Left = 1
      Top = 65
      Width = 751
      Height = 531
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 641
      object tvLookups: TcxGridDBTableView
        OnDblClick = tvLookupsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvLookupsEditing
        DataController.DataSource = dsROProductMainErrors
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLookupsMainDepartment
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Main Error'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductReworks.styOddRow
        object tvLookupsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLookupsMainDepartmentID: TcxGridDBColumn
          Caption = 'Main Dept. ID'
          DataBinding.FieldName = 'MainDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLookupsMainDepartment: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvLookupsSubDepartmentID: TcxGridDBColumn
          Caption = 'Sub Dept. ID'
          DataBinding.FieldName = 'SubDepartmentID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLookupsSubDepartment: TcxGridDBColumn
          Caption = 'Sub Department'
          DataBinding.FieldName = 'SubDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvLookupsError: TcxGridDBColumn
          DataBinding.FieldName = 'Error'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 406
        end
      end
      object lvLookups: TcxGridLevel
        Caption = 'Type'
        GridView = tvLookups
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 751
      Height = 41
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitWidth = 641
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 13
        Top = 6
        DataBinding.DataField = 'DepartmentID'
        DataBinding.DataSource = dsProductMainErrors
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'MainDepartment'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsDepartments
        TabOrder = 0
        Width = 145
      end
      object cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 164
        Top = 6
        DataBinding.DataField = 'SubDepartmentID'
        DataBinding.DataSource = dsProductMainErrors
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'SubDepartment'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSubDepartments
        TabOrder = 1
        Width = 145
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 315
        Top = 6
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProductMainErrors
        TabOrder = 2
        Width = 246
      end
      object Button1: TButton
        Left = 567
        Top = 5
        Width = 75
        Height = 25
        Action = acSave
        TabOrder = 3
      end
      object Button2: TButton
        Left = 653
        Top = 5
        Width = 75
        Height = 25
        Action = acCancel
        TabOrder = 4
      end
    end
  end
  object alDB: TActionList
    Images = dmProductReworks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 176
    Top = 8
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
      Hint = 'New Error'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datProductMainErrors: TFDQuery
    BeforePost = datProductMainErrorsBeforePost
    AfterPost = datProductMainErrorsAfterPost
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM ProductMainErrors'
      'WHERE ID = :ID'
      '')
    Left = 360
    Top = 81
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductMainErrors: TDataSource
    DataSet = datProductMainErrors
    Left = 384
    Top = 81
  end
  object qrySubDepartments: TFDQuery
    MasterSource = dsDepartments
    MasterFields = 'ID'
    Connection = dmProductReworks.conMPCS
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductPISubDepartments'
      'WHERE MainDepartmentID = :ID'
      'ORDER BY SubDepartment'
      '')
    Left = 104
    Top = 145
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSubDepartments: TDataSource
    DataSet = qrySubDepartments
    Left = 104
    Top = 177
  end
  object qryDepartments: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductPIMainDepartments'
      'ORDER BY MainDepartment')
    Left = 72
    Top = 145
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 72
    Top = 177
  end
  object qryROProductMainErrors: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.Description AS Error'
      #9',MD.ID AS MainDepartmentID '
      #9',MD.MainDepartment'
      #9',SD.ID AS SubDepartmentID'
      #9',SD.SubDepartment'
      'FROM ProductMainErrors E'
      
        #9'INNER JOIN ProductPIMainDepartments MD ON MD.ID = E.DepartmentI' +
        'D'
      
        #9'INNER JOIN ProductPISubDepartments SD ON SD.MainDepartmentID = ' +
        'MD.ID AND SD.ID = E.SubDepartmentID'
      'ORDER BY MD.MainDepartment'
      #9',SD.SubDepartment'
      #9',E.Description')
    Left = 136
    Top = 145
  end
  object dsROProductMainErrors: TDataSource
    DataSet = qryROProductMainErrors
    Left = 136
    Top = 177
  end
end
