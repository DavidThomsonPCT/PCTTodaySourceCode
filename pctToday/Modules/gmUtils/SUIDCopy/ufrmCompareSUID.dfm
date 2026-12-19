object frmCompareSUID: TfrmCompareSUID
  Left = 0
  Top = 0
  Caption = 'Compare SUIDs'
  ClientHeight = 822
  ClientWidth = 951
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 457
    Top = 137
    Height = 685
    ExplicitLeft = 464
    ExplicitTop = 320
    ExplicitHeight = 100
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 951
    Height = 137
    Align = alTop
    Buttons = []
    Caption = 'User / App / Form '
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 43
      Top = 26
      Width = 294
      Height = 93
      Caption = 'From'
      TabOrder = 0
      object Label1: TLabel
        Left = 26
        Top = 14
        Width = 37
        Height = 13
        Caption = 'UserID:'
      end
      object Label2: TLabel
        Left = 29
        Top = 41
        Width = 34
        Height = 13
        Caption = 'AppID:'
      end
      object Label3: TLabel
        Left = 24
        Top = 68
        Width = 39
        Height = 13
        Caption = 'FormID:'
      end
      object txtFromUserID: TcxTextEdit
        Left = 69
        Top = 11
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Text = 'txtFromUserID'
        Width = 200
      end
      object txtFromAppID: TcxTextEdit
        Left = 69
        Top = 38
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Text = 'txtFromAppID'
        Width = 200
      end
      object txtFromFormID: TcxTextEdit
        Left = 69
        Top = 65
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Text = 'txtFromFormID'
        Width = 200
      end
    end
    object GroupBox2: TGroupBox
      Left = 512
      Top = 26
      Width = 297
      Height = 93
      Caption = 'To'
      TabOrder = 1
      object Label4: TLabel
        Left = 26
        Top = 14
        Width = 37
        Height = 13
        Caption = 'UserID:'
      end
      object Label5: TLabel
        Left = 29
        Top = 41
        Width = 34
        Height = 13
        Caption = 'AppID:'
      end
      object Label6: TLabel
        Left = 24
        Top = 68
        Width = 39
        Height = 13
        Caption = 'FormID:'
      end
      object txtToUserID: TcxTextEdit
        Left = 69
        Top = 11
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Text = 'txtFromUserID'
        Width = 200
      end
      object txtToAppID: TcxTextEdit
        Left = 69
        Top = 38
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Text = 'txtFromAppID'
        Width = 200
      end
      object txtToFormID: TcxTextEdit
        Left = 69
        Top = 64
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Text = 'txtFromFormID'
        Width = 200
      end
    end
    object btnCopy: TButton
      Left = 343
      Top = 64
      Width = 154
      Height = 25
      Caption = '>>>> Copy SUID >>>>'
      TabOrder = 2
      OnClick = btnCopyClick
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 137
    Width = 457
    Height = 685
    Align = alLeft
    Buttons = []
    Caption = 'From User'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object grdFromSUID: TcxGrid
      Left = 1
      Top = 25
      Width = 441
      Height = 645
      Align = alClient
      TabOrder = 0
      object tvFromSUID: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsFromSUID
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'ComponentName'
            Column = tvFromSUIDComponentName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmSUID.styOdd
        Styles.Header = dmSUID.styHeader
        object tvFromSUIDComponentName: TcxGridDBColumn
          Caption = 'Component Name'
          DataBinding.FieldName = 'ComponentName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.ReadOnly = True
          Width = 253
        end
        object tvFromSUIDSUID: TcxGridDBColumn
          DataBinding.FieldName = 'SUID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
      end
      object lvFromSUID: TcxGridLevel
        GridView = tvFromSUID
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 460
    Top = 137
    Width = 491
    Height = 685
    Align = alClient
    Buttons = []
    Caption = 'To User'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 2
    object grdToSUID: TcxGrid
      Left = 1
      Top = 25
      Width = 475
      Height = 645
      Align = alClient
      TabOrder = 0
      object tvToSUID: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsToSUID
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'ComponentName'
            Column = tvToSUIDComponentName
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvToSUIDDifferent
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmSUID.styOdd
        Styles.Header = dmSUID.styHeader
        object tvToSUIDComponentName: TcxGridDBColumn
          Caption = 'Component Name'
          DataBinding.FieldName = 'ComponentName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.ReadOnly = True
          Width = 161
        end
        object tvToSUIDSUID: TcxGridDBColumn
          DataBinding.FieldName = 'SUID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object tvToSUIDDifferent: TcxGridDBColumn
          Caption = 'Diff.'
          DataBinding.FieldName = 'Different'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvToSUIDDifferentStylesGetContentStyle
        end
      end
      object lvToSUID: TcxGridLevel
        GridView = tvToSUID
      end
    end
  end
  object qryFromSUID: TFDQuery
    CachedUpdates = True
    Indexes = <
      item
        Active = True
        Selected = True
        Name = 'idx_FromComponentName'
        Fields = 'ComponentName'
        Options = [soUnique, soPrimary]
      end>
    IndexName = 'idx_FromComponentName'
    Connection = dmSUID.conGasBinder
    FetchOptions.AssignedValues = [evCache]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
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
        Value = 'gmPDSJobTracker.exe-3.0.0.3'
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
        Value = 'frmPDSJobTracker-1.0i'
      end>
  end
  object dsFromSUID: TDataSource
    DataSet = qryFromSUID
    Left = 328
    Top = 295
  end
  object qryToSUID: TFDQuery
    CachedUpdates = True
    Indexes = <
      item
        Active = True
        Selected = True
        Name = 'idx_ToComponentName'
        Fields = 'ComponentName'
        Options = [soUnique, soPrimary]
      end>
    IndexName = 'idx_ToComponentName'
    Connection = dmSUID.conGasBinder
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
    Left = 656
    Top = 215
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
  object dsToSUID: TDataSource
    DataSet = mToSUID
    Left = 656
    Top = 351
  end
  object mToSUID: TdxMemData
    Indexes = <
      item
        FieldName = 'ComponentName'
        SortOptions = []
      end>
    SortOptions = []
    SortedField = 'ComponentName'
    Left = 656
    Top = 281
    object mToSUIDID: TIntegerField
      FieldName = 'ID'
    end
    object mToSUIDComponentName: TStringField
      FieldName = 'ComponentName'
      Size = 150
    end
    object mToSUIDSUID: TStringField
      FieldName = 'SUID'
      Size = 3
    end
    object mToSUIDUserID: TStringField
      FieldName = 'UserID'
      Size = 50
    end
    object mToSUIDAppID: TStringField
      FieldName = 'AppID'
      Size = 150
    end
    object mToSUIDFormID: TStringField
      FieldName = 'FormID'
      Size = 150
    end
    object mToSUIDDifferent: TStringField
      FieldName = 'Different'
      Size = 1
    end
  end
  object cmdCopySUID: TFDCommand
    Connection = dmSUID.conGasBinder
    CommandText.Strings = (
      'DECLARE @APPID'#9'VARCHAR(50) = :AppID'
      'DECLARE @FROMUSERID VARCHAR(50) = :FromUserID'
      'DECLARE @TOUSERID VARCHAR(50) = :ToUserID'
      'DECLARE @FORMID'#9'VARCHAR(150) = :FormID'
      ''
      'UPDATE gasBinderMap SET UserSUID = Good.UserSUID  '
      'FROM gasBinderMap Bad'
      #9'INNER JOIN '
      #9#9'(SELECT UserSUID, AppID, FormID, UserID'
      #9#9' FROM gasBinderMap'
      
        #9#9' WHERE UserID = @FROMUSERID) Good ON Good.AppID = Bad.AppID AN' +
        'D Good.FormID = Bad.FormID'
      'WHERE Bad.UserID = @TOUSERID '
      #9'AND Bad.AppID =  @APPID'
      #9'AND Bad.FormID = @FORMID')
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FROMUSERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TOUSERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FORMID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 508
    Top = 257
  end
end
