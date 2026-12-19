object frmComputer: TfrmComputer
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Computer'
  ClientHeight = 430
  ClientWidth = 1076
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    1076
    430)
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 26
    Width = 1076
    Height = 404
    Align = alClient
    Buttons = []
    Caption = 'Computers'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1088
    DesignSize = (
      1070
      398)
    object Label1: TLabel
      Left = 68
      Top = 89
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Make'
    end
    object Label2: TLabel
      Left = 65
      Top = 116
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Model'
    end
    object Label3: TLabel
      Left = 37
      Top = 143
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Service Tag'
    end
    object Label4: TLabel
      Left = 29
      Top = 170
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'MAC Address'
    end
    object Label9: TLabel
      Left = 65
      Top = 251
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label5: TLabel
      Left = 331
      Top = 116
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'CPU'
    end
    object Label6: TLabel
      Left = 331
      Top = 143
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'GPU'
    end
    object Label7: TLabel
      Left = 337
      Top = 89
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'OS'
    end
    object Label8: TLabel
      Left = 53
      Top = 197
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label10: TLabel
      Left = 22
      Top = 224
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Other Location'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object Label12: TLabel
      Left = 19
      Top = 35
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Computer Type'
    end
    object Label13: TLabel
      Left = 285
      Top = 197
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Physical Drive'
    end
    object Label14: TLabel
      Left = 272
      Top = 224
      Width = 79
      Height = 13
      Alignment = taRightJustify
      Caption = 'Physical Memory'
    end
    object Label15: TLabel
      Left = 281
      Top = 35
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Received Date'
    end
    object Label16: TLabel
      Left = 332
      Top = 62
      Width = 19
      Height = 13
      Caption = 'Age'
    end
    object Label17: TLabel
      Left = 66
      Top = 62
      Width = 27
      Height = 13
      Alignment = taRightJustify
      Caption = 'Name'
    end
    object Label18: TLabel
      Left = 254
      Top = 62
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Caption = '(Optional)'
    end
    object Label19: TLabel
      Left = 560
      Top = 89
      Width = 35
      Height = 13
      Caption = 'Domain'
    end
    object gbAsset: TGroupBox
      Left = 771
      Top = 19
      Width = 287
      Height = 366
      Anchors = [akTop, akRight]
      Caption = 'Asset'
      TabOrder = 16
      ExplicitLeft = 790
      object Label11: TLabel
        Left = 18
        Top = 42
        Width = 58
        Height = 13
        Alignment = taRightJustify
        Caption = 'Assigned To'
        WordWrap = True
      end
      object btnAssetID: TButton
        Left = 9
        Top = 13
        Width = 67
        Height = 22
        Caption = 'Assigned ID'
        TabOrder = 0
        OnClick = btnAssetIDClick
      end
      object edtAssetID: TcxDBTextEdit
        Left = 82
        Top = 13
        DataBinding.DataField = 'AssetID'
        DataBinding.DataSource = dsComputer
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 125
      end
      object edtAssetEmployee: TcxDBLookupComboBox
        Left = 82
        Top = 40
        DataBinding.DataField = 'EmployeeID'
        DataBinding.DataSource = dsEmployeeAssets
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'EmployeeID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmAssets.dsActiveEmployees
        TabOrder = 2
        Width = 167
      end
      object btnClearUserAsset: TButton
        Left = 249
        Top = 39
        Width = 22
        Height = 23
        Hint = 'Unassign Asset'
        ImageIndex = 2
        Images = cxImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = btnClearUserAssetClick
      end
      object grdAssets: TcxGrid
        Left = 5
        Top = 84
        Width = 276
        Height = 279
        TabOrder = 4
        object tvAssets: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvAssetsEditing
          DataController.DataSource = dsAssetHistory
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvAssetsEmployeeFullName
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentEven = dmAssets.styOdd
          object tvAssetsEmployeeID: TcxGridDBColumn
            Caption = 'Emp. ID'
            DataBinding.FieldName = 'EmployeeID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvAssetsAssetID: TcxGridDBColumn
            DataBinding.FieldName = 'AssetID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvAssetsEmployeeFullName: TcxGridDBColumn
            Caption = 'Employee'
            DataBinding.FieldName = 'FullName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvAssetsAssignedDate: TcxGridDBColumn
            Caption = 'Assigned Date'
            DataBinding.FieldName = 'AssignedDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 69
          end
          object tvAssetsAssignedBy: TcxGridDBColumn
            Caption = 'Assigned By'
            DataBinding.FieldName = 'AssignedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
        end
        object lvAssets: TcxGridLevel
          GridView = tvAssets
        end
      end
    end
    object edtComputerType: TcxDBLookupComboBox
      Left = 99
      Top = 32
      DataBinding.DataField = 'ComputerTypeID'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmAssets.dsComputerType
      TabOrder = 0
      Width = 150
    end
    object edtServiceTag: TcxDBTextEdit
      Left = 99
      Top = 140
      DataBinding.DataField = 'ServiceTag'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 150
    end
    object edtLocation: TcxDBLookupComboBox
      Left = 99
      Top = 194
      DataBinding.DataField = 'LocationID'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmAssets.dsLocations
      TabOrder = 6
      Width = 150
    end
    object edtLocationOther: TcxDBTextEdit
      Left = 99
      Top = 221
      Hint = 'Non Standard Location'
      DataBinding.DataField = 'OtherLocation'
      DataBinding.DataSource = dsComputer
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      ShowHint = True
      TabOrder = 7
      Width = 150
    end
    object edtCPU: TcxDBTextEdit
      Left = 357
      Top = 113
      DataBinding.DataField = 'CPU'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 384
    end
    object edtGPU: TcxDBTextEdit
      Left = 357
      Top = 140
      DataBinding.DataField = 'GPU'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 384
    end
    object edtOS: TcxDBTextEdit
      Left = 357
      Top = 86
      DataBinding.DataField = 'OS'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 150
    end
    object edtPhysicalDrive: TcxDBTextEdit
      Left = 357
      Top = 194
      DataBinding.DataField = 'PhysicalDrive'
      DataBinding.DataSource = dsComputer
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      ShowHint = True
      TabOrder = 12
      Width = 384
    end
    object edtPhysicalMemory: TcxDBTextEdit
      Left = 357
      Top = 221
      DataBinding.DataField = 'PhysicalMemory'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 384
    end
    object edtNotes: TcxDBMemo
      Left = 99
      Top = 248
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsComputer
      TabOrder = 14
      Height = 140
      Width = 642
    end
    object edtReceivedDate: TcxDBDateEdit
      Left = 357
      Top = 32
      DataBinding.DataField = 'ReceivedDate'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 8
      Width = 90
    end
    object edtAge: TcxTextEdit
      Left = 357
      Top = 59
      TabStop = False
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 150
    end
    object btnWarranty: TButton
      Left = 560
      Top = 30
      Width = 181
      Height = 25
      Caption = 'Warranty'
      TabOrder = 17
      OnClick = btnWarrantyClick
    end
    object edtMakes: TcxDBLookupComboBox
      Left = 99
      Top = 86
      DataBinding.DataField = 'Make'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'Make'
      Properties.ListColumns = <
        item
          FieldName = 'Make'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMakes
      TabOrder = 2
      Width = 150
    end
    object edtModels: TcxDBLookupComboBox
      Left = 99
      Top = 113
      DataBinding.DataField = 'Model'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'Model'
      Properties.ListColumns = <
        item
          FieldName = 'Model'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmAssets.dsModels
      Properties.OnCloseUp = edtModelsPropertiesCloseUp
      TabOrder = 3
      OnExit = edtModelsPropertiesCloseUp
      Width = 150
    end
    object btnHasImage: TButton
      Left = 250
      Top = 113
      Width = 74
      Height = 22
      Caption = 'Has Images'
      TabOrder = 18
      OnClick = btnHasImageClick
    end
    object edtMACAddress: TcxDBTextEdit
      Left = 99
      Top = 167
      DataBinding.DataField = 'MACAddress'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnExit = edtMACAddressExit
      OnKeyDown = edtMACAddressKeyDown
      Width = 225
    end
    object edtName: TcxDBTextEdit
      Left = 99
      Top = 59
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsComputer
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 150
    end
    object edtDomainName: TcxDBTextEdit
      Left = 601
      Top = 86
      DataBinding.DataField = 'DomainName'
      DataBinding.DataSource = dsComputer
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 140
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1076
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
    ExplicitWidth = 1088
  end
  object edtStatus: TcxDBLookupComboBox
    Left = 923
    Top = 3
    Anchors = [akTop, akRight]
    DataBinding.DataField = 'StatusID'
    DataBinding.DataSource = dsComputer
    Properties.Alignment.Horz = taCenter
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Description'
      end>
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dmAssets.dsStatus
    Properties.OnCloseUp = edtStatusPropertiesCloseUp
    TabOrder = 2
    ExplicitLeft = 942
    Width = 145
  end
  object cxImageList: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 524800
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
    Top = 280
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
    object acSoftware: TAction
      Caption = 'Software'
      OnExecute = acSoftwareExecute
    end
  end
  object datComputer: TFDQuery
    AfterOpen = datComputerAfterOpen
    BeforePost = datComputerBeforePost
    AfterPost = datComputerAfterOpen
    OnNewRecord = datComputerNewRecord
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT *'
      'FROM Computers'
      'WHERE ID = :ID')
    Left = 328
    Top = 7
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 96
      end>
  end
  object dsComputer: TDataSource
    DataSet = datComputer
    Left = 432
    Top = 7
  end
  object datEmployeeAssets: TFDQuery
    Active = True
    AfterOpen = datEmployeeAssetsAfterOpen
    BeforePost = datEmployeeAssetsBeforePost
    AfterPost = datEmployeeAssetsAfterOpen
    OnNewRecord = datEmployeeAssetsNewRecord
    Connection = dmAssets.conAssets
    SQL.Strings = (
      'SELECT *'
      'FROM EmployeeAssets'
      'WHERE AssetID = :AssetID')
    Left = 856
    Top = 202
    ParamData = <
      item
        Name = 'ASSETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsEmployeeAssets: TDataSource
    DataSet = datEmployeeAssets
    Left = 888
    Top = 202
  end
  object qryServiceTagExists: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ServiceTag) AS ServiceTagExists'
      'FROM Computers'
      'WHERE ID <> :ComputerID '
      #9'AND ServiceTag = :ServiceTag')
    Left = 584
    Top = 266
    ParamData = <
      item
        Name = 'COMPUTERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SERVICETAG'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = '53CCXG2'
      end>
  end
  object qryHasWarranty: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS HasWarranty'
      'FROM Warranty'
      'WHERE AssetID = :AssetID')
    Left = 832
    Top = 274
    ParamData = <
      item
        Name = 'ASSETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMakes: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vMakes'
      'ORDER BY Make')
    Left = 448
    Top = 282
  end
  object dsMakes: TDataSource
    DataSet = qryMakes
    Left = 448
    Top = 330
  end
  object qryHasImage: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS HasImage'
      'FROM Images'
      'WHERE Model = :Model')
    Left = 864
    Top = 274
    ParamData = <
      item
        Name = 'MODEL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object MainMenu1: TMainMenu
    Left = 552
    Top = 10
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Images1: TMenuItem
        Caption = 'Images'
      end
      object Changes1: TMenuItem
        Caption = 'Changes'
        OnClick = Changes1Click
      end
    end
  end
  object qryAssetHistory: TFDQuery
    Connection = dmAssets.conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'H.EmployeeID'
      #9',H.AssetID'
      #9',H.AssignedDate'
      #9',H.AssignedBy'
      #9', EL.FullName'
      'FROM EmployeeAssetsHistory H'
      #9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.ID = H.EmployeeID'
      'WHERE AssetID = :AssetID')
    Left = 955
    Top = 269
    ParamData = <
      item
        Name = 'ASSETID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 8
      end>
  end
  object dsAssetHistory: TDataSource
    DataSet = qryAssetHistory
    Left = 987
    Top = 269
  end
end
