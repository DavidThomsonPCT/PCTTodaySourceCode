object frmOptionsSelectorDEF: TfrmOptionsSelectorDEF
  Left = 0
  Top = 0
  Caption = 'Options Selector'
  ClientHeight = 816
  ClientWidth = 1771
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 179
    Width = 1771
    Height = 596
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsSelector
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 596
    ClientRectRight = 1771
    ClientRectTop = 26
    object tsSelector: TcxTabSheet
      Caption = 'tsSelector'
      ImageIndex = 0
      object AdvScrollBox1: TAdvScrollBox
        Left = 0
        Top = 0
        Width = 1771
        Height = 570
        Align = alClient
        DoubleBuffered = True
        Ctl3D = False
        ParentCtl3D = False
        ParentDoubleBuffered = False
        TabOrder = 0
        OnMouseWheel = AdvScrollBox1MouseWheel
        object pnlRevision: TPanel
          Left = 0
          Top = 0
          Width = 1752
          Height = 800
          Align = alTop
          BevelOuter = bvNone
          Color = clWhite
          ParentBackground = False
          TabOrder = 0
        end
      end
    end
    object tsTemplate: TcxTabSheet
      Caption = 'tsTemplate'
      ImageIndex = 1
      object pnlTemplate: TAdvPanel
        Left = 0
        Top = 0
        Width = 1771
        Height = 154
        Align = alTop
        BevelInner = bvLowered
        BevelOuter = bvLowered
        Color = clWhite
        TabOrder = 0
        UseDockManager = True
        Version = '2.7.0.4'
        BorderColor = clBlack
        Caption.Color = clActiveCaption
        Caption.ColorTo = clNone
        Caption.Font.Charset = DEFAULT_CHARSET
        Caption.Font.Color = clNone
        Caption.Font.Height = -11
        Caption.Font.Name = 'Segoe UI'
        Caption.Font.Style = []
        Caption.GradientDirection = gdVertical
        Caption.Height = 25
        Caption.Indent = 0
        Caption.MinMaxButton = True
        Caption.MinMaxButtonColor = clDefault
        Caption.ShadeLight = 255
        Caption.Shape = csRounded
        Caption.Text = '<B><FONT size="12">Main Category</FONT></B>'
        Caption.Visible = True
        CollapsColor = clNone
        CollapsDelay = 0
        DoubleBuffered = True
        ShadowColor = clBlack
        ShadowOffset = 0
        StatusBar.BorderColor = clNone
        StatusBar.BorderStyle = bsSingle
        StatusBar.Font.Charset = DEFAULT_CHARSET
        StatusBar.Font.Color = 4473924
        StatusBar.Font.Height = -11
        StatusBar.Font.Name = 'Segoe UI'
        StatusBar.Font.Style = []
        StatusBar.Color = clWhite
        StatusBar.GradientDirection = gdVertical
        Text = ''
        FullHeight = 113
        object lbTemplateOptionCode: TcxLabel
          Left = 70
          Top = 28
          Caption = 'Option Code'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object lbTemplateDescription: TcxLabel
          Left = 306
          Top = 28
          Caption = 'Description'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object lbTemplateQty: TcxLabel
          Left = 816
          Top = 24
          Caption = 'Qty'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 2
        end
        object lbTemplateLocation: TcxLabel
          Left = 941
          Top = 24
          Caption = 'Location'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
        object lbTemplateChoice1: TcxLabel
          Left = 1151
          Top = 24
          Caption = 'Choice #1'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 4
        end
        object lbTemplateChoice2: TcxLabel
          Left = 1353
          Top = 24
          Caption = 'Choice #2'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 5
        end
        object ckTemplateSelected: TcxCheckBox
          Left = 21
          Top = 50
          Style.TransparentBorder = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
        end
        object edtTemplateQty: TcxCurrencyEdit
          Left = 812
          Top = 44
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 33
        end
        object cbTemplateLocations: TcxComboBox
          Left = 874
          Top = 44
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Text = 'cbTemplateLocations'
          Width = 200
        end
        object cbTemplateChoice1: TcxComboBox
          Left = 1090
          Top = 44
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Text = 'cbTemplateChoice1'
          Width = 200
        end
        object cbTemplateChoice2: TcxComboBox
          Left = 1296
          Top = 44
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Text = 'cbTemplateChoice2'
          Width = 200
        end
        object lbTemplatePrice: TcxLabel
          Tag = 1
          Left = 696
          Top = 28
          Caption = 'Builder Price'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 11
        end
        object lbTemplateSelect: TcxLabel
          Left = 11
          Top = 28
          Caption = 'Select '
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 12
        end
        object lblTemplateOptionCode: TcxLabel
          Left = 57
          Top = 49
          AutoSize = False
          Caption = 'Option Code 7'
          ParentFont = False
          Style.LookAndFeel.NativeStyle = False
          StyleDisabled.LookAndFeel.NativeStyle = False
          StyleDisabled.TextColor = clWindowText
          StyleFocused.LookAndFeel.NativeStyle = False
          StyleHot.LookAndFeel.NativeStyle = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 13
          Height = 19
          Width = 99
          AnchorX = 107
        end
        object lblTemplateChoiceType: TcxLabel
          Left = 606
          Top = 49
          AutoSize = False
          Caption = 'ChoiceType'
          Properties.Alignment.Horz = taCenter
          TabOrder = 15
          Height = 19
          Width = 99
          AnchorX = 656
        end
        object lblTemplateSubCategory: TcxLabel
          Left = 162
          Top = 49
          AutoSize = False
          Caption = 'lblTemplateSubCategory'
          StyleDisabled.TextColor = clWindowText
          Properties.Alignment.Horz = taLeftJustify
          Properties.ShowAccelChar = False
          TabOrder = 16
          Height = 19
          Width = 143
        end
        object lbTemplateSubCategory: TcxLabel
          Left = 162
          Top = 28
          Caption = 'Sub Category'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 17
        end
        object lblTemplateDescription: TcxLabel
          Left = 311
          Top = 49
          Caption = 
            'JennAir Appliance Package: 36" Gas Cooktop - JGC3536GS, 36" Hood' +
            ' - JXU9136HP, 24" Microwave Drawer - JMDFS24JL, 30" Electric Ove' +
            'n - JJW3430LL, 24" Dishwasher - JDPSS244PL'
          StyleDisabled.TextColor = clWindowText
          Properties.Alignment.Horz = taLeftJustify
          Properties.WordWrap = True
          TabOrder = 14
          Width = 376
        end
        object cxCheckBox1: TcxCheckBox
          Left = 22
          Top = 75
          Style.TransparentBorder = False
          TabOrder = 18
        end
        object edtTemplateComments: TcxTextEdit
          Left = 1514
          Top = 44
          TabOrder = 19
          Text = 'edtTemplateComments'
          Width = 252
        end
        object lbTemplateComments: TcxLabel
          Left = 1514
          Top = 24
          Caption = 'Comments'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 20
        end
        object edtTemplatePrice: TcxCurrencyEdit
          Left = 702
          Top = 44
          Properties.DecimalPlaces = 2
          Properties.DisplayFormat = '$,0.00;($0,00)'
          Style.BorderStyle = ebsUltraFlat
          StyleDisabled.TextColor = clWindowText
          TabOrder = 21
          Width = 67
        end
      end
      object Memo1: TMemo
        Left = 24
        Top = 160
        Width = 489
        Height = 369
        Lines.Strings = (
          'Memo1')
        TabOrder = 1
      end
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1771
    Height = 179
    Align = alTop
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    DesignSize = (
      1771
      179)
    object Image1: TImage
      Left = 0
      Top = 53
      Width = 205
      Height = 63
      Picture.Data = {
        0D546478536D617274496D61676589504E470D0A1A0A0000000D494844520000
        008A0000002E0802000000786816CB000000017352474200AECE1CE900000004
        67414D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA8
        6400001FB249444154785EED5B775855C7B6CFBD2FE62651E91D0115BB624922
        A0583051C1A80816C0DE40A35154443A262A266A8C5D9A82C69B682C94031A01
        151B889460141505151150418D95DEDE6F66ED331C0EE04DBEFBBDF7E58FFCBE
        713BB366CD9AB266AD59B3CFE69D86BFF117C6DFEAF94B83A9A7BEBE9E0A6F41
        5D03E301A700D15B436D6D6D7D5D1D32E0ACABAB4391E86F077A21B9427E7D1D
        6B5ECF7B6F0E6263A3E1202201AD00D4D549956C1C529D1C68502B1F24AF67BC
        5445203AD0C086C050837935E5690467619DF286BC20754FF504A522A05856AA
        93ACA7A6A6A6B2B2EACDEB372CBD79535E565EF6A6ECCDEBD7C81003808EB1CA
        3407E4CA3818376FC2F9DF9495978BEEC1496003C4C4AAAACB5EBF79FDF2159E
        E5D458006D21A1AC8C4BA74612B01C24EDF7172FEE17143C2828C8BF975F5A52
        4A4488050F6580AAAA2A0879FDFA756565255168C9C5E678FDEA55C1FDFB05F7
        0BEEDDBD5B52524244000C626AD5D5D56C42185359195118302CCE50535B434D
        C0909F9FFFA0E0C1FDFCFB454545625DD1BCB68E718AB690CCE6C8D70A0C2882
        48CC0468B2A2B2B2A2AC1CC38322242A87643D80C74A8F6183AD467F3A72CC68
        9BD19F8DB41D39CAE6B3914893ED1DB66FD9FAA4F40938A9576420C56B95E790
        C156B6A34683D966E4283C2933C961E28EED3B9E3C65FC104BFCC0B9A4B343AD
        868C021B989BA56143862E5EBC18626930D4114DE2D6AD5B01FE019F598F186C
        6E61656139C8DC6298D510F765CBB3AF5E432DD868655917E7CE590DB6B2B4B0
        0C0E0EE64D1B07F0F2C5CBEDDBB661849603CDAD2C075B9A5B60F0AEF35DCE9C
        3A2D380164B27ECDB2196D6331D07CDDDA754467235198C8B3274FB76ED9FAF9
        983116E616832D070FB51884514D75743A7AE4082DAE6802A05859513167D66C
        8C7984B575FCC993A0085102AB0302302F2C66CECD1C89C4D1E8DC1CEC1D3E7C
        EF5FFADA3A1A2AAAEAED55D4DAB547D25455D3D1D0D452D740CB3B79796023D1
        D82353264D6EFF415B3D2D6D5530B75751057F7B153404BF26F86D6CEFDEBD4B
        C2497E4C6454BB0F3E34D0D5D3545307B3526AF3CF77B1B2C489A7D8623FFDF8
        A3599F3EDAEA9A10ABD6B69D6ADB762A1FB6D552534732EBD53BEA582478682D
        90898E8A6EFBC187EFBDDB26202080E4D0681F3F7AECECE8A4ADA1A9ADAEA1D2
        B61D86811E310C1D4D2D230343CF559EA5DC9288392539594F47F75FEFB659E8
        E24A360139B46F904F4F4FC716444348C37C553E6CA7F2FE879A2A6ABA9A5AFA
        3A7A0BE6BB3C7EF8889A00F0EFC897BF29C3D26365D0E988E1D64F9EB08DAB84
        593366BEFF6E1B5D2DED8CF40C89C4D1A81E6727672CAB69A7CE832D0761AB0E
        1F32F453EB11906BA0A76F64D8017A9AEAE40CEFC15B35D4D6D4CE9C365D475D
        A35B2753AB4183D1ABF5B0E17862D319EAEA991876506FD77E9A937345450598
        49FE09592C746F6C60F851DF7E23217FE8B0E14387F3346CC4D061E868818B2B
        7C08F1D34A858787439D10A8A7A5D5ADB3A9FD783B97792E4E931D7B75EFA1A3
        A96DA0ADD3C9D8E49713BFB0267C21636364D82ED85E81EB02490E3D57ADF4C0
        1EEAA0A7DFDDB40B8C7BDE9CB9F676137AF7EC85E530D2D387B622C223B81086
        B44BA95D3A76D25455755BFC2527E0DCA9AFAE63EE312B2BEBA3011F61AFB0AE
        0D8DC6D9D82E983B6FE68C99307DF46BA46FA0D15E65EA14C7572F5EF2569803
        1309AFF5D9706B436DDDCEC626D813B47594B0D0758196AA5A67938E59BFFE2A
        9138A4B307707676C676E8D9BDC7E5D4CB8F1F3D2A2E2E7EF4F0515E6E5ED0EE
        A06EA65D8CF50D0CF50D4E259E2266ECEE99D367406703FA98A524A7607B821F
        AD726FE7EEDCB1A36B6753233D0334399B9444FC802C3A464F530B1BCDCFC707
        87C7433428E2A9B8F8219CF783C292C725E4DF6959D3522F434E075D7D5D0D2D
        C7C953CE9D3B2F6D8EFAFA5F3333B157F4B57460495683ACC42912171B8715D7
        54515DCFD543C8BD75BB77F71EBA9ADAFDFA98C5C5C662E42056555662217CBC
        BC6128D6C3873F7CF89098014C1FEAD152515DB268B144E29A7BF9F2E584F176
        DA6A1AFA3A3A43060FC674708E526D516111DC5D57D32E867AFAE87DCDEAAF88
        CEE7C19CDBA7508FAE5E176313637D43D38E1D2F9C3FCF6B25200FF5605775E9
        D41953636DE468A21E18203666E183428924C76AFF00AC91BA8AEABAB56B8942
        EA814498024E6C220A787B7A815F474DE39BC0F512096B278B850780C3DCF0ED
        B712A919B866D888A18959D367C083A1C974E7A92F9EBF20069A0CF0ECD93387
        F17603FAF68B080F2F2F97E29746F5F06383107D2C122602392BDC964924051C
        387020313111192199A9C7A493567BD5A572EB211CF8E1070831D4D1FDA8FF80
        6BD9ECD853C24F3FFDD4D1C81886D5B36BB7ECEC6C46E232E142E057F4B4754C
        8D4D3A1A74D0D5D0FCDC76CCAB574CB5E894FC043C07F6BA69C74E6FB31E52CF
        DD3B8D6706EDB5A4D3670C75F4A09EA54B96705E05F5F4EB9F77879D498A3811
        77DCC4A003D4E3B664A944E29E072E1B83085CD7B87604EA4B027708E969E926
        1D8CB0E3FAF7ED87ED0F0A59950028F7EEDCBD9B2B750D4F82678BEAF9F1DFFF
        C6A6C6D1B5E48B454441632184204C1668513D0805ED27D84388BE8EEE0F3FFC
        000A9A6011F0546CFBE5A2C5EC58525327EF4A10EAE9D3B31776337C200E914D
        1B37A24AB4FDF3EAE173407BE4116F1868EB6AA8AA2D7373E3BCFF413D8802E0
        E8B14D962D95F801580F86882E366ED820919A01DD61C6C86CD9B285CD535DC3
        CBD38BE800C62380226F21AFE24A6D513DA74F9F3636EC804581AB5CFBF51AC4
        81520507C95114D8A27A6EDFBE0D9BD055D74400F6F4E9535078B7CA3B26F9C2
        45F485613B4CB0A77317E0EA19AEA1A2663BDA2634240407390ED46E5DBA66A6
        37FAB13FA11E9C0712498E450BBF60C7869AFAA68D9B8822D4F371BFFE8545CA
        CE109DC10F403D5B367F2F91603D3C34D051D774757545048C553B254F407C7C
        3C1C8234CB8606F0C0B3191B18C86263516CBE1680A020AC7A8BF53C7FF1FCB3
        119F62C93A7630D2D5D2FA78C04708934283831197531C0C4014658016D5131B
        1B6BA267A8ADAABE70E102A2280E803220969696224CC0C6C2AEBD7FFF3E7132
        F50C1BAEAEA2623DDC1A77B205AE0B608558CF49F60EC22DFF21F560B9B147E0
        857ECDC8CCCCC8C8CCC8C4E2E13EC4769F9E3EE28ACBA9A9C44CEA81C47EBDFB
        444545E1AE90919E8E26A71212DD97AF40B48A080D818A629808F520BC3135EE
        08AF851D64646828520703033555D5A54B254F88A922CA8770446BD9D7991357
        D40DF100C811953568DD7A80848404CC0B1AC2C98C58033105520FD3AE7367CE
        16F71E08A1FF5B540F4E38F80FECB9F5EB1B4F53A1153E0A96810FC47D032347
        48793DFB3AE7929C1B880871D104D19659EF3E063ABAD062D0AE5DC4B370010B
        0D4C11B965B6A29EA953A76202E0E8DDAD7BDF9EBD7AF7E8095FD9A5B32942D8
        0EFA8630AC55EE2BC538483D58EE2E261D7BF5ECD5A7676FF0F7ED6DD6BDB329
        E600CF8610C0D7DB472C2A9A6003A2AA8B7147235D3D744477174AD84DEFB779
        6FA1EB423E10366DBBF176984FCF2E5D110A12113D921C01920C70F530B4A81E
        48C3F352CAA5E94ECE587788C5F18EA8B2A361075C0C3AE81B6CDEBC19C2B97E
        195A544F7050303C331694CE0CEA104F122E8022960533323132FEEDCA15224A
        EA69AF825BF99BB23250706BD6D1D2C6C9DAB7779F9B376F8202EBA1C01A26C1
        1B4950508FF3542C532723639C31B80A206645C24D906D3A0343F8B7674F9F81
        8D4626578F8EA9910996A3FD071F421FF0EFE084827B76EB8E989582138C98E6
        C02E25DA3AB0C231A346FBF9FA7A02ABE469A5C7F2A5CB0EFFFC33D80853264F
        C130BA76EC4CC345A704AA25402C2824BC35F528B6AAA9ACBA78FEC2771B36E2
        D283FB030E792C10D4A3AFAB171D194D3C408BEA39B0FF07F0E32AFAD55752D0
        4CBD535E00CE0AC2B18C9D3B76A27507483D5A2A6A500F9C1B51606460439A35
        6B16042DFE6211AC0736F76B6BCE6DAAB333D40E7F822BC5C2050B71015E386F
        BEEBBCF95E1EAB70F5C33D143C62B6A41E48EFD1A52B02DFA58B16CF99398B5D
        53F4F46173E2BA4373A0268D81F537AD07D6F2CDB8E4CB25D816863AFA870E1E
        220A091120B1E0A72654D7827AE49C0051002CE2F56BD9EB03D7F737EB8BFDA4
        A5AE81298B73A845F59CE1F10562575C42512469E85A512C50545888B30DF756
        4B730BDCE78828598F8AEA10AB21B465011C04DDBB7465376E5DDD63478FBABB
        2D835943A96F530F2EBD7D7AF4421F12A929301ACC81F901B97A283478F0E001
        31CC9F3F1F7D202C090B0B43913B1D0928CA6262E84AFF6DEBEA214E60FFBEFD
        F024B83CCD9B379F28A2AA397807ACF6EDD653CB2EBD6CF00209F1F1B809EA6B
        690D196C55522ADD6D5B540FD6A47F9FBEB8DBF635EB9BC75F6E91648072C486
        6318B6884598316D3A2D1420D483B387AC87A2D34DDF6EC0FEC6720D193CC4E6
        B391063A7A9D702DCDCAE28D242884064E4ECCDD77EB4EEFCA9440FD8B71A06F
        8C000712D443C305D2D2D26040E872E0279F1417B37B381F3903F292F5B45759
        27EE3D20F3C41E7236425E6E2EAEFA38243A9A989C929FDE64899407CE2525C5
        F1B80E20AAA41E5535528FD8DD57AE5CA1375D28333EDE1D9ED555D5D64387C1
        670CB61C542C7F71C0D4C3DE1AA829AA07A25CE6CED352D38065AC5DB386887C
        380C24B6ACACCC7EBC1DE6888D151A1C423C80FCEC5145502E6EA378BE7AF172
        ACED181D0D2DC44A38533A1B997464CEAD15F5C07A60BC38E1EFDCB983A2348F
        56003312D6939BCB4E6FE28753C26CB5D534D67CCDE6208D9E6F96E3313204D6
        D0E8E6EF3673DE16205EEA003E9E5E5AAAAAF0F8832C2C11194A1C722000FDA4
        FF0098A3DB974B9E3FFB9D88883E404117D2CB66FE06EFD1C38756968330DAE6
        170604A870CEB845E24652C6DFF603972F5FC6F189930F92898269E091989008
        D76DACA7DFC9C8E4C8E1C35423505D5DEDE7E36BC062426DCB81E68585455205
        57DBA772F5D06F0A9821D9D6B933499D8D8CA11E44B99D0C8DB02D5A88DCB016
        78927363EAC963EA793B24F5B4571D203776D2C1D5DFAEC2A5628D7AF5E87983
        9F8DB4D6C81C8F8D031DB6E5326F3EEEB9BFC41D170946102B935D387F1E8306
        33892A2C78006F80E0CA405B6740DF7EBBB6EFB876F52A2E16185EF8DEBDE6E6
        E6884D55DAB69B68EF40AF2001C841F4814D23DEB9619C3E5E5EEAEDDA6347E3
        F211161C8280AAE4F1E3A2C2A2B8B8389B51A3E90DBA37BFFC12707980C7431C
        B5F44BC97AD88F3DD83475F5CB97BA4138940427F175C0EAF4CB698F1F3E2A2A
        789078327EDEEC39A023618E8823A82101471DD40381C2B9893902FE3EBE1800
        62364492A6262DDD7B68F9E0DCE85AFA47AC07EB387DEA349CF3C27A041086C1
        80D8EE5BBA9469860B07B076307CB64D8C4D301AEC9AC6646C02A7347EECB8BA
        5A366834A1D1231AFEA86F3F382B4C1B96D7AF8F19ECE0A3FE03B0A64C0D6AEA
        D6C386D3E6206F0E2D430D58C140B9F540CE9ED0D00E7A0658352408C19D0342
        B0C1B16721445B53CBCCCC4C8AB2F848D32EA76199B014C2B9911C649E3E79CA
        AE356A2C34C75CCC7AF4B4B2B01C6C6E815D8F6DA7AFADABA5A1B96EED5AB1F4
        3477E1DC70C249D6A3103141C143870CC5F4997A101AB4F64AD47EC28477DF79
        0783A6ABC6DBD5835D39D961529B7FFC13911EBD2611FDDDBA99D3AB6BB7B6EF
        7FA0A3AD7DFA343B36887E2C329211F92F37501EB68C4850E7076DDE1B317CB8
        500F01F9ECECEC299327E39ECB3855D4B021B0FAC818EAE84D7698982337507A
        758F93195DBCFBCE3F56FBF397F6722130145CE6C950D05CAD6D7BF8099CD558
        620B738BA4B367255EEE0C932F264391FFFAE7FFC0CA99105491F5705125A5A5
        2B57B823C44260C946A2AA06452261527DFB98850487906EF0A40C00E766F1C9
        C036EFFC03419DE2D90306CAC86432A80743C265283DA385DF7B580A0B0B5DB9
        7CF9D70101A52C8661CDD80309BDB01215A484F186EFDDE3BE6CD9FAB56B4B4A
        1E4B44F6660599869F7FFCD163C58A15CB971F397C54A2D537C0ABAC745FE1EF
        E3EDE7E5E5E7E3034FEDE7E3E7EBE38BDB6B808F2F6C6ED78E9D342526483E74
        005771589EDB5237BB71E36D478E1A6B33C665CEDC83077EACE06F44C0C95C22
        E7846BF570775FB97CC589B8E3AC2C970020344034E8EAE26A3FCE0E17AFB136
        B6339CA76DDBBCA580BF6EA7CD8C41E20973F4F7F5F558E17EE8A783D496E8F8
        9F0E0C2039391917BB49F60E36A3467D6E6B3BCD79EAC68D1B8517A1C1531300
        C7D2F7DF6DF658BE62D3868DB024AA023827FB0F8F90A0E0952B56F8787BD378
        0424F5808FCA04F609453D8E819AFABA9AFADA1A6440514A122B47D3AA266012
        D0BCAEC94FE8AD418C1B50D41001DBB0F449E98B17D28F0B00F163D548AF8A00
        5D5AA4A6425EBF790321CF9F3F175430A03975D75C0EC0B5D30889DAD0505555
        55FAE4C9D367ECB62E20317148A4A690EA5AE94B095C3D5854F65603FF713B62
        4D99C640AD836E6A6B9061736D9A0433F1B754C52430ED4202D4A3C80F3460CB
        B35DDFE426C2C1E4C9754379A22B810951E05484A0D313902A9A010C148F1044
        2BA99A83AA0091A70CAF6C0428A23B40314FB504C53C754479C58C003F7BF8DB
        2CAA1109EDB0A278D207518D4BCB52231B4F2D57F1B65C5F4C074AADD8D0A03C
        F4A03420360C0EA92CA7880C818A4AEBA808E251026F2A818A44174B49459111
        A05A01257E02510854243A81E804340740A427017429A700AE9EBAFAEABA7AEE
        7DB09545424B96EA6AAB9BD2FF44AAAFADAEC7459D290849B1AAAE8A91219CAC
        8AF52DD0E240F9BC1890473B912728CE132006A9D00CD41610AD948A80621E55
        94213BFB23C2A5424BF88F0C8AE0EA69A82FAFAE894BB9121E7FE9875369940E
        9C4ADD9F907C3CE3FAE5BBC511F1170F9C4A1749F0C8395BAC4A8F884F894DCF
        4EC97DB03FE1E281C41422528AF825F9646A56159B2D2D341F85028A8B8B4342
        42962C59E2E6E6B67FFFFE97F2F346B0D2F2D554D71CFEF9B0B82B502D17C870
        F6ECD91D3B766CDBBA8D1238E9DD8154CD7F284A4C48282C2C449E043E7AF428
        323212879C60430648E73F970822A21504F190BA6DEBD6EDDBB6EDD8BEFDFBCD
        9BF7EFDB8773911870B7DDB46913AA76EDDC895BDACE9D3BB76EDDBA61C386B4
        B43412081E3C535353FDFDFD172E5C18181878A5E9EB1C02A9A7A1A2AA6AF391
        33CB828EAE0A8B96A7A89541513B646712336F2C0B3AA240FFA36945D0B1EDB2
        B32752B3DD43235785CA3CC3A244D5B25D913B62CECA03AEC6F5A2627C7CFC88
        1123E6CD9B070D8506874C75721EF7F95876219033085CBF968D2078DEDCB954
        8404C5AD8DC81897D6756BD67EE5BF1AA1B6BDDD045CAD0AEE1770F7CA78AA2A
        2B9DA638D20B5C6A95959565A86F10BC6B375184B4355F7DFDEDFA6F9021E0FA
        326EDC388C70CD9A35ABFDFC91FCBC7DBEDFF4DD8BE7CF89212929C9C3C3E3EB
        D55F2160EBDBABB7FBF215E05CB97225760C6A11A8E3F9E3BF7FB41A64B56EDD
        BA7D11FB702F1E646EB17BC74E317842A37AB6459D834AFC2262E549E613161B
        7CFCDC99AC9CA6F43F9ABCC2A2771FBF109F76C33B3CC62FFCB87F844C54AD0A
        8D098ABBD0A81EBE1634326C280B0B8BC3870F8B8122305DBF2ED06B95270B3A
        9AE2BB8D9B664E9B3179E2A43CFED1019A9011105C5D5C7E397E422A608E65E5
        D034964C2A73F5CC9836FDFCB97352B9A1213333D3FC938158A99C1CF6392013
        C89732705DE0E64DDF7116065CFE1D1D1D957E170768008A63785A52EA6037E1
        49A9F4592B001E78F3070F1E8C18667D5AFC18D8D070F1FC05ECA4AA8A4AA9CC
        F1D7508F7C59A189C99327EF92FF8628A65A5B538B1B3B9B9702CADEBCB11B6F
        77F5CA6FAB567A6CDFB61D143673050D2D70719545CB185DAED7C3877E76993B
        0F1C54847A664E9F41EA21E1B8D02CFD72C957FE013366CC10111DE8EB03D72B
        AA07D6E3ECEC7CED5AE3F73A6264E89D027D1AC6C3C2A271633E7FC85F10532D
        09BC78F1E2181B5B22324AD3A909FC55D44383866BB6B5B5FDFDF7DF511493A4
        2A62A30C21313E61D2C489201E8F8B737274A4AFE050146C50CF49FE91A200CE
        00E9E321CE52555925D44348494941ABDF9F3E1B3B76EC9EBD7B41C100F05452
        CFCB972FA11EB23045A06BA56117433D63C7E178435E917EE3FA0D4B738BB4D4
        CBAC1907E8C420953924F55456556D3D76C63D24D27BAF8C92D79E28CF50D9EE
        D8B3A77EBDE91E7C0C141F10F7C6B04C386562BCF644E3299A28A595C1913B63
        CFC7A7E770F5C4FD11F504ED0E5AB4887DEE441480E623C0D92578AEF4F8967F
        32F7ECE9335B1B1BF825E4899FD7B36FFBF647ECA34F2AB17F2FA7A64E9D3A55
        FAA990B35456B4603D7366CD66998BC9969696E24580927A5EBD7A3565CA141C
        3008258A8B8A8B0A8B904A1E3D86E1F0613251148F423D633F1FCBBE91978F8D
        6A1195C095F5E9DD0767D26FBF5DA9947FD6D3B27AAA2ACB7F3899BCFED0A94D
        47CE50DA7CF474E0CF490793D2536FE57F7B2871D3E133DF1F3DB5E168D2A623
        A7361C3CB1F1D8D9EF8E8292F8DDD1D39B8E8028B5524CEB0FC61F4CCA389176
        132AF40F970584472BA8277A77DCF93AB97AE0DF69D01BBFDDE0E5E9890C8A18
        A8702F941174641083D9D8D808F7E2E5E985D922835A6200167DF10576284E26
        8709F676E3C777ED6CEAE7E3CB2AD83B3404F7ECFB4D65EB494E993B7B0E7C2C
        F29E9E9E38FCA9DF6F02D7E39C43868A706EF6F6F6D6D6D60E0E0E883820DF76
        B4CD8A65CBC5973702501EE21AF1CBA922304E1CB14E4E4E03FAF7B71B371E91
        8218B900530FD6A6BABA32ABE05146EEBD5FF3F2A5947B3F23AFF8FABD0739F9
        051979459979F999B97732EF145CBB773FF74171662E28855979F733F30A1A9B
        344DE9B9F76E153F3A9391EDB927DA2BE297A6D6D3543D003F8111FCACF2F020
        0A6982803C6988F260C0C466CF66DB9C7029E5D2248789AF5EBE52E459E0EA1A
        1A14020BC8BD957BFBD6EDA4D3671C274F4938198F2AF0E0A9683D04520FE266
        E4B10310401E3CC8DEBC216CDBB4A1F123108406B01EC4D64CF6CD9CBCDBB939
        376EE6DFCB27B18A68513D1042401E66742B2707BA3733334314474401A61E10
        2A2A2B76449EF10A8B0A8890515ABD4FE6171EEB171EE3BB27D23BE2385FD618
        CFD0A860D985D357F3FDF644FB46C4FAEF93F9EF8F154D14937F44AC77D8B1BD
        71674FA65DF70A9779433DE1ADAA076322F5C444453B4E71C48825A25C497812
        383BC382050B705DC8C8C8B870E1023CD2A9C4C4811F7F72F1C24554093697F9
        F3137E617FB021101D15E5ECE88423878A8AA10141528F3C7C92C9645656564F
        9F3EDDB2F9FBEF157E45847A70F6DCBECD3E5F7D3B5A530F26255C0201C7DE27
        1F7F722BA74934284283CAED9167578546FA611179F2C1811111ED1311EDBB9F
        E5FD23E27C2364B8B204C59C4FFCEDB6EFDE63DEE1D0418C2F5C96BC89525A15
        16B34D967C22E3168E31BF7D2702406C453D024F4B9F8CB01E71E9D225E49936
        E8A495CF8128C8C095E360983469120C0821D68C9933E7CE996B31D0DCDFCF5F
        91ED8B050B65D1318CC289C8E4E5E58DFCF4339CFCC80388625B530FF8C91470
        167A7B7B4337F44925C979F9EA259C12B95650F820C1AE6C3AC05B9C1B80B60C
        F23CB64E427C022F49E0EAA96F28AFAADA1279DE232CDA2F228E926FC489807D
        C77DC3637DF71D5F1DC14C84A9674FF46E5952C2D5DB3E7BA37CF69DF4DB0B3A
        0C4B6AA294700F0D8B3D97909EEDB327D2671F22372886D17D23E2786840EAA1
        A5E323E44F5CEFC78C1943D77B818CF4F4BD7BF79219A1181616367DFA741C00
        004E693CABABAA4F279E1AF9D948FAC296E0EAE28AE84E2A701C397264C2783B
        5C80A8D8A2F5203420EBA1BEB015468F1A3DC8C2322488FD4917E980EE3DF4BB
        E5DBD19A7A10A3C234A50207029C4F875B5FBB7A552A7390F5D49755577F1F7D
        D623E4982FBC194FB018853CD4868CCC23346A77CCD9C4DF727DC38E7AC3F545
        C4F960B91538155234988363CFFD9286B327C693DB99A8720F890A8A39575BCF
        DEBF915B13A828AFF872D1624C0931F1FDFCFB70E83F1F3C34D46A48F0EE2062
        C0F16B6767B767CF1E2A0A600B2358387448FAF00A983D7BCE37DF7C8363098B
        0E0778E8A78316E6E650B354CD7F49C21172E6CC19E449197095D3A64DABE071
        94B00628B54D9B365BB76E459E7E967DF39A5DB910165E824BE2387FFE3C3CAD
        F8FB270184D423478E141F3309E0DE3370E0C0C0C0C0AB57AF3E2A7E989E968E
        6DE13ADF05FB4CE2E0909C5B19ACE768827BF01138A21693374FAB42A2774426
        9DBC92EB13769445D57BA2B1F44A9CF214E91E747477CCF9D8D4EB5EA18CE2BD
        275254B9051DD9157BB6822BA6A9761830C4B090D0F163C74DB29F88B808FB9D
        FE0A0E968645CCCFCF474025BE6026D0E242679830E50184DD5098E394298E93
        A620709868EF10B1379CA232E2817AFCFCFCD2D3D3912765646565F9FBFB5300
        46C60A40F1CB962D8B88607FA2456CB03FF7E52BB087106BE01E0D4C9830016E
        50D176A98B929212373737C4DF445404FA9D356B16EE794E531C3FB7190381CF
        9E343627F0D0A0AEBEBAB626EB6E61F2CD7BA939F9CDD3A59CFC949C3B2937EE
        24DFB87BE54EC1BD92272937F2526EDE49CDB973E99632B33CDD4FBE7EF7DADD
        C282C7CF2E5DBFC3991BAB2EDEBCFBDBDDC2EADA6A7E5DC684A50565906711F5
        E6E5E6DEC9CDAB966FC93AF6A55A2D02073C892240EB0860FF8A650527140053
        A82CAF282F2B171B1355B4CAC4C34E0EB9DB4486BA1045CA00A0534370B0BFA3
        A8AD85682812F2F12CE34025311348324913720882137EEF7AF6F5C78F1E5351
        712500AE1E6C90A672FF03EA9B18E05B01B1AD49AE6FA8AD62276A03E2B49687
        2E000A0689276524AA02D8ECE574C14CC5E6204EC10F10B3A00342089EB41B38
        B991CE9A3503AAA41C076FA1DC1720E84A684EE7EA4142A7B5D575CCD3B490F8
        AF66181036035D21EB6AB0B6182876110A4D9945E23FB8F289B07F4DAA70EAE0
        AE85A6080E208F0F41021AD07200345C80762E20D60B4FE221882A806A690589
        22AA90117422825950142D09A00C9E82A2C82C888A4095008AC44FE3695E4B10
        7921901808D2D9F347D1A46DB36233A0BE151689DCBC56697CFFD750EAAE79EF
        FFCD78A8ED7F23E14FAAE76FFCFFE26FF5FC85D1D0F0BF7EFFD0128D4C57DA00
        00000049454E44AE426082}
      Stretch = True
    end
    object lbBaseAmount: TcxLabel
      Left = 1445
      Top = 54
      Anchors = [akTop, akRight]
      Caption = 'Base House Amount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 1629
    end
    object lbUpgradeAmount: TcxLabel
      Left = 1469
      Top = 114
      Anchors = [akTop, akRight]
      Caption = 'Upgrade Amount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 1629
    end
    object lbTotalAmount: TcxLabel
      Left = 1422
      Top = 144
      Anchors = [akTop, akRight]
      Caption = 'Total Contract Amount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 1629
    end
    object lbLotDescription: TcxDBLabel
      Left = 7
      Top = 121
      DataBinding.DataField = 'LotDescription'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 9
      Height = 19
      Width = 223
    end
    object cxLabel4: TcxLabel
      Left = 6
      Top = 141
      AutoSize = False
      Caption = 'Job #'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      Height = 19
      Width = 32
      AnchorX = 38
    end
    object cxDBLabel5: TcxDBLabel
      Left = 42
      Top = 141
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 11
      Height = 19
      Width = 65
    end
    object lblUpgradeAmount: TcxLabel
      Left = 1640
      Top = 114
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'lblUpgradeAmount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      Height = 29
      Width = 120
      AnchorX = 1760
    end
    object lblTotalAmount: TcxLabel
      Left = 1640
      Top = 144
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'lblTotalAmount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      Height = 29
      Width = 120
      AnchorX = 1760
    end
    object lblBaseAmount: TcxLabel
      Left = 1640
      Top = 54
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'lblBaseAmount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      Height = 29
      Width = 120
      AnchorX = 1760
    end
    object btnPrint: TcxButton
      Left = 142
      Top = 7
      Width = 39
      Height = 40
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 7
      OptionsImage.Images = dmOptionsSelector.ButtonImageList
      TabOrder = 2
      OnClick = btnPrintClick
    end
    object btnCollapse: TcxButton
      Left = 50
      Top = 7
      Width = 45
      Height = 40
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 6
      OptionsImage.Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      OnClick = btnCollapseClick
    end
    object btnExpand: TcxButton
      Left = 98
      Top = 7
      Width = 40
      Height = 40
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      OptionsImage.ImageIndex = 5
      OptionsImage.Images = dmOptionsSelector.ButtonImageList
      TabOrder = 1
      OnClick = btnExpandClick
    end
    object btnBillingSheet: TcxButton
      Left = 306
      Top = 7
      Width = 115
      Height = 40
      Caption = 'Billing Sheet'
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      OptionsImage.Images = dmOptionsSelector.ButtonImageList
      TabOrder = 3
      OnClick = btnBillingSheetClick
    end
    object edtFind: TEdit
      Left = 584
      Top = 67
      Width = 121
      Height = 23
      TabOrder = 4
      TextHint = 'Enter Option Code'
      OnKeyDown = edtFindKeyDown
    end
    object btnFind: TButton
      Left = 705
      Top = 66
      Width = 72
      Height = 25
      Caption = 'Find'
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 5
      OnClick = btnFindClick
    end
    object lbFind: TcxLabel
      Left = 480
      Top = 68
      Caption = 'Find Option Code'
      TabOrder = 15
    end
    object Button1: TButton
      Left = 653
      Top = 119
      Width = 129
      Height = 25
      Caption = 'Value Packages'
      TabOrder = 16
      Visible = False
      OnClick = Button1Click
    end
    object lbVersionDescription: TcxLabel
      Left = 7
      Top = 159
      Caption = 'Version 1'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 17
    end
    object lbOCIPAmount: TcxLabel
      Left = 1517
      Top = 84
      Anchors = [akTop, akRight]
      Caption = 'OCIP Deduct'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 1634
    end
    object lblOCIPAmount: TcxLabel
      Left = 1640
      Top = 84
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'lblOCIPAmount'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      Height = 29
      Width = 120
      AnchorX = 1760
    end
    object btnSave: TcxButton
      Left = 4
      Top = 7
      Width = 40
      Height = 40
      Action = acSave
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      OptionsImage.Images = dmOptionsSelector.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 20
    end
    object cxLabel1: TcxLabel
      Left = 236
      Top = 122
      AutoSize = False
      Caption = 'Lot'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      Height = 19
      Width = 32
      AnchorX = 268
    end
    object cxLabel2: TcxLabel
      Left = 236
      Top = 141
      AutoSize = False
      Caption = 'Plan'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      Height = 19
      Width = 32
      AnchorX = 268
    end
    object cxLabel3: TcxLabel
      Left = 212
      Top = 159
      AutoSize = False
      Caption = 'Elevation'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      Height = 19
      Width = 56
      AnchorX = 268
    end
    object lbLotNum: TcxDBLabel
      Left = 274
      Top = 121
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 24
      Height = 19
      Width = 65
    end
    object lbPlan: TcxDBLabel
      Left = 274
      Top = 141
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 25
      Height = 19
      Width = 65
    end
    object lbElevation: TcxDBLabel
      Left = 274
      Top = 159
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 26
      Height = 19
      Width = 65
    end
    object btnApproval: TcxButton
      Left = 185
      Top = 7
      Width = 115
      Height = 40
      Hint = 'Customer Approval'
      Caption = 'Customer Approval Print'
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      OptionsImage.Images = dmOptionsSelector.ButtonImageList
      TabOrder = 27
      WordWrap = True
      OnClick = btnApprovalClick
    end
    object pnlButtons: TPanel
      Left = 992
      Top = 3
      Width = 737
      Height = 45
      Anchors = [akTop, akRight]
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 28
      DesignSize = (
        737
        45)
      object btnCopy: TcxButton
        Left = 7
        Top = 3
        Width = 100
        Height = 40
        Anchors = [akTop, akRight]
        Caption = 'Copy'
        Enabled = False
        TabOrder = 0
        OnClick = btnCopyClick
      end
      object btnSubmit: TcxButton
        Left = 117
        Top = 3
        Width = 100
        Height = 40
        Anchors = [akTop, akRight]
        Caption = 'Submit'
        Enabled = False
        TabOrder = 1
        OnClick = btnSubmitClick
      end
      object btnCustomerAppr: TcxButton
        Left = 227
        Top = 3
        Width = 100
        Height = 40
        Anchors = [akTop, akRight]
        Caption = 'Customer'#13#10' Approval'
        Enabled = False
        TabOrder = 2
        OnClick = btnCustomerApprClick
      end
      object btnBuilderAppr: TcxButton
        Left = 337
        Top = 3
        Width = 100
        Height = 40
        Anchors = [akTop, akRight]
        Caption = '  Builder'#13#10'Approval'
        Enabled = False
        TabOrder = 3
        OnClick = btnBuilderApprClick
      end
      object btnCancel: TcxButton
        Left = 558
        Top = 3
        Width = 100
        Height = 40
        Anchors = [akTop, akRight]
        Caption = 'Cancel'
        TabOrder = 4
        OnClick = btnCancelClick
      end
      object lbRevisionStatus: TcxLabel
        Left = 664
        Top = 5
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Revision Status'
        ParentColor = False
        Style.Color = clYellow
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.WordWrap = True
        TabOrder = 5
        Height = 35
        Width = 80
        AnchorX = 704
        AnchorY = 23
      end
      object btnNeverApproved: TcxButton
        Left = 447
        Top = 3
        Width = 100
        Height = 40
        Anchors = [akTop, akRight]
        Caption = 'Never Approved'
        TabOrder = 6
        OnClick = btnNeverApprovedClick
      end
    end
    object lblBuilderRetail: TcxLabel
      Left = 1757
      Top = 0
      Caption = 'B'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -9
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 29
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 775
    Width = 1771
    Height = 41
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      1771
      41)
    object btnViewSelected: TcxButton
      Left = 1281
      Top = 7
      Width = 130
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'View Summary'
      Colors.Default = clWindow
      LookAndFeel.NativeStyle = False
      TabOrder = 0
      OnClick = btnViewSelectedClick
    end
  end
  object qryMainCategories: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PLANID INT = :PlanID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      'DECLARE @VERSIONID INT =  :VersionID'
      ''
      'DECLARE @PROJECTID INT'
      
        'SET @PROJECTID = (SELECT ProjectID FROM mpcs.dbo.PCJobData WHERE' +
        ' ID = @JOBID)'
      ''
      'SELECT DISTINCT '
      #9'AC.MainCategoryID'
      #9',MC.Description AS MainCategory'
      #9',MC.MainSort'
      #9',MC.ChoiceType'
      
        #9',CAST(CASE WHEN V.FinalVersionDate IS NOT NULL THEN 1 ELSE 0 EN' +
        'D AS BIT) AS Complete'
      #9',(SELECT COUNT(DISTINCT ProjectID) AS HasQty'
      #9'  FROM CompanyOptions.dbo.ProjectOptions POS'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = POS' +
        '.BuilderOptionsID'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9'  WHERE ProjectID = PO.ProjectID AND AC.MainCategoryID = MC.ID ' +
        'AND ISNULL(POS.HasQty,0) = 1)  AS HasQty'
      #9',(SELECT COUNT(DISTINCT ProjectID) AS HasLocation'
      #9'  FROM CompanyOptions.dbo.ProjectOptions POS '
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = POS' +
        '.BuilderOptionsID'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9'  WHERE ProjectID = PO.ProjectID  AND AC.MainCategoryID = MC.ID' +
        ' AND ISNULL(POS.HasLocation,0) = 1)  AS HasLocation'
      
        #9',CASE WHEN LEN(ISNULL(MC.ChoiceType,'#39#39')) = 0 THEN 0 ELSE 1 END ' +
        'AS HasChoices'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing PP ON ' +
        'PP.ProjectID = PO.ProjectID AND PP.ProjectOptionsID = PO.ID AND ' +
        'PP.PlanID = @PLANID AND PP.ProjectOptionsPricingProgramID = @PRO' +
        'JECTOPTIONSPRICINGPROGRAMID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.' +
        'JobID = @JOBID AND V.ID = @VERSIONID'
      'WHERE PO.ProjectID = @PROJECTID'
      #9'AND ISNUMERIC(PP.Price) = 1'
      'ORDER BY MC.MainSort DESC')
    Left = 472
    Top = 104
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryOptions: TFDQuery
    AfterOpen = qryOptionsAfterOpen
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PLANID INT = :PlanID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      'DECLARE @VERSIONID INT = :VersionID'
      ''
      'DECLARE @PROJECTID INT'
      
        'SET @PROJECTID = (SELECT ProjectID FROM mpcs.dbo.PCJobData WHERE' +
        ' ID = @JOBID)'
      ''
      'SELECT PO.ID'
      #9',PO.ProjectID'
      #9',PO.ID AS ProjectOptionsID'
      #9',AC.GeneralCategoryID'
      #9',AC.MainCategoryID'
      #9',AC.SubCategoryID AS OptionsSubCategoryID'
      ' '#9',SC.Description AS SubCategory'
      #9',PO.BuilderSubCategoryID'
      #9',PO.OptionCode'
      #9',PO.Description'
      #9',LO.Price'
      
        #9',CASE WHEN ISNULL(LO.BuilderPrice,0) <> 0 THEN LO.BuilderPrice ' +
        'ELSE PRC.BuilderPrice END AS BuilderPrice'
      #9',CASE WHEN O.MainCategoryID = 1 THEN PRC.StructuralPrice ELSE'
      
        #9#9'CASE WHEN ISNULL(LO.RetailPrice,0) <> 0 THEN LO.RetailPrice EL' +
        'SE PRC.RetailPrice END END AS RetailPrice'
      #9',PRC.StructuralPrice'
      #9',PRC.MarkupFactor'
      #9',LEN(PO.Description)/ 60 AS Lines'
      #9',PO.InActiveDate'
      #9',PO.HasQty'
      #9',PO.HasLocation'
      #9',PO.HasPrice'
      
        ' '#9',CAST(CASE WHEN LEN(MC.ChoiceType) = 0 THEN 0 ELSE 1 END AS BI' +
        'T)AS HasChoices'
      #9',MC.ChoiceType'
      #9',FC1.WoodTypeID'
      #9',FC1.FinishID'
      
        #9',ISNULL(WT.SelectorName,'#39#39') + '#39' - '#39'+ ISNULL(CF.Description,'#39#39') ' +
        'AS WoodFinish'
      #9',FC2.DoorStyleID'
      #9',DS.Description AS DoorStyle'
      #9',HC1.StyleID'
      #9',HC1.SizeID'
      #9',HC1.CenterID'
      
        #9',ISNULL(HS.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+ CASE W' +
        'HEN LEN(HZ.SmallLarge) > 0 THEN '#39' - '#39'+ISNULL(HZ.SmallLarge,'#39#39') E' +
        'LSE '#39#39' END AS StyleSizeCenter'
      #9',HC2.FinishID'
      ' '#9',G.Description AS HardwareFinish'
      #9',PO.SortOrder'
      #9',PO.Disabled'
      #9',PO.LoggedBy'
      #9',PO.LoggedDate'
      
        #9',CAST(CASE WHEN LO.JobID IS NULL THEN 0 ELSE 1 END AS BIT) AS S' +
        'elected'
      #9',LO.JobID'
      #9',LO.Qty'
      ' '#9',LO.VersionID'
      #9',RP.Description AS ProjectRoom'
      #9',LO.Comments'
      'FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID ' +
        '= AC.MainCategoryID'
      
        ' '#9'INNER JOIN CompanyOptions.dbo.OptionSubCategories SC ON SC.ID ' +
        '= AC.SubCategoryID'
      #9'LEFT OUTER JOIN'
      #9'(SELECT PP.ProjectID'
      #9#9',PP.ProjectOptionsID'
      #9#9',PP.PlanID'
      #9#9',PP.ProjectOptionsPricingProgramID'
      
        #9#9',CAST(CASE WHEN ISNUMERIC(PP.Price) = 1 THEN PP.Price ELSE NUL' +
        'L END AS MONEY) AS BuilderPrice '
      #9#9',OPP.MarkUp / 100 AS MarkupFactor'
      
        #9#9',CAST(CEILING(ROUND(CASE WHEN ISNUMERIC(PP.Price) = 1 THEN PP.' +
        'Price ELSE NULL END + (CASE WHEN ISNUMERIC(PP.Price) = 1 THEN PP' +
        '.Price ELSE NULL END * (OPP.MarkUp / 100)),2,2)) AS MONEY) AS Re' +
        'tailPrice '
      
        #9#9',CAST(CASE WHEN ISNUMERIC(PP.StructuralPrice) = 1 THEN PP.Stru' +
        'cturalPrice ELSE NULL END AS MONEY) AS StructuralPrice '
      ''
      #9' FROM CompanyOptions.dbo.OptionsProjectPricing PP'
      
        #9#9'LEFT OUTER JOIN mpcs.dbo.ProductProjects P ON P.ID = PP.Projec' +
        'tID'
      
        #9#9'LEFT OUTER JOIN mpcs.dbo.ProjectOptionsPricingProgram OPP ON O' +
        'PP.ID = PP.ProjectOptionsPricingProgramID'
      ''
      #9#9') PRC ON PRC.ProjectID = PO.ProjectID '
      #9#9#9#9'AND PRC.ProjectOptionsID = PO.ID '
      #9#9#9#9'AND PRC.PlanID = @PLANID '
      
        #9#9#9#9'AND PRC.ProjectOptionsPricingProgramID = @PROJECTOPTIONSPRIC' +
        'INGPROGRAMID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotOptions LO ON LO.JobID = ' +
        '@JOBID '
      #9#9'AND LO.VersionID = @VERSIONID'
      #9#9'AND LO.ProjectOptionsID = PO.ID '
      
        #9#9'AND LO.ProjectOptionsPricingProgramID = PRC.ProjectOptionsPric' +
        'ingProgramID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices1 FC1 ON FC1' +
        '.JobID = LO.JobID AND FC1.VersionID = LO.VersionID AND FC1.Proje' +
        'ctOptionsID = LO.ProjectOptionsID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices2 FC2 ON FC2' +
        '.JobID = LO.JobID AND FC2.VersionID = LO.VersionID AND FC2.Proje' +
        'ctOptionsID = LO.ProjectOptionsID'
      ''
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishes CF ON CF.ID = FC1.Finis' +
        'hID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.Wood' +
        'TypeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.Doo' +
        'rStyleID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices1 HC1 ON H' +
        'C1.JobID = LO.JobID AND HC1.VersionID = LO.VersionID AND HC1.Pro' +
        'jectOptionsID = LO.ProjectOptionsID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices2 HC2 ON H' +
        'C2.JobID = LO.JobID AND HC2.VersionID = LO.VersionID AND HC2.Pro' +
        'jectOptionsID = LO.ProjectOptionsID'
      ''
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles HS ON HS.ID = HC1' +
        '.StyleID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes HZ ON HZ.ID = HC1.' +
        'SizeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters HCT ON HCT.ID = ' +
        'HC1.CenterID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes HF ON HF.ID = H' +
        'C2.FinishID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON  G.I' +
        'D = HF.GroupID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID ' +
        '= HS.HardwareApplicationID '
      ' '
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms RP ON RP.ID = P' +
        'O.ProjectRoomID'
      'WHERE PO.ProjectID = @PROJECTID'
      #9'AND ISNUMERIC(CASE '
      #9#9'WHEN LO.Price IS NOT NULL THEN FORMAT(LO.Price, '#39'$,###,###'#39')'
      #9#9'ELSE  PRC.BuilderPrice'
      #9' END ) = 1'
      'ORDER BY PO.ProjectOptionSortOrder'
      '')
    Left = 223
    Top = 349
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLocations: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.OptionLocations'
      'ORDER BY Description')
    Left = 471
    Top = 283
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 471
    Top = 339
  end
  object qryJobInfo: TFDQuery
    AfterOpen = qryJobInfoAfterOpen
    CachedUpdates = True
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @VERSIONID INT = :VersionID'
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        ' '#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9',JD.ContractorID'
      #9',JD.ProjectID'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',JD.Lot_Num'
      #9',JD.Elevation'
      #9',PP.[Plan]'
      #9',P.MarkUp'
      #9',P.ProjectName'
      #9',PCO.PCONumber'
      #9',SH.OptionsPricingID AS ProjectOptionsPricingProgramID  '
      #9',PD.PlanID'
      #9',PD.AllSelectionsCompleteDate'
      
        #9',ISNULL(C.Name,'#39#39')+'#39' '#39'+ISNULL(P.ProjectName,'#39#39')+'#39' - '#39'+JD.Lot_Nu' +
        'm AS LotDescription'
      
        #9',ISNULL(CTL.Street_Num,'#39#39')+'#39' '#39'+ISNULL(CTL.Street_Name,'#39#39') AS Ad' +
        'dress1'
      
        #9',ISNULL(JD.Job_Location,'#39#39')+'#39' '#39'+ISNULL(CTL.State,'#39#39')+'#39', '#39'+ISNUL' +
        'L(CTL.Zip,'#39#39') AS Address2'
      #9',B.BaseHouseAmount'
      #9',B.OCIPAmount'
      #9',JD.pd_MeetingRequiredBox AS MeetingRequiredBox'
      #9',TUA.UpgradeAmount'
      #9',TUA.ContractAmount AS TotalContractAmount'
      #9',BN.BillingSheetVersion'
      'FROM mpcs.dbo.PCJobData JD'
      #9'INNER JOIN mpcs.dbo.ProductProjects P ON P.ID = JD.ProjectID'
      #9'INNER JOIN mpcs.dbo.PCProductionData PD ON PD.JobID = JD.ID'
      #9'INNER JOIN mpcs.dbo.ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'INNER JOIN mpcs.dbo.PCOs PCO ON PCO.ID = PD.PCOID'
      
        #9'INNER JOIN mpcs.dbo.PCOProjectStakeHolders SH ON SH.ProjectID =' +
        ' JD.ProjectID AND SH.PCOID = PD.PCOID'
      
        #9'INNER JOIN mpcs.dbo.ProjectPlansContractAddendum B ON B.PlanID ' +
        '= PD.PlanID AND B.ContractAddendumID = SH.ContractAddendumID'
      #9'INNER JOIN mpcs.dbo.customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.LotBillingBuilderProcessNotes BN ON BN' +
        '.BuilderID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = J' +
        'D.ID AND TUA.VersionID = @VERSIONID'
      'WHERE JD.ID = @JOBID')
    Left = 568
    Top = 106
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407975
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 600
    Top = 106
  end
  object qryWoodFinishChoices: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'FC1.ID'
      #9',FC1.ProjectID'
      #9',FC1.ProjectOptionsID'
      #9',FC1.WoodTypeID'
      #9',FC1.FinishID'
      
        #9',ISNULL(WT.SelectorName,'#39#39') + '#39' - '#39'+ ISNULL(F.Description,'#39#39') A' +
        'S WoodFinish'
      '-- '#9',G.Description AS WoodFinish'
      #9',WT.Description AS WoodType'
      'FROM CompanyOptions.dbo.ProjectFinishChoices1 FC1'
      
        #9'INNER JOIN mpcs.dbo.ChoiceWoodFinish WF ON WF.WoodTypeID = FC1.' +
        'WoodTypeID AND WF.FinishID = FC1.FinishID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.WoodTypeI' +
        'D'
      #9'INNER JOIN mpcs.dbo.ChoiceFinishes F ON F.ID = FC1.FinishID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishesGroup G ON G.ID = F.Gro' +
        'upID'
      'WHERE FC1.ProjectID = :ProjectID')
    Left = 660
    Top = 256
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWoodFinishChoices: TDataSource
    DataSet = qryWoodFinishChoices
    Left = 796
    Top = 248
  end
  object qryDoorStyleChoices: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'FC2.ID'
      #9',FC2.ProjectID'
      #9',FC2.ProjectOptionsID'
      #9',WD.WoodTypeID'
      #9',WT.Description AS WoodType'
      #9',DS.Description AS DoorStyle'
      'FROM CompanyOptions.dbo.ProjectFinishChoices2 FC2'
      
        #9'INNER JOIN mpcs.dbo.ChoiceWoodDoor WD ON WD.DoorStyleID = FC2.D' +
        'oorStyleID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceWoodFinish WF ON WF.WoodTypeID = WD.W' +
        'oodTypeID'
      #9'INNER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = WF.WoodTypeID'
      #9'INNER JOIN mpcs.dbo.ChoiceFinishes F ON F.ID = WF.FinishID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.DoorStyl' +
        'eID'
      'WHERE FC2.ProjectID = :ProjectID'
      ''
      '')
    Left = 660
    Top = 328
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object dsDoorStyleChoices: TDataSource
    DataSet = qryDoorStyleChoices
    Left = 796
    Top = 328
  end
  object qryHardwareStyleSizeCenterChoices: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'HC1.ProjectID'
      #9',HC1.ProjectOptionsID'
      #9',HC1.StyleID'
      #9',HC1.SizeID'
      #9',HC1.CenterID'
      
        '-- '#9',ISNULL(ST.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+'#39' - ' +
        #39'+ISNULL(SZ.Description,'#39#39')+'#39' - '#39'+ISNULL(HC.Description,'#39#39') AS S' +
        'tyleSizeCenter'
      
        '  '#9',ISNULL(ST.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+ CASE' +
        ' WHEN LEN(SZ.SmallLarge) > 0 THEN '#39' - '#39'+ISNULL(SZ.SmallLarge,'#39#39')' +
        ' ELSE '#39#39' END AS StyleSizeCenter'
      #9',SSC.ID AS HardwareChoiceID'
      'FROM CompanyOptions.dbo.ProjectHardwareChoices1 HC1'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareStyles ST ON ST.ID = HC1.Styl' +
        'eID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareSizes SZ ON SZ.ID = HC1.SizeI' +
        'D'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareCenters HC ON HC.ID = HC1.Cen' +
        'terID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON SSC.St' +
        'yleID = HC1.StyleID AND SSC.SizeID = HC1.SizeID AND SSC.CenterID' +
        ' = HC1.CenterID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID =' +
        'St.HardwareApplicationID'
      'WHERE HC1.ProjectID = :ProjectID')
    Left = 660
    Top = 408
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsHardwareStyleSizeCenterChoices: TDataSource
    DataSet = qryHardwareStyleSizeCenterChoices
    Left = 668
    Top = 480
  end
  object qryHardwareFinishChoices: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'HC2.ProjectID'
      #9',HC2.ProjectOptionsID'
      #9',HC2.FinishID'
      #9',G.Description AS HardwareFinish'
      #9',SKU.HardwareChoiceID'
      
        #9',ISNULL(ST.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+ CASE W' +
        'HEN LEN(SZ.SmallLarge) > 0 THEN '#39' - '#39'+ISNULL(SZ.SmallLarge,'#39#39') E' +
        'LSE '#39#39' END AS StyleSizeCenter'
      ' FROM CompanyOptions.dbo.ProjectHardwareChoices2 HC2'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareFinishes F ON F.ID = HC2.Fini' +
        'shID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON F.GroupID ' +
        '= G.ID'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectHardwareChoices1 HC1 ON HC' +
        '1.ProjectID = HC2.ProjectID AND HC1.ProjectOptionsID = HC2.Proje' +
        'ctOptionsID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareStyles ST ON ST.ID = HC1.Styl' +
        'eID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareSizes SZ ON SZ.ID = HC1.SizeI' +
        'D'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareCenters HC ON HC.ID = HC1.Cen' +
        'terID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON SSC.St' +
        'yleID = HC1.StyleID AND SSC.SizeID = HC1.SizeID AND SSC.CenterID' +
        ' = HC1.CenterID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareSKUs SKU ON SKU.HardwareChoic' +
        'eID = SSC.ID AND SKU.HardwareFinishID = HC2.FinishID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID = ST.H' +
        'ardwareApplicationID'
      ' WHERE HC2.ProjectID = :ProjectID')
    Left = 932
    Top = 392
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsHardwareFinishChoices: TDataSource
    DataSet = qryHardwareFinishChoices
    Left = 940
    Top = 456
  end
  object updLotOptions: TFDCommand
    Connection = dmOptionsSelector.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      'DECLARE @PLANID INT = :PlanID'
      'DECLARE @PROJECTOPTIONSID INT = :ProjectOptionsID'
      'DECLARE @VERSIONID INT = :VersionID'
      ''
      'DECLARE @SELECTED BIT = :Selected'
      ''
      'DECLARE @LOCATIONID INT = :LocationID'
      'DECLARE @QTY FLOAT = :Qty'
      ''
      'DECLARE @WOODTYPEID INT = :WoodTypeID'
      'DECLARE @FINISHID INT = :FinishID'
      'DECLARE @DOORSTYLEID INT = :DoorStyleID'
      ''
      'DECLARE @STYLEID INT = :StyleID'
      'DECLARE @SIZEID INT = :SizeID'
      'DECLARE @CENTERID INT = :CenterID'
      ''
      'DECLARE @HARDWAREFINISHID INT = :HardwareFinishID'
      ''
      'DECLARE @PRICE MONEY = :Price'
      'DECLARE @BUILDERPRICE MONEY = :BuilderPrice'
      'DECLARE @RETAILPRICE MONEY = :RetailPrice'
      ''
      'DECLARE @COMMENTS VARCHAR(500) = :Comments'
      ''
      
        'SET @LOCATIONID = CASE WHEN @LOCATIONID = 0 THEN NULL ELSE @LOCA' +
        'TIONID END'
      'SET @QTY = CASE WHEN @QTY = 0 THEN NULL ELSE @QTY END'
      
        'SET @WOODTYPEID = CASE WHEN @WOODTYPEID = 0 THEN NULL ELSE @WOOD' +
        'TYPEID END'
      
        'SET @FINISHID = CASE WHEN @FINISHID = 0 THEN NULL ELSE @FINISHID' +
        ' END'
      
        'SET @DOORSTYLEID = CASE WHEN @DOORSTYLEID = 0 THEN NULL ELSE @DO' +
        'ORSTYLEID END'
      
        'SET @STYLEID = CASE WHEN @STYLEID = 0 THEN NULL ELSE @STYLEID EN' +
        'D'
      'SET @SIZEID = CASE WHEN @SIZEID = 0 THEN NULL ELSE @SIZEID END'
      
        'SET @CENTERID = CASE WHEN @CENTERID = 0 THEN NULL ELSE @CENTERID' +
        ' END'
      
        'SET @HARDWAREFINISHID = CASE WHEN @HARDWAREFINISHID = 0 THEN NUL' +
        'L ELSE @HARDWAREFINISHID END'
      ''
      'IF @SELECTED = 0'
      'BEGIN'
      #9'DELETE '
      #9'FROM CompanyOptions.dbo.LotOptions'
      
        #9'WHERE ProjectOptionsPricingProgramID = @PROJECTOPTIONSPRICINGPR' +
        'OGRAMID '
      '                AND PlanID = @PLANID '
      '                AND JobID = @JOBID '
      '                AND VersionID = @VERSIONID '
      '                AND ProjectOptionsID = @PROJECTOPTIONSID '
      ''
      #9'DELETE '
      #9'FROM CompanyOptions.dbo.LotFinishChoices1'
      
        #9'WHERE JobID = @JOBID AND ProjectOptionsID = @PROJECTOPTIONSID A' +
        'ND VersionID = @VERSIONID '
      ''
      #9'DELETE '
      #9'FROM CompanyOptions.dbo.LotFinishChoices2'
      
        #9'WHERE JobID = @JOBID AND ProjectOptionsID = @PROJECTOPTIONSID A' +
        'ND VersionID = @VERSIONID'
      ''
      #9'DELETE '
      #9'FROM CompanyOptions.dbo.LotHardwareChoices1'
      
        #9'WHERE JobID = @JOBID AND ProjectOptionsID = @PROJECTOPTIONSID A' +
        'ND VersionID = @VERSIONID '
      ''
      #9'DELETE '
      #9'FROM CompanyOptions.dbo.LotHardwareChoices2'
      
        #9'WHERE JobID = @JOBID AND ProjectOptionsID = @PROJECTOPTIONSID A' +
        'ND VersionID = @VERSIONID '
      'END'
      'ELSE'
      'IF @SELECTED = 1'
      'BEGIN'
      #9';WITH SelectedLotOptions AS '
      #9#9'(SELECT @JOBID AS JobID'
      #9#9#9',@VERSIONID AS VersionID'
      
        #9#9#9',@PROJECTOPTIONSPRICINGPROGRAMID AS ProjectOptionsPricingProg' +
        'ramID'
      #9#9#9',@PLANID AS PlanID'
      #9#9#9',@PROJECTOPTIONSID AS ProjectOptionsID'
      #9#9#9',@LOCATIONID AS LocationID'
      #9#9#9',@QTY AS Qty'
      #9#9#9',@PRICE AS Price'
      #9#9#9',@BUILDERPRICE AS BuilderPrice'
      #9#9#9',@RETAILPRICE AS RetailPrice'
      #9#9#9',@Comments AS Comments)'
      #9'MERGE CompanyOptions.dbo.LotOptions lo'
      #9'USING SelectedLotOptions slo'
      #9#9'ON lo.JobID = slo.JobID '
      '                    AND lo.VersionID = slo.VersionID'
      
        '                    AND lo.ProjectOptionsPricingProgramID = slo.' +
        'ProjectOptionsPricingProgramID '
      '                    AND lo.PlanID = slo.PlanID '
      
        '                    AND lo.ProjectOptionsID = slo.ProjectOptions' +
        'ID'
      ''
      #9'WHEN MATCHED THEN UPDATE '
      '        SET lo.Qty = slo.Qty'
      #9#9',lo.LocationID = slo.LocationID'
      #9#9',lo.Price = slo.Price'
      #9#9',lo.BuilderPrice = slo.BuilderPrice'
      #9#9',lo.RetailPrice = slo.RetailPrice'
      #9#9',lo.Comments = slo.Comments'
      #9'WHEN NOT MATCHED BY TARGET THEN '
      
        #9#9'INSERT (JobID, VersionID, ProjectOptionsPricingProgramID, Plan' +
        'ID, ProjectOptionsID, LocationID, Qty, Price, BuilderPrice, Reta' +
        'ilPrice, Comments)'
      
        #9#9'VALUES (slo.JobID, slo.VersionID, slo.ProjectOptionsPricingPro' +
        'gramID, slo.PlanID, slo.ProjectOptionsID, slo.LocationID, slo.Qt' +
        'y, slo.Price, slo.BuilderPrice, slo.RetailPrice, slo.Comments);'
      ''
      #9'IF (@WOODTYPEID <> 0) AND (@FINISHID <> 0) '
      #9'BEGIN'
      
        #9#9';WITH SelectedFC1 AS (SELECT @JOBID AS JobID, @VERSIONID AS Ve' +
        'rsionID, @PROJECTOPTIONSID AS ProjectOptionsID, @WOODTYPEID AS W' +
        'oodTypeID, @FINISHID AS FinishID)'
      #9#9'MERGE CompanyOptions.dbo.LotFinishChoices1 FC1'
      
        #9#9'USING SelectedFC1 SFC1 ON FC1.JobID = SFC1.JobID AND FC1.Proje' +
        'ctOptionsID = SFC1.ProjectOptionsID AND FC1.VersionID = SFC1.Ver' +
        'sionID'
      
        #9#9'WHEN MATCHED THEN UPDATE SET FC1.WoodTypeID = SFC1.WoodTypeID,' +
        ' FC1.FinishID = SFC1.FinishID'
      #9#9'WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9#9'INSERT (JobID, VersionID, ProjectOptionsID, WoodTypeID, Finis' +
        'hID)'
      
        #9#9#9'VALUES (SFC1.JobID, SFC1.VersionID, SFC1.ProjectOptionsID, SF' +
        'C1.WoodTypeID, SFC1.FinishID);'
      #9'END'
      ''
      #9'IF (@DOORSTYLEID <> 0)'
      #9'BEGIN'
      
        #9#9';WITH SelectedFC2 AS (SELECT @JOBID AS JobID, @VERSIONID AS Ve' +
        'rsionID, @PROJECTOPTIONSID AS ProjectOptionsID, @DOORSTYLEID AS ' +
        'DoorStyleID)'
      #9#9'MERGE CompanyOptions.dbo.LotFinishChoices2 FC2'
      
        #9#9'USING SelectedFC2 SFC2 ON FC2.JobID = SFC2.JobID AND FC2.Proje' +
        'ctOptionsID = SFC2.ProjectOptionsID AND FC2.VersionID = SFC2.Ver' +
        'sionID'
      
        #9#9'WHEN MATCHED THEN UPDATE SET FC2.DoorStyleID = SFC2.DoorStyleI' +
        'D'
      #9#9'WHEN NOT MATCHED BY TARGET THEN'
      #9#9#9'INSERT (JobID, VersionID, ProjectOptionsID, DoorStyleID)'
      
        #9#9#9'VALUES (SFC2.JobID, SFC2.VersionID, SFC2.ProjectOptionsID, SF' +
        'C2.DoorStyleID);'
      #9'END'
      ''
      #9'IF (@STYLEID <> 0) AND (@SIZEID <> 0) AND (@CENTERID <> 0)'
      #9'BEGIN'
      
        #9#9';WITH SelectedHC1 AS (SELECT @JOBID AS JobID, @VERSIONID AS Ve' +
        'rsionID, @PROJECTOPTIONSID AS ProjectOptionsID, @STYLEID AS Styl' +
        'eID, @SIZEID AS SizeID, @CENTERID AS CenterID)'
      #9#9'MERGE CompanyOptions.dbo.LotHardwareChoices1 HC1'
      
        #9#9'USING SelectedHC1 SHC1 ON HC1.JobID = SHC1.JobID AND HC1.Proje' +
        'ctOptionsID = SHC1.ProjectOptionsID  AND HC1.VersionID = SHC1.Ve' +
        'rsionID'
      
        #9#9'WHEN MATCHED THEN UPDATE SET HC1.StyleID = SHC1.StyleID, HC1.S' +
        'izeID = SHC1.SizeID, HC1.CenterID = SHC1.CenterID'
      #9#9'WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9#9'INSERT (JobID, VersionID, ProjectOptionsID, StyleID, SizeID, ' +
        'CenterID)'
      
        #9#9#9'VALUES (SHC1.JobID, SHC1.VersionID, SHC1.ProjectOptionsID, SH' +
        'C1.StyleID, SHC1.SizeID, SHC1.CenterID);'
      #9'END'
      ''
      #9'IF (@HARDWAREFINISHID <> 0)'
      #9'BEGIN'
      
        #9#9';WITH SelectedHC2 AS (SELECT @JOBID AS JobID, @VERSIONID AS Ve' +
        'rsionID, @PROJECTOPTIONSID AS ProjectOptionsID, @HARDWAREFINISHI' +
        'D AS FinishID)'
      #9#9'MERGE CompanyOptions.dbo.LotHardwareChoices2 HC2'
      
        #9#9'USING SelectedHC2 SHC2 ON HC2.JobID = SHC2.JobID AND HC2.Proje' +
        'ctOptionsID = SHC2.ProjectOptionsID AND HC2.VersionID = SHC2.Ver' +
        'sionID'
      #9#9'WHEN MATCHED THEN UPDATE SET HC2.FinishID = SHC2.FinishID'
      #9#9'WHEN NOT MATCHED BY TARGET THEN'
      #9#9#9'INSERT (JobID, VersionID, ProjectOptionsID, FinishID)'
      
        #9#9#9'VALUES (SHC2.JobID, SHC2.VersionID, SHC2.ProjectOptionsID, SH' +
        'C2.FinishID);'
      #9'END'
      ''
      'END'
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SELECTED'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOCATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'QTY'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WOODTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FINISHID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOORSTYLEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STYLEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SIZEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CENTERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'HARDWAREFINISHID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRICE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BUILDERPRICE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RETAILPRICE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 300
    Top = 496
  end
  object qryFindWoodFinish: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'FC1.ID'
      #9',FC1.ProjectID'
      #9',FC1.ProjectOptionsID'
      #9',FC1.WoodTypeID'
      #9',FC1.FinishID'
      
        #9',ISNULL(WT.SelectorName,'#39#39') + '#39' - '#39'+ ISNULL(F.Description,'#39#39') A' +
        's WoodFinish'
      '-- '#9',G.Description AS WoodFinish'
      'FROM CompanyOptions.dbo.ProjectFinishChoices1 FC1'
      
        #9'INNER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.WoodTypeI' +
        'D'
      #9'INNER JOIN mpcs.dbo.ChoiceFinishes F ON F.ID = FC1.FinishID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishesGroup G ON G.ID = F.Gro' +
        'upID'
      'WHERE FC1.ProjectID = :ProjectID')
    Left = 716
    Top = 544
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryFindStyleSizeCenter: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'HC1.ProjectID'
      #9',HC1.ProjectOptionsID'
      #9',HC1.StyleID'
      #9',HC1.SizeID'
      #9',HC1.CenterID'
      
        '-- '#9',ISNULL(ST.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+'#39' - ' +
        #39'+ISNULL(SZ.Description,'#39#39')+'#39' - '#39'+ISNULL(HC.Description,'#39#39') AS S' +
        'tyleSizeCenter'
      
        '  '#9',ISNULL(ST.Description,'#39#39')+'#39' '#39'+ISNULL(A.Description,'#39#39')+ CASE' +
        ' WHEN LEN(SZ.SmallLarge) > 0 THEN '#39' - '#39'+ISNULL(SZ.SmallLarge,'#39#39')' +
        ' ELSE '#39#39' END AS StyleSizeCenter'
      'FROM CompanyOptions.dbo.ProjectHardwareChoices1 HC1'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareStyles ST ON ST.ID = HC1.Styl' +
        'eID'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareSizes SZ ON SZ.ID = HC1.SizeI' +
        'D'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareCenters HC ON HC.ID = HC1.Cen' +
        'terID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID ' +
        '= ST.HardwareApplicationID'
      'WHERE HC1.ProjectID = :ProjectID')
    Left = 716
    Top = 600
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryFindDoorStyle: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'FC2.ID'
      #9',FC2.ProjectID'
      #9',FC2.ProjectOptionsID'
      #9',FC2.DoorStyleID'
      #9',DS.Description AS DoorStyle'
      'FROM CompanyOptions.dbo.ProjectFinishChoices2 FC2'
      
        #9'INNER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.DoorStyl' +
        'eID'
      'WHERE FC2.ProjectID = :ProjectID'
      '')
    Left = 860
    Top = 544
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object qryFindHardwareFinish: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'HC2.ProjectID'
      #9',HC2.ProjectOptionsID'
      #9',HC2.FinishID'
      '--'#9',F.Description AS HardwareFinish'
      ' '#9',G.Description AS HardwareFinish'
      'FROM CompanyOptions.dbo.ProjectHardwareChoices2 HC2'
      
        #9'INNER JOIN mpcs.dbo.ChoiceHardwareFinishes F ON F.ID = HC2.Fini' +
        'shID'
      
        ' '#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON F.Gr' +
        'oupID = G.ID'
      
        'WHERE HC2.ProjectID = :ProjectID AND HC2.ProjectOptionsID = :Pro' +
        'jectOptionsID')
    Left = 860
    Top = 600
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end
      item
        Name = 'PROJECTOPTIONSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCategoriesComplete: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS CategoriesComplete'
      'FROM '
      #9'(SELECT DISTINCT O.CategoriesID'
      #9' FROM CompanyOptions.dbo.ProjectOptions PO'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.' +
        'BuilderOptionsID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID)' +
        ' PO'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= PO.CategoriesID'
      
        #9'INNER JOIN CompanyOptions.dbo.LotMainCategoryComplete CC ON CC.' +
        'MainCategoryID = AC.MainCategoryID '
      #9#9'AND CC.JobID = :JobID '
      #9#9'AND CC.VersionID = :VersionID')
    Left = 840
    Top = 112
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updLotAllCategoryNotComplete: TFDCommand
    Connection = dmOptionsSelector.conMPCS
    CommandText.Strings = (
      'DELETE FROM CompanyOptions.dbo.LotMainCategoryComplete '
      'WHERE JobID = :JobID AND VersionID = :VersionID'
      ''
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 140
    Top = 502
  end
  object qryAllSelectionsComplete: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT AllSelectionsCompleteDate'
      'FROM mpcs.dbo.PCProductionData'
      'WHERE JobID = :JobID')
    Left = 304
    Top = 558
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object PopupMenu1: TPopupMenu
    Left = 112
    Top = 350
    object ReOpen1: TMenuItem
      Caption = 'Re-Open'
      OnClick = ReOpen1Click
    end
  end
  object qryValuePackages: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9' AC.MainCategoryID'
      'FROM CompanyOptions.dbo.ProjectValuePackages PVP'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = PVP.' +
        'ProjectOptionsID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      'WHERE PVP.ProjectID = :ProjectID')
    Left = 872
    Top = 112
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPackageOptions: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PO.ID AS ProjectOptionsID'
      'FROM CompanyOptions.dbo.ProjectValuePackages PVP'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = PVP.' +
        'ProjectOptionsID'
      'WHERE PVP.ProjectID = :ProjectID')
    Left = 904
    Top = 112
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object qryVersion: TFDQuery
    AfterOpen = qryVersionAfterOpen
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT V.ID AS VersionID'
      #9',V.VersionNumber'
      #9',V.Description'
      #9',V.VersionStatusID'
      #9',S.Description AS RevisionStatus'
      'FROM CompanyOptions.dbo.LotSelectionVersions V'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotVersionStatus s ON S.ID =' +
        ' V.VersionStatusID'
      'WHERE V.ID = :VersionID')
    Left = 296
    Top = 350
    ParamData = <
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryShowOCIP: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(OCIPRequired,0) AS OCIPRequired'
      'FROM mpcs.dbo.ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 112
    Top = 409
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object qryRevisionStatus: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.vRevisionStatus'
      'WHERE JobID = :JobID')
    Left = 960
    Top = 237
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407036
      end>
  end
  object qryAffected: TFDQuery
    IndexFieldNames = 'AffectedProjectOptionID'
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT MainProjectOptionID'
      '      ,AffectedProjectOptionID'
      'FROM CompanyOptions.dbo.OptionsLinked'
      'WHERE ProjectID = :ProjectID'
      'ORDER BY MainProjectOptionID'
      '      ,AffectedProjectOptionID')
    Left = 152
    Top = 669
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 333
      end>
  end
  object qryGroups: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM CompanyOptions.dbo.OptionsGroups'
      'WHERE ProjectID =:ProjectID')
    Left = 216
    Top = 669
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 333
      end>
  end
  object ActionList1: TActionList
    Images = dmOptionsSelector.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 272
    Top = 253
    object acSave: TAction
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
  end
  object datCopyVersion: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @VERSIONID INT = :VersionID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @NEWID INT'
      ''
      'BEGIN TRANSACTION;'
      ''
      #9'-- Get Current Version Number'
      #9'DECLARE @CURRENTVERSION INT'
      
        #9'SET @CURRENTVERSION = (SELECT MAX(VersionNumber) FROM CompanyOp' +
        'tions.dbo.LotSelectionVersions WHERE JobID = @JOBID)'
      ''
      #9'-- Get Next Version Number'
      #9'DECLARE @NEXTVERSION INT'
      #9'SET @NEXTVERSION = ISNULL(@CURRENTVERSION,0) + 1'
      ''
      #9'-- Create New Version'
      
        #9'INSERT INTO CompanyOptions.dbo.LotSelectionVersions (JobID, Ver' +
        'sionNumber, LoginBy, LoginDate, VersionStatusID)'
      #9'VALUES (@JOBID, @NEXTVERSION, @USERID, GETDATE(), 1)'
      ''
      #9'SET @NEWID = @@IDENTITY'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotFinishChoices1'
      #9'SELECT JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',WoodTypeID'
      #9#9',FinishID'
      #9'FROM CompanyOptions.dbo.LotFinishChoices1'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotFinishChoices2'
      #9'SELECT JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',DoorStyleID'
      #9'FROM CompanyOptions.dbo.LotFinishChoices2'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotHardwareChoices1'
      #9'SELECT '
      #9#9' JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',StyleID'
      #9#9',SizeID'
      #9#9',CenterID'
      #9'FROM CompanyOptions.dbo.LotHardwareChoices1'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotHardwareChoices2'
      #9'SELECT JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',FinishID'
      #9'FROM CompanyOptions.dbo.LotHardwareChoices2'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotOptions'
      #9'SELECT JobID'
      #9#9',ProjectOptionsPricingProgramID'
      #9#9',PlanID'
      #9#9',ProjectOptionsID'
      #9#9',@NEWID AS VersionID'
      #9#9',LocationID'
      #9#9',Qty'
      #9#9',Price'
      #9#9',BuilderPrice'
      #9#9',RetailPrice'
      #9#9',Comments'
      #9'FROM [CompanyOptions].[dbo].[LotOptions]'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'-- Create ChangeLog'
      #9'INSERT INTO CompanyOptions.dbo.ChangeLog_VersionStatus VALUES'
      #9#9'(@JOBID, @NEWID, 1, @USERID, GETDATE(), '#39'New Copy'#39')'
      ''
      #9'UPDATE CompanyOptions.dbo.LotSelectionVersions '
      #9#9'SET VersionStatusID = 1 '
      #9#9#9',RevisionStatus = '#39'Active'#39
      #9#9#9',RevisionStatusDate = GETDATE()'
      #9'WHERE JobID = @JOBID AND ID = @NEWID'
      ''
      #9'SELECT @NEWID AS NewID'
      ''
      'IF @@ERROR <>0'
      'BEGIN'
      '   ROLLBACK TRANSACTION;'
      '   SELECT 0 AS VersionID'
      'END'
      'ELSE'
      'BEGIN'
      '   COMMIT TRANSACTION;'
      '   SELECT @NEWID AS VersionID'
      'END'
      '')
    Left = 1032
    Top = 48
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
