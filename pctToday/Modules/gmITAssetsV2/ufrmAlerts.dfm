object frmAlerts: TfrmAlerts
  Left = 0
  Top = 0
  Caption = 'Alerts'
  ClientHeight = 438
  ClientWidth = 651
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    651
    438)
  PixelsPerInch = 96
  TextHeight = 13
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 651
    Height = 26
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitWidth = 526
  end
  object pnlAlerts: TJvCaptionPanel
    Left = 0
    Top = 26
    Width = 651
    Height = 412
    Align = alClient
    Buttons = []
    Caption = 'Alerts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 526
    object grdAlerts: TcxGrid
      Left = 1
      Top = 24
      Width = 643
      Height = 381
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 518
      object tvAlerts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsUserText
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'UserID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAlertsUserID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAssets.styOdd
        Styles.Header = dmAssets.styBold
        object tvAlertsUserID: TcxGridDBColumn
          Caption = 'User ID'
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'UserName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUsers
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 141
        end
        object tvAlertsTextNumber: TcxGridDBColumn
          Caption = 'Text / Email'
          DataBinding.FieldName = 'TextNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 181
        end
        object tvAlertsMobileCarrier: TcxGridDBColumn
          Caption = 'Mobile Carrier'
          DataBinding.FieldName = 'MobileCarrier'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'MobileCarrier'
          Properties.ListColumns = <
            item
              FieldName = 'MobileCarrier'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCarriers
          HeaderAlignmentHorz = taCenter
          Width = 219
        end
        object tvAlertsAlertMe: TcxGridDBColumn
          Caption = 'Alert Me'
          DataBinding.FieldName = 'AlertMe'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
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
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
      end
      object lvAlerts: TcxGridLevel
        GridView = tvAlerts
      end
    end
  end
  object btnTestAlert: TButton
    Left = 567
    Top = 2
    Width = 75
    Height = 25
    Hint = 'Send Test Alert'
    Anchors = [akTop, akRight]
    Caption = 'Test Alert'
    TabOrder = 2
    OnClick = btnTestAlertClick
    ExplicitLeft = 442
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 0
          end>
        ActionBar = ActionToolBar1
      end>
    Images = cxImageList
    OnUpdate = ActionManager1Update
    Left = 224
    Top = 200
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 0
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
  end
  object cxImageList: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 19923168
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000003D744558745469746C65004E65773B506167653B426172733B526962
          626F6E3B5374616E646172643B4974656D3B426C616E6B3B44656661756C743B
          456D7074793B130452ED0000016349444154785E6D51314E04310C1CEF1E0289
          B7D0D3C035347C006A2A3AC413A8A9111D15E20B743420D1DE6310E2F612DBC8
          B11372DC269BC4BBF1CC8EC70B5505118D8F2FABB7611C970A850D3BEC2EC2B6
          D9A79CA68FDBABE33355DD2CE06300D1F2FAF2C8E21D10407EC6FEF0BC3A0130
          1AB01210B3946093045A49D4379BFE10F6F706E45C72879E002CCE2E1DDAF1F1
          1ACBE859B8C27A05A9D61DA0DE030A02BBA3AA80FE1178AA4803951C356564D0
          CEC4CCBB04393114A180C84F4F6B31A99794D2AE026CC2448181B7DB286122DB
          1245E61905927301899802448CE8405352569E333145FB44B5815BDD2EA3DDE7
          AC331E30438BC46656AB5B10C362CB9933910B525D41DF3E9BBD1A19C0336D44
          628163156182CF4AA643FB01F30C8164F7E0F060E11D28C904F5DF7B77C44B10
          F13A7B82BC9EBEDF6FEE5E4F15CD441069B09707146AA6F5D7A775BE27989EEE
          2FCE01EC0118AA2FFDD9C51AE01F03FE022E9833255C6BD8490000000049454E
          44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000000B744558745469746C6500536176653BF9E8F9090000020349444154
          785E7D52316B145110FEDEE6EE9A03EF2E57284A6C6DAC42C0262185829D0A36
          16820AFE010BADC47F60AB2022585A588875B01041822158D858081204956872
          DC5DD6DD3733CF99D93DD713CCC0F7BEF776E7FB66E6ED0654912982633EFCFC
          9F67A2603B2CAC9DBFB2810CEB4B274EE1E4D271B0303832A24450A94C113112
          2846ECED8F301A7DB59CD76F379E9F6D9901425A5F3DB38C4F9FC7B87BE70690
          60E1E49C80BC886049B87EF33656964F6373EBFD1A8096190466017352B0ABA6
          BF22C4D5C9C5972E5CD632010F1F3F0553C4CECE17088B8F9ED99292B898884C
          EFE2548B270711D942867E7F114717BB9E0308582A83962D2C6EE0EE2925EFA6
          245671899205ED561B9D4EA77EC7CA6D887063904CCCE29735C923BEEF4F91C4
          A771DC7FF008C7865DEF88896B23FA6310BC03226FEFEAB55B9A203E63823143
          5490445C3883D05F23F8FCC228F26F180C06B3CB730059BD57866F20229EDF18
          D42358BC78F60487C5EAB98B5A6408E63903B1F6BD358B9FE302F06D729610BC
          B2AE20B63CF9D780602072579FB9F98B6082E6DF8D044932FF156CA648EC89F7
          5E7E844802299851B3C26667F30BCAF31D043B3091DFC3917E0F5C895C1C4D3C
          03E095C79303A4CA20984111CBFCDDE6D6F6CA70D0C39B571F2A7164AF129589
          14C65E59B0FB631765596C03C8030033E929BA8A0C4D8443F6A2982AF67E037E
          F6AC9379188DF20000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          6100000029744558745469746C650052656D6F76653B44656C6574653B426172
          733B526962626F6E3B5374616E646172643B635648300000026449444154785E
          A551494C5351146568194A2B583746627F458902118892AAB811369246043462
          8556D032A82D831664486D8C3FB40B8128E3C68998A289625720314469022591
          26566BC484681C22C6012B5A1556C7F73EBF507FDCF193F3DFBBE7DC7BDE7BF7
          86005811B820E80B2310F16B6880E4F7E10462AAF3F1B2014F889E961FBB307D
          AAE2EBC8FEDC137C72280FB1AB546BA0DAE4F11296C491940F36089F2CD5593F
          DFE8C682771453E71B31909D6D207C044D76166B8C339D1789E6C4A76B5D18D7
          15D9A869B04184A744E7FBED72C03FD08EF9B13BF09CADC1F50C55CDE08182DA
          B7ED562CB807E1BFDB06FF701F3C47753E52131D6C20B2EFCA343C31EAF1D3D1
          89B93E167F1EF5E37155255ED92C989F70E0C74D96E3C734F9B89498749A1E2A
          EC41644F4A6AF5B8F6107C7D2D98ED6D847FE80A7EDDBF8A6FBD4D98ED69C088
          3A0BD678A589E44A843D089844DB141B4D0FF3D5F8D251878FAC9EA08C5B87F6
          EC44B37C6D23C991F2530AF99F81E472BAAA7E42AFC307B612EFEA0E2FC1A52D
          446B5A4633C991090D968A5B93D24D4EAD06336DF5982E5363BA9C07D9BF674F
          62B4F020AC9B53976EF1CF145A36249B1EE4E5E28DA5022F8AB23045706B1383
          DB498974CFE1F599620CAB736061B63409A720ED5624CFBD341E81B760379EE5
          65A23F410183487ACE208EB1F42728E1CDCFE4F0BC641FBA9894395213176C10
          655EA3EC706CDF06778E0A76C57A5447C8E87B63298C91B166BB92817BEF0EDC
          4BDB8A0639D34DF8986083309A58278BEFB0C631BEAAC5E255940F6886A8D566
          A27DAF95ADEB22B15CD883808984208E209A8F859A9C6F6078F0145684BF98E8
          BFC080A205F60000000049454E44AE426082}
      end>
  end
  object datUserText: TFDQuery
    BeforePost = datUserTextBeforePost
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT *'
      'FROM gasBinder.dbo.UserText')
    Left = 40
    Top = 120
  end
  object qryCarriers: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'MobileCarrier'
      #9',SMSGatewayDomain'
      #9',MMSGatewayDomain'
      #9',Gateway'
      'FROM gasBinder.dbo.TextCarrier'
      'ORDER BY MobileCarrier')
    Left = 40
    Top = 168
  end
  object dsUserText: TDataSource
    DataSet = datUserText
    Left = 72
    Top = 120
  end
  object dsCarriers: TDataSource
    DataSet = qryCarriers
    Left = 72
    Top = 168
  end
  object qryUsers: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, UserName'
      'FROM gasBinder.dbo.Users'
      'WHERE AllowHelpDesk = 1'
      #9'AND Status = '#39'ENABLED'#39
      'ORDER BY UserName')
    Left = 40
    Top = 224
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 72
    Top = 224
  end
  object MainMenu1: TMainMenu
    Left = 224
    Top = 250
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Carriers1: TMenuItem
        Caption = 'Carriers'
        OnClick = Carriers1Click
      end
    end
  end
  object qryAlertList: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SENTBY VARCHAR(50) = :SentBy'
      'DECLARE @ALERTSUBJECT VARCHAR(100) = :AlertSubject'
      'DECLARE @ALERTBODY VARCHAR(200) = :AlertBody'
      ''
      'DECLARE @ALERTLIST varchar(8000)'
      'SELECT @ALERTLIST = '#39#39
      'SELECT @ALERTLIST = '
      #9#9'CASE @ALERTLIST'
      
        #9#9#9'WHEN '#39#39' THEN ISNULL(CASE WHEN CHARINDEX('#39'@'#39',(U.TextNumber + T' +
        '.GateWay)) > 0 THEN U.TextNumber + T.GateWay ELSE NULL END, '#39#39')'
      
        #9#9'ELSE @ALERTLIST + CHAR(10) + ISNULL(CASE WHEN CHARINDEX('#39'@'#39',(U' +
        '.TextNumber + T.GateWay)) > 0 THEN U.TextNumber + T.GateWay ELSE' +
        ' NULL END, '#39#39')'
      #9'END'
      ''
      'FROM gasBinder.dbo.UserText U'
      
        #9'LEFT OUTER JOIN gasBinder.dbo.TextCarrier T ON T.MobileCarrier ' +
        '= U.MobileCarrier'
      'WHERE U.AlertMe = 1'
      ''
      'SELECT @ALERTLIST AS AlertList')
    Left = 224
    Top = 154
    ParamData = <
      item
        Name = 'SENTBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALERTSUBJECT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALERTBODY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdSendTextAlert: TFDCommand
    Connection = dmAssets.conAssets
    CommandText.Strings = (
      ''
      'DECLARE @SENTBY VARCHAR(50) = :SentBy'
      'DECLARE @ALERTSUBJECT VARCHAR(100) = :AlertSubject'
      'DECLARE @ALERTBODY VARCHAR(200) = :AlertBody'
      ''
      'DECLARE @ALERTLIST varchar(8000)'
      'SELECT @ALERTLIST = '#39#39
      'SELECT @ALERTLIST = '
      #9#9'CASE @ALERTLIST'
      
        #9#9#9'WHEN '#39#39' THEN ISNULL(CASE WHEN CHARINDEX('#39'@'#39',(U.TextNumber + T' +
        '.GateWay)) > 0 THEN U.TextNumber + T.GateWay ELSE NULL END, '#39#39')'
      
        #9#9'ELSE @ALERTLIST + '#39'; '#39' + ISNULL(CASE WHEN CHARINDEX('#39'@'#39',(U.Tex' +
        'tNumber + T.GateWay)) > 0 THEN U.TextNumber + T.GateWay ELSE NUL' +
        'L END, '#39#39')'
      #9'END'
      ''
      'FROM gasBinder.dbo.UserText U'
      
        #9'LEFT OUTER JOIN gasBinder.dbo.TextCarrier T ON T.MobileCarrier ' +
        '= U.MobileCarrier'
      'WHERE U.AlertMe = 1'
      ''
      'SELECT @ALERTLIST AS AlertList'
      ''
      '   '
      'DECLARE'#9'@return_value int'
      ''
      'EXEC'#9'@return_value = [dbo].[spSendSQLText]'
      #9#9'@USER = @SENTBY,'
      #9#9'@RECIPIENTS = @ALERTLIST,'
      #9#9'@SUBJECT = @ALERTSUBJECT,'
      #9#9'@BODY = @ALERTBODY'
      ''
      'SELECT'#9#39'Return Value'#39' = @return_value')
    ParamData = <
      item
        Name = 'SENTBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALERTSUBJECT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALERTBODY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 224
    Top = 106
  end
end
