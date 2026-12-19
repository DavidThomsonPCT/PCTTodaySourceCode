object frmSUIDByComponent: TfrmSUIDByComponent
  Left = 0
  Top = 0
  Caption = 'SUID By Component'
  ClientHeight = 725
  ClientWidth = 999
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 999
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1003
    object Label4: TLabel
      Left = 54
      Top = 11
      Width = 27
      Height = 13
      Caption = 'Comp'
    end
    object Label5: TLabel
      Left = 275
      Top = 11
      Width = 54
      Height = 13
      Caption = 'Vis-RO-Exe'
    end
    object Label1: TLabel
      Left = 358
      Top = 11
      Width = 26
      Height = 13
      Caption = 'User:'
    end
    object Label2: TLabel
      Left = 571
      Top = 11
      Width = 23
      Height = 13
      Caption = 'App:'
    end
    object Label3: TLabel
      Left = 782
      Top = 11
      Width = 28
      Height = 13
      Caption = 'Form:'
    end
    object edtComponentName: TEdit
      Left = 87
      Top = 8
      Width = 130
      Height = 21
      TabOrder = 0
      OnExit = edtComponentNameExit
      OnKeyDown = edtComponentNameKeyDown
    end
    object edtUser: TEdit
      Left = 390
      Top = 8
      Width = 99
      Height = 21
      TabOrder = 1
      OnExit = edtComponentNameExit
      OnKeyDown = edtComponentNameKeyDown
    end
    object edtApp: TEdit
      Left = 600
      Top = 8
      Width = 121
      Height = 21
      TabOrder = 2
      OnExit = edtComponentNameExit
      OnKeyDown = edtComponentNameKeyDown
    end
    object edtForm: TEdit
      Left = 816
      Top = 8
      Width = 113
      Height = 21
      TabOrder = 3
      OnExit = edtComponentNameExit
      OnKeyDown = edtComponentNameKeyDown
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 999
    Height = 684
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1003
    ExplicitHeight = 685
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1001
      Height = 683
      Align = alClient
      TabOrder = 0
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsComponentSUID
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvComponentName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentEven = dmSUID.styEven
        Styles.Header = dmSUID.styBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvComponentName: TcxGridDBColumn
          Caption = 'Component Name'
          DataBinding.FieldName = 'ComponentName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 249
        end
        object tvSUID: TcxGridDBColumn
          DataBinding.FieldName = 'SUID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvUserID: TcxGridDBColumn
          Caption = 'User'
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 201
        end
        object tvAppID: TcxGridDBColumn
          Caption = 'App ID'
          DataBinding.FieldName = 'AppID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 220
        end
        object tvFormID: TcxGridDBColumn
          Caption = 'Form ID'
          DataBinding.FieldName = 'FormID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 220
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object qryComponentSUID: TFDQuery
    Connection = dmSUID.congasBinder
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' ID'
      #9',ComponentName'
      #9',SUID'
      #9',UserID'
      #9',AppID'
      #9',FormID'
      'FROM gasComponentSUID')
    Left = 104
    Top = 143
  end
  object dsComponentSUID: TDataSource
    DataSet = qryComponentSUID
    Left = 104
    Top = 207
  end
  object cmdResetComponentSUID: TFDCommand
    Connection = dmSUID.congasBinder
    CommandText.Strings = (
      ''
      'DECLARE @DOPREVIOUS VARCHAR(1) = :DoPrevious'
      'DECLARE @COMPONENTS VARCHAR(MAX) '
      'DECLARE @tblCOMPONENT TABLE (ID INT, ComponentName VARCHAR(MAX))'
      ''
      'DECLARE @SUID VARCHAR(MAX)'
      'DECLARE @tblSUID TABLE (ID INT, SUID VARCHAR(3))'
      'DECLARE @POS INT = 2'#9
      'DECLARE @LENGTH INT'
      'DECLARE @ID INT = 1'
      ''
      'IF @DOPREVIOUS = '#39'Y'#39
      'BEGIN'
      #9'TRUNCATE TABLE gasComponentSUIDPrevious'
      #9'INSERT INTO gasComponentSUIDPrevious'
      #9'SELECT * FROM gasComponentSUID'
      'END'
      ''
      'TRUNCATE TABLE gasComponentSUID'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      #160
      'DECLARE @APPID'#9'VARCHAR(50)'#9
      'DECLARE @USERID VARCHAR(50)'
      'DECLARE @FORMID'#9'VARCHAR(150)'
      #160
      'DECLARE cursorTable CURSOR FOR'
      'SELECT '
      #9' Forms.AppID'
      #9',BM.UserID'
      #9',Forms.FormID'
      'FROM gasForms Forms'
      #9'INNER JOIN '
      #9#9'(SELECT '
      #9#9#9' Apps.AppID'
      #9#9#9',MAX(Apps.CurrentVersion) AS MostCurrentVersion'
      
        #9#9#9',Apps.AppID + '#39'-'#39'+MAX(Apps.CurrentVersion) AS AppIDwithVersio' +
        'n'
      #9#9'FROM gasApps Apps'
      
        #9#9'GROUP BY Apps.AppID) Apps ON Apps.AppIDwithVersion = Forms.App' +
        'ID'
      
        #9'INNER JOIN gasBinderMap BM ON BM.AppID = Forms.AppID AND BM.For' +
        'mID = Forms.FormID'
      
        '--WHERE BM.UserID = '#39'DavidT'#39' --AND Forms.AppID = '#39'pctToday.exe-3' +
        '.0.2.6'#39' --AND Forms.FormID = '#39'frmPctToday-5.2f'#39
      
        '--WHERE Forms.AppID = '#39'gmMfgQuantities.exe-3.0.1.8'#39' AND BM.UserI' +
        'D = '#39'DavidT'#39' AND (Forms.FormID = '#39'frmConstructionType-0.0a'#39' OR '
      #160
      'OPEN cursorTable'
      #160
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @APPID, @USERID, @FORMID'
      #160
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      ''
      #9'SET @COMPONENTS = '#39#39
      #9'DELETE FROM @tblCOMPONENT'
      ''
      #9'SET @SUID = '#39#39
      #9'DELETE FROM @tblSUID'
      #9'SET @POS = 2'#9
      #9'SET @LENGTH = 0'
      #9'SET @ID = 1'#9
      ''
      
        #9'SELECT @COMPONENTS = ComponentList FROM gasComponentLists WHERE' +
        ' AppID =  @APPID AND FormID = @FORMID'
      ''
      #9'IF @COMPONENTS IS NOT NULL'
      #9'BEGIN'
      
        #9#9'SELECT @SUID = UserSUID FROM gasBinderMap WHERE UserID = @USER' +
        'ID AND AppID =  @APPID AND FormID = @FORMID'
      #9#9
      #9#9'SET @LENGTH = LEN(@SUID)'
      ''
      #9#9'WHILE @POS < @LENGTH'
      #9#9'BEGIN'
      #9#9#9'INSERT INTO @tblSUID'
      #9#9#9'SELECT @ID, SUBSTRING(@SUID,@POS,3) '
      #9#9#9'SET @POS = @POS + 3'
      #9#9#9'SET @ID = @ID + 1'
      #9#9'END'
      ''
      #9#9'INSERT INTO @tblCOMPONENT'
      #9#9'SELECT '
      #9#9#9'ROW_NUMBER() OVER(ORDER BY (SELECT 100)) AS ID'
      #9#9#9',* '
      #9#9'FROM dbo.fnTextListToTable(@COMPONENTS,'#39','#39')'
      ''
      #9#9
      
        #9#9'--SELECT C.ID, CAST(C.ComponentName AS VARCHAR(100)) AS Compon' +
        'entName, S.SUID, @USERID AS UserID, @APPID AS AppID, @FORMID AS ' +
        'FormID'
      #9#9'INSERT INTO gasComponentSUID'
      
        #9#9'SELECT CAST(C.ComponentName AS VARCHAR(100)) AS ComponentName,' +
        ' S.SUID, @USERID AS UserID, @APPID AS AppID, @FORMID AS FormID'
      #9#9'FROM @tblCOMPONENT C'
      #9#9#9'LEFT OUTER JOIN @tblSUID S ON S.ID = C.ID'
      #9'END'
      #9
      #9'FETCH NEXT FROM cursorTable INTO @APPID, @USERID, @FORMID'
      'END'
      #160
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;')
    ParamData = <
      item
        Name = 'DOPREVIOUS'
        DataType = ftString
        ParamType = ptInput
        Value = 'N'
      end>
    Left = 272
    Top = 177
  end
  object MainMenu1: TMainMenu
    Left = 32
    Top = 73
    object SQL1: TMenuItem
      Caption = 'SQL'
      object ResetComponentSUID1: TMenuItem
        Caption = 'Reset ComponentSUID'
        OnClick = ResetComponentSUID1Click
      end
    end
  end
end
