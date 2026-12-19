object frmComponentSUID: TfrmComponentSUID
  Left = 0
  Top = 0
  Caption = 'Component SUID'
  ClientHeight = 686
  ClientWidth = 1111
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1111
    Height = 626
    Align = alClient
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 226
      Top = 1
      Height = 624
      ExplicitLeft = 232
      ExplicitTop = 152
      ExplicitHeight = 100
    end
    object Splitter2: TSplitter
      Left = 486
      Top = 1
      Height = 624
      ExplicitLeft = 496
      ExplicitTop = 152
      ExplicitHeight = 100
    end
    object Splitter3: TSplitter
      Left = 731
      Top = 1
      Height = 624
      ExplicitLeft = 728
      ExplicitTop = 200
      ExplicitHeight = 100
    end
    object pnlUsers: TPanel
      Left = 1
      Top = 1
      Width = 225
      Height = 624
      Align = alLeft
      TabOrder = 0
      DesignSize = (
        225
        624)
      object Panel5: TPanel
        Left = 1
        Top = 1
        Width = 223
        Height = 37
        Align = alTop
        Color = clActiveCaption
        ParentBackground = False
        TabOrder = 0
        object Label1: TLabel
          Left = 6
          Top = 11
          Width = 26
          Height = 13
          Caption = 'User:'
        end
        object edtUser: TEdit
          Left = 38
          Top = 8
          Width = 107
          Height = 21
          TabOrder = 0
          OnChange = edtUserChange
          OnKeyDown = edtUserKeyDown
        end
      end
      object grdUsers: TcxGrid
        Left = 3
        Top = 38
        Width = 220
        Height = 583
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 1
        object tvUsers: TcxGridDBTableView
          OnDblClick = tvUsersDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsUsers
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skCount
              FieldName = 'UserID'
              Column = tvUsersUserID
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          Styles.ContentEven = dmSUID.styEven
          Styles.Header = dmSUID.styBold
          object tvUsersUserID: TcxGridDBColumn
            Caption = 'User'
            DataBinding.FieldName = 'UserID'
            Width = 131
          end
          object tvUsersStatus: TcxGridDBColumn
            DataBinding.FieldName = 'Status'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvUsers: TcxGridLevel
          GridView = tvUsers
        end
      end
    end
    object pnlApps: TPanel
      Left = 229
      Top = 1
      Width = 257
      Height = 624
      Align = alLeft
      TabOrder = 1
      DesignSize = (
        257
        624)
      object Panel6: TPanel
        Left = 1
        Top = 1
        Width = 255
        Height = 37
        Align = alTop
        Color = clActiveCaption
        ParentBackground = False
        TabOrder = 0
        object Label2: TLabel
          Left = 11
          Top = 11
          Width = 23
          Height = 13
          Caption = 'App:'
        end
        object edtApp: TEdit
          Left = 40
          Top = 8
          Width = 155
          Height = 21
          TabOrder = 0
          OnChange = edtUserChange
          OnKeyDown = edtAppKeyDown
        end
      end
      object grdApps: TcxGrid
        Left = 3
        Top = 38
        Width = 252
        Height = 583
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 1
        object tvApps: TcxGridDBTableView
          OnDblClick = tvAppsDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsApplications
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skCount
              FieldName = 'AppID'
              Column = tvAppsAppID
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          Styles.ContentEven = dmSUID.styEven
          Styles.Header = dmSUID.styBold
          object tvAppsAppID: TcxGridDBColumn
            Caption = 'Application'
            DataBinding.FieldName = 'AppID'
            Width = 182
          end
          object tvAppsActive: TcxGridDBColumn
            DataBinding.FieldName = 'Active'
            HeaderAlignmentHorz = taCenter
            Width = 51
          end
        end
        object lvApps: TcxGridLevel
          GridView = tvApps
        end
      end
    end
    object pnlForms: TPanel
      Left = 489
      Top = 1
      Width = 242
      Height = 624
      Align = alLeft
      TabOrder = 2
      DesignSize = (
        242
        624)
      object Panel7: TPanel
        Left = 1
        Top = 1
        Width = 240
        Height = 37
        Align = alTop
        Color = clActiveCaption
        ParentBackground = False
        TabOrder = 0
        object Label3: TLabel
          Left = 6
          Top = 11
          Width = 28
          Height = 13
          Caption = 'Form:'
        end
        object edtForm: TEdit
          Left = 40
          Top = 10
          Width = 155
          Height = 21
          TabOrder = 0
          OnChange = edtAppChange
          OnKeyDown = edtFormKeyDown
        end
      end
      object grdForms: TcxGrid
        Left = 3
        Top = 38
        Width = 237
        Height = 583
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 1
        object tvForms: TcxGridDBTableView
          OnDblClick = tvFormsDblClick
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsForms
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skCount
              FieldName = 'FormID'
              Column = tvFormsFormID
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          Styles.ContentEven = dmSUID.styEven
          Styles.Header = dmSUID.styBold
          object tvFormsFormID: TcxGridDBColumn
            Caption = 'Forms'
            DataBinding.FieldName = 'FormID'
          end
        end
        object lvForms: TcxGridLevel
          GridView = tvForms
        end
      end
    end
    object pnlCompoSUID: TPanel
      Left = 734
      Top = 1
      Width = 376
      Height = 624
      Align = alClient
      TabOrder = 3
      object grdCompoSUID: TcxGrid
        Left = 1
        Top = 38
        Width = 374
        Height = 585
        Align = alClient
        TabOrder = 0
        object tvCompoSUID: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsCompoName
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skCount
              FieldName = 'ComponentName'
              Column = tvCompoSUIDComponentName
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          Styles.ContentEven = dmSUID.styEven
          Styles.Header = dmSUID.styBold
          object tvCompoSUIDID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 25
          end
          object tvCompoSUIDComponentName: TcxGridDBColumn
            Caption = 'Component Name'
            DataBinding.FieldName = 'ComponentName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.ReadOnly = True
            Width = 161
          end
          object tvCompoSUIDSUID: TcxGridDBColumn
            DataBinding.FieldName = 'SUID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 54
          end
        end
        object lvCompoSUID: TcxGridLevel
          GridView = tvCompoSUID
        end
      end
      object Panel8: TPanel
        Left = 1
        Top = 1
        Width = 374
        Height = 37
        Align = alTop
        Color = clActiveCaption
        ParentBackground = False
        TabOrder = 1
        object Label4: TLabel
          Left = 6
          Top = 11
          Width = 31
          Height = 13
          Caption = 'Comp:'
        end
        object Label6: TLabel
          Left = 275
          Top = 11
          Width = 54
          Height = 13
          Caption = 'Vis-RO-Exe'
        end
        object edtComponentName: TEdit
          Left = 39
          Top = 8
          Width = 210
          Height = 21
          TabOrder = 0
          OnChange = edtAppChange
        end
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 626
    Width = 1111
    Height = 41
    Align = alBottom
    PopupMenu = pmLiveDev
    TabOrder = 1
    DesignSize = (
      1111
      41)
    object btnSave: TButton
      Left = 24
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 0
      OnClick = btnSaveClick
    end
    object btnClose: TButton
      Left = 1022
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Close'
      TabOrder = 1
      OnClick = btnCloseClick
    end
    object btnByComponent: TButton
      Left = 252
      Top = 8
      Width = 117
      Height = 25
      Caption = 'SUID By Component'
      TabOrder = 2
      OnClick = btnByComponentClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 667
    Width = 1111
    Height = 19
    Panels = <
      item
        Text = 'Server:'
        Width = 50
      end>
  end
  object qryUsers: TFDQuery
    Filtered = True
    Connection = dmSUID.congasBinder
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT BM.UserID, U.Status '
      'FROM gasBinderMap BM'
      'INNER JOIN Users U ON U.UserID = BM.UserID'
      'ORDER BY BM.UserID')
    Left = 48
    Top = 143
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 144
    Top = 143
  end
  object qryApplications: TFDQuery
    Filtered = True
    MasterSource = dsUsers
    MasterFields = 'UserID'
    DetailFields = 'UserID'
    Connection = dmSUID.congasBinder
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT BM.UserID, BM.AppID, LA.Active '
      'FROM gasBinderMap BM'
      #9'INNER JOIN '
      #9#9'('
      #9#9'SELECT '
      #9#9#9'A.AppID, MAX(CurrentVersion) AS CurrentVersion'
      #9#9#9',A.AppID+'#39'-'#39'+MAX(CurrentVersion) AS BinderMapAppID'
      #9#9#9',A.Active'
      #9#9'FROM gasApps A'
      #9#9'GROUP BY A.AppID, A.Active'
      #9#9') LA ON LA.BinderMapAppID = BM.AppID '
      'WHERE USERID = :UserID'
      'ORDER BY BM.AppID')
    Left = 48
    Top = 193
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'DavidT'
      end>
  end
  object dsApplications: TDataSource
    DataSet = qryApplications
    Left = 144
    Top = 193
  end
  object qryComponentList: TFDQuery
    Filtered = True
    MasterSource = dsForms
    MasterFields = 'FormID;AppID'
    Connection = dmSUID.congasBinder
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ComponentList '
      'FROM gasComponentLists '
      'WHERE AppID = :AppID AND FormID = :FormID')
    Left = 48
    Top = 295
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = Null
      end
      item
        Name = 'FORMID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = Null
      end>
  end
  object dsComponentList: TDataSource
    DataSet = qryComponentList
    Left = 144
    Top = 295
  end
  object qryForms: TFDQuery
    Filtered = True
    MasterSource = dsApplications
    MasterFields = 'UserID;AppID'
    Connection = dmSUID.congasBinder
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BM.UserID, BM.AppID, BM.FormID, BM.FormVer, BM.UserSUID'
      'FROM gasBinderMap BM'
      #9'INNER JOIN '
      #9#9'('
      #9#9'SELECT '
      #9#9#9'A.AppID, MAX(CurrentVersion) AS CurrentVersion'
      #9#9#9',A.AppID+'#39'-'#39'+MAX(CurrentVersion) AS BinderMapAppID'
      #9#9'FROM gasApps A'
      #9#9'GROUP BY A.AppID'
      #9#9') LA ON LA.BinderMapAppID = BM.AppID '
      'WHERE BM.UserID = :UserID AND Bm.AppID = :AppID'
      'ORDER BY BM.AppID, BM.FormID, BM.FormVer DESC')
    Left = 48
    Top = 244
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'davidt'
      end
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'gmMfgQuantities.exe-2.0.9.8'
      end>
  end
  object dsForms: TDataSource
    DataSet = qryForms
    OnDataChange = dsFormsDataChange
    Left = 144
    Top = 244
  end
  object qryCompoNameSUID: TFDQuery
    CachedUpdates = True
    MasterSource = dsForms
    MasterFields = 'AppID;UserID;FormID'
    Connection = dmSUID.congasBinder
    FetchOptions.AssignedValues = [evCache]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @APPID'#9'VARCHAR(50)'#9'= :AppID'
      'DECLARE @USERID VARCHAR(50)'#9'= :UserID'
      'DECLARE @FORMID'#9'VARCHAR(150)'#9'= :FormID'
      ''
      'DECLARE @COMPONENTS VARCHAR(MAX) '
      'DECLARE @tblCOMPONENT TABLE (ID INT, ComponentName VARCHAR(MAX))'
      ''
      'DECLARE @SUID VARCHAR(MAX)'
      'DECLARE @tblSUID TABLE (ID INT, SUID VARCHAR(3))'
      'DECLARE @POS INT = 2'#9
      'DECLARE @LENGTH INT'
      'DECLARE @ID INT = 1'
      ''
      
        'SELECT @COMPONENTS = ComponentList FROM gasComponentLists WHERE ' +
        'AppID =  @APPID AND FormID = @FORMID'
      ''
      'IF @COMPONENTS IS NOT NULL'
      'BEGIN'
      
        #9'SELECT @SUID = USerSUID FROM gasBinderMap WHERE UserID = @USERI' +
        'D AND AppID =  @APPID AND FormID = @FORMID'
      ''
      #9'SET @LENGTH = LEN(@SUID)'
      ''
      #9'WHILE @POS < @LENGTH'
      #9'BEGIN'
      #9#9'INSERT INTO @tblSUID'
      #9#9'SELECT @ID, SUBSTRING(@SUID,@POS,3) '
      #9#9'SET @POS = @POS + 3'
      #9#9'SET @ID = @ID + 1'
      #9'END'
      ''
      #9'INSERT INTO @tblCOMPONENT'
      #9'SELECT '
      #9#9'ROW_NUMBER() OVER(ORDER BY (SELECT 100)) AS ID'
      #9#9',* '
      #9'FROM dbo.fnTextListToTable(@COMPONENTS,'#39','#39')'
      ''
      
        #9'SELECT C.ID, CAST(C.ComponentName AS VARCHAR(100)) AS Component' +
        'Name, S.SUID, @USERID AS UserID, @APPID AS AppID, @FORMID AS For' +
        'mID'
      #9'FROM @tblCOMPONENT C'
      #9#9'LEFT OUTER JOIN @tblSUID S ON S.ID = C.ID'
      'END')
    Left = 328
    Top = 231
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'gmMfgQuantities.exe-2.0.9.8'
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'davidt'
      end
      item
        Name = 'FORMID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'frmMfgQuantities-4.8r'
      end>
  end
  object dsCompoNameSUID: TDataSource
    DataSet = qryCompoNameSUID
    Left = 328
    Top = 279
  end
  object mCompoName: TFDMemTable
    Filtered = True
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'ComponentName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'SUID'
        DataType = ftString
        Size = 3
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'AppID'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'FormID'
        DataType = ftString
        Size = 50
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 592
    Top = 167
  end
  object dsCompoName: TDataSource
    DataSet = mCompoName
    Left = 592
    Top = 223
  end
  object cmdUpdateSUID: TFDCommand
    Connection = dmSUID.congasBinder
    CommandText.Strings = (
      'UPDATE gasBinderMap SET UserSUID = :SUID'
      'WHERE AppID = :APPID AND FormID = :FORMID AND UserID = :USERID')
    ParamData = <
      item
        Name = 'SUID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FORMID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 848
    Top = 143
  end
  object pmLiveDev: TPopupMenu
    Left = 328
    Top = 159
    object Development1: TMenuItem
      Caption = 'Development'
      OnClick = Development1Click
    end
    object Production1: TMenuItem
      Caption = 'Production'
      Checked = True
      OnClick = Production1Click
    end
  end
end
