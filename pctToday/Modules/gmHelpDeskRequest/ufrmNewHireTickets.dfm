object frmNewHireTickets: TfrmNewHireTickets
  Left = 0
  Top = 0
  Caption = 'Create New Hire Tickets'
  ClientHeight = 539
  ClientWidth = 984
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
    Width = 984
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 685
      Top = 1
      Width = 298
      Height = 39
      Align = alRight
      Caption = 'Create Helpdesk Tickets  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 33
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmHelpDeskRequest.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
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
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 984
    Height = 61
    Align = alTop
    Buttons = []
    Caption = 'New Hire Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label2: TLabel
      Left = 21
      Top = 29
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'New Hire Name '
    end
    object Label3: TLabel
      Left = 287
      Top = 28
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Title'
    end
    object Label4: TLabel
      Left = 526
      Top = 28
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Supervisor'
    end
    object Label5: TLabel
      Left = 792
      Top = 28
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Target Date'
    end
    object edtFullName: TcxDBTextEdit
      Left = 103
      Top = 26
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsNewHire
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 155
    end
    object edtTitle: TcxDBTextEdit
      Left = 333
      Top = 25
      DataBinding.DataField = 'Title'
      DataBinding.DataSource = dsNewHire
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 155
    end
    object edtSupervisor: TcxDBTextEdit
      Left = 583
      Top = 25
      DataBinding.DataField = 'Supervisor'
      DataBinding.DataSource = dsNewHire
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 155
    end
    object edtTargetDate: TcxDBDateEdit
      Left = 856
      Top = 25
      DataBinding.DataField = 'Target_DT'
      DataBinding.DataSource = dsNewHire
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 97
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 102
    Width = 984
    Height = 437
    Align = alClient
    Buttons = []
    Caption = 'Helpdesk Tickets'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdTickets: TcxGrid
      Left = 1
      Top = 24
      Width = 976
      Height = 406
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      object tvTickets: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsHelpdesk
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'FakeID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTicketsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmHelpDeskRequest.styOddRow
        object tvTicketsFakeID: TcxGridDBColumn
          DataBinding.FieldName = 'FakeID'
          Visible = False
          VisibleForCustomization = False
        end
        object tvTicketsNewHireID: TcxGridDBColumn
          Caption = 'New Hire ID'
          DataBinding.FieldName = 'NewHireID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTicketsID: TcxGridDBColumn
          Caption = 'Ticket ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTicketsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 283
        end
        object tvTicketsRequestedBy: TcxGridDBColumn
          Caption = 'Requested By'
          DataBinding.FieldName = 'RequestedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTicketsRequestedDate: TcxGridDBColumn
          Caption = 'Requested Date'
          DataBinding.FieldName = 'RequestedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTicketsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTicketsRating: TcxGridDBColumn
          DataBinding.FieldName = 'Rating'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Rating'
          Properties.ListColumns = <
            item
              FieldName = 'Rating'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsRating
          HeaderAlignmentHorz = taCenter
          Width = 217
        end
        object tvTicketsCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTicketsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvTicketsAssignedBy: TcxGridDBColumn
          Caption = 'Assigned By'
          DataBinding.FieldName = 'AssignedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTicketsAssignedTo: TcxGridDBColumn
          Caption = 'Assigned To'
          DataBinding.FieldName = 'AssignedTo'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAssignedTo
          HeaderAlignmentHorz = taCenter
          Width = 214
        end
        object tvTicketsAssignedDate: TcxGridDBColumn
          Caption = 'Assigned Date'
          DataBinding.FieldName = 'AssignedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvTickets: TcxGridLevel
        GridView = tvTickets
      end
    end
  end
  object ActionList1: TActionList
    Images = dmHelpDeskRequest.imgList
    OnUpdate = ActionList1Update
    Left = 180
    Top = 348
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Change'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dspHelpdesk: TDataSetProvider
    DataSet = datHelpdesk
    Left = 64
    Top = 248
  end
  object cdsHelpdesk: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspHelpdesk'
    BeforeInsert = cdsHelpdeskBeforeInsert
    OnNewRecord = cdsHelpdeskNewRecord
    Left = 64
    Top = 296
    object cdsHelpdeskID: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object cdsHelpdeskDescription: TWideStringField
      FieldName = 'Description'
      Size = 3000
    end
    object cdsHelpdeskRequestedBy: TWideStringField
      FieldName = 'RequestedBy'
      Size = 50
    end
    object cdsHelpdeskRequestedDate: TDateTimeField
      FieldName = 'RequestedDate'
    end
    object cdsHelpdeskType: TWideStringField
      FieldName = 'Type'
      Size = 50
    end
    object cdsHelpdeskRating: TWideStringField
      FieldName = 'Rating'
      Size = 50
    end
    object cdsHelpdeskCategory: TWideStringField
      FieldName = 'Category'
      Size = 50
    end
    object cdsHelpdeskNewHireID: TIntegerField
      FieldName = 'NewHireID'
    end
    object cdsHelpdeskLoggedInBy: TWideStringField
      FieldName = 'LoggedInBy'
      Size = 50
    end
    object cdsHelpdeskAssignedBy: TWideStringField
      FieldName = 'AssignedBy'
      Size = 50
    end
    object cdsHelpdeskAssignedTo: TWideStringField
      FieldName = 'AssignedTo'
      Size = 50
    end
    object cdsHelpdeskAssignedDate: TDateTimeField
      FieldName = 'AssignedDate'
    end
    object cdsHelpdeskFakeID: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FakeID'
    end
  end
  object dsHelpdesk: TDataSource
    DataSet = cdsHelpdesk
    Left = 64
    Top = 344
  end
  object dsRating: TDataSource
    DataSet = qryRating
    Left = 171
    Top = 280
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 236
    Top = 280
  end
  object dsNewHire: TDataSource
    DataSet = qryNewHire
    Left = 296
    Top = 281
  end
  object datHelpdesk: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'ID'
      #9',Description'
      #9',RequestedBy'
      #9',RequestedDate'
      #9',Type'
      #9',Rating'
      #9',Category'
      #9',NewHireID'
      #9',LoggedInBy'
      #9',AssignedBy'
      #9',AssignedTo'
      #9',AssignedDate'
      'FROM HelpDesk'
      'WHERE ID = -1')
    Left = 64
    Top = 198
  end
  object qryRating: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Rating'
      'FROM Helpdesk'
      'ORDER BY Rating')
    Left = 176
    Top = 230
  end
  object qryAssignedTo: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT FullName, UserID'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      'ORDER BY FullName')
    Left = 240
    Top = 230
  end
  object qryNewHire: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',FirstName'
      #9',LastName'
      #9',FirstName + '#39' '#39'+ LastName AS FullName'
      #9',Supervisor'
      #9',Target_DT'
      #9',Title'
      #9',DeskPhone'
      #9',MobilePhone'
      #9',iPad'
      #9',CompReq_Standard'
      #9',CompReq_Eng'
      #9',CompApp_Standard'
      #9',CompApp_Adobe'
      #9',CompApp_Cabware'
      #9',CompApp_Acc'
      #9',CompApp_Notes'
      #9',SoftwareNotes'
      #9',VPN'
      #9',Remote'
      #9',DropBox'
      #9',RequestedBy'
      'FROM NewUserMove'
      'WHERE ID = :ID'
      '')
    Left = 296
    Top = 230
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCreateTickets: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @ID INT = :ID'
      'DECLARE @FAKEID INT = 0'
      'DECLARE @TABLE TABLE '
      #9'(FakeID INT,'
      #9' Description VARCHAR(250),'
      #9' RequestedBy VARCHAR(50),'
      #9' RequestedDate DATETIME,'
      #9' Type VARCHAR(10),'
      #9' Rating VARCHAR(10),'
      #9' Category VARCHAR(10),'
      #9' NewHireID INT)'
      ''
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      ' '
      'DECLARE @NEWHIREID INT'
      'DECLARE @FULLNAME VARCHAR(100)'
      'DECLARE @SUPERVISOR VARCHAR(100)'
      'DECLARE @TARGET_DT DATETIME'
      'DECLARE @TITLE VARCHAR(100)'
      'DECLARE @REQUESTEDBY VARCHAR(50)'
      'DECLARE @DESKPHONE VARCHAR(50)'
      'DECLARE @MOBILEPHONE VARCHAR(50)'
      'DECLARE @IPAD VARCHAR(50)'
      'DECLARE @COMPREQ_STANDARD VARCHAR(50)'
      'DECLARE @COMPREQ_ENG VARCHAR(50)'
      'DECLARE @LAPTOP VARCHAR(50)'
      'DECLARE @COMPAPP_STANDARD VARCHAR(50)'
      'DECLARE @COMPAPP_ADOBE VARCHAR(50)'
      'DECLARE @COMPAPP_CABWARE VARCHAR(50)'
      'DECLARE @COMPAPP_ACC VARCHAR(50)'
      'DECLARE @VPN VARCHAR(50)'
      'DECLARE @REMOTE VARCHAR(50)'
      'DECLARE @DROPBOX VARCHAR(50)'
      ''
      ' '
      'DECLARE cursorTable CURSOR FOR'
      'SELECT ID'
      #9'  ,FirstName + '#39' '#39'+ LastNAme AS FullName'
      '      ,Supervisor'
      '      ,Target_DT'
      #9'  ,Title'
      #9'  ,RequestedBy'
      '      ,DeskPhone'
      '      ,MobilePhone'
      '      ,iPad'
      '      ,CompReq_Standard'
      '      ,CompReq_Eng'
      '      ,Laptop'
      '      ,CompApp_Standard'
      '      ,CompApp_Adobe'
      '      ,CompApp_Cabware'
      '      ,CompApp_Acc'
      '      ,VPN'
      '      ,Remote'
      '      ,DropBox'
      '  FROM [IT Assets].[dbo].[NewUserMove]'
      '  WHERE RequestType = '#39'New Hire'#39' AND ID = @ID'
      ' '
      'OPEN cursorTable'
      ' '
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO '
      
        #9'@NEWHIREID,@FULLNAME,@SUPERVISOR,@TARGET_DT,@TITLE,@REQUESTEDBY' +
        ',@DESKPHONE,@MOBILEPHONE,'
      
        #9'@IPAD,@COMPREQ_STANDARD,@COMPREQ_ENG,@LAPTOP,@COMPAPP_STANDARD,' +
        '@COMPAPP_ADOBE,'
      #9'@COMPAPP_CABWARE,@COMPAPP_ACC,@VPN,@REMOTE,@DROPBOX'
      ''
      ' '
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      #9'IF @DESKPHONE = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Desk Phone For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job' +
        ' Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTE' +
        'DBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @MOBILEPHONE = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Mobile Phone For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'J' +
        'ob Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUES' +
        'TEDBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @IPAD = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Table For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job Titl' +
        'e : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTEDBY,G' +
        'ETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'#9
      #9'END'
      #9'IF @COMPREQ_STANDARD = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Standard Desktop For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10' +
        ')+'#39'Job Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@RE' +
        'QUESTEDBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @COMPREQ_ENG = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Engineering Desktop For: '#39'+ @FULLNAME+CHAR(10)+CHAR' +
        '(10)+'#39'Job Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,' +
        '@REQUESTEDBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @LAPTOP = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Laptop For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job Tit' +
        'le : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTEDBY,' +
        'GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @COMPAPP_STANDARD = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Standard Apps For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39 +
        'Job Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUE' +
        'STEDBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @COMPAPP_ADOBE = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Adobe For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job Titl' +
        'e : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTEDBY,G' +
        'ETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @COMPAPP_CABWARE = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Cabnetware For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job' +
        ' Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTE' +
        'DBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @COMPAPP_ACC = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Accelicad For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job ' +
        'Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTED' +
        'BY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @VPN = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'VPN For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job Title ' +
        ': '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTEDBY,GET' +
        'DATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @REMOTE = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Remote Setup For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'J' +
        'ob Title : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUES' +
        'TEDBY,GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      #9'IF @DROPBOX = '#39'True'#39
      #9'BEGIN'
      #9#9'SET @FAKEID = @FAKEID + 1'
      #9#9'INSERT INTO @TABLE '
      
        #9#9#9'(FakeID,Description,RequestedBy,RequestedDate,Type,Rating,Cat' +
        'egory,NewHireID) '
      #9#9'VALUES '
      
        #9#9#9'(@FAKEID,'#39'Dropbox For: '#39'+ @FULLNAME+CHAR(10)+CHAR(10)+'#39'Job Ti' +
        'tle : '#39'+@TITLE+CHAR(10)+'#39'Supervisor : '#39'+@SUPERVISOR,@REQUESTEDBY' +
        ',GETDATE(),'#39'User'#39','#39'On Going'#39','#39'New Hire'#39',@NEWHIREID)'
      #9'END'
      ' '
      #9'FETCH NEXT FROM cursorTable INTO '
      
        #9#9'@NEWHIREID,@FULLNAME,@SUPERVISOR,@TARGET_DT,@TITLE,@REQUESTEDB' +
        'Y,@DESKPHONE,@MOBILEPHONE,'
      
        #9#9'@IPAD,@COMPREQ_STANDARD,@COMPREQ_ENG,@LAPTOP,@COMPAPP_STANDARD' +
        ',@COMPAPP_ADOBE,'
      #9#9'@COMPAPP_CABWARE,@COMPAPP_ACC,@VPN,@REMOTE,@DROPBOX'
      ''
      'END'
      ' '
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ''
      'SELECT * FROM @TABLE')
    Left = 416
    Top = 174
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
