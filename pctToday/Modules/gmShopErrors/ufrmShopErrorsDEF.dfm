object frmShopErrorsDEF: TfrmShopErrorsDEF
  Left = 2104
  Top = 53
  Caption = 'Shop Error DEF'
  ClientHeight = 691
  ClientWidth = 1308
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
    Width = 1308
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmShopErrors.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnCancelError: TcxButton
      Left = 1192
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelErrorClick
    end
  end
  object pnlLeft: TPanel
    Left = 0
    Top = 41
    Width = 664
    Height = 650
    Align = alLeft
    TabOrder = 1
    object pnlShopErrors: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 662
      Height = 412
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '1-Reported'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 71
        Top = 53
        Width = 63
        Height = 13
        Alignment = taRightJustify
        Caption = 'Submitted By'
        FocusControl = edtSubmittedBy
      end
      object Label2: TLabel
        Left = 41
        Top = 80
        Width = 93
        Height = 13
        Alignment = taRightJustify
        Caption = 'Submitted By Name'
        FocusControl = edtSubmittedByName
      end
      object Label3: TLabel
        Left = 405
        Top = 80
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Badge #'
      end
      object Label5: TLabel
        Left = 69
        Top = 107
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Submitted On'
      end
      object Label10: TLabel
        Left = 106
        Top = 134
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job #'
        FocusControl = edtJobNum
      end
      object Label11: TLabel
        Left = 63
        Top = 161
        Width = 71
        Height = 13
        Alignment = taRightJustify
        Caption = 'Room / Cab. #'
        FocusControl = edtRoomCabinetNumber
      end
      object Label13: TLabel
        Left = 84
        Top = 215
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comments'
      end
      object Label14: TLabel
        Left = 69
        Top = 331
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Attachment 1'
      end
      object Label15: TLabel
        Left = 69
        Top = 358
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Attachment 2'
      end
      object Label16: TLabel
        Left = 69
        Top = 384
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Attachment 3'
      end
      object Label17: TLabel
        Left = 96
        Top = 26
        Width = 38
        Height = 13
        Alignment = taRightJustify
        Caption = 'Error ID'
        FocusControl = edtSubmittedBy
      end
      object Label6: TLabel
        Left = 66
        Top = 188
        Width = 68
        Height = 13
        Alignment = taRightJustify
        Caption = 'Severity Level'
        FocusControl = edtRoomCabinetNumber
      end
      object edtSubmittedBy: TcxDBTextEdit
        Left = 140
        Top = 50
        DataBinding.DataField = 'SubmittedBy'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        TabOrder = 0
        Width = 250
      end
      object edtSubmittedByName: TcxDBTextEdit
        Left = 140
        Top = 77
        DataBinding.DataField = 'SubmittedByName'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 250
      end
      object edtJobNum: TcxDBTextEdit
        Left = 140
        Top = 131
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 88
      end
      object edtRoomCabinetNumber: TcxDBTextEdit
        Left = 140
        Top = 158
        DataBinding.DataField = 'RoomCabinetNumber'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 88
      end
      object edtSubmittedByBadgeNumber: TcxDBCurrencyEdit
        Left = 452
        Top = 77
        DataBinding.DataField = 'SubmittedByBadgeNumber'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 4
        Width = 88
      end
      object mComments: TcxDBMemo
        Left = 140
        Top = 212
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsShopError
        Properties.ScrollBars = ssBoth
        TabOrder = 5
        Height = 110
        Width = 472
      end
      object edtAttachment1: TcxDBHyperLinkEdit
        Left = 140
        Top = 328
        DataBinding.DataField = 'Attachment1'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        Properties.Prefix = 
          '\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Tracking G' +
          'rid & X-Training Forms\Employee Error Tracking Photos\'
        TabOrder = 6
        Width = 472
      end
      object edtAttachment2: TcxDBHyperLinkEdit
        Left = 140
        Top = 355
        DataBinding.DataField = 'Attachment2'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        Properties.Prefix = 
          '\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Tracking G' +
          'rid & X-Training Forms\Employee Error Tracking Photos\'
        TabOrder = 7
        Width = 472
      end
      object edtAttachment3: TcxDBHyperLinkEdit
        Left = 140
        Top = 382
        DataBinding.DataField = 'Attachment3'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        Properties.Prefix = 
          '\\pct-fs1\PCT Public Share\Manufacturing Shared\Error Tracking G' +
          'rid & X-Training Forms\Employee Error Tracking Photos\'
        TabOrder = 8
        Width = 472
      end
      object edtID: TcxDBCurrencyEdit
        Left = 140
        Top = 23
        DataBinding.DataField = 'ID'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 88
      end
      object edtSubmittedOn: TcxDBTextEdit
        Left = 140
        Top = 104
        DataBinding.DataField = 'SubmittedOn'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 250
      end
      object lbCancelDate: TcxLabel
        Left = 354
        Top = 24
        Caption = 'Cancel Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 416
      end
      object edtCancelledDate: TcxDBDateEdit
        Left = 422
        Top = 23
        DataBinding.DataField = 'CancelledDate'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 110
      end
      object lbCancelBy: TcxLabel
        Left = 538
        Top = 24
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 13
        AnchorX = 554
      end
      object edtCancelledBy: TcxDBTextEdit
        Left = 560
        Top = 23
        DataBinding.DataField = 'CancelledBy'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 86
      end
      object cbSeverityLevel: TcxDBComboBox
        Left = 140
        Top = 185
        DataBinding.DataField = 'SeverityLevel'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          '1'
          '2'
          '3'
          '4'
          '5')
        TabOrder = 15
        Width = 88
      end
    end
    object JvCaptionPanel3: TJvCaptionPanel
      Left = 1
      Top = 413
      Width = 662
      Height = 236
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = '2-Assigned'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label12: TLabel
        Left = 77
        Top = 26
        Width = 57
        Height = 13
        Alignment = taRightJustify
        Caption = 'Department'
        FocusControl = edtDepartmentError
      end
      object Label7: TLabel
        Left = 58
        Top = 80
        Width = 76
        Height = 13
        Alignment = taRightJustify
        Caption = 'Employee Name'
        FocusControl = edtEmployeeName
      end
      object Label8: TLabel
        Left = 27
        Top = 107
        Width = 107
        Height = 13
        Alignment = taRightJustify
        Caption = 'Other Employee Name'
        FocusControl = edtOtherEmployeeName
      end
      object Label9: TLabel
        Left = 44
        Top = 134
        Width = 90
        Height = 13
        Alignment = taRightJustify
        Caption = 'Employee Badge #'
      end
      object Label4: TLabel
        Left = 249
        Top = 192
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged Date'
      end
      object Label18: TLabel
        Left = 462
        Top = 192
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object Label25: TLabel
        Left = 50
        Top = 53
        Width = 84
        Height = 13
        Alignment = taRightJustify
        Caption = 'Department Error'
      end
      object edtDepartmentError: TcxDBTextEdit
        Left = 140
        Top = 50
        DataBinding.DataField = 'DepartmentError'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 250
      end
      object edtEmployeeName: TcxDBTextEdit
        Left = 140
        Top = 77
        DataBinding.DataField = 'EmployeeName'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 250
      end
      object edtOtherEmployeeName: TcxDBTextEdit
        Left = 140
        Top = 104
        DataBinding.DataField = 'OtherEmployeeName'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 250
      end
      object edtEmployeeBadgeNumber: TcxDBCurrencyEdit
        Left = 140
        Top = 131
        DataBinding.DataField = 'EmployeeBadgeNumber'
        DataBinding.DataSource = dsShopError
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 5
        Width = 88
      end
      object btnReaasign: TcxButton
        Left = 408
        Top = 21
        Width = 75
        Height = 25
        Caption = 'Reassign'
        TabOrder = 1
        OnClick = btnReaasignClick
      end
      object btnNotify: TcxButton
        Left = 140
        Top = 158
        Width = 133
        Height = 25
        Caption = ' Notify Department'
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
          F40000001E744558745469746C65004C65747465723B652D6D61696C3B656D61
          696C3B6D61696C1A9193DA0000065F49444154785EED975B6C54C719C77F73CE
          7AF1DADE8BEF04BC36C6B84E6D4C94DA94BA0E09A626B440AA12554A45AAAA6A
          51D3C7AA4F55C94BD52A6D1F5AB555F3D02856A556440DA417A5B93440A038A0
          8005C19038186393040236608C77EDB577BD7B663AFAB46BEDCA6A65458DF2D0
          8EF6AF6F66BEFDAE97D1AE32C6F0492E07F81F77E06F878779F64FA779F5F828
          EAE359CE22F256DFF3035882FAEBA18BEC7EF8D30AC80742FFF3521F91A7F360
          7C3981032F9DED09044A7EA61CB713C018A0600326EF6C16B786BCEBC23B8451
          709FF1BCB3F1E9A91F7EE7EB3D4701CF978DDE49A59DFD0F6EAAABADAA2801C0
          514A52F4DF58DA18B4A72D8589C9D98EBFBC32FD47A01ED0B90C381747AFD73E
          B6B35D3CB55E8201C751B8AE83EB381FCDB0D664C4B04101AEEB521509307E2B
          5603B840DA97AB7BB83CC2EBFDC344A355B43455E37956581B0B0F8587EB2871
          C471FE7D668C31682DC0D31A030291550E6F0F8FF3EED0354A4325E4EC2EF640
          4DFA2EF7CF4D71FEA68FC1A1EBECEA6DA53450C482E7A1B5289768164DA34471
          2EC5C8C75814B6A2DFE7633691E4C0DFCF51531962D3F800316F55960B8B0E34
          8EF593719BB8B773331591199E7DEE4DBA3736D2B1214A068DA74DBE5E31A53D
          93DD0342733CA4743E47F1E699F7387A7298AD0FB4D060B33B77E403D6CE8F2E
          75406B4DD9C33B987194F5B48C9DDB5A39FCCF8B9C197C9F3DBB37120C16935A
          C860A0204A9DE790EC946245914B2C3E4FDF73FD7846B16B5B3BD59541C958E5
          37F732F6DBA7174BE0E43697A29F67BE3422518143C0EF67FBD63622E1127EFE
          F46B1C3F75197F914FA6C36823B0C452D07246787E9FC391FE77F9F12F5FA4A4
          2CC023DBEEA3B22288520EDA8358A886E1FA2E0027FF2956379C1017C6EE2023
          6334007ED7E1731D6BE9E9FE14C7FA8778EA37AF9048A4285E5124911A630428
          25773333F3EC7BEA058E9FBC684BD7486F772BC1D2629401CFF344EFEB031F30
          A1C200149460F456822ECFC817150AA30C1825396A6AACC5D32EC7ACE21FFCE4
          205FD9D1C1F62D6DD294A2C47578E9D0390EBE788ABAD5F7D0DCBC8A8D9F69C2
          BFC2C5331AD103A06442B83299589A01ED79B4ADA9406BF0B411AAB3698ECFA6
          696B59C9F79FD8CA577775303878D946FA6789783A96E07BFBFEC0E0F9CBEC79
          B49BC71FFD2C0F75B53097CCA00BF4183CCFF05047BDA5BA600C65531F29A638
          769B797F88FC359B5840A358BD32443AA3E9EA6C26686B3B32768D277F7A80B9
          B9397A37AF275ABF92DAEA086B1BAAF117B98C5ED5C4E349CA4AFCE4AFD0F42D
          EAACAD25535095BA43FC85E7F1BEF6ED1CCF469166762E4377479485B407C00A
          5BEBFBDB1B08854A6888D648B902A501DBE52156D58431406AC1635D7D39E787
          26248040B16F713EA7FA7E475570C35207D65C3A86696E9034A134C994C7D474
          929EAEB524AD4230F2020A751CD635D610099712B365080703545594620C1646
          E8BC75BEBDB59681C10F25FDC5D60940786B468E168CA11C6CF351B2FB31A94F
          2A95E1FD6BD33CD0D9602348C99B8E411459204680CAF2529BF22A2A2C355AEE
          053A8B848DBE63FD2A6E4ECE924AA64577D8BE033AE31564403C1969DCCC7D65
          95A466E7B872F52E3B7AEEB5D12545B1E32AE465F3B9380E38CA01251F300006
          6D54AED9643A3C0B8CB1A5CBF0E0A6468EBC314ADD3D41EE965533BAAE073858
          58820937CCE9B76FE0EA0C8F7CA15522B74AE4719104C873ACA50C59080F10A3
          80442F995ACC06169AC45C9AADDD4DBC7CEC121F4E2698F08597F6C0E8789CE6
          F83C7BBED446623E251D9FD58F83026D900B85BC110AD08E501043F93F540ACB
          E12D642CD5F45A277EBD7F80B1F1D8921E10AFBFBCA559D2974CA5B35120D0B9
          6824C51A74D68867D0165A6B398B8CCEEB833CF964324D466B1EDFB95EBE9F5D
          C60718C06BA90BDF495EB95219DFDF074651FA8DBDC422B5BC71EE1A06454F67
          94F2995BC4FB9E1181F2BDDF653A54CBE153EF01865E5BE748FC26313B666008
          7EEB09A6CA6A387CDAF28DB1F20DC24FFCFE19D6ADDE32750232390734902A7B
          E7C82F4E9CBCF123E3384557DBB773FBE5112E5F1F00034DAB23DC7EEB0CD10B
          8744D9D50DDB993CF88EE59FC000CD967FF3EC59EA2FFC23CBFFA2E50F3172FD
          A4C837D785993CF716D1F3AFA2B4972E197FED574012D05207C0058AB328CAD5
          6799BF74D5F2EE0406480373C03C905179028EA0C0F8F2B14C199385076811FA
          188C2C1706E0FF7F4E3F7107FE0598596EFD94CDD63C0000000049454E44AE42
          6082}
        OptionsImage.ImageIndex = 12
        TabOrder = 6
        OnClick = btnNotifyClick
      end
      object edtAssignmentCompleteDate: TcxDBDateEdit
        Left = 316
        Top = 189
        DataBinding.DataField = 'AssignmentCompleteDate'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
      object edtAssignmentCompleteBy: TcxDBTextEdit
        Left = 518
        Top = 189
        DataBinding.DataField = 'AssignmentCompleteBy'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 77
      end
      object edtDepartment: TcxDBTextEdit
        Left = 140
        Top = 23
        DataBinding.DataField = 'Department'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 250
      end
      object ckAssigned: TCheckBox
        Left = 60
        Top = 191
        Width = 97
        Height = 17
        BiDiMode = bdRightToLeft
        Caption = 'Complete'
        ParentBiDiMode = False
        TabOrder = 9
        OnClick = ckAssignedClick
      end
    end
  end
  object pnlRight: TPanel
    Left = 664
    Top = 41
    Width = 644
    Height = 650
    Align = alClient
    TabOrder = 2
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 642
      Height = 305
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = '3-Process Identified'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label19: TLabel
        Left = 20
        Top = 24
        Width = 69
        Height = 26
        Alignment = taRightJustify
        Caption = 'Process Issue Identified'
        WordWrap = True
      end
      object Label20: TLabel
        Left = 398
        Top = 275
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object Label21: TLabel
        Left = 156
        Top = 275
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged Date'
      end
      object mProcessIssueIdentified: TcxDBMemo
        Left = 95
        Top = 21
        DataBinding.DataField = 'ProcessIssueIdentified'
        DataBinding.DataSource = dsShopError
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Height = 245
        Width = 506
      end
      object edtProcessIssueLoggedBy: TcxDBTextEdit
        Left = 454
        Top = 272
        DataBinding.DataField = 'ProcessIssueLoggedBy'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 77
      end
      object edtProcessIssueLoggedDate: TcxDBDateEdit
        Left = 223
        Top = 272
        DataBinding.DataField = 'ProcessIssueLoggedDate'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 121
      end
      object ckProcess: TCheckBox
        Left = 20
        Top = 272
        Width = 97
        Height = 17
        BiDiMode = bdRightToLeft
        Caption = 'Complete'
        ParentBiDiMode = False
        TabOrder = 3
        OnClick = ckProcessClick
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 306
      Width = 642
      Height = 343
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = '4-Complete'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label22: TLabel
        Left = 22
        Top = 26
        Width = 67
        Height = 39
        Alignment = taRightJustify
        Caption = 'Process Improvement Implemented'
        WordWrap = True
      end
      object Label23: TLabel
        Left = 156
        Top = 277
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged Date'
      end
      object Label24: TLabel
        Left = 398
        Top = 277
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object mProcessImprovementImplemented: TcxDBMemo
        Left = 95
        Top = 23
        DataBinding.DataField = 'ProcessImprovementImplemented'
        DataBinding.DataSource = dsShopError
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Height = 245
        Width = 506
      end
      object edtProcessImprovementLoggedDate: TcxDBDateEdit
        Left = 223
        Top = 274
        DataBinding.DataField = 'ProcessImprovementLoggedDate'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object edtProcessImprovementLoggedBy: TcxDBTextEdit
        Left = 454
        Top = 274
        DataBinding.DataField = 'ProcessImprovementLoggedBy'
        DataBinding.DataSource = dsShopError
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 77
      end
      object ckComplete: TCheckBox
        Left = 20
        Top = 276
        Width = 97
        Height = 17
        BiDiMode = bdRightToLeft
        Caption = 'Complete'
        ParentBiDiMode = False
        TabOrder = 3
        OnClick = ckCompleteClick
      end
    end
  end
  object alDB: TActionList
    Images = dmShopErrors.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 224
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
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsShopError: TDataSource
    DataSet = datShopError
    Left = 360
    Top = 288
  end
  object datShopError: TFDQuery
    AfterOpen = datShopErrorAfterOpen
    Connection = dmShopErrors.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ShopErrors'
      'WHERE ID = :ID')
    Left = 328
    Top = 289
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmShopErrors.conMPCS
    StoredProcName = 'spSendSQLEmailJobRequest'
    Left = 416
    Top = 561
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object qryRecipients: TFDQuery
    Connection = dmShopErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Department,Email'
      'FROM ShopErrorsDepartmentEmails'
      'WHERE Department = :Department')
    Left = 529
    Top = 514
    ParamData = <
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
