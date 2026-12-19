object frmNewEmployeeRequestDEF: TfrmNewEmployeeRequestDEF
  Left = 0
  Top = 0
  Caption = 'New Employee Request DEF'
  ClientHeight = 731
  ClientWidth = 845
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
  object dxPanel1: TdxPanel
    Left = 0
    Top = 95
    Width = 845
    Height = 89
    Align = alTop
    Frame.Borders = [bLeft, bRight]
    Color = clWindow
    TabOrder = 0
    object Shape1: TShape
      Left = 10
      Top = 23
      Width = 822
      Height = 2
    end
    object cxLabel2: TcxLabel
      Left = 10
      Top = 5
      Caption = 'Employee Information'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 1
    end
    object cxLabel3: TcxLabel
      Left = 11
      Top = 61
      Caption = 'Department'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 78
    end
    object cxLabel4: TcxLabel
      Left = 17
      Top = 33
      Caption = 'First Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 78
    end
    object cxLabel7: TcxLabel
      Left = 339
      Top = 32
      Caption = 'Job Title'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 386
    end
    object cxLabel8: TcxLabel
      Left = 640
      Top = 32
      Caption = 'Target Start Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 730
    end
    object cxLabel9: TcxLabel
      Left = 350
      Top = 61
      Caption = 'Office'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 386
    end
    object edtFirstName: TcxDBTextEdit
      Left = 84
      Top = 31
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsEmployeeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 214
    end
    object edtJobTitle: TcxDBTextEdit
      Left = 392
      Top = 31
      DataBinding.DataField = 'JobTitle'
      DataBinding.DataSource = dsEmployeeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 214
    end
    object edtOffce: TcxDBTextEdit
      Left = 392
      Top = 60
      DataBinding.DataField = 'Location'
      DataBinding.DataSource = dsEmployeeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 214
    end
    object edtDepartment: TcxDBTextEdit
      Left = 84
      Top = 60
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsEmployeeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 214
    end
    object edtTargetStartDate: TcxDBDateEdit
      Left = 736
      Top = 31
      DataBinding.DataField = 'TargetStartDate'
      DataBinding.DataSource = dsEmployeeInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 89
    end
  end
  object dxPanel2: TdxPanel
    Left = 0
    Top = 42
    Width = 845
    Height = 53
    Align = alTop
    Color = clWindow
    TabOrder = 1
    object cxImage2: TcxImage
      Left = 2
      Top = 2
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
      TabOrder = 0
      Height = 47
      Width = 138
    end
    object cxLabel1: TcxLabel
      Left = 234
      Top = 9
      Caption = 'New Employee Request'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -21
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      AnchorX = 346
    end
    object cxLabel6: TcxLabel
      Left = 569
      Top = 7
      Caption = 'Manager'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 620
    end
    object edtManager: TcxDBTextEdit
      Left = 626
      Top = 5
      DataBinding.DataField = 'FullName'
      DataBinding.DataSource = dsManager
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
  end
  object dxPanel3: TdxPanel
    Left = 0
    Top = 184
    Width = 845
    Height = 547
    Align = alClient
    Frame.Borders = [bLeft, bRight, bBottom]
    Color = clWindow
    TabOrder = 2
    object Shape2: TShape
      Left = 10
      Top = 23
      Width = 822
      Height = 2
    end
    object Shape3: TShape
      Left = 13
      Top = 319
      Width = 400
      Height = 2
    end
    object Shape4: TShape
      Left = 426
      Top = 319
      Width = 400
      Height = 2
    end
    object cxLabel10: TcxLabel
      Left = 10
      Top = 5
      Caption = 'Workstation Information'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 16
    end
    object cxLabel12: TcxLabel
      Left = 41
      Top = 32
      Caption = 'Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 91
    end
    object edtLocation: TcxDBTextEdit
      Left = 97
      Top = 31
      DataBinding.DataField = 'Seating'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 620
    end
    object cxLabel11: TcxLabel
      Left = 38
      Top = 62
      Caption = 'Telecommunications'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taLeftJustify
      TabOrder = 18
    end
    object cxLabel13: TcxLabel
      Left = 63
      Top = 87
      Caption = 'Desk Phone'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 129
    end
    object cxLabel14: TcxLabel
      Left = 199
      Top = 87
      Caption = 'Cell Phone'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 260
    end
    object cxLabel15: TcxLabel
      Left = 341
      Top = 79
      AutoSize = False
      Caption = 'Webcam / HeadSet'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 21
      Height = 34
      Width = 62
      AnchorX = 403
    end
    object cxLabel16: TcxLabel
      Left = 14
      Top = 121
      Caption = 'Computer Requirements'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taLeftJustify
      TabOrder = 22
    end
    object cxLabel17: TcxLabel
      Left = 18
      Top = 301
      Caption = 'Software'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 23
    end
    object cxLabel18: TcxLabel
      Left = 430
      Top = 301
      Caption = 'Notes'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 24
    end
    object mSoftwareNotes: TcxDBMemo
      Left = 20
      Top = 327
      DataBinding.DataField = 'SoftwareNotes'
      DataBinding.DataSource = dsRequest
      TabOrder = 14
      Height = 210
      Width = 400
    end
    object mNotes: TcxDBMemo
      Left = 427
      Top = 327
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsRequest
      TabOrder = 15
      Height = 209
      Width = 400
    end
    object ckDeskPhone: TcxDBCheckBox
      Left = 135
      Top = 87
      Caption = '  '
      DataBinding.DataField = 'DeskPhone'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 1
      Width = 26
    end
    object ckCellPhone: TcxDBCheckBox
      Left = 266
      Top = 87
      Caption = '  '
      DataBinding.DataField = 'CellPhone'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 2
      Width = 26
    end
    object ckWebCam: TcxDBCheckBox
      Left = 417
      Top = 87
      Caption = '  '
      DataBinding.DataField = 'WebCamHeadSet'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 3
      Width = 26
    end
    object cxLabel19: TcxLabel
      Left = 32
      Top = 146
      Caption = 'Standard Desktop'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 25
      AnchorX = 129
    end
    object ckStandardDesktop: TcxDBCheckBox
      Left = 135
      Top = 146
      Caption = '  '
      DataBinding.DataField = 'StandardDesktop'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 5
      Width = 26
    end
    object cxLabel20: TcxLabel
      Left = 219
      Top = 146
      Caption = 'Laptop'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 260
    end
    object ckLaptop: TcxDBCheckBox
      Left = 266
      Top = 146
      Caption = '  '
      DataBinding.DataField = 'Laptop'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 6
      Width = 26
    end
    object cxLabel21: TcxLabel
      Left = 26
      Top = 181
      Caption = 'Computer Applications'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taLeftJustify
      TabOrder = 27
    end
    object cxLabel22: TcxLabel
      Left = 9
      Top = 206
      Caption = 'Standard Applications'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 28
      AnchorX = 129
    end
    object ckStandardApplications: TcxDBCheckBox
      Left = 135
      Top = 206
      Caption = '  '
      DataBinding.DataField = 'StandardApplication'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 7
      Width = 26
    end
    object cxLabel23: TcxLabel
      Left = 184
      Top = 199
      AutoSize = False
      Caption = 'Adobe PDF Creator'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 29
      Height = 33
      Width = 76
      AnchorX = 260
    end
    object ckAdobeCreator: TcxDBCheckBox
      Left = 266
      Top = 206
      Caption = '  '
      DataBinding.DataField = 'AdobePDFCreator'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 8
      Width = 26
    end
    object cxLabel24: TcxLabel
      Left = 325
      Top = 199
      AutoSize = False
      Caption = 'Cabnetware / Cabinet Vision'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 30
      Height = 33
      Width = 86
      AnchorX = 411
    end
    object ckCabWareVision: TcxDBCheckBox
      Left = 417
      Top = 206
      Caption = '  '
      DataBinding.DataField = 'CabVision'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 9
      Width = 26
    end
    object cxLabel25: TcxLabel
      Left = 476
      Top = 206
      Caption = 'AcceliCAD'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 31
      AnchorX = 536
    end
    object ckAcceliCAD: TcxDBCheckBox
      Left = 542
      Top = 206
      Caption = '  '
      DataBinding.DataField = 'AcceliCAD'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 10
      Width = 26
    end
    object cxLabel26: TcxLabel
      Left = 601
      Top = 206
      Caption = 'DropBox'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 32
      AnchorX = 651
    end
    object ckDropBox: TcxDBCheckBox
      Left = 657
      Top = 206
      Caption = '  '
      DataBinding.DataField = 'DropBox'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 11
      Width = 26
    end
    object cxLabel27: TcxLabel
      Left = 33
      Top = 247
      Caption = 'pctToday Access - Match to'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 33
      AnchorX = 183
    end
    object cbPCTToday: TcxDBLookupComboBox
      Left = 189
      Top = 246
      DataBinding.DataField = 'pctTodayMimicID'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPctTodayMimic
      TabOrder = 12
      Width = 254
    end
    object cxLabel28: TcxLabel
      Left = 48
      Top = 276
      Caption = 'Folder Access - Match to'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 34
      AnchorX = 183
    end
    object cbFolderAccess: TcxDBLookupComboBox
      Left = 189
      Top = 275
      DataBinding.DataField = 'FolderMimicID'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsFolderAccessMimic
      TabOrder = 13
      Width = 254
    end
    object cxLabel5: TcxLabel
      Left = 500
      Top = 87
      Caption = 'Teams'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 35
      AnchorX = 537
    end
    object ckTeams: TcxDBCheckBox
      Left = 551
      Top = 87
      Caption = '  '
      DataBinding.DataField = 'Teams'
      DataBinding.DataSource = dsRequest
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 4
      Width = 26
    end
    object cxLabel29: TcxLabel
      Left = 499
      Top = 276
      Caption = 'Target Setup Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 36
      AnchorX = 595
    end
    object edtTargetSetupDate: TcxDBDateEdit
      Left = 601
      Top = 275
      DataBinding.DataField = 'TargetSetupDate'
      DataBinding.DataSource = dsRequest
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 37
      Width = 104
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 845
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object datRequest: TFDQuery
    OnNewRecord = datRequestNewRecord
    Connection = dmNewEmployeeRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM HR.dbo.NewEmployeeRequests'
      'WHERE EmployeeID = :EmployeeID')
    Left = 360
    Top = 349
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1128
      end>
  end
  object dsRequest: TDataSource
    DataSet = datRequest
    Left = 392
    Top = 349
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmNewEmployeeRequest.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 168
    Top = 54
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acSubmit: TAction
      Caption = 'Submit to IT'
      Hint = 'Submit to IT'
      ImageIndex = 12
      OnExecute = acSubmitExecute
    end
  end
  object qryDepartments: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM HR.dbo.Departments'
      'ORDER BY FriendlyName')
    Left = 560
    Top = 134
  end
  object qryOffices: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM HR.dbo.Locations'
      'ORDER BY FriendlyName'
      '')
    Left = 296
    Top = 150
  end
  object qryPctTodayMimic: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',FullName'
      #9',PCTUserID'
      'FROM HR.dbo.vEmployeeList'
      'WHERE PCTUserID IS NOT NULL'
      'ORDER BY FullName')
    Left = 592
    Top = 487
  end
  object qryFolderAccessMimic: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',FullName'
      'FROM HR.dbo.vEmployeeList'
      'ORDER BY FullName')
    Left = 712
    Top = 511
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 592
    Top = 134
  end
  object dsOffices: TDataSource
    DataSet = qryOffices
    Left = 328
    Top = 150
  end
  object dsPctTodayMimic: TDataSource
    DataSet = qryPctTodayMimic
    Left = 624
    Top = 487
  end
  object dsFolderAccessMimic: TDataSource
    DataSet = qryFolderAccessMimic
    Left = 752
    Top = 511
  end
  object qryManager: TFDQuery
    AfterOpen = qryManagerAfterOpen
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',FullName'
      'FROM HR.dbo.vEmployeeList'
      'WHERE PCTUserID = :UserID')
    Left = 720
    Top = 58
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
  object dsManager: TDataSource
    DataSet = qryManager
    Left = 752
    Top = 58
  end
  object qryJobTitles: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM HR.dbo.JobTitles'
      'ORDER BY FriendlyName')
    Left = 448
    Top = 150
  end
  object dsJobTitles: TDataSource
    DataSet = qryJobTitles
    Left = 480
    Top = 150
  end
  object qryEmployeeInfo: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM HR.dbo.vEmployeeList'
      'WHERE ID = :EmployeeID')
    Left = 688
    Top = 320
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1128
      end>
  end
  object dsEmployeeInfo: TDataSource
    DataSet = qryEmployeeInfo
    Left = 720
    Top = 320
  end
  object cmdSendToIT: TFDCommand
    Connection = dmNewEmployeeRequest.conMPCS
    CommandText.Strings = (
      'DECLARE @EMPLOYEEID INT = :EmployeeID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @NEWUSERMOVEID INT'
      ''
      'INSERT INTO [IT Assets].dbo.NewUserMove'
      #9'(Supervisor'
      #9',Target_DT'
      #9',FirstName'
      #9',LastName'
      #9',Department'
      #9',Title'
      #9',MoveTo'
      #9',DeskPhone'
      #9',MobilePhone'
      #9',WebCam'
      #9',CompReq_Standard'
      #9',LapTop'
      #9',CompApp_Standard'
      #9',CompApp_Adobe'
      #9',CabinetWareVision'
      #9',CompApp_Acc'
      #9',DropBox'
      #9',Teams'
      #9',SoftwareNotes'
      #9',CompApp_Notes'
      #9',PCTMimic'
      #9',FolderAcceessMimic'
      #9',RequestedBy'
      #9',RequestedDT'
      #9',RequestType'
      #9',EmployeeID'
      #9')'
      'SELECT '
      #9'E.Manager AS Supervisor'
      #9',NER.TargetSetupDate As Target_DT'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.Department'
      #9',E.JobTitle'
      #9',CAST(NER.Seating AS VARCHAR(50)) AS MoveTo'
      #9',NER.DeskPhone'
      #9',NER.CellPhone'
      #9',NER.WebCamHeadSet AS WebCam'
      #9',NER.StandardDesktop AS CompReq_Standard'
      #9',NER.Laptop'
      #9',NER.StandardApplication AS CompApp_Standard'
      #9',NER.AdobePDFCreator AS CompApp_Adobe'
      #9',NER.CabVision AS CabinetWareVision'
      #9',NER.AcceliCAD AS CompApp_Acc'
      #9',NER.DropBox'
      #9',NER.Teams'
      #9',NER.SoftwareNotes'
      #9',NER.Notes As CompApp_Notes'
      #9',PM.FullName AS PCTMimic'
      #9',FA.FullName AS FolderAcceessMimic'
      #9',@USERID AS RequestedBy '
      #9',GETDATE() AS RequestedDT'
      #9','#39'New Hire'#39' AS RequestType'
      #9',NER.EmployeeID'
      'FROM HR.dbo.NewEmployeeRequests NER'
      #9'INNER JOIN HR.dbo.vEmployeeList E ON E.ID = NER.EmployeeID'
      
        #9'LEFT OUTER JOIN (SELECT ID, FullName FROM HR.dbo.Employees) PM ' +
        'ON PM.ID = NER.pctTodayMimicID'
      
        #9'LEFT OUTER JOIN (SELECT ID, FullName FROM HR.dbo.Employees) FA ' +
        'ON FA.ID = NER.FolderMimicID'
      'WHERE NER.EmployeeID = @EMPLOYEEID'
      ''
      'SET @NEWUSERMOVEID = @@IDENTITY'
      ''
      'UPDATE HR.dbo.NewEmployeeRequests '
      
        #9'SET SubmittedtoITDate = GETDATE(), SubmittedtoITBy = @USERID, N' +
        'ewUserMoveID = @NEWUSERMOVEID '
      'WHERE EmployeeID = @EMPLOYEEID'
      ''
      'EXEC mpcs.dbo.spHelpdeskNewUser @EMPLOYEEID'
      '')
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 152
    Top = 568
  end
  object qrySubmittedToIT: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT CAST(CASE WHEN COUNT(*) = 0 THEN 1 ELSE 0 END AS BIT) AS ' +
        'SubmittedToIT'
      'FROM HR.dbo.NewEmployeeRequests NER'
      'WHERE NER.EmployeeID = :EmployeeID'
      #9'AND NER.SubmittedtoITDate IS NULL')
    Left = 568
    Top = 320
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
